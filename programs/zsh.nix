{
  config,
  lib,
  pkgs,
  ...
}:

let
  scriptsDir = ./zsh.d;
  scriptsPath = "${config.xdg.configHome}/${builtins.baseNameOf scriptsDir}";
  extension = "zsh";
in
{
  home.file.${scriptsPath} = {
    source = ./zsh.d;
    recursive = true;
  };

  programs.zsh = {
    enable = true;
    # initContent = ''
    #   source ${config.home.homeDirectory}/.zshrc.save
    # '';
    enableCompletion = true;
    autosuggestion.enable = true; # Suggests commands as you type
    syntaxHighlighting.enable = false; # Highlights commands in color

    # Persistent command history settings
    history = {
      size = 100000;
      path = "${config.xdg.dataHome}/zsh/history";
      ignoreAllDups = true;
      ignoreSpace = true;
      extended = true;
    };

    # Custom shell aliases
    shellAliases = {
      rreload = "nh home switch && reload";
    };

    #profileExtra = ''
    #'';

    initContent = ''
      # --------
      for script in ${scriptsPath}/*.${extension}; do
        source $script
      done

      if [ -f ~/.zshrc.local ]; then
        source ~/.zshrc.local
      fi
      # --------
    '';
  };
}
