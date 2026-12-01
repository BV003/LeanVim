local map = vim.keymap.set

map("n", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })
map("n", "<leader>q", "<cmd>q<cr>", { desc = "Close window" })
map({ "n", "i", "v" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save file" })

map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })

map("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Move to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Move to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

map("n", "<leader>|", "<cmd>vsplit<cr>", { desc = "Split left/right" })
map("n", "<leader>-", "<cmd>split<cr>", { desc = "Split top/bottom" })

map("v", "<", "<gv", { desc = "Indent left" })
map("v", ">", ">gv", { desc = "Indent right" })

map("v", "J", ":m '>+1<cr>gv=gv", { desc = "Move selected lines down" })
map("v", "K", ":m '<-2<cr>gv=gv", { desc = "Move selected lines up" })

map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- 换行时按屏幕行上下移动；带数字（如 5j）仍按真实行跳，不影响相对行号
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, desc = "Down (screen line)" })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, desc = "Up (screen line)" })
map({ "n", "x" }, "<Down>", "v:count == 0 ? 'gj' : 'j'", { expr = true, desc = "Down (screen line)" })
map({ "n", "x" }, "<Up>", "v:count == 0 ? 'gk' : 'k'", { expr = true, desc = "Up (screen line)" })

-- 同 VSCode 的 Alt+Z：切换当前窗口的自动换行
map("n", "<leader>z", function()
  vim.wo.wrap = not vim.wo.wrap
  vim.notify("Word wrap " .. (vim.wo.wrap and "on" or "off"))
end, { desc = "Toggle word wrap" })

-- 同 VSCode：底部状态栏固定，拖动它不会把命令行拉高（窗口分隔线照常可拖）
local on_statusline = false
map({ "n", "i", "x" }, "<LeftMouse>", function()
  on_statusline = vim.o.laststatus == 3 and vim.fn.getmousepos().screenrow == vim.o.lines - vim.o.cmdheight
  return on_statusline and "" or "<LeftMouse>"
end, { expr = true, desc = "Click (status bar is fixed)" })
for _, key in ipairs({ "<LeftDrag>", "<LeftRelease>" }) do
  map({ "n", "i", "x" }, key, function()
    return on_statusline and "" or key
  end, { expr = true, desc = "Drag (status bar is fixed)" })
end
