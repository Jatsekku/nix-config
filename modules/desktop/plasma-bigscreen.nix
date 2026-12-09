{ den, ... }:
{
  den.aspects.desktop.plasma-bigscreen = {
    includes = [ den.aspects.desktop.plasma ];

    nixos = { pkgs, ... }: {
      environment.systemPackages = [ pkgs.kdePackages.plasma-bigscreen ];
      services.displayManager.sessionPackages = [ pkgs.kdePackages.plasma-bigscreen ];
      programs.kdeconnect.enable = true;
    };

    homeManager = { pkgs, ... }: {
      home.file.".config/plasma-bigscreen/kwinrc".text = ''
        [Wayland]
        InputMethod[$i]=${pkgs.kdePackages.plasma-keyboard}/share/applications/org.kde.plasma.keyboard.desktop
        VirtualKeyboardMode[$i]=2
      '';
    };
  };
}
