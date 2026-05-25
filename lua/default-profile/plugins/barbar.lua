return {
  "romgrk/barbar.nvim",
  dependencies = {
    "lewis6991/gitsigns.nvim", -- OPTIONAL: for git status
    "nvim-tree/nvim-web-devicons", -- OPTIONAL: for file icons
  },
  config = function()
    vim.g.barbar_auto_setup = false

    local barbar = require("barbar") 

    barbar.setup({
      animation = false,
      auto_hide = false,
      tabpages = true,
      clickable = true,
      focus_on_close = 'left',
      highlight_alternate = false,
      highlight_inactive_file_icons = false,
      highlight_visible = true,
      icons = {
        buffer_index = false,
        buffer_number = false,
        button = '',
        diagnostics = {
          [vim.diagnostic.severity.ERROR] = {enabled = true, icon = 'ﬀ'},
          [vim.diagnostic.severity.WARN] = {enabled = false},
          [vim.diagnostic.severity.INFO] = {enabled = false},
          [vim.diagnostic.severity.HINT] = {enabled = true},
        },
        gitsigns = {
          added = {enabled = true, icon = '+'},
          changed = {enabled = true, icon = '~'},
          deleted = {enabled = true, icon = '-'},
        },
        filetype = {
          custom_colors = false,
          enabled = true,
        },
        separator = {left = '▎', right = ''},
        separator_at_end = true,
        modified = {button = '●'},
        pinned = {button = '', filename = true},
        preset = 'default',
        alternate = {filetype = {enabled = false}},
        current = {buffer_index = true},
        inactive = {button = '×'},
        visible = {modified = {buffer_number = false}},
      },
      insert_at_end = false,
      insert_at_start = false,
      maximum_padding = 1,
      minimum_padding = 1,
      maximum_length = 30,
      minimum_length = 0,
      semantic_letters = true,
      sidebar_filetypes = {
        NvimTree = true,
        undotree = {
          text = 'undotree',
          align = 'center', -- *optionally* specify an alignment (either 'left', 'center', or 'right')
        },
        ['neo-tree'] = {event = 'BufWipeout'},
        Outline = {event = 'BufWinLeave', text = 'symbols-outline', align = 'right'},
      },
      letters = 'asdfjkl;ghnmxcvbziowerutyqpASDFJKLGHNMXCVBZIOWERUTYQP',
      no_name_title = "New File",
    })

    local keymap = vim.keymap
    
    -- Bufferline (keymaps)
    --
    -- Move to previous/next
    keymap.set("n", "<A-,>", "<Cmd>BufferPrevious<CR>", { desc = "Move to previous buffer" })
    keymap.set("n", "<A-.>", "<Cmd>BufferNext<CR>", { desc = "Move to next buffer" })

    -- Re-order to previous/next
    keymap.set("n", "<A-<>", "<Cmd>BufferMovePrevious<CR>", { desc = "Re-order to previous buffer" })
    keymap.set("n", "<A->>", "<Cmd>BufferMoveNext<CR>", { desc = "Re-order to next buffer" })

    -- Goto buffer in position...
    keymap.set("n", "<A-1>", "<Cmd>BufferGoto 1<CR>", { desc = "Go to position 1 in buffer" })
    keymap.set("n", "<A-2>", "<Cmd>BufferGoto 2<CR>", { desc = "Go to position 2 in buffer" })
    keymap.set("n", "<A-3>", "<Cmd>BufferGoto 3<CR>", { desc = "Go to position 3 in buffer" })
    keymap.set("n", "<A-4>", "<Cmd>BufferGoto 4<CR>", { desc = "Go to position 4 in buffer" })
    keymap.set("n", "<A-5>", "<Cmd>BufferGoto 5<CR>", { desc = "Go to position 5 in buffer" })
    keymap.set("n", "<A-6>", "<Cmd>BufferGoto 6<CR>", { desc = "Go to position 6 in buffer" })
    keymap.set("n", "<A-7>", "<Cmd>BufferGoto 7<CR>", { desc = "Go to position 7 in buffer" })
    keymap.set("n", "<A-8>", "<Cmd>BufferGoto 8<CR>", { desc = "Go to position 8 in buffer" })
    keymap.set("n", "<A-9>", "<Cmd>BufferGoto 9<CR>", { desc = "Go to position 9 in buffer" })
    keymap.set("n", "<A-0>", "<Cmd>BufferLast<CR>", { desc = "Go to last position in buffer" })
    
    -- Pin/unpin buffer
    keymap.set("n", "<A-p>", "<Cmd>BufferPin<CR>", { desc = "Pin buffer" })
   
    -- Close buffer
    keymap.set("n", "<A-c>", "<Cmd>BufferClose<CR>", { desc = "Close buffer" })
    
    -- Sort automatically by...
    keymap.set("n", "<Space>bb", "<Cmd>BufferOrderByBufferNumber<CR>", { desc = "Sort by buffer number" })
    keymap.set("n", "<Space>bd", "<Cmd>BufferOrderByDirectory<CR>", { desc = "Sort by directory" })
    keymap.set("n", "<Space>bl", "<Cmd>BufferOrderByLanguage<CR>", { desc = "Sort by language" })
    keymap.set("n", "<Space>bw", "<Cmd>BufferOrderByWindowNumber<CR>", { desc = "Sort by window number" })
  end,

}
