{
  flake.homeModules.nushell = 
    {
      pkgs,
      ...
    }:
    
    {
    programs.nushell = {
      enable = true;
      
      plugins = with pkgs.nushellPlugins; [

      ];

      settings = {
        buffer_editor = [
          "hx"
          "{file}:{line}:{col}"
        ];

        completions = {
          algorithm = "fuzzy";
          case_sensitive = false;
          sort = "smart";
        };

        history = {
          file_format = "sqlite";
          ignore_space_prefixed = false;
          isolation = true;
        };

        show_banner = false;
      };
    };
  };
}
