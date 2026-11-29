{
  flake.homeModules.home = {
    home = {
      homeDirectory = "/home/andreas";
      stateVersion = "27.05";
      username = "andreas";
    };
    programs.home-manager.enable = true;
  };
}
