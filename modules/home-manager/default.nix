{
  imports = [
    ./plasma
    ./btop.nix
    ./fastfetch.nix
    ./git.nix
    ./hyfetch.nix
    ./kitty.nix
    ./lazyvim.nix
    ./mpv.nix
    ./retroarch.nix
    ./spicetify.nix
    ./ssh.nix
    ./xdg-base-dir.nix
    ./zsh.nix
  ];

  home = {
    username = "solarfire";
    homeDirectory = "/home/solarfire";
    stateVersion = "26.05";
  };

  programs.home-manager.enable = true;
}
