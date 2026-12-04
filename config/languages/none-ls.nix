{ config, lib, ... }:
{
  options.languages.none-ls = {
    enable = lib.mkEnableOption "enable none-ls module";
  };
  config = lib.mkIf config.languages.none-ls.enable {
    languages.lsp.fmtOnSaveExts = [
      "css"
      "html"
      "json"
      "jsonc"
      "xml"
      "yaml"
      "yml"
    ];
    plugins.none-ls = {
      enable = true;
      luaConfig = {
        pre = "local null_ls = require('null-ls')";
      };
      sources.formatting = {
        prettier = {
          enable = true;
          settings = {
            filetypes = [
              "css"
              "html"
              "json"
              "jsonc"
              "yaml"
            ];
          };
        };
        xmllint.enable = true;
      };
    };
  };
}
