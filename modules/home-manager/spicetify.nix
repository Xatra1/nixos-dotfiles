{ pkgs, spicetify-nix, ... }:
{
  programs.spicetify =
    let
      spicePkgs = spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
    in
    {
      enable = true;

      enabledExtensions = with spicePkgs.extensions; [
        # keep-sorted start
        aiBandBlocker
        coverAmbience
        fullAlbumDate
        goToSong
        history
        lastfm
        loopyLoop
        shuffle
        skipStats
        spicyLyrics
        # keep-sorted end
      ];
    };
}
