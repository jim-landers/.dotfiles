{
  inputs,
  ...
}:
{
  flake.modules.nixos.wsl = {
    imports = with inputs.self.modules.nixos; [
      land
    ];

    home-manager.users.land = {
      ###
    };
  };
}
