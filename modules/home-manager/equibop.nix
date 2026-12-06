{ pkgs, ... }:
let
  clearVisionThemeLink = "https://raw.githubusercontent.com/ClearVision/ClearVision-v7/master/ClearVision-v7-BetterDiscord.theme.css";
  json = pkgs.formats.json { };
in
{
  programs.equibop = {
    enable = true;

    equicord.settings = {
      autoUpdate = true;
      autoUpdateNotification = false;
      themeLinks = [ clearVisionThemeLink ];
      enabledThemeLinks = [ clearVisionThemeLink ];

      plugins = {
        # vencord
        AlwaysTrust.enabled = true;
        BetterGifPicker.enabled = true;
        BetterUploadButton.enabled = true;
        ClearURLs.enabled = true;
        DisableCallIdle.enabled = true;
        DontRoundMyTimestamps.enabled = true;
        FavoriteGifSearch.enabled = true;
        FixCodeblockGap.enabled = true;
        FixImagesQuality.enabled = true;
        FixYoutubeEmbeds.enabled = true;
        ILoveSpam.enabled = true;
        MemberCount.enabled = true;
        MentionAvatars.enabled = true;
        MessageLatency.enabled = true;
        NoF1.enabled = true;
        PlatformIndicators.enabled = true;
        RelationshipNotifier.enabled = true;
        ReviewDB.enabled = true;
        ShowMeYourName.enabled = true;
        TenorGifSearch.enabled = true;
        TypingTweaks.enabled = true;
        YoutubeAdblock.enabled = true;

        CallTimer = {
          enabled = true;
          format = "human";
          trackSelf = true;
        };

        FakeNitro = {
          enabled = true;
          useStickerHyperLinks = false;
          useEmojiHyperLinks = false;
        };

        MessageLogger = {
          enabled = true;
          ignoreBots = true;
          ignoreSelf = true;
        };

        NewGuildSettings = {
          enabled = true;
          everyone = false;
          role = false;
          voiceChannels = true;
        };

        ShikiCodeblocks = {
          enabled = true;
          theme = "https://cdn.jsdelivr.net/gh/shikijs/textmate-grammars-themes@bc5436518111d87ea58eb56d97b3f9bec30e6b83/packages/tm-themes/themes/tokyo-night.json";
        };

        TextReplace = {
          enabled = true;

          stringRules = [
            {
              name = "Replace twitter links with fixvx";
              find = "https://x.com/";
              replace = "https://fixvx.com/";
              onlyIfIncludes = "";
              scope = "myMessages";
              id = "5aeded71-82f8-4b10-bdcc-df6459de1b3c";
            }
          ];
        };

        WhoReacted = {
          enabled = true;
          clickableAvatars = false;
        };

        # equicord
        BlockKrisp.enabled = true;
        MessageColors.enabled = true;
        NoNitroUpsell.enabled = true;
        CancelFriendRequest.enabled = true;
        ShowSongName.enabled = true;
        UnitConverter.enabled = true;

        Declutter = {
          enabled = true;
          removeAvatarDecoration = false;
          removeNameplate = false;
          removeProfileEffect = false;
          removeProfileFrame = false;
          removeClanTag = false;
          removeShopAboveDms = true;
          removeQuestsAboveDms = true;
          removeLibraryAboveDms = true;
          removeFamilyCenterAboveDms = true;
        };
      };
    };
  };

  # equibop performs an atomic write to a temp file to prevent settings
  # corruption, but POSIX rename(2) doesn't follow symlinks. thus, the symlink
  # gets clobbered and a future run of home-manager will error out if I don't
  # force it to overwrite the file.
  #
  # home-manager also requires an explicit source to be defined, so I need to
  # use this hack to do that too.
  xdg.configFile."equibop/settings.json" = {
    force = true;

    source = json.generate "equibop-settings.json" {
      minimizeToTray = true;
      arRPC = true;
      hardwareAcceleration = true;
      staticTitle = true;
      badgesOnlyForMentions = true;
    };
  };
}
