{ inputs, ... }:
{
  flake.modules.homeManager.cli-tools =
    { ... }:
    {
      imports = with inputs.self.modules.homeManager; [
        git
        lazygit
        ripgrep
        tmux
        neovim
        claude
      ];
    };
}
