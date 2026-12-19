# Native command-line autocompletion (Neovim 0.12, :help cmdline-autocompletion):
# the completion menu opens while typing in : / ? and matches fuzzily.
let
  mod = {
    opts = {
      wildmode = "noselect:lastused,full";
      wildoptions = "pum,fuzzy";
    };

    autoCmd = [
      {
        event = "CmdlineChanged";
        pattern = [
          ":"
          "/"
          "?"
        ];
        callback.__raw = "function() vim.fn.wildtrigger() end";
      }
    ];

    # Keep <Up>/<Down> for history: close the menu first if it is open.
    keymaps = [
      {
        mode = "c";
        key = "<Up>";
        action.__raw = ''function() return vim.fn.wildmenumode() == 1 and "<C-e><Up>" or "<Up>" end'';
        options.expr = true;
      }
      {
        mode = "c";
        key = "<Down>";
        action.__raw = ''function() return vim.fn.wildmenumode() == 1 and "<C-e><Down>" or "<Down>" end'';
        options.expr = true;
      }
    ];
  };
in
{
  flake.modules.homeManager.default.programs.nixvim = mod;
  flake.modules.nixos.default.programs.nixvim = mod;
  flake.modules.generic.package = mod;
}
