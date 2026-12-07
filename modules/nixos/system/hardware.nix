{
  flake.nixosModules.configuration =
    {
      pkgs,
      ...
    }:

    {
      hardware = {     
        graphics = {
          enable = true;
          enable32Bit = true;
        };
      };
    };
}
