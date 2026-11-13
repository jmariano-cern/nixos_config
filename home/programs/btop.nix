{ ... }:

{
  programs.btop = {
    enable = true;
    package = null;
    settings = {
      vim_keys = true;
      color_theme = "TTY";
      theme_background = false;
    };
  };
}
