let
  device = "/dev/serial/by-id/usb-1a86_USB_Serial-if00-port0";
  baud = 9600;
  fifo = "/run/arduino-controller/fifo";
  up = "1";
  stop = "2";
  down = "3";
in
{
  den.aspects.services.home-assistant.arduino-controller = {
    nixos =
      { pkgs, ... }:
      {
        # Create named pipe (FIFO)
        systemd.tmpfiles.rules = [
          "d /run/arduino-controller 0755 root root -"
          "p ${fifo} 0666 root root -"
        ];

        # Run service that send fifo content to device
        systemd.services.home-assistant-arduino = {
          description = "Projector screen 315 MHz RF bridge";
          wantedBy = [ "multi-user.target" ];
          before = [ "home-assistant.service" ];
          serviceConfig = {
            ExecStart = "${pkgs.bash}/bin/bash -c 'exec 3<>\"$1\"; stty \"$2\" raw <&3; while :; do cat \"$3\" >&3; done' _ ${device} ${toString baud} ${fifo}";
            Restart = "on-failure";
            RestartSec = "2s";
          };
        };

        services.home-assistant.config.cover = [
          {
            platform = "command_line";
            covers = {
              projector_screen = {
                command_open = "printf '${up}' > ${fifo}";
                command_close = "printf '${down}' > ${fifo}";
                command_stop = "printf '${stop}' > ${fifo}";
              };
            };
          }
        ];
      };
  };
}
