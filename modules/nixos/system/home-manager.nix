{
  flake.nixosModules.home-manager =
    {
      inputs,
      self,
      ...
    }:

    {
      imports = [
        inputs.home-manager.nixosModules.default
      ];

      home-manager = {
        backupFileExtension = "backup";
        useGlobalPkgs = true;
        useUserPackages = true;
        users.andreas = {
          imports = [
            self.homeModules.concord
            self.homeModules.ghostty
            self.homeModules.helix
            self.homeModules.herdr
            self.homeModules.home
            self.homeModules.nushell
            self.homeModules.starship
            self.homeModules.television
            self.homeModules.terminal
            self.homeModules.zed-editor
            self.homeModules.zoxide
          ];
        };
      };
    };
}
