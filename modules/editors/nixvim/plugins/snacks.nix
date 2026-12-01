{
  den.aspects.editors.nixvim = {
    nixos = {
      programs.nixvim = {
        plugins.snacks = {
          enable = true;
          settings = {
            input.enabled = true;
          };
        };
      };
    };
  };
}
