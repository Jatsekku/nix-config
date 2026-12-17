{
  den.aspects.cad.freecad = {
    nixos = { pkgs, ... }: {
      environment.systemPackages = [
        pkgs.freecad
      ];
    };
  };
}
