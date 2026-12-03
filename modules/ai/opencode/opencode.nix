{
  den.aspects.ai.opencode = {
    nixos = { pkgs, ... }: {
      environment.systemPackages = [
        pkgs.opencode
      ];
    };

    homeManager = {
      programs.opencode = {
        enable = true;
        settings = {
          model = "opencode/big-pickle";
          default_agent = "plan";
        };
      };
    };
  };
}
