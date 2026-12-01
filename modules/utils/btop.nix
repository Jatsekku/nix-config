{
  den.aspects.utils.btop = {
    nixos = { pkgs, ... }: {
      environment.systemPackages = [
        pkgs.btop
      ];
    };
  };
}
