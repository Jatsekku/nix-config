{ den, ... }:
{
  den.aspects.web.chromium = {
    # Chromium/widevine are unfree; keep the old permission mechanism
    includes = [
      (den.batteries.unfree [
        "chromium"
        "chromium-unwrapped"
        "widevine-cdm"
      ])
    ];

    nixos = { pkgs, ... }: {
      environment.systemPackages = [
        ((pkgs.chromium.override { enableWideVine = true; }).override {
          commandLineArgs = [
            "--ozone-platform-hint=auto"
            "--enable-features=WaylandWindowDecorations"
          ];
        })
      ];

      programs.chromium = {
        enable = true;
        extensions = [
          # Adblock
          "gighmmpiobklfepjocnamgkkbiglidom"
          # Bitwarden Password Manager
          "nngceckbapebfimnlniiiahkandclblb"
          # Vimium
          "dbepggeogbaibhgnhhndojpepiihcmeb"
        ];
      };
    };
  };
}
