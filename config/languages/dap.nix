{ config, lib, ... }:
{
  options.languages.dap = {
    enable = lib.mkEnableOption "enable dap module";
  };
  config = lib.mkIf config.languages.dap.enable {
    keymaps = [
      {
        action = "<cmd>DapToggleBreakpoint<CR>";
        key = "<leader>db";
        options.desc = "[D]ebug: toggle [b]reakpoint";
      }
      {
        action = "<cmd>DapContinue<CR>";
        key = "<leader>dc";
        options.desc = "[D]ebug: [c]ontinue or start new session";
      }
      {
        action = "<cmd>DapTerminate<CR>";
        key = "<leader>dt";
        options.desc = "[D]ebug: [t]erminate session";
      }
      {
        action = "<cmd>DapStepOver<CR>";
        key = "<leader>dn";
        options.desc = "[D]ebug: step over to [n]ext line";
      }
      {
        action = "<cmd>DapStepIn<CR>";
        key = "<leader>di";
        options.desc = "[D]ebug: step [i]nto the current expression";
      }
      {
        action = "<cmd>DapStepOut<CR>";
        key = "<leader>do";
        options.desc = "[D]ebug: step [o]ut of the current scope";
      }
    ];
    plugins.dap = {
      enable = true;
    };
  };
}
