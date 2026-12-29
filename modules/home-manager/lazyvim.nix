{ pkgs, ... }:
{
  programs.lazyvim = {
    enable = true;

    extras = {
      lang = {
        rust = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };

        nix = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
      };
    };

    extraPackages = with pkgs; [
      statix
    ];
  };
}
