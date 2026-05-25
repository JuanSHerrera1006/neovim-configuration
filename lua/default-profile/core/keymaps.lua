vim.g.mapleader = " "

local keymap = vim.keymap

-- General (keymaps)
keymap.set("i", "jk", "<ESC>", { desc = "Exit insert mode with jk" })
keymap.set("n", "<leader>nh", ":nohl<CR>", { desc = "Clear search highlights" })
keymap.set("n", "<F3>", ':echo "Current time is ". strftime("%H:%M:%S")<CR>', { desc = "Show current time" })

-- Swapping lines (keymaps)
keymap.set("n", "<A-j>", "<cmd>m .+1<CR>==", { desc = "Move line down (normal mode)" })
keymap.set("n", "<A-k>", "<cmd>m .-2<CR>==", { desc = "Move line up (normal mode)" })
keymap.set("i", "<A-j>", "<ESC><cmd>m .+1<CR>==gi", { desc = "Move line down (insert mode)" })
keymap.set("i", "<A-k>", "<ESC><cmd>m .-2<CR>==gi", { desc = "Move line up (insert mode)" })
keymap.set("v", "<A-j>", "<cmd>m '>+1<CR>gv=gv", { desc = "Move line down (visual mode)" })
keymap.set("v", "<A-k>", "<cmd>m '>-2<CR>gv=gv", { desc = "Move line up (visual mode)" })

-- Window management (keymaps)
keymap.set("n", "<leader>sv", "<C-w>v", { desc = "Split window vertically" })
keymap.set("n", "<leader>sh", "<C-w>s", { desc = "Split window horizontally" })
keymap.set("n", "<leader>se", "<C-w>=", { desc = "Make splits equal size" })
keymap.set("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" })
keymap.set("n", "<leader>h", ":15 split +term<CR>", { desc = "Split horizontally terminal" })
