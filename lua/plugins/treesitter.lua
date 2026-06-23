return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    lazy = false,
    config = function()
      local treesitter = require("nvim-treesitter")

      treesitter.setup({})

      local parser_languages = {
        "bash",
        "c",
        "html",
        "lua",
        "python",
        "query",
        "vim",
        "vimdoc",
      }

      if vim.fn.executable("tree-sitter") == 1 then
        local installed = treesitter.get_installed()
        local missing = vim.tbl_filter(function(language)
          return not vim.list_contains(installed, language)
        end, parser_languages)

        if #missing > 0 then
          vim.api.nvim_create_autocmd("UIEnter", {
            once = true,
            callback = function()
              treesitter.install(missing)
            end,
          })
        end
      end

      local indent_languages = {
        bash = true,
        c = true,
        lua = true,
        python = true,
        query = true,
        vim = true,
      }

      vim.api.nvim_create_autocmd("FileType", {
        pattern = "*",
        callback = function(args)
          if vim.bo[args.buf].buftype ~= "" then
            return
          end

          local has_treesitter = pcall(vim.treesitter.start, args.buf)

          if has_treesitter and indent_languages[vim.bo[args.buf].filetype] then
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },
}
