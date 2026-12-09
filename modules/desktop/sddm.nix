{ lib, ... }:
{
  den.aspects.desktop.sddm =
    {
      autoLoginUser ? null,
      defaultSession ? null,
    }:
    {
      nixos = {
        services.displayManager = {
          defaultSession = lib.mkForce defaultSession;

          autoLogin = lib.mkIf (autoLoginUser != null) {
            enable = true;
            user = autoLoginUser;
          };

          sddm = {
            enable = true;
            wayland.enable = true;
          };
        };
      };
    };
}

