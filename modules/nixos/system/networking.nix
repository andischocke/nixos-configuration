{
  flake.nixosModules.configuration = {
    networking = {
      hostName = "nixos";

      networkmanager = {
        enable = true;

        logLevel = "WARN";

        wifi = {
          backend = "wpa_supplicant";
          macAddress = "preserve";
          scanRandMacAddress = true;
        };
      };
    };
  };
}
