return {
	package = {
		name = "AgentGateway",
		version = "0.3.0",
		-- `src/.config.luau` is hidden, so it has to be named to ship.
		files = { "/src/**", "!/src/**/*.spec.luau", "!/src/jest.config.luau", "/src/.config.luau", "/README.md", "/LICENSE" },
		dependencies = {
			["flipbook-batteries"] = {
				rev = "v0.14.0",
				sourceKind = "github",
				source = "https://github.com/flipbook-labs/flipbook-batteries",
			},
			batteries = {
				rev = "v1.0.1-nightly.20261219",
				sourceKind = "github",
				source = "https://github.com/luau-lang/lute",
				target = "batteries",
			},
		},
		dev_dependencies = {
			["agent-skills"] = {
				rev = "v0.10.1",
				sourceKind = "github",
				source = "https://github.com/flipbook-labs/agent-skills",
			},
			["code-quality"] = {
				rev = "v0.11.0",
				sourceKind = "github",
				source = "https://github.com/flipbook-labs/code-quality",
				target = "workspace/code-quality",
			},
		},
	},
}
