{
  flake.nixosModules.configuration = {
    programs.noctalia = {
      enable = true;

      recommendedPackages = {
        enable = true;
      };

      systemd = {
        enable = true;
        target = "graphical-session.target";
      };
    };
  };
}