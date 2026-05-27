{
  flake.modules.homeManager.shell =
    {
      ...
    }:
    {
      programs.zsh = {
        enable = true;
        enableCompletion = true;
        autosuggestion.enable = true;
        syntaxHighlighting.enable = true;

        shellAliases = {
          ll = "ls -l";
          lg = "lazygit";
          nv = "nvim";
          vim = "nvim";
          vi = "nvim";
        };

        oh-my-zsh = {
          enable = true;
          plugins = [ "direnv" ];
        };

        initContent = builtins.readFile ../../../.config/zsh/rc.zsh;
      };

      programs.starship = {
        enable = true;
      };

    };

}
