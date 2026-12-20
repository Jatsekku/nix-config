{ den, inputs, ... }: {
  den.aspects.ai.hermes = {
    includes = with den.aspects; [
      ai.hermes-kicad-mcp
      ai.omniroute
      virtualization.docker
    ];

    nixos = { config, ... }: {
      imports = [ inputs.hermes-agent.nixosModules.default ];

      sops.secrets."hermes/env" = {
        key = "hermes/env";
        format = "yaml";
      };

      services.hermes-agent = {
        enable = true;
        addToSystemPackages = true;
        container = {
          enable = true;
          hostUsers = [ "jatsekku" ];
          backend = "docker";
        };

        environmentFiles = [
          config.sops.secrets."hermes/env".path
        ];

        settings = {
          dashboard = {
            basic_auth = {
              username = "admin";
              password_hash = "scrypt$16384$8$1$0m0RCB+YvsG1TdDbe6MHsg==$QlNXgKh8rKeOooZTPBGYsfLLagjjcBAcKWAjZ1L8S9T3OY44miE/14LqB+uO/hhc2OWL0p+PkITf/xqzdBtnvQ==";
            };
          };
          webapp = {
            enabled = true;
            host = "0.0.0.0";
            port = 9120;
          };

          model = {
            provider = "custom";
            default = "auto/best-coding";
            base_url = "http://localhost:20128/v1";
            key_env = "OMNIROUTE_API_KEY";
          };
        };
      };

      networking.firewall.allowedTCPPorts = [ 9120 ];
    };
  };
}
