let
  mod = {
    plugins.flash.enable = true;

    # flash's suggested keys. No `S` in visual mode: nvim-surround uses it.
    keymaps =
      map
        (
          {
            key,
            mode,
            fn,
            desc,
          }:
          {
            inherit key mode;
            action.__raw = "function() require('flash').${fn}() end";
            options.desc = desc;
          }
        )
        [
          {
            key = "s";
            mode = [
              "n"
              "x"
              "o"
            ];
            fn = "jump";
            desc = "Flash";
          }
          {
            key = "S";
            mode = [
              "n"
              "o"
            ];
            fn = "treesitter";
            desc = "Flash Treesitter";
          }
          {
            key = "r";
            mode = [ "o" ];
            fn = "remote";
            desc = "Remote Flash";
          }
          {
            key = "R";
            mode = [
              "o"
              "x"
            ];
            fn = "treesitter_search";
            desc = "Treesitter Search";
          }
          {
            key = "<C-s>";
            mode = [ "c" ];
            fn = "toggle";
            desc = "Toggle Flash Search";
          }
        ];
  };
in
{
  flake.modules.homeManager.default.programs.nixvim = mod;
  flake.modules.nixos.default.programs.nixvim = mod;
  flake.modules.generic.package = mod;
}
