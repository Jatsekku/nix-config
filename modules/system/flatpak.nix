{ inputs, ... }:
{
  den.aspects.system.flatpak = {
    nixos = { pkgs, ... }: {
      imports = [ inputs.nix-flatpak.nixosModules.nix-flatpak ];

      services.flatpak.enable = true;

      xdg.portal = {
        enable = true;
        extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
      };
    };

    homeManaager = {
      imports = [ inputs.nix-flatpak.homeManagerModules.nix-flatpak ];
    };
  };
}
