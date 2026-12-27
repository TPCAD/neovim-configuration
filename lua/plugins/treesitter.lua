vim.pack.add({
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
})

local ensure_installed = {
  c = {
    lsp = "clangd",
    dap = { "cpptools", "codelldb" },
    formatter = "clang-format",
  },
  rust = {
    lsp = "rust-analyzer",
    dap = "codelldb",
  },
  python = {
    lsp = "ty",
    dap = "debugpy",
    formatter = "black",
  },
  lua = {
    lsp = "lua-language-server",
    formatter = "stylua",
  },
  bash = {
    lsp = "bash-language-server",
    linter = "shellcheck",
    formatter = "shfmt",
  },
  toml = {
    lsp = "taplo",
  },
}

-- TODO: to be completed
vim.api.nvim_create_user_command("EusureInstalled", function(_)
  local packages = {}
  local languages = {}

  for lang, config in pairs(ensure_installed) do
    table.insert(languages, lang)
    for _, item in pairs(config) do
      local list = type(item) == "table" and item or { item }
      for _, name in pairs(list) do
        packages[name] = true
      end
    end
  end

  -- install lsp and so on
  local mr = require("mason-registry")
  for pkg_name, _ in pairs(packages) do
    local p = mr.get_package(pkg_name)
    if not p:is_installed() then
      print(string.format("[Mason] Installing %s...", pkg_name))
      p:install()
    end
  end

  -- install treesitter parser
  require("nvim-treesitter").install(languages)
end, {})

---@param buf integer
---@param language string
local function treesitter_try_attach(buf, language)
  -- Check if the buffer is valid (might not be after install completes)
  if not vim.api.nvim_buf_is_valid(buf) then
    return
  end

  -- Check if a parser exists and load it
  if not vim.treesitter.language.add(language) then
    return
  end

  -- Enable syntax highlighting and other treesitter features
  vim.treesitter.start(buf, language)

  -- Enable treesitter based folds
  -- For more info on folds see `:help folds`
  -- vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
  -- vim.wo.foldmethod = 'expr'

  -- Check if treesitter indentation is available for this language, and if so enable it
  -- in case there is no indent query, the indentexpr will fallback to the vim's built in one
  local has_indent_query = vim.treesitter.query.get(language, "indents") ~= nil

  -- Enable treesitter based indentation
  if has_indent_query then
    vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end
end

local available_parsers = require("nvim-treesitter").get_available()
vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    local buf, filetype = args.buf, args.match

    local language = vim.treesitter.language.get_lang(filetype)
    if not language then
      return
    end

    local installed_parsers = require("nvim-treesitter").get_installed("parsers")

    if vim.tbl_contains(installed_parsers, language) then
      -- Enable the parser if it is already installed
      treesitter_try_attach(buf, language)
    elseif vim.tbl_contains(available_parsers, language) then
      -- If a parser is available in `nvim-treesitter`, auto-install it and enable it after the installation is done
      require("nvim-treesitter").install(language):await(function()
        treesitter_try_attach(buf, language)
      end)
    else
      -- Try to enable treesitter features in case the parser exists but is not available from `nvim-treesitter`
      treesitter_try_attach(buf, language)
    end
  end,
})
