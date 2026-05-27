{ inputs, ... }:
{
  flake.modules.homeManager.claude =
    { pkgs, ... }:
    let
      pkgs-unstable = import inputs.nixpkgs {
        inherit (pkgs) system;
        config.allowUnfree = true;
      };
    in
    {
      home.packages = [ pkgs-unstable.claude-code ];
    };
}
