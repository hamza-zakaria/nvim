return {
	"stevearc/oil.nvim",
	config = function()
		local oil = require("oil")
		oil.setup {
			use_default_keymaps = false,
			keymaps = { 
				["<CR>"] = "actions.select",
			}
		}
		vim.keymap.set("n", "-", oil.open, {})
	end
}
