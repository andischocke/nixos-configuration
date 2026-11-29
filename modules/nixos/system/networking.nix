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
                matchType = "wifi";
                matchSetting = "wifi-security";
                trim = true;
              }
            ];
          };
        };

        logLevel = "WARN";

        wifi = {
          backend = "iwd";
          macAddress = "preserve";
          scanRandMacAddress = true;
        };
      };
    };
  };
}
