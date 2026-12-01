{ den, ... }: {
  den.aspects.ai.open-webui = {
    includes = [
      (den.batteries.unfree [
        "open-webui"
      ])
    ];
    nixos = {
      services.open-webui = {
        enable = true;
        environment = {
          OLLAMA_API_BASE_URL = "http://127.0.0.1:11434";
          ANONYMIZED_TELEMETRY = "False";
          DO_NOT_TRACK = "True";
          WEBUI_AUTH = "False";
        };
      };
    };
  };
}
