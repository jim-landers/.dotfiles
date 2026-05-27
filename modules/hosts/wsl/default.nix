{ inputs, ... }:
{
  flake-file.inputs.nixos-wsl = {
    url = "github:nix-community/NixOS-WSL/main";
    inputs.nixpkgs.follows = "nixpkgs-stable";
  };

  flake.nixosConfigurations.wsl = inputs.nixpkgs-stable.lib.nixosSystem {
    system = "x86_64-linux";

    modules = [
      inputs.nixos-wsl.nixosModules.default
      inputs.self.modules.nixos.home-manager
      inputs.self.modules.nixos.land

      (
        { pkgs, ... }:
        {
          wsl.enable = true;
          wsl.defaultUser = "land";

          system.stateVersion = "25.11";

          programs.zsh.enable = true;

          # Clipboard passthrough to Windows
          environment.systemPackages = [ pkgs.wl-clipboard ];

          nixpkgs.config.allowUnfree = true;

          nix.settings.experimental-features = [
            "nix-command"
            "flakes"
          ];
        }
      )
    ];
  };
}
