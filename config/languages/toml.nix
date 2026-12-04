{
  config,
  lib,
  tsGrmrPkgs,
  ...
}:
{
  options.languages.toml = {
    enable = lib.mkEnableOption "enable toml module";
  };
  config = lib.mkIf config.languages.toml.enable {
    languages.lsp.fmtOnSaveExts = [ "toml" ];
    lsp.servers.tombi = {
      enable = true;
      config = {
        cmd = [
          "tombi"
          "lsp"
        ];
        filetypes = [ "toml" ];
        root_dir.__raw = ''
          function(bufnr, on_dir)
            on_dir(
              vim.fs.root(bufnr, {'.git', 'Cargo.toml', 'tombi.toml'})
              or vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr))
            )
          end
        '';
      };
    };
    plugins.treesitter.grammarPackages = [ tsGrmrPkgs.toml ];
  };
}
