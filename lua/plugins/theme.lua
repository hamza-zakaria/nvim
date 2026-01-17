--return {
--  "scottmckendry/cyberdream.nvim",
--  lazy = false,
--  priority = 1000,
--  config = function ()
--    require("cyberdream").setup({
--      transparent = true,
--    })
--    vim.cmd("colorscheme cyberdream")
--  end
--}
--return {
--  "EdenEast/nightfox.nvim",
--  lazy = false,
--  priority = 1000,
--  opts = {},
--  config = function()
--    require("nightfox").setup{
--      options = {
--        transparent = true,
--        -- terminal_colors = true,
--      }
--    }
--    vim.cmd "colorscheme dayfox"
--  end
--}
--return {}
--return {
--  'ellisonleao/gruvbox.nvim',
--	priority = 1000,
--	config = function()
--    require("gruvbox").setup({
--      transparent_mode = true,
--    })
--    vim.o.background = "dark"
--    vim.g.terminal_color_0 = "NONE"
--		vim.cmd.colorscheme 'gruvbox'
--	end,
--}

--return {
--  'navarasu/onedark.nvim',
--  priority = 1000,
--
--  config = function()
--    require("onedark").setup({
--      transparent = false,
--      style = "dark"
--    })
--    --vim.cmd.autocmd ColorScheme * highlight Normal ctermbg=NONE guibg=NONE
--    --vim.cmd [[
--    --  autocmd ColorScheme * highlight Normal guibg=NONE ctermbg=NONE
--    --  autocmd ColorScheme * highlight NonText guibg=NONE ctermbg=NONE
--    --  autocmd ColorScheme * highlight LineNr guibg=NONE ctermbg=NONE
--    --  autocmd ColorScheme * highlight SignColumn guibg=NONE ctermbg=NONE
--    --]]
--    vim.cmd.colorscheme 'onedark'
--    require("onedark").load()
--  end,
--}

return {
  'rebelot/kanagawa.nvim',
  priority = 1000,

  config = function()
    require("kanagawa").setup({
      --transparent = false,
      --style = "dark"
      functionStyle  = { bold = true },
      keywordStyle   = { bold = true, italic = false },
      statementStyle = { bold = true },
      theme = "dragon",
      dimInactive=true,
      background = {
        dark = "dragon"
      }
    })
    vim.cmd.colorscheme 'kanagawa'
    --require("kanagwa").load()
  end,
}
