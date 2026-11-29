{
  flake.homeModules.starship = {
    programs.starship = {
      enable = true;
      enableNushellIntegration = true;
      
      presets = [
        "catppuccin-powerline"
      ];
    };
  };
}
