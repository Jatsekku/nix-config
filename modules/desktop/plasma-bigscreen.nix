{
  den.aspects.desktop.plasma-bigscreen = {
    nixos =
      { pkgs, ... }:
      {
        programs.kdeconnect.enable = true;
        environment.systemPackages = with pkgs; [ kdePackages.plasma-bigscreen ];
        services.displayManager.sessionPackages = [ pkgs.kdePackages.plasma-bigscreen ];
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
