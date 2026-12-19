{ den, ... }: {
  den.aspects.desktop.rustdesk = {
    # Allow unfree software
    includes = [
      (den.batteries.unfree [
        "libsciter"
      ])
    ];

    nixos = { pkgs, ... }: {
      environment.systemPackages = [
        pkgs.rustdesk
      ];
    };
  };
}
