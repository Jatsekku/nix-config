{
  den.aspects.ai.hermes.telegram = {
    nixos = { config, ... }: {
      services.hermes-agent.settings = {
        platforms = {
          telegram = {
            extra = {
              status_indicator = true;
            };
          };
        };
      };
    };
  };
}
