{
  flake.modules.homeManager.basedpyright =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.basedpyright ];
    };
}
