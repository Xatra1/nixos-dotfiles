{
  pkgs,
  lib,
  ...
}:
let
  electronArgs = [
    "--enable-smooth-scrolling"
    "--enable-blink-features=MiddleClickAutoscroll"
    "--enable-gpu-rasterization"
    "--enable-features=VaapiVideoDecodeLinuxGL"
  ];

  headset-battery-indicator = pkgs.callPackage (pkgs.fetchurl {
    url = "https://codeberg.org/solarfire/nix-derivations/raw/branch/master/headset-battery-indicator/package.nix";
    hash = "sha256-z8zGKBhr8czdDvuXwWteKrdDrehcBXM5Sleu8g3XWAg=";
  }) { };

  ioquake3 = pkgs.callPackage (pkgs.fetchurl {
    url = "https://codeberg.org/solarfire/nix-derivations/raw/branch/master/ioquake3/package.nix";
    hash = "sha256-CAs+HIteMMYlZmCsoowzTdm3fv2PA/GfKgPFlxcHdcI=";
  }) { };

  ironwail = pkgs.callPackage (pkgs.fetchurl {
    url = "https://codeberg.org/solarfire/nix-derivations/raw/branch/master/ironwail/package.nix";
    hash = "sha256-gq3rqsbeSlvK81hAc/0xOb9I38MIrNwcLyz1rmabMcs=";
  }) { };

  kate-discord-rpc = pkgs.callPackage (pkgs.fetchurl {
    url = "https://codeberg.org/solarfire/nix-derivations/raw/branch/master/kate-discord-rpc/package.nix";
    hash = "sha256-s/MgR88UxgmXZ7hieE9/ofYcKR04Ew/1QTXSdviCBgw=";
  }) { };

  miracode-nerd-font = pkgs.callPackage (pkgs.fetchurl {
    url = "https://codeberg.org/solarfire/nix-derivations/raw/branch/master/miracode/package.nix";
    hash = "sha256-WU+Vn9zP3zQpgJwPZEfwTazSDoB5Fp7HIqXtjmnfO4I=";
  }) { };

  spotify = pkgs.symlinkJoin {
    name = "spotify";
    paths = [ pkgs.spotify ];
    buildInputs = [ pkgs.makeWrapper ];

    postBuild = ''
      wrapProgram $out/bin/spotify \
        --add-flags "${lib.concatStringsSep " " electronArgs}"
    '';
  };

  equibop = pkgs.symlinkJoin {
    name = "equibop";
    paths = [ pkgs.equibop ];
    buildInputs = [ pkgs.makeWrapper ];

    postBuild = ''
      wrapProgram $out/bin/equibop \
        --add-flags "${lib.concatStringsSep " " electronArgs}"
    '';
  };

  btop = pkgs.btop.override {
    config.cudaSupport = true;
    config.rocmSupport = false; # needs to be explicitly disabled if cuda support is enabled?
  };
in
{
  nixpkgs.config = {
    allowUnfree = true;
    permittedInsecurePackages = [ "ventoy-1.1.18" ];
  };

  environment.systemPackages = with pkgs; [
    # keep-sorted start
    android-tools
    bat
    btop
    caddy
    cemu
    comma
    docker
    dolphin-emu
    equibop
    fastfetch
    ffmpeg_8-full
    flatpak
    gcc
    gimp
    git
    gparted
    headset-battery-indicator
    headsetcontrol
    hyfetch
    ibus
    ioquake3
    ironwail
    jellyfin
    jellyfin-web
    jq
    kate-discord-rpc
    kdePackages.filelight
    kdePackages.kate
    kdePackages.kcolorchooser
    kdePackages.kruler
    kdePackages.markdownpart
    kdePackages.plasma-login-manager
    kdiskmark
    keep-sorted
    kitty
    krita
    marksman
    mediainfo
    mkvtoolnix
    mpv
    neovim
    nh
    nicotine-plus
    nil
    nix-serve-ng
    nixfmt
    nodejs-slim
    obs-studio
    openrgb-with-all-plugins
    p7zip
    prettier
    prismlauncher
    protontricks
    protonup-qt
    puddletag
    qbittorrent
    radarr
    retroarch
    satisfactorymodmanager
    slskd
    sof-firmware
    sonarr
    spotify
    steam
    tailscale
    typescript-language-server
    ventoy
    vscode-langservers-extracted
    wget
    wineWow64Packages.staging
    wl-clipboard
    x264
    xclicker
    zsh
    # keep-sorted end
  ];

  fonts.packages = with pkgs; [
    miracode-nerd-font
    noto-fonts
  ];

  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    # keep-sorted start
    drkonqi
    elisa
    khelpcenter
    kwalletmanager
    okular
    qrca
    sddm
    # keep-sorted end
  ];

  security.polkit.enablePkexecWrapper = true; # needed for gparted to run

  systemd.tmpfiles.rules = [
    "Z /sys/class/powercap/intel-rapl:0/energy_uj 0444 root root - -"
  ];

  programs = {
    nano.enable = false;
    kde-pim.enable = false; # i LOVE when programs show up unannounced!!
    dconf.enable = true;
    zsh.enable = true;
    steam.enable = true;

    neovim = {
      enable = true;
      defaultEditor = true;
    };

    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };

    nh = {
      enable = true;

      clean = {
        enable = true;
        dates = "daily";
      };
    };
  };
}
