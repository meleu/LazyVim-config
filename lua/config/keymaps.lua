-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

---------------------------------------------------------------------------
-- disable H and L to navigate between buffers.
---------------------------------------------------------------------------
-- reasoning: H and L have a default Vim behavior
-- and should never be overwritten
vim.keymap.del("n", "<S-h>")
vim.keymap.del("n", "<S-l>")

---------------------------------------------------------------------------
-- copy file path to clipboard
---------------------------------------------------------------------------
-- source: https://stackoverflow.com/a/17096082/6354514
vim.keymap.set("n", "<leader>fy", ':let @+ = expand("%:.")<cr>', {
  desc = "Yank relative file path",
})
vim.keymap.set("n", "<leader>fY", ':let @+ = expand("%:p")<cr>', {
  desc = "Yank full file path",
})

-- in visual mode, also include the selected line range (e.g. file.lua#L13-L23)
local function yank_path_with_lines(modifier)
  local selection_start_line = vim.fn.line("v")
  local cursor_line = vim.fn.line(".")
  local first = math.min(selection_start_line, cursor_line)
  local last = math.max(selection_start_line, cursor_line)

  local ref = vim.fn.expand("%" .. modifier) .. "#L" .. first
  if last ~= first then
    ref = ref .. "-L" .. last
  end

  vim.fn.setreg("+", ref)
  -- leave visual mode, like a regular yank does
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "n", false)
  vim.notify("Yanked: " .. ref)
end

vim.keymap.set("x", "<leader>fy", function()
  yank_path_with_lines(":.")
end, { desc = "Yank relative file path with lines" })
vim.keymap.set("x", "<leader>fY", function()
  yank_path_with_lines(":p")
end, { desc = "Yank full file path with lines" })

---------------------------
--[ VSCode only configs ]--
---------------------------
if vim.g.vscode then
  -- the "close current buffer" in VSCode is kinda buggy
  vim.keymap.del("n", "<leader>bd")

  -- disable terminal when in VSCode
  vim.keymap.del("n", "<C-/>")

  -- disable lazygit
  vim.keymap.del("n", "<leader>gg")

  -- disable snacks file explorer
  vim.keymap.del("n", "<leader>e")

  return
end

---------------------------------------------------
--[ explicit non-VSCode keymaps below this line ]--
---------------------------------------------------

-- since LazyVim comes with bufferline, making buffers look
-- like tabs, I want to navigate between buffers with gt/gT.
vim.keymap.set("n", "gt", ":bnext<cr>", { desc = "Next buffer" })
vim.keymap.set("n", "gT", ":bprevious<cr>", { desc = "Prev buffer" })

require("config.keymaps-claude")
