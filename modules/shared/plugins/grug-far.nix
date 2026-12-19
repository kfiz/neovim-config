let
  mod = {
    plugins.grug-far.enable = true;

    # ,fr: search and replace across the project. In normal mode the search
    # starts with the word under the cursor; in visual mode with the selection.
    keymaps = [
      {
        key = "<leader>fr";
        mode = "n";
        action.__raw = ''
          function()
            require('grug-far').open({ prefills = { search = vim.fn.expand('<cword>') } })
          end
        '';
        options.desc = "Search and replace (grug-far)";
      }
      {
        key = "<leader>fr";
        mode = "x";
        action = ":GrugFar<CR>";
        options = {
          desc = "Search and replace selection (grug-far)";
          silent = true;
        };
      }
    ];
  };
in
{
  flake.modules.homeManager.default.programs.nixvim = mod;
  flake.modules.nixos.default.programs.nixvim = mod;
  flake.modules.generic.package = mod;
}
