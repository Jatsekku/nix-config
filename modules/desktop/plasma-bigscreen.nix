{ den, ... }: {
  den.aspects.desktop.plasma-bigscreen = {
    includes = [ den.aspects.desktop.plasma ];
    nixos = {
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
