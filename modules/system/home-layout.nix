{
  den.aspects.system.home-layout =
    { user, ... }:
    let
      username = user.userName;
      isNormalUser = username != "root";
      homeDir = "/home/${username}";
      configHome = "${homeDir}/config";
    in
    {
      nixos =
        { lib, ... }:
        lib.mkIf isNormalUser {
          users.users.${username} = {
            home = homeDir;
            createHome = true;
          };

          systemd.tmpfiles.settings."10-create-home-${username}" = {
            "${configHome}".d = {
              user = username;
              group = "users";
              mode = "0700";
            };
          };
        };

      homeManager =
        { lib, ... }:
        lib.mkIf isNormalUser {
          home = {
            homeDirectory = homeDir;
            preferXdgDirectories = true;
          };

          xdg = {
            enable = true;
            inherit configHome;
            cacheHome = "${configHome}/cache";
            dataHome = "${configHome}/local/share";
            stateHome = "${configHome}/local/state";
          };
        };
    };
}
