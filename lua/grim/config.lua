local config = {}

--- @alias mastery 'arcanist' | 'inquisitor' | 'oculstis'

--- @class syntax_styles
--- @field italic? boolean
--- @field bold? boolean
--- @field overline? boolean
--- @field underline? boolean
--- @field underdotted? boolean
--- @field underdouble? boolean
--- @field undercurled? boolean
--- @field underdashed? boolean

--- @class grim.Config.Syntax_styles
--- @field comments? syntax_styles
--- @field keywords? syntax_styles
--- @field variables? syntax_styles
--- @field functions? syntax_styles
--- @field string? syntax_styles
--- @field number? syntax_styles
--- @field type? syntax_styles
--- @field boolean? syntax_styles

--- @class grim.Config.Extensions
--- @field telescope boolean # Highly extendable. fuzzy finder https://github.com/nvim-telescope/telescope.nvim
--- @field blink boolean # Completion plugin. https://github.com/Saghen/blink.cmp

--- @class grim.Config
--- @field mastery mastery
--- @field transparent boolean
--- @field cursor_animation boolean
--- @field syntax_styles grim.Config.Syntax_styles
--- @field extensions grim.Config
local defaults = {
	-- Default them when the colorscheme is called just 'grim' (i.e. :colorscheme grim)
	mastery = 'inquisitor',
	transparent = false,
	cursor_animation = false,
	syntax_styles = {
		comments = {},
		keywords = {},
		variables = {},
		functions = {},
		string = {},
		number = {},
		type = {},
		boolean = {},
	},
	extensions = {
		telescope = true,
	},
}

config.options = nil

--- @param opts grim.Config
function config.set_config(opts)
	opts = opts or {}
	config.options = vim.tbl_deep_extend ('force', defaults, opts or {})
	vim.g.grim_config = config.options
end

return config
