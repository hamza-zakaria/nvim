vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")

vim.g.mapleader       = " "
vim.gmaplocalleader   = " "

vim.wo.number         = true
vim.wo.relativenumber = true
vim.wo.signcolumn     = "yes"

vim.o.mouse           = "a"
vim.o.breakindent     = true
vim.o.ignorecase      = true
vim.o.smartcase       = true
vim.o.termguicolors   = true
vim.o.hlsearch        = false
vim.o.splitright      = true
vim.o.splitbelow      = true
vim.o.clipboard       = "unnamedplus"

vim.o.updatetime      = 250
vim.o.timeoutlen      = 300

--vim.o.completopt = "menuone,noselect"
------------- NEOVIDE CONFIGURATION ---------
vim.g.neovide_no_idle                        = true
vim.g.neovide_animation_length               = 0.05
vim.g.neovide_scroll_animation_length        = 0.05
vim.g.neovide_cursor_animation_length        = 0.05
vim.g.neovide_cursor_trail_size              = 0.03

vim.o.guifont = "Noto Sans Mono:h12"
------------- NEOVIDE END ---------

vim.cmd [[
set path+=**
set wildmenu

nnoremap <C-S> :s/
vnoremap <C-S> :s/

nnoremap <C-F> :find 
nnoremap <C-B> :b 
]]

------------------------ Floaterminal -------------------------------
local state = {
  floating = {
    buf = -1,
    win = -1,
  }
}

local function create_floating_window(opts)
  opts = opts or {}
  local width  = opts.width  or math.floor(vim.o.columns * 0.8)
  local height = opts.height or math.floor(vim.o.lines   * 0.8)

  -- Calculate the position to center the window
  local col = math.floor((vim.o.columns - width ) / 2)
  local row = math.floor((vim.o.lines   - height) / 2)

  -- Create a buffer
  local buf = nil
  if vim.api.nvim_buf_is_valid(opts.buf) then
    buf = opts.buf
  else
    buf = vim.api.nvim_create_buf(false, true) -- No file, scratch buffer
  end

  -- Define window configuration
  local win_config = {
    relative = "editor",
    width    =  width,
    height   =  height,
    col      =  col,
    row      =  row,
    style    = "minimal", -- No borders or extra UI elements
    border   = "solid",
  }

  -- Create the floating window
  local win = vim.api.nvim_open_win(buf, true, win_config)
  return { buf = buf, win = win }
end

local terminal_job_id = 0
local toggle_terminal = function()
  if not vim.api.nvim_win_is_valid(state.floating.win) then
    state.floating = create_floating_window { buf = state.floating.buf }
    if vim.bo[state.floating.buf].buftype ~= "terminal" then
      vim.cmd.terminal()
      terminal_job_id = vim.bo.channel
    end
  else
    vim.api.nvim_win_hide(state.floating.win)
  end
end

-- Example usage:
-- Create a floating window with default dimensions
vim.api.nvim_create_user_command("Floaterminal", toggle_terminal, {})

local function has_file(path)
  return vim.fn.filereadable(path) == 1
end

local Build = function()
  vim.cmd('wa')
  if not vim.api.nvim_win_is_valid(state.floating.win) then
    toggle_terminal()
  end

  local filetype = vim.bo.filetype
  local sysname  = vim.loop.os_uname().sysname
  local clear_cmd = "cls";
  if sysname == "Linux" then
    clear_cmd = "clear";
  end

  vim.fn.chansend(terminal_job_id, {clear_cmd .. ";make\r\n"})
  --if filetype == "c" then
  --  vim.fn.chansend(terminal_job_id, {clear_cmd .. ";make\r\n"})
  --elseif filetype == "cpp" then
  --  vim.fn.chansend(terminal_job_id, {clear_cmd .. ";make\r\n"})
  --elseif filetype == "jai" or has_file("first.jai") then
  --  vim.fn.chansend(terminal_job_id, {clear_cmd .. ";jai first.jai\r\n"})
  --end
end

------------------------ Floaterminal END -------------------------------


------------------------ Download Lazy Manager -----------------------------------

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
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
------------------------ Download Lazy Manager END -------------------------------




------------------------ Setup Plugins -------------------------------------------
require("lazy").setup("plugins")
------------------------ Setup Plugins END -------------------------------------------

------------------------ Hot Reload --------------------------------------------
local function hot_reload()
  vim.cmd('luafile ~/.config/nvim/init.lua')
  print("Hot Reloaded!")
end
------------------------ Hot Relaod End ----------------------------------------


--------------------------- Key Mapping ---------------------------------
local keymaps = {
	-- Navigating
	{ 'n', '<C-J>', '<C-W><C-J>',  { noremap = true, silent = true } }, -- Move down.
	{ 'n', '<C-K>', '<C-W><C-K>',  { noremap = true, silent = true } }, -- Move up.
	{ "n", "<C-L>", "<C-W><C-L>",  { noremap = true, silent = true } }, -- Move right.
	{ "n", "<C-H>", "<C-W><C-H>",  { noremap = true, silent = true } }, -- Move left.
  
  -- Remap for dealing with word wrap
  { 'n', 'k', "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true } },
  { 'n', 'j', "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true } },

  -- Terminal
  { 't'       , '¢', '<C-\\><C-n>'  , {} },
  { 't'       , '<C-C>', '<C-\\><C-n>'  , {} },
  { {'n', 't'}, 'ø', toggle_terminal, {} },

  -- Building
  { {'n', 'i', 't'}, '<S-F10>', Build, {} },
  { {'n', 'i', 't'}, '<F22>'  , Build, {} },

  -- Hot Reload Noevim.
  { 'n', '<F10>', hot_reload, {} },
}
for _, mapping in ipairs(keymaps) do
  vim.keymap.set(mapping[1], mapping[2], mapping[3], mapping[4])
end
--------------------------- Key Mapping END -----------------------------



--------------------------- Highlight on Yank --------------------------------
local highlight_group = vim.api.nvim_create_augroup("YankHighlight", { clear = true })
vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.highlight.on_yank()
	end,
	group = highlight_group,
	pattern = "*",
})
--------------------------- Highlight on Yank END ----------------------------
