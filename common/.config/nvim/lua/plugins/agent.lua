-- Live multi-file diff viewer for reviewing agent edits + which-key group for <leader>a.

local function toggle_diffview(cmd)
  local ok, lib = pcall(require, "diffview.lib")
  if ok and lib.get_current_view() then
    vim.cmd("DiffviewClose")
  else
    vim.cmd(cmd)
  end
end

return {
  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
    opts = function()
      local actions = require("diffview.actions")

      -- The commit log float (L) has no keymaps of its own: let q / <esc> close it
      vim.api.nvim_create_autocmd("BufWinEnter", {
        group = vim.api.nvim_create_augroup("diffview_commit_log_close", { clear = true }),
        pattern = "diffview://*/commit_log",
        callback = function(ev)
          for _, key in ipairs({ "q", "<esc>" }) do
            vim.keymap.set("n", key, "<cmd>close<cr>", { buffer = ev.buf, nowait = true, desc = "Close Commit Log" })
          end
        end,
      })
      -- <leader>e hides/shows the file list (focusing it when shown); <leader>b is off
      local files = {
        { "n", "<leader>e", actions.toggle_files, { desc = "Toggle File List" } },
        { "n", "<leader>b", false },
      }
      return {
        watch_index = true,
        enhanced_diff_hl = true,
        keymaps = {
          view = vim.list_extend({
            { "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Close Diffview" } },
          }, files),
          file_panel = vim.list_extend({
            { "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Close Diffview" } },
          }, files),
          file_history_panel = vim.list_extend({
            { "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Close Diffview" } },
          }, files),
        },
      }
    end,
    keys = {
      {
        "<leader>av",
        function()
          toggle_diffview("DiffviewOpen")
        end,
        desc = "Toggle Diffview (Agent Edits)",
      },
      {
        "<leader>ah",
        function()
          toggle_diffview("DiffviewFileHistory %")
        end,
        desc = "Toggle File Git History",
      },
    },
  },
  {
    "folke/which-key.nvim",
    optional = true,
    opts = {
      spec = {
        { "<leader>a", group = "agent", mode = { "n", "v" } },
      },
    },
  },
}
