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

        presets = {
          bottom_search = true; # classic bottom cmdline for search
          command_palette = true; # cmdline and popupmenu together
          long_message_to_split = true; # long messages go to a split
          lsp_doc_border = true; # border on hover docs and signature help
        };
      };
    };
  };
in
{
  flake.modules.homeManager.default.programs.nixvim = mod;
  flake.modules.nixos.default.programs.nixvim = mod;
  flake.modules.generic.package = mod;
}
