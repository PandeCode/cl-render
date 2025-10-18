local open_ephemeral_term = require("utils").open_ephemeral_term

vim.keymap.set("n", "<leader>rr", function()
	local file = vim.fn.expand("%:p")
	if vim.fn.fnamemodify(file, ":e") == "cl" then
		open_ephemeral_term("./main.cl && feh main.ppm")
	else
		print("Not a .cl file")
	end
end, { desc = "Run current Racket file (clean logs)" })

local function collapse_spaces_outside_quotes(line)
	local result = {}
	local in_quote = false
	local quote_char = nil
	local i = 1
	local len = #line

	while i <= len do
		local c = line:sub(i, i)

		if not in_quote and (c == '"' or c == "'") then
			in_quote = true
			quote_char = c
			table.insert(result, c)
		elseif in_quote and c == quote_char then
			in_quote = false
			table.insert(result, c)
		elseif not in_quote then
			if c:match("%S") and line:sub(i + 1, i + 1) == " " then
				local _, space_end = line:find("^%s+", i + 1)
				table.insert(result, c)
				table.insert(result, " ")
				i = space_end or i
			else
				table.insert(result, c)
			end
		else
			table.insert(result, c)
		end
		i = i + 1
	end

	return table.concat(result)
end

function CollapseSpacesBuffer()
	local bufnr = vim.api.nvim_get_current_buf()
	local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
	for i, line in ipairs(lines) do
		lines[i] = collapse_spaces_outside_quotes(line)
	end
	vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, lines)
end

vim.api.nvim_create_user_command("CollapseSpaces", CollapseSpacesBuffer, {})
