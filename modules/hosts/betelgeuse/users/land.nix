{
  inputs,
  ...
}:
{
  flake.modules.nixos.betelgeuse = {
    imports = with inputs.self.modules.nixos; [
      land
    ];

    home-manager.users.land = {
      ###
    };
  };
}
