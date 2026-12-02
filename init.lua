local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

vim.g.mapleader = " "
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.clipboard = "unnamedplus"
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.termguicolors = true

require("lazy").setup({
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        flavour = "mocha",
      })
      vim.cmd.colorscheme("catppuccin")
    end,
  },
  {
    "vyfor/cord.nvim",
    build = ":Cord update",
    opts = {},
  },
})

vim.api.nvim_create_autocmd("BufNewFile", {
  pattern = "*.cpp",
  command = "0r /Users/dominik/Desktop/files/competitive-programming/template/template.cpp",
})

vim.keymap.set("n", "<F9>", function()
  vim.cmd("w")
  local file = vim.fn.expand("%:p")
  local out = vim.fn.expand("%:p:r")
  local cmd = string.format(
    "/opt/homebrew/bin/g++-16 -std=c++20 -O2 -Wall -Wextra -DLOCAL '%s' -o '%s' && '%s' < input.txt",
    file, out, out
  )
  vim.cmd("botright 12split | terminal " .. cmd)
end, { desc = "Compile and run with g++-16" })
