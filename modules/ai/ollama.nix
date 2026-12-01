{
  den.aspects.ai.ollama = {
    nixos = { pkgs, ... }: {
      environment.systemPackages = [
        pkgs.ollama
      ];

      services.ollama = {
        enable = true;
        package = pkgs.ollama-rocm;
        rocmOverrideGfx = "10.3.0";
        environmentVariables = {
          OLLAMA_CONTEXT_LENGTH = "16384";
          OLLAMA_FLASH_ATTENTION = "1";
          OLLAMA_KV_CACHE_TYPE = "q8_0";
        };
      };
    };
  };
}
