{ den, ... }:
{
  den.aspects.web.youtube = {
    includes = [ den.aspects.system.flatpak ];

    nixos =
      {
        pkgs,
        config,
        lib,
        ...
      }:
      let
        desktop = pkgs.writeText "com.ktechpit.red.desktop" ''
          [Desktop Entry]
          Name=YouTube
          GenericName=YouTube Client
          Comment=YouTube on your TV (Red)
          Icon=red
          Exec=flatpak run --branch=stable --command=red com.ktechpit.red --tv
          Terminal=false
          Type=Application
          Categories=AudioVideo;Video;Player;Qt;
          StartupWMClass=red
          StartupNotify=true
          X-Flatpak=com.ktechpit.red
          Actions=Music;Settings;

          [Desktop Action Music]
          Name=Open YouTube Music
          Exec=flatpak run --branch=stable --command=red com.ktechpit.red --music

          [Desktop Action Settings]
          Name=Settings
          Exec=flatpak run --branch=stable --command=red com.ktechpit.red --settings
        '';
      in
      {
        services.flatpak.packages = [ "com.ktechpit.red" ];

        systemd.tmpfiles.rules = lib.flatten (
          lib.mapAttrsToList (
            username: user:
            lib.optional (user.isNormalUser or false
            ) "L+ ${user.home}/.local/share/applications/com.ktechpit.red.desktop - - - - ${desktop}"
          ) config.users.users
        );
      };
  };
}
