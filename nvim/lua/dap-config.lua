local dap = require('dap')
local dapui = require('dapui')

dapui.setup()
vim.fn.sign_define('DapBreakpoint', { text=' '})

local map = vim.api.nvim_set_keymap
local map_opts = { noremap = true, silent = true }

-- Adapters: The ones who debug the code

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

-- Configurations: The settings that define how to debug the code
dap.configurations.c = {
	{
		name = "Launch",
		type = "gdb",
		request = "launch",
		program = function()
			return vim.fn.input('Exec: ', vim.fn.getcwd() .. '/', 'file')
		end,
		cwd = "${workspaceFolder}",
		stopAtBeginningOfMainSubProgram = false,
	}
}
dap.configurations.python = {
	{
		type = 'python',
		request = 'launch',
		name = 'Launch file',
		program = "${file}",
		pythonPath = function()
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

map('n', '<F5>', ':lua require("dap").continue()<CR>', map_opts)
map('n', '<F8>', ':lua require("dap").set_breakpoint(nil, nil, vim.fn.input("Log point message: "))<CR>', map_opts)
map('n', '<F9>', ':lua require("dap").toggle_breakpoint()<CR>', map_opts)
map('n', '<F10>', ':lua require("dap").step_over()<CR>', map_opts)
map('n', '<F11>', ':lua require("dap").step_into()<CR>', map_opts)
map('n', '<F12>', ':lua require("dap").step_out()<CR>', map_opts)
map('n', '<leader>dr', ':lua require("dap").repl.open()<CR>', map_opts)
map('n', '<leader>dl', ':lua require("dap").run_last()<CR>', map_opts)
map('n', '<leader>du', ':lua require("dapui").toggle()<CR>', map_opts)
