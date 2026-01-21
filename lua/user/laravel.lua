return {
  { import = "astrocommunity.pack.php" },
  { import = "astrocommunity.pack.html-css" },
  {
    {
      "adibhanna/laravel.nvim",
      dependencies = {
        "MunifTanjim/nui.nvim",
        "nvim-lua/plenary.nvim",
      },
      keys = {
        { "<leader>la", ":Artisan<cr>", desc = "Laravel Artisan" },
        { "<leader>lc", ":Composer<cr>", desc = "Composer" },
        { "<leader>lr", ":LaravelRoute<cr>", desc = "Laravel Routes" },
        { "<leader>lm", ":LaravelMake<cr>", desc = "Laravel Make" },
        { "<leader>lg", ":LaravelIdeHelper all<cr>", desc = "Laravel IDE Helper generate all" },
      },
      config = function() require("laravel").setup() end,
    },
    "Bleksak/laravel-ide-helper.nvim",
    dependencies = {
      {
        "AstroNvim/astrocore",
        ---@param opts AstroCoreOpts
        opts = function(_, opts)
          local maps = assert(opts.mappings)
          local prefix = "<leader>l"

          maps.n[prefix] = { desc = require("astroui").get_icon("IdeHelper", 1, true) .. "Laravel Ide Helper" }

          maps.n[prefix .. "m"] = {
            function() require("laravel-ide-helper").generate_models(vim.fn.expand "%") end,
            desc = "Generate Model Info for current model",
          }

          maps.n[prefix .. "M"] = {
            function() require("laravel-ide-helper").generate_models() end,
            desc = "Generate Model Info for all models",
          }
        end,
      },
      { "AstroNvim/astroui", opts = { icons = { IdeHelper = "󱚌" } } },
    },
  },
  {
    "ricardoramirezr/blade-nav.nvim",
    dependencies = {
      { "hrsh7th/nvim-cmp", optional = true },
    },
    ft = { "blade", "php" },
  },
}
