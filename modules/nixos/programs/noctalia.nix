{
  flake.nixosModules.configuration = {
    programs.noctalia = {
      enable = true;

      recommendedServices = {
        enable = true;
      };

      systemd = {
        enable = true;
        target = "graphical-session.target";
      };
    };
  };
}