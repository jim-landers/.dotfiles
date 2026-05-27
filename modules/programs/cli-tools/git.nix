{
  flake.modules.homeManager.git =
    { ... }:
    {
      programs.git = {
        enable = true;
        settings.user.name = "jim-landers";
        settings.user.email = "jimlanders01@gmail.com";
      };
    };
}
