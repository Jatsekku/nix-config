{
  den.aspects.services.wayvnc = {
    nixos = {
      programs.wayvnc.enable = true;
      security.pam.services.wayvnc.enable = true;
    };
  };
}
