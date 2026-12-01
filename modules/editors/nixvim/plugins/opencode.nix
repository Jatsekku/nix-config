{
  den.aspects.editors.nixvim = {
    nixos =
      { pkgs, ... }:
      let
        opencode-nvim = pkgs.vimUtils.buildVimPlugin {
          name = "opencode.nvim";
          src = pkgs.fetchFromGitHub {
            owner = "NickvanDyke";
            repo = "opencode.nvim";
            rev = "4851ae503585dc5142ad66a98e8952a74e1f7b3a";
            hash = "sha256-Qhn8hGQ/S6SCV0GxsrS8nAPSq0ndwMNaEYhOw0Mv/Pc=";
          };
        };
      in
      {
        programs.nixvim = {
          plugins.opencode = {
            enable = true;
            package = opencode-nvim;
          };

          keymaps = [
            {
              mode = [
                "n"
                "x"
              ];
              key = "<leader>oa";
              action = "<cmd>lua require('opencode').ask('@this: ')<CR>";
              options.desc = "Ask AI about selection/cursor [opencode]";
            }
            {
              mode = [
                "n"
                "x"
              ];
              key = "<leader>os";
              action = "<cmd>lua require('opencode').select()<CR>";
              options.desc = "Select prompt [opencode]";
            }
          ];
        };
      };
  };
}
