{
  den.aspects.shells.starship = {
    nixos = {
      programs.starship = {
        enable = true;
        settings = {
          format = "$username@$hostname:$directory$git_branch$git_status$line_break$character";

          username = {
            format = "[$user]($style)";
            style_user = "bold yellow";
            style_root = "bold red";
            show_always = true;
          };

          hostname = {
            style = "bold cyan";
            format = "[$hostname]($style)";
            ssh_only = false;
          };

          directory = {
            style = "bold blue";
            truncation_length = 3;
          };

          character = {
            success_symbol = "[❯](bold green) ";
            error_symbol = "[❯](bold red) ";
          };
        };
      };
    };

    homeManager = { config, ... }: {
      home.sessionVariables = {
        STARSHIP_CACHE = "${config.xdg.cacheHome}/starship";
      };
    };
  };
}
