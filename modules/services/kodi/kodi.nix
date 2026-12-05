{ den, ... }: {
  den.aspects.services.kodi = {
    homeManager = { pkgs, ... }: {
      programs.kodi = {
        enable = true;
        package = pkgs.kodi-wayland.withPackages (
          kodiPkgs: with kodiPkgs; [
            youtube
            inputstream-adaptive
            inputstreamhelper
          ]
        );

        addonSettings."plugin.video.youtube" = {
          "kodion.setup_wizard" = "true";
          "kodion.mpd.videos" = "true";
          "kodion.video.quality.isa" = "true";
        };
      };
    };
  };
}
