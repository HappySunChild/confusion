const memory = require("@core_memory/types")
const rblx_instances = require("@rblx_instances/types")

return {
	type = "SpecialKey",
	kind = "StyleRules",
	stage = "self",
	apply = function(scope: memory.Scope, apply_to: StyleBase, rules: { StyleRule })
		apply_to:SetStyleRules(rules)
	end,
} :: rblx_instances.SpecialKey<"StyleRules">
