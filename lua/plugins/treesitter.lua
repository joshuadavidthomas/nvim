local ensure_installed = {
  "astro",
  "bash",
  "blood",
  "c",
  "contract",
  "css",
  "diff",
  "dockerfile",
  "fish",
  "forma",
  "git_config",
  "git_rebase",
  "gitattributes",
  "gitcommit",
  "gitignore",
  "go",
  "gomod",
  "gosum",
  "gowork",
  "gotmpl",
  "html",
  "htmldjango",
  "javascript",
  "jinja",
  "jinja_inline",
  "jsdoc",
  "json",
  "json5",
  "just",
  "liquid",
  "lua",
  "luadoc",
  "luap",
  "markdown",
  "markdown_inline",
  "ninja",
  "printf",
  "python",
  "query",
  "regex",
  "ron",
  "rst",
  "rust",
  "svelte",
  "toml",
  "tsx",
  "twig",
  "typescript",
  "vim",
  "vimdoc",
  "xml",
  "yaml",
}

local function register_custom_parsers()
  local parsers = require("nvim-treesitter.parsers")
  parsers.blood = {
    install_info = {
      url = "https://github.com/anomalyco/tree-sitter-blood",
      queries = "queries",
    },
    tier = 2,
  }
  parsers.contract = {
    install_info = {
      url = "https://github.com/joshuadavidthomas/tree-sitter-contract",
      queries = "queries",
    },
    tier = 2,
  }
  parsers.forma = {
    install_info = {
      url = "https://github.com/joshuadavidthomas/tree-sitter-forma",
      queries = "queries",
    },
    tier = 2,
  }
end

return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    keys = {
      { "<C-space>", "van", mode = "n", remap = true, desc = "Init Treesitter Selection" },
      { "<C-space>", "an", mode = "x", remap = true, desc = "Increment Selection" },
      { "<bs>", "in", mode = "x", remap = true, desc = "Decrement Selection" },
    },
    config = function()
      local ts = require("nvim-treesitter")
      ts.setup()

      vim.api.nvim_create_autocmd("User", {
        group = vim.api.nvim_create_augroup("josh-treesitter-parsers", { clear = true }),
        pattern = "TSUpdate",
        callback = register_custom_parsers,
      })
      register_custom_parsers()

      vim.treesitter.language.register("yaml", "yaml.tpl")

      local installed = {}
      for _, lang in ipairs(ts.get_installed()) do
        installed[lang] = true
      end
      local missing = vim.tbl_filter(function(lang)
        return not installed[lang]
      end, ensure_installed)
      if #missing > 0 then
        ts.install(missing)
      end

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("josh-treesitter", { clear = true }),
        callback = function(args)
          if pcall(vim.treesitter.start, args.buf) then
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter-context",
    event = "LazyFile",
    opts = function()
      local tsc = require("treesitter-context")
      Snacks.toggle({
        name = "Treesitter Context",
        get = tsc.enabled,
        set = function(state)
          if state then
            tsc.enable()
          else
            tsc.disable()
          end
        end,
      }):map("<leader>ut")
      return { mode = "cursor", max_lines = 3 }
    end,
  },
}
