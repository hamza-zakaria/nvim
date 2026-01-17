return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	config = function()
    local parser_config = require("nvim-treesitter.parsers").get_parser_configs()
    parser_config.jai = {
      install_info = {
        url = vim.fn.stdpath("config") .. "/external/tree-sitter-jai/",
        files = { "src/parser.c", "src/scanner.c" },
      },
      filetype = "jai",
      filetype_to_parsername = "jai",
      indent = {
        enable = true,
      }
    }

		local configs = require("nvim-treesitter.configs")
		configs.setup({
			ensure_installed = { "c", "cpp", "lua", "go", "zig", "javascript", "json", "html", "asm", "jai", "templ", "kotlin", "java" },
			highlight = { enable = true },
			indent    = { enable = true },
      vim.filetype.add({
        extension = {
          jai = "jai",
        }
      }),
			incremental_selection = {
				enable = true,
				keympas = {
					init_selection    = "<c-space>",
					node_incremental  = "<c-space>",
					scope_incremental = "<c-s>",
					scope_decremental = "<M-space>",
				},
			},
		})
	end
}
