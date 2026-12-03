{ den, ... }: {
  den.aspects.ai.opencode = {
    includes = [ den.aspects.ai.omniroute ];

    homeManager = {
      programs.opencode = {
        settings = {
          provider.omniroute = {
            npm = "@ai-sdk/openai-compatible";
            name = "OmniRoute";
            options = {
              baseURL = "http://127.0.0.1:20128/v1";
            };
            models = {
              "auto".name = "OmniRoute auto";
              "auto/coding".name = "OmniRoute coding";
              "auto/cheap".name = "OmniRoute cheap";
              "auto/fast".name = "OmniRoute fast";
            };
          };
        };
      };
    };
  };
}
