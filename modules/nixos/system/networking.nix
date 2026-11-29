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
                psk-flags = 1;
              };
            };
          };
          secrets = {
            entries = [
              {
                file = "/etc/NetworkManager/secrets/Coop";
                key = "psk";
                matchId = "Coop";
                matchType = "802-11-wireless";
                matchSetting = "802-11-wireless-security";
                trim = true;
              }
            ];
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
