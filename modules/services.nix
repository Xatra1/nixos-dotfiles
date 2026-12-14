{ pkgs, ... }:
{
  services = {
    displayManager.plasma-login-manager.enable = true;
    desktopManager.plasma6.enable = true;
    flatpak.enable = true;
    tailscale.enable = true;
    openssh.enable = true;
    sonarr.enable = true;
    radarr.enable = true;
    xserver.videoDrivers = [ "modesetting" ];

    udev.packages = [
      pkgs.headsetcontrol

      (pkgs.writeTextFile {
        name = "52-dolphin.rules";
        destination = "/etc/udev/rules.d/52-dolphin.rules";
        text = "SUBSYSTEM==\"usb\", ATTRS{idVendor}==\"8087\", ATTRS{idProduct}==\"0026\", TAG+=\"uaccess\"";
      })
    ];

    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };

    jellyfin = {
      enable = true;
      dataDir = "/media/jellyfin-data";
      user = "jellyfin";
    };

    locate = with pkgs; {
      enable = true;
      package = plocate;
    };

    caddy = {
      enable = true;

      virtualHosts."solarfire164.xyz".extraConfig = ''
        file_server browse
        root /var/www/data
      '';

      virtualHosts."jellyfin.solarfire164.xyz".extraConfig = "reverse_proxy :8096";
      virtualHosts."sonarr.solarfire164.xyz".extraConfig = "reverse_proxy :8989";
      virtualHosts."radarr.solarfire164.xyz".extraConfig = "reverse_proxy :7878";
    };

    nix-serve = {
      enable = true;
      package = pkgs.nix-serve-ng;
      port = 8080;
      secretKeyFile = "/home/solarfire/.local/share/nix-keys/secret";
    };

    hardware.openrgb = {
      enable = true;
      package = pkgs.openrgb-with-all-plugins;
    };

    slskd = {
      enable = true;
      environmentFile = "/home/solarfire/.config/slskd/env";

      settings = {
        soulseek = {
          listen_port = 25565;

          description = ''
            This account is not monitored, so please contact me on Discord: @xatra. (period included)
            I only download songs that I like, so most (if not all) of the albums in my collection will be incomplete. My share is mostly FLAC, unless I could only source an MP3 for that track.
            All shows and movies have been transcoded into HEVC (H265) using NVENC's default quality profile. All non-English subtitles are removed. If the only audio track is Japanese, English subtitles are hardsubbed. Jellyfin metadata and images are included alongside the video files.
            Please let me know if there is an inconsistency or issue with any of the files in my share.
          '';
        };

        shares = {
          cache.retention = 1440;

          directories = [
            "/media/Downloads"
            "/media/Movies"
            "/media/Shows"
            "/media/Music"
          ];
        };
      };
    };
  };

  security.rtkit.enable = true;

  users.groups.media.members = [
    "jellyfin"
    "sonarr"
    "radarr"
    "slskd"
    "solarfire"
  ];

  users.users."jellyfin".extraGroups = [
    "video"
    "render"
  ];

  networking.firewall = {
    allowedUDPPorts = [ 26000 ];

    allowedTCPPorts = [
      80
      443
      2234
      8080
      25565
    ];
  };

  virtualisation = {
    docker.rootless = {
      enable = true;
      setSocketVariable = true;
    };

    oci-containers = {
      backend = "docker";

      containers."iSponsorBlockTV" = {
        image = "ghcr.io/dmunozv04/isponsorblocktv";
        volumes = [ "/home/solarfire/Documents/Docker/iSponsorBlockTV:/app/data" ];
        extraOptions = [ "--network=host" ];
      };
    };
  };
}
