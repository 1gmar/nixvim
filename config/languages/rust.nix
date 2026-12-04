{
  config,
  lib,
  pkgs,
  tsGrmrPkgs,
  ...
}:
let
  cfg = config.languages.rust;
in
{
  options.languages.rust = {
    enable = lib.mkEnableOption "enable rust module";
    extraConfig = lib.mkOption {
      type = with lib.types; attrsOf anything;
      default = { };
    };
  };
  config = lib.mkIf cfg.enable {
    extraPackages = with pkgs; [
      cargo
      clippy
      rustc
      rustfmt
    ];
    languages.lsp.fmtOnSaveExts = [ "rs" ];
    lsp.servers.rust_analyzer = {
      enable = true;
      config = {
        cmd = [ "rust-analyzer" ];
        filetypes = [ "rust" ];
        root_dir.__raw = ''
          function(bufnr, on_dir)
            on_dir(
              vim.fs.root(bufnr, { '.git', 'Cargo.toml', 'rust-project.json' })
              or vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr))
            )
          end
        '';
        settings.rust-analyzer = lib.recursiveUpdate {
          check.command = "clippy";
        } cfg.extraConfig;
      };
    };
    plugins = {
      dap-lldb = {
        enable = true;
        settings.codelldb_path = "${pkgs.vscode-extensions.vadimcn.vscode-lldb}/share/vscode/extensions/vadimcn.vscode-lldb/adapter/codelldb";
      };
      treesitter.grammarPackages = [ tsGrmrPkgs.rust ];
    };
  };
}
