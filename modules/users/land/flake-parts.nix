{
  inputs,
  ...
}:
let
  username = "land";
in
{
  flake.modules.homeManager."${username}" =
    { pkgs, ... }:
    {
      imports = with inputs.self.modules.homeManager; [
        shell
      ];
      home.username = "${username}";
      home.packages = with pkgs; [
        asciiquarium
		direnv
      ];
	  home.stateVersion = "25.11";
    };
}
