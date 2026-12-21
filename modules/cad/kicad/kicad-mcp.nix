{
  den.aspects.cad.kicad-mcp = {
    nixos = {
      sops.secrets."kicad-mcp/env" = {
        key = "kicad-mcp/env";
        mode = "0444";
      };

      networking.firewall.allowedTCPPorts = [ 3334 ];
    };

    homeManager =
      {
        pkgs,
        osConfig,
        ...
      }:
      let
        port = 3334;
        pythonPkgs = pkgs.python3Packages;
        mcp = pythonPkgs.buildPythonPackage {
          pname = "mcp";
          version = "1.30.0";
          format = "wheel";
          src = pkgs.fetchurl {
            url = "https://files.pythonhosted.org/packages/f5/f4/e58bc33317c92a0203664daaf00bf6f41166cc0149e5d6870a03f7cd004a/mcp-1.30.0-py3-none-any.whl";
            hash = "sha256-Zm7bUAlQPhBHydYDRqdW+UsmHwXMJiXyPUHHKP/EhNA";
          };
          propagatedBuildInputs = with pythonPkgs; [
            anyio
            httpx
            httpx-sse
            jsonschema
            pydantic
            pydantic-settings
            pyjwt
            cryptography
            python-multipart
            sse-starlette
            starlette
            typing-extensions
            typing-inspection
            uvicorn
          ];
          doCheck = false;
        };
        pynng = pythonPkgs.buildPythonPackage {
          pname = "pynng";
          version = "0.9.0";
          format = "wheel";
          src = pkgs.fetchurl {
            url = "https://files.pythonhosted.org/packages/3c/a3/713c16a496c3d6cff74857c815a358939a43448985a63105500a38fc56b9/pynng-0.9.0-cp314-cp314-manylinux_2_26_x86_64.manylinux_2_28_x86_64.whl";
            hash = "sha256-Tv0ey4ISSLeEPzQ1ZNoFbA3sIKFHTSYOlKqwn1/LFWc";
          };
          propagatedBuildInputs = with pythonPkgs; [
            cffi
            sniffio
          ];
          doCheck = false;
        };
        kicad-python = pythonPkgs.buildPythonPackage {
          pname = "kicad-python";
          version = "0.6.0";
          format = "wheel";
          src = pkgs.fetchurl {
            url = "https://files.pythonhosted.org/packages/dd/e8/3a7602b1aeb8ba81b0be956ca3da59fc68f4e63b7768f30933801607352e/kicad_python-0.6.0-py3-none-any.whl";
            hash = "sha256-8+s+3y2gwSiLNGqWOLN5l3gFglrtt32MydU5aRj9d3s";
          };
          pythonRelaxDeps = [ "protobuf" ];
          propagatedBuildInputs = with pythonPkgs; [
            protobuf
            pynng
          ];
          doCheck = false;
        };
        kicad-sch-api = pythonPkgs.buildPythonPackage {
          pname = "kicad-sch-api";
          version = "0.5.6";
          format = "wheel";
          src = pkgs.fetchurl {
            url = "https://files.pythonhosted.org/packages/e8/f5/f042a3f61aa919c6ad2ecdb0e7ec6d9c3b184388363a5a1c46f127513ca3/kicad_sch_api-0.5.6-py3-none-any.whl";
            hash = "sha256-cJNRhNyjXu0Xv/qJWOk/f+AlEv0MRNa+nyLdxU450WQ";
          };
          pythonRemoveDeps = [ "fastmcp" ];
          propagatedBuildInputs = with pythonPkgs; [
            mcp
            pydantic
            sexpdata
            jinja2
          ];
          doCheck = false;
        };
        kicad-mcp-pro = pythonPkgs.buildPythonPackage {
          pname = "kicad-mcp-pro";
          version = "3.15.0";
          format = "wheel";
          src = pkgs.fetchurl {
            url = "https://files.pythonhosted.org/packages/43/77/152b58096285aeb2e1924857ffdc20d67f2ba02d4ddcec8b2a1f401d7633/kicad_mcp_pro-3.15.0-py3-none-any.whl";
            hash = "sha256-i/TtM1m1OZvmKJkViI0d68xpiJ4Hxv9W0g3VQyWjx9Q";
          };
          pythonRelaxDeps = [ "packaging" ];
          propagatedBuildInputs = with pythonPkgs; [
            mcp
            pydantic
            pydantic-settings
            kicad-python
            kicad-sch-api
            opentelemetry-sdk
            opentelemetry-exporter-otlp
            packaging
            starlette
            structlog
            typer
            rich
            python-dotenv
            authlib
            anyio
            urllib3
            idna
          ];
          doCheck = false;
        };
      in
      {
        systemd.user.services.kicad-mcp = {
          Unit = {
            Description = "KiCad MCP Server over Streamable HTTP";
            PartOf = [ "graphical-session.target" ];
            After = [ "graphical-session.target" ];
          };
          Install = {
            WantedBy = [ "graphical-session.target" ];
          };
          Service = {
            Environment = "KICAD_MCP_KICAD_CLI=${pkgs.kicad}/bin/kicad-cli";
            EnvironmentFile = osConfig.sops.secrets."kicad-mcp/env".path;
            ExecStart = "${kicad-mcp-pro}/bin/kicad-mcp-pro --transport streamable-http --host 0.0.0.0 --port ${toString port}";
            Restart = "on-failure";
            RestartSec = 5;
          };
        };
      };
  };
}
