{
  den.aspects.ai.opencode = {
    homeManager = {
      programs.opencode = {
        cli = {
          plugins = [
            "@kud/opencode-statusline@0.1.1"
            "-opencode.sidebar.context"
            "-opencode.sidebar.footer"
            "-opencode.home.footer"
          ];
        };
      };
    };
  };
}
