{
  den.aspects.ai.hermes.telegram = {
    nixos = { config, ... }: {
      sops.secrets."hermes/telegram-bot-token" = {
        key = "hermes/telegram-bot-token";
        format = "yaml";
      };

      sops.secrets."hermes/telegram-allowed-ids" = {
        key = "hermes/telegram-allowed-ids";
        format = "yaml";
      };

      services.hermes-agent.settings = {
        platforms = {
          telegram = {
            bot_token_file = config.sops.secrets."hermes/telegram-bot-token".path;
            allowed_users_file = config.sops.secrets."hermes/telegram-allowed-users".path;
            extra = {
              status_indicator = true;
            };
          };
        };
      };
    };
  };
}
