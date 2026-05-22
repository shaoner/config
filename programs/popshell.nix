{
  config,
  lib,
  pkgs,
  ...
}:

let
  # Create a custom derivation for the pop-shell extension
  popShellNoble = pkgs.stdenv.mkDerivation rec {
    pname = "gnome-shell-extension-pop-shell";
    version = "master_noble";

    # Fetching the specific branch from GitHub
    src = pkgs.fetchFromGitHub {
      owner = "pop-os";
      repo = "shell";
      rev = "master_noble";
      hash = "sha256-MmHoOxymo0QSRbRcSbFiv82+QWAwIwXwg/wyGQGVYiI=";
    };

    # Dependencies required during the build phase
    nativeBuildInputs = [
      pkgs.gnumake
      pkgs.nodePackages.typescript
      pkgs.glib # Required for compiling gschemas if the makefile invokes it
      #pkgs.gnome-shell
    ];

    buildPhase = ''
      runHook preBuild
      make compile
      runHook postBuild
    ''; # Override the install phase to tell Pop Shell's Makefile to output to the Nix Store
    # instead of trying to write to your local ~/.local/share directory directly.
    installPhase = ''
      runHook preInstall
      cp -r _build $out
      runHook postInstall
    '';
  };
in
{
  # 1. Install the built package into your user profile
  home.packages = [
    popShellNoble
  ];

  # 2. Symlink the output of the derivation into your home directory
  # so GNOME Shell can actually detect it.
  #home.file.".local/share/gnome-shell/extensions/pop-shell@system76.com" = {
  #  source = "${popShellNoble}";
  #};
  home.file.".local/share/gnome-shell/extensions/pop-shell@system76.com" = {
    text = "${popShellNoble.version}";
    onChange = ''
      TARGET_DIR="$HOME/.local/share/gnome-shell/extensions/pop-shell@system76.com"

      # Clean out old configurations safely
      rm -rf "$TARGET_DIR"
      mkdir -p "$TARGET_DIR"

      echo ${popShellNoble}
      ls /xxx
      # Perform a true, physical copy from the built Nix output
      cp -r ${popShellNoble} "$TARGET_DIR/"

      # Ensure writable permissions for your local user account
      chmod -R u+rw "$TARGET_DIR"
    '';
  };
}
