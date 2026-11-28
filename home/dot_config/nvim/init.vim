" Neovim shares the Vim config.
source ~/.vimrc

" Tokyo Night: Night on a dark terminal, Day on a light one. Neovim 0.10+ asks the terminal for
" its background and sets 'background' to match; the scheme follows when that changes.
lua << LUA
local ok, tokyonight = pcall(require, "tokyonight")
if ok then
  tokyonight.setup({ style = "night", light_style = "day" })
  vim.o.termguicolors = true
  vim.cmd("colorscheme tokyonight")
  vim.api.nvim_create_autocmd("OptionSet", {
    pattern = "background",
    callback = function() vim.cmd("colorscheme tokyonight") end,
  })
end
LUA
