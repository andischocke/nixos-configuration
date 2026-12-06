{
  flake.nixosModules.security.rtkit = {
    security.rtkit = {
      enable = true;
    };
  };
}