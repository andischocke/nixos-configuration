{ inputs, ... }:
{
  flake.nixosModules.configuration =
    { pkgs, ... }:
    {
      environment.systemPackages = [
        (inputs.nix-wrapper-modules.wrappers.helix.wrap {
          inherit pkgs;

          settings = {
            editor = {
              auto-completion = true;
              auto-format = true;
              auto-info = true;
              auto-pairs = true;
              line-number = "relative";
              path-completion = true;
              true-color = true;
            };

            theme = "catppuccin_mocha";
          };
        })
      ];
    };
}
