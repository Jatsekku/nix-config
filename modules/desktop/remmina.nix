{ den, ... }:
{
  den.aspects.desktop.remmina = {
    nixos = { pkgs, ... }: {
      environment.systemPackages = [ pkgs.remmina ];
    };
  };
}
