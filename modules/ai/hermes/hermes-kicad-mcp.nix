{ den, ... }:
{
  den.aspects.ai.hermes-kicad-mcp =
    {
      ip ? "192.168.0.14",
      port ? 3334,
    }:
    {
      includes = with den.aspects; [ ai.hermes ];

      nixos = {
        services.hermes-agent.mcpServers.kicad = {
          url = "http://${ip}:${toString port}/mcp";
          headers = {
            Authorization = "Bearer \${KICAD_MCP_AUTH_TOKEN}";
          };
        };
      };
    };
}
