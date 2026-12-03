# INFO: To wipe whole omniroute state:
# sudo systemctl stop omniroute
# sudo rm -rf /var/lib/private/omniroute
# sudo systemctl start omniroute
{
  den.aspects.ai.omniroute = {
    nixos = { pkgs, ... }: {
      environment.systemPackages = [
        pkgs.omniroute
      ];
      services.omniroute = {
        enable = true;
      };
    };
  };
}
