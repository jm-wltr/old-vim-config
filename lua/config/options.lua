local opt = vim.opt

vim.g.python_highlight_all = 1

opt.termguicolors = true
opt.number = true
opt.relativenumber = true
opt.mouse = "a"
opt.showmode = false
opt.clipboard = "unnamedplus"
opt.breakindent = true
opt.undofile = true
opt.ignorecase = true
opt.smartcase = true
opt.signcolumn = "yes"
opt.updatetime = 250
opt.timeoutlen = 300
opt.splitright = true
opt.splitbelow = true
opt.inccommand = "split"
opt.cursorline = true
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = false
opt.completeopt = { "menu", "menuone", "noselect" }
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.expandtab = true
opt.smartindent = true
opt.list = true
opt.listchars = {
  tab = "> ",
  trail = ".",
  nbsp = "+",
}
opt.statusline = table.concat({
  " ",
  "%{%v:lua.require'config.statusline'.mode()%}",
  " ",
  "%<",
  "%{%v:lua.require'config.statusline'.filepath()%}",
  " %h%m%r",
  "%=",
  "%{%v:lua.require'config.statusline'.git()%}",
  "%{strlen(v:lua.require'config.statusline'.git()) > 0 ? '  ' : ''}",
  "%y",
  "  %l:%c",
  "  %p%% ",
})
