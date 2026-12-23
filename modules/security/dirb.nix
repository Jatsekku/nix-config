{
  den.aspects.security.dirb = {
    nixos = { pkgs, ... }: {
      environment.systemPackages = [
        pkgs.dirb
      ];
    };
  };
}
