{
  flake.homeModules.zoxide = {
    programs.zoxide = {
      enable = true;
      enableNushellIntegration = true;
      
      options = [
        "--cmd=cd"
      ];
    };
  };
}
