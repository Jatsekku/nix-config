{ den, lib, ... }: {
  den.aspects.shells.zsh = {
    includes = with den.aspects; [
      shells.starship
    ];

    nixos = {
      programs.zsh = {
        enable = true;
        enableCompletion = lib.mkDefault true;
        syntaxHighlighting.enable = lib.mkDefault true;
      };
    };

    homeManager = { config, ... }: {
      programs.zsh = {
        enable = true;
        dotDir = "${config.xdg.configHome}/zsh";
        history.path = "${config.xdg.stateHome}/zsh/history";
        enableCompletion = lib.mkDefault true;
        syntaxHighlighting.enable = lib.mkDefault true;
        autosuggestion.enable = lib.mkDefault true;
      };
    };
  };
}
