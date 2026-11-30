{ inputs, ... }: {
  den.aspects.ai.hermes = {
    nixos = { ... }: {
      imports = [ inputs.hermes-agent.nixosModules.default ];

      services.hermes-agent = {
        enable = true;
      };
    };

    homeManager = { ... }: {
      imports = [ inputs.hermes-agent.homeManagerModules.default ];

      services.hermes-agent = {
        enable = true;
      };
    };
  };
}
