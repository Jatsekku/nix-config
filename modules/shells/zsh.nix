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

    homeManager = {
      programs.zsh = {
        enable = true;
        enableCompletion = lib.mkDefault true;
        syntaxHighlighting.enable = lib.mkDefault true;
        autosuggestion.enable = lib.mkDefault true;
      };
    };
  };
}
