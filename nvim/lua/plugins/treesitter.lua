return {

    'nvim-treesitter/nvim-treesitter',
    branch = 'master',
    lazy = false,
    build = ':TSUpdate',
    config = function()
    local configs = require("nvim-treesitter.configs")
    configs.setup({
	highlight = { enable = true, },
	ident = { enable = true },
	autotage = { enable = true },
	ensure_installed = {
		angular,
		bash,
		c,
		cmake,
		css,
		csv,
		cpp,
		dockerfile,
		go,
		html,
		http,
		java,
		json,
		jsonc,
		javascript,
		lua,
		markdown,
		python,
		scss,
		sql,
		ssh_config,
		toml,
		typescript,
		xml,
		yaml
    },
})

    end
}
