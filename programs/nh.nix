{
  config,
  lib,
  pkgs,
  ...
}:

{
  programs.nh = {
    enable = true;
    flake = "path:${config.xdg.configHome}/home-manager";
    clean = {
      enable = true;
      extraArgs = "--keep-since 7d --keep 5";
    };
  };
}
