{ lib, ... }:

{
  programs.chromium = {
    enable = true;
    package = null;

    extensions = [
      {
        id = "ddkjiahejlhfcafbddmgiahcphecmpfh";
        crxPath = ../files/chromium_extensions/ublock-origin-lite.crx;
        version = lib.removeSuffix "\n" (
          builtins.readFile ../files/chromium_extensions/ublock-origin-lite.version
        );
      }
      {
        id = "mnjggcdmjocbbbhaepdhchncahnbgone";
        crxPath = ../files/chromium_extensions/sponsorblock.crx;
        version = lib.removeSuffix "\n" (
          builtins.readFile ../files/chromium_extensions/sponsorblock.version
        );
      }
    ];
  };
}

# { pkgs, ... }:

# let
#   ublock = pkgs.fetchurl {
#     url = "https://clients2.google.com/service/update2/crx?response=redirect&acceptformat=crx2,crx3&prodversion=154.0.8037.57&x=id%3Dddkjiahejlhfcafbddmgiahcphecmpfh%26installsource%3Dondemand%26uc";
#     hash = "sha256-+DD5sqxsQNzn8ZNxf9KGpMlm6JmQGNWj51mY2BdRu4o=";
#   };

#   sponsorblock = pkgs.fetchurl {
#     url = "https://clients2.google.com/service/update2/crx?response=redirect&acceptformat=crx2,crx3&prodversion=154.0.8037.57&x=id%3Dmnjggcdmjocbbbhaepdhchncahnbgone%26installsource%3Dondemand%26uc";
#     hash = "sha256-VYf+K2qZRhAcoN3nxu/nanVcXuW21uY9/EjH9zbNtP8=";
#   };
# in
# {
#   programs.chromium = {
#     enable = true;
#     package = null;

#     extensions = [
#       {
#         id = "ddkjiahejlhfcafbddmgiahcphecmpfh";
#         crxPath = ublock;
#         version = "2026.1110.1816";
#       }
#       {
#         id = "mnjggcdmjocbbbhaepdhchncahnbgone";
#         crxPath = sponsorblock;
#         version = "6.1.6";
#       }
#     ];
#   };
# }
