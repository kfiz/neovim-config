let
  mod = {
    plugins.noice = {
      enable = true;

      settings = {
        # Render LSP hover and signature docs with Treesitter markdown
        lsp.override = {
          "vim.lsp.util.convert_input_to_markdown_lines" = true;
          "vim.lsp.util.stylize_markdown" = true;
          "cmp.entry.get_documentation" = true;
        };

        # No command_palette preset (pins the cmdline popup to row 3) and no
        # bottom_search (moves / and ? to the bottom): noice's default centres
        # the popup for : / ? and anchors the popupmenu below it.
        presets = {
          long_message_to_split = true; # long messages go to a split
          lsp_doc_border = true; # border on hover docs and signature help
        };

        # The completion menu is anchored under the centred cmdline popup;
        # keep it short enough to fit below it instead of covering it.
        views.cmdline_popupmenu = {
          size.max_height = 8;
          # The scrollbar neither follows the selection nor resizes when the
          # menu shrinks: https://github.com/folke/noice.nvim/issues/1119,
          # https://github.com/folke/noice.nvim/issues/1243 (fix: PR #1245).
          scrollbar = false;
          border = {
            style = "rounded";
            padding = [
              0
              1
            ];
          };
        };

        # Show :! output. noice has no route for the shell_* message kinds
        # Neovim 0.11+ emits, so it is dropped. Remove once upstream merges
        # https://github.com/folke/noice.nvim/pull/1098
        # (issue https://github.com/folke/noice.nvim/issues/1239).
        routes = [
          {
            filter = {
              event = "msg_show";
              kind = [
                "shell_out"
                "shell_err"
                "shell_ret"
              ];
            };
            view = "messages";
            opts = {
              replace = true;
              merge = true;
              title = "Messages";
            };
          }
        ];
      };
    };
  };
in
{
  flake.modules.homeManager.default.programs.nixvim = mod;
  flake.modules.nixos.default.programs.nixvim = mod;
  flake.modules.generic.package = mod;
}
