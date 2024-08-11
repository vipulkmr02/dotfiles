return {
	{
		"ThePrimeagen/harpoon",
		branch = "harpoon2",
		lazy = true,
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			local hp = require("harpoon")
			hp:setup()
			local opts = { noremap = true, silent = true }
			vim.keymap.set('n', '<leader>a', function() hp:list():add() end, opts)
			vim.keymap.set('n', '<leader>1', function() hp:list():select(1) end, opts)
			vim.keymap.set('n', '<leader>2', function() hp:list():select(2) end, opts)
			vim.keymap.set('n', '<leader>3', function() hp:list():select(3) end, opts)
			vim.keymap.set('n', '<leader>4', function() hp:list():select(4) end, opts)
			vim.keymap.set("n", "<leader>E", function() hp.ui:toggle_quick_menu(hp:list()) end)
		end
	}
}
