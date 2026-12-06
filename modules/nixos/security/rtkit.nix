{
  flake.nixosModules.security = {
    rtkit = {
      enable = true;
    };
  };
}