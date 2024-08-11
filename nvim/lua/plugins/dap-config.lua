return {
	{
		"rcarriga/nvim-dap-ui",
		dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" }
	},
	"mfussenegger/nvim-dap",
	"jay-babu/mason-nvim-dap.nvim",
	init = function()
		local dap = require('dap')
		local dapui = require('dapui')

		dapui.setup()
		vim.fn.sign_define('dapbreakpoint', { text = ' ' })

		local map = vim.api.nvim_set_keymap
		local map_opts = { noremap = true, silent = true }

		-- adapters: the ones who debug the code

		dap.adapters.python = function(cb, config)
			if config.request == 'attach' then
				local port = (config.connect or config).port
				local host = (config.connect or config).host
				cb({
					type = 'server',
					port = assert(port, '`connect.port` is required for `attach` configuration.'),
					host = host,
					options = { source_filetype = 'python' },
				})
			else
				cb({
					type = 'executable',
					command = 'python',
					args = { '-m', 'debugpy.adapter' },
					options = { source_filetype = 'python' },
				})
			end
		end
		dap.adapters.gdb = {
			type = "executable",
			command = "gdb",
			args = { "-i", "dap" }
		}

		-- configurations: the settings that define how to debug the code
		dap.configurations.c = {
			{
				name = "c debug launch",
				type = "gdb",
				request = "launch",
				program = function()
					return vim.fn.input('exec: ', vim.fn.getcwd() .. '/', 'file')
				end,
				cwd = "${workspacefolder}",
				stopatbeginningofmainsubprogram = false,
			}
		}
		dap.configurations.cpp = {
			{
				name = "c++ debug launch",
				type = "gdb",
				request = "launch",
				program = function()
					return vim.fn.input('exec: ', vim.fn.getcwd() .. '/', 'file')
				end,
				cwd = "${workspacefolder}",
				stopatbeginningofmainsubprogram = false,
			}
		}
		dap.configurations.python = {
			{
				type = 'python',
				request = 'launch',
				name = 'launch file',
				program = "${file}",
				pythonpath = function()
					local cwd = vim.fn.getcwd()
					if vim.fn.executable(cwd .. '/venv/bin/python') == 1 then
						return cwd .. '/venv/bin/python'
					elseif vim.fn.executable(cwd .. '/.venv/bin/python') == 1 then
						return cwd .. '/.venv/bin/python'
					end
					return '/usr/bin/python'
				end
			}
		}

		map('n', '<f5>', ':lua require("dap").continue()<cr>', map_opts)
		map('n', '<f8>', ':lua require("dap").set_breakpoint(nil, nil, vim.fn.input("log point message: "))<cr>',
		map_opts)
		map('n', '<f9>', ':lua require("dap").toggle_breakpoint()<cr>', map_opts)
		map('n', '<f10>', ':lua require("dap").step_over()<cr>', map_opts)
		map('n', '<f11>', ':lua require("dap").step_into()<cr>', map_opts)
		map('n', '<f12>', ':lua require("dap").step_out()<cr>', map_opts)
		map('n', '<leader>dr', ':lua require("dap").repl.open()<cr>', map_opts)
		map('n', '<leader>dl', ':lua require("dap").run_last()<cr>', map_opts)
		map('n', '<leader>du', ':lua require("dapui").toggle()<cr>', map_opts)
	end
}
