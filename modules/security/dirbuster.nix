{
  den.aspects.security.dirbuster = {
    nixos = { pkgs, ... }: {
      environment.systemPackages = [
        pkgs.dirbuster
      ];
    };
  };
}
