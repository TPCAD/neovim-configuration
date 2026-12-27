-- 1. check version >= 0.12
-- 2. check clipboard
-- 3. check is wsl
-- 4. check some plugins install or not

local utils = require("utils")

local check_version = function()
  local verstr = tostring(vim.version())
  if not vim.version.ge then
    vim.health.error(string.format("Neovim out of date: '%s'. Upgrade to latest stable or nightly", verstr))
    return
  end

  if vim.version.ge(vim.version(), "0.12") then
    vim.health.ok(string.format("Neovim version: '%s'", verstr))
  else
    vim.health.error(string.format("Neovim out of date: '%s'. Neovim 0.12+ is needed", verstr))
  end
end

local check_clipboard = function()
  if utils.clipboard == "" then
    vim.health.error("No clipboard found")
    return
  end

  vim.health.ok(string.format("Found %s", utils.clipboard))
end

local function check_wsl()
  if utils.is_wsl then
    vim.health.ok([[WSL is detected and supported]])
  end
end

local function check_plugin(plug_name)
  local ok, packs = pcall(vim.pack.get, { plug_name })
  local pack = ok and packs[1]
  if not pack then
    vim.health.error(string.format("%s not found", plug_name))
    return
  end

  local ver =
    vim.fn.system({ "git", "-C", pack.path, "describe", "--tags", "--match", "v[0-9]*", "--always" }):gsub("%s+$", "")
  if vim.v.shell_error ~= 0 or ver == "" then
    ver = (pack.rev or "unknown"):sub(1, 7)
  end
  vim.health.ok(string.format("Found %s (%s)", plug_name, ver))
end

return {
  check = function()
    vim.health.start("Dioptra.Version")
    vim.health.info([[Neovim 0.12+ is needed.]])
    check_version()

    vim.health.start("Dioptra.WSL")
    check_wsl()

    local uv = vim.uv or vim.loop
    vim.health.info("System Info: " .. vim.inspect(uv.os_uname()))

    vim.health.start("Dioptra.Clipboard")
    check_clipboard()

    vim.health.start("Dioptra.Plugins")
    check_plugin("mason.nvim")
    check_plugin("nvim-treesitter")
  end,
}
