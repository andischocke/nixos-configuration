{
  preservation = {
    enable = true;

    preserveAt."/persistent" = {
      directories = [
        "/etc/NetworkManager/system-connections"
        "/etc/ssh"
        "/var/lib/bluetooth"
        "/var/lib/systemd/timers"
        "/var/log"

        {
          directory = "/tmp";
          mode = "1777";
        }
        {
          directory = "/var/lib/nixos";
          inInitrd = true;
        }
      ];

      files = [
        {
          file = "/etc/machine-id";
          configureParent = true;
          how = "symlink";
          inInitrd = true;
        }
      ];

      users.andreas = {
        directories = [
          ".config/BraveSoftware"
          ".local/share/keyrings"
          ".local/share/Steam"
          ".local/share/zoxide"
          # Home directories according to XDG Base Directory Specification
          "Desktop"
          "Documents"
          "Downloads"
          "Music"
          "Pictures"
          "Projects"
          "Public"
          "Templates"
          "Videos"
        ];
        files = [ ];
      };
    };
  };
}
