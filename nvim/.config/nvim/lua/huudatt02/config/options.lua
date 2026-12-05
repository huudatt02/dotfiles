-- Key mappings
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local opt = vim.opt

-- Core
opt.number = true
opt.relativenumber = true
opt.cursorline = false
opt.wrap = false
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.mouse = "a"

-- Indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2
opt.expandtab = true
opt.smartindent = true
opt.shiftround = true

-- Search
opt.ignorecase = true
opt.smartcase = true

-- UI
opt.termguicolors = true
opt.signcolumn = "yes"
opt.cmdheight = 0
opt.ruler = false
opt.showtabline = 0
opt.pumheight = 10
opt.pumblend = 10
opt.completeopt = "menu,menuone,noselect"
opt.winminwidth = 5

-- Folding
opt.foldenable = true
opt.foldlevel = 99
opt.foldlevelstart = 99
opt.foldcolumn = "0"
opt.foldtext = ""
opt.fillchars = {
  foldopen = "",
  foldclose = "",
  fold = " ",
  foldsep = " ",
  diff = "╱",
  eob = " ",
}

-- Window / Split
opt.splitbelow = true
opt.splitright = true
opt.splitkeep = "screen"
opt.jumpoptions = "view"

-- Editing
opt.backspace = "indent,eol,start"
opt.breakindent = true
opt.linebreak = true
opt.virtualedit = "block"
opt.smoothscroll = true
opt.inccommand = "nosplit"

-- File handling
opt.autoread = true
opt.autowrite = true
opt.confirm = true
opt.backup = false
opt.swapfile = false
opt.undofile = true
opt.undolevels = 10000

-- Performance / Timing
opt.updatetime = 200
opt.timeoutlen = 300

-- Command-line completion
opt.wildmode = "longest:full,full"

-- Clipboard
opt.clipboard = "unnamedplus"

-- Messages
opt.shortmess:append({
  s = true,
  W = true,
  c = true,
  C = true,
})
