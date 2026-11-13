#!/usr/bin/env python3

import io
import json
import re
import struct
import tempfile
import urllib.parse
import urllib.request
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DEST = ROOT / "home/files/chromium_extensions"

CONFIG = Path(__file__).with_name("chromium_extensions.json")
EXTENSIONS = json.loads(CONFIG.read_text())

# EXTENSIONS = {
#     "ublock-origin-lite": "ddkjiahejlhfcafbddmgiahcphecmpfh",
#     "sponsorblock": "mnjggcdmjocbbbhaepdhchncahnbgone",
# }

def browser_version():
    import subprocess

    output = subprocess.check_output(
        ["chromium", "--version"], text=True
    )
    match = re.search(r"\d+\.\d+\.\d+\.\d+", output)
    if not match:
        raise RuntimeError(f"Could not detect Chromium version: {output}")
    return match.group()


def download_crx(extension_id, version):
    params = {
        "response": "redirect",
        "acceptformat": "crx2,crx3",
        "prodversion": version,
        "x": f"id={extension_id}&installsource=ondemand&uc",
    }
    url = (
        "https://clients2.google.com/service/update2/crx?"
        + urllib.parse.urlencode(params)
    )

    request = urllib.request.Request(
        url, headers={"User-Agent": "Mozilla/5.0"}
    )
    with urllib.request.urlopen(request) as response:
        data = response.read()

    if data[:4] != b"Cr24":
        raise RuntimeError(f"Invalid CRX response for {extension_id}")

    crx_version = struct.unpack("<I", data[4:8])[0]

    if crx_version == 3:
        offset = 12 + struct.unpack("<I", data[8:12])[0]
    elif crx_version == 2:
        pubkey, signature = struct.unpack("<II", data[8:16])
        offset = 16 + pubkey + signature
    else:
        raise RuntimeError(f"Unsupported CRX format: {crx_version}")

    with zipfile.ZipFile(io.BytesIO(data[offset:])) as archive:
        manifest = json.loads(archive.read("manifest.json"))

    return data, manifest["version"]


def main():
    version = browser_version()
    print(f"Using Chromium {version}")

    DEST.mkdir(parents=True, exist_ok=True)

    # Download and validate everything before replacing existing files.
    downloads = {}

    for name, extension_id in EXTENSIONS.items():
        print(f"Fetching {name}...")
        crx, extension_version = download_crx(extension_id, version)
        downloads[name] = (crx, extension_version)
        print(f"  Version: {extension_version}")

    with tempfile.TemporaryDirectory(dir=DEST) as temp:
        temp = Path(temp)

        for name, (crx, extension_version) in downloads.items():
            (temp / f"{name}.crx").write_bytes(crx)
            (temp / f"{name}.version").write_text(extension_version + "\n")

        for name in EXTENSIONS:
            for suffix in ("crx", "version"):
                source = temp / f"{name}.{suffix}"
                source.replace(DEST / source.name)

    print(f"Extensions updated in {DEST}")


if __name__ == "__main__":
    main()
