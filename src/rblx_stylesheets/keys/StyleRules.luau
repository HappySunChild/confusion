--!strict
--!native
--!optimize 2

const core = require("@core/types")
const rblx_instances = require("@rblx_instances/types")

return {
	type = "SpecialKey",
	kind = "StyleRules",
	stage = "self",
	apply = function(scope: core.Scope, apply_to: StyleBase, rules: { Instance })
		apply_to:SetStyleRules(rules)
	end,
} :: rblx_instances.SpecialKey<"StyleRules">
