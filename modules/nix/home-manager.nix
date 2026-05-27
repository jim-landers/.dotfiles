{ inputs, ... }:
{
  flake-file.inputs.home-manager = {
    url = "github:nix-community/home-manager/release-25.11";
    inputs.nixpkgs.follows = "nixpkgs-stable";
  };

  flake.modules.nixos.home-manager = { ... }: {
    imports = [ inputs.home-manager.nixosModules.home-manager ];
    home-manager = {
      verbose = true;
      useUserPackages = true;
      useGlobalPkgs = true;
    };
  };
}

