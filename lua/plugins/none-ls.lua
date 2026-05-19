return {
	"nvimtools/none-ls.nvim",
	config = function()
		local null_ls = require("null-ls")

		null_ls.setup({
			sources = {
				null_ls.builtins.formatting.stylua,
        null_ls.builtins.formatting.clang_format,
        -- null_ls.builtins.diagnostics.clazy,
        -- null_ls.builtins.diagnostics.cpplint,
        -- null_ls.builtins.completion.stylua,
        -- null_ls.builtins.completion.clang_format,
      },
		})
	end,
}
