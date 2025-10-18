local open_ephemeral_term = require("utils").open_ephemeral_term

vim.keymap.set("n", "<leader>rr", function()
	local file = vim.fn.expand("%:p")
	if vim.fn.fnamemodify(file, ":e") == "cl" then
		open_ephemeral_term("./main.cl > main.ppm && feh main.ppm")
	else
		print("Not a .cl file")
	end
end, { desc = "Run current Racket file (clean logs)" })
