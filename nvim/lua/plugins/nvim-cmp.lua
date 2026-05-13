return {
  "hrsh7th/nvim-cmp",
  event = "InsertEnter", -- Load only when you start typing
  dependencies = {
    -- Snippet Engine & its associated nvim-cmp source
    "L3MON4D3/LuaSnip",
    "saadparwaiz1/cmp_luasnip",

    -- Core completion sources
    "hrsh7th/cmp-nvim-lsp", -- LSP completions
    "hrsh7th/cmp-buffer",   -- Text in the current buffer
    "hrsh7th/cmp-path",     -- File paths
  },
  config = function()
    local cmp = require("cmp")
    local luasnip = require("luasnip")

    cmp.setup({
      -- 1. Configure the Snippet Engine
      snippet = {
        expand = function(args)
          luasnip.lsp_expand(args.body)
        end,
      },
      
      -- 2. Configure Keybindings
      mapping = cmp.mapping.preset.insert({
        ["<C-k>"] = cmp.mapping.select_prev_item(), -- Previous suggestion
        ["<C-j>"] = cmp.mapping.select_next_item(), -- Next suggestion
        ["<C-b>"] = cmp.mapping.scroll_docs(-4),    -- Scroll docs up
        ["<C-f>"] = cmp.mapping.scroll_docs(4),     -- Scroll docs down
        ["<C-Space>"] = cmp.mapping.complete(),     -- Manually trigger completion
        ["<C-e>"] = cmp.mapping.abort(),            -- Close completion window
        ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Accept currently selected item
      }),
      
      -- 3. Configure Completion Sources
      -- Order matters: sources at the top have higher priority
      sources = cmp.config.sources({
        { name = "nvim_lsp" },
        { name = "luasnip" }, 
      }, {
        { name = "buffer" },
        { name = "path" },
      }),
    })
  end,
}
