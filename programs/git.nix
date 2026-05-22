{ config, local, lib, pkgs, ... }:

{
  programs.git = {
    enable = true;
  
    settings = {
      init = {
        defaultBranch = "main";
      };
      user = {
        name = local.name;
        email = local.email;
        signinkey = local.sign_key;
      };
      commit = {
        gpgsign = true;
      };
      push = {
        autoSetupRemote = true;
      };
      diff = {
        colorMoved = "zebra";
      };
      fetch = {
        prune = true;
      };
      pull = {
        rebase = true;
      };
      gpg = {
        format = "ssh";
      };      
      alias = {
        st = "status -s";
        co = "checkout";
        ci = "commit --cleanup=default";
        reci = "ci --amend";
        cp = "cherry-pick";
        rb = "rebase";
        rbi = "rb -i";
        rbc = "rb -c";
        br = "branch --verbose --abbrev";
        bra = "br -a";
        lo = "log --color --pretty=format:'%Cblue%h%C(yellow)%d%Creset | %s | %C(green)%an%Creset | %cr'";
	      l = "lo -10";
	      lg = "lo --graph";
	      sdiff = "diff --cached";
        unstage = "reset HEAD --";
      };
      github = {
        user = "shaoner";
      };
    };
  };
}
