---@type vim.lsp.Config
return {
	commands = {
		["json.sort"] = function(_, ctx)
			local client = assert(vim.lsp.get_client_by_id(ctx.client_id))
			local bufnr = ctx.bufnr
			local params = {
				uri = vim.uri.from_buf(bufnr),
				options = {
					tabSize = vim.bo[bufnr].shiftwidth,
					insertSpaces = vim.bo[bufnr].expandtab,
				},
			}
			client:request("json/sort", params, function(err, edits)
				if err then
					vim.notify(err.message, vim.log.levels.ERROR)
				elseif edits then
					vim.lsp.util.apply_text_edits(edits, bufnr, client.offset_encoding)
				end
			end, bufnr)
		end,
	},
	settings = {
		json = {
			validate = { enable = true },
		},
	},
	before_init = function(_, config)
		if not config.settings then
			return
		end
		config.settings.json.schemas = config.settings.json.schemas or {}
		vim.list_extend(config.settings.json.schemas--[[@as table]], require("schemastore").json.schemas())
	end,
}
