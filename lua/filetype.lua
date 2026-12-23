vim.filetype.add({
  extension = {
    blood = "blood",
    contract = "exact-contract",
    ebnf = "ebnf",
    forma = "exact-forma",
    hujson = "jsonc",
    mdsvex = "mdsvex",
    mdx = "mdx",
    njk = "nunjucks",
    svx = "mdsvex",
  },
  pattern = {
    ["%.env[%.%w]*"] = "config",
    ["%.dev[%.%w]*%.vars[%.%w]*"] = "config",
    [".*%.ya?ml%.tpl$"] = "yaml",
  },
})

vim.treesitter.language.register("contract", "exact-contract")
vim.treesitter.language.register("forma", "exact-forma")
vim.treesitter.language.register("twig", "nunjucks")
vim.treesitter.language.register("markdown", { "mdx", "mdsvex" })
