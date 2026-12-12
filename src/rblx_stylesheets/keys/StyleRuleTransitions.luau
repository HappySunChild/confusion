const memory = require("@core_memory/types")
const rblx_instances = require("@rblx_instances/types")

return {
	type = "SpecialKey",
	kind = "StyleRuleTransitions",
	stage = "self",
	apply = function(scope: memory.Scope, apply_to: StyleRule, properties: { [string]: TweenInfo | string })
		apply_to:SetPropertyTransitions(properties)
	end,
} :: rblx_instances.SpecialKey<"StyleRyleTransitions">
