--!strict
--!native
--!optimize 2

const core = require("@core/types")
const rblx_instances = require("@rblx_instances/types")

return {
	type = "SpecialKey",
	kind = "StyleRuleTransitions",
	stage = "self",
	apply = function(scope: core.Scope, apply_to: StyleRule, properties: { [string]: TweenInfo | string })
		apply_to:SetPropertyTransitions(properties)
	end,
} :: rblx_instances.SpecialKey<"StyleRyleTransitions">
