{ lib, ... }:
{
  den.aspects.desktop.sddm =
    {
      defaultSession ? null,
      autoLoginUser ? null,
    }:
    {
      nixos =
        { lib, ... }:
        {
          services.displayManager = {
            defaultSession = if defaultSession != null then defaultSession else lib.mkForce null;

            sddm = {
              enable = true;
              wayland.enable = true;
              autoLogin.relogin = lib.mkIf (autoLoginUser != null) true;
            };

            autoLogin = lib.mkIf (autoLoginUser != null) {
              enable = true;
              user = autoLoginUser;
            };
          };
        };
    };
}
