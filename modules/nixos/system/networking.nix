{
  flake.nixosModules.configuration = {
    networking = {
      hostName = "nixos";

      networkmanager = {
        enable = true;

        ensureProfiles = {
          profiles = {
            Coop = {
              connection = {
                autoconnect = true;
                id = "Coop";
                type = "wifi";
              };
              ipv4 = {
                method = "auto";
              };
              ipv6 = {
                addr-gen-mode = "default";
                method = "auto";
              };
              wifi = {
                mode = "infrastructure";
                ssid = "Coop";
              };
              wifi-security = {
                auth-alg = "open";
                key-mgmt = "wpa-psk";
                psk = "1234567890";
              };
            };
          };
        };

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
