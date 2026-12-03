# INFO: To wipe whole omniroute state:
# sudo systemctl stop omniroute
# sudo rm -rf /var/lib/private/omniroute
# sudo systemctl start omniroute
{
  den.aspects.ai.omniroute = {
    nixos = { config, pkgs, ... }: {
      environment.systemPackages = [
        pkgs.omniroute
      ];

      sops.secrets."omniroute/env" = {
        key = "omniroute/env";
      };

      services.omniroute = {
        enable = true;

        settings = {
          PORT = 20128;
          REQUIRE_API_KEY = true;
        };

        environmentFiles = [ config.sops.secrets."omniroute/env".path ];
      };

      networking.firewall.allowedTCPPorts = [ 20128 ];
    };
  };
}
