--!strict
--!native
--!optimize 2

const rblx_instances = require("@rblx_instances/types")

return {
	type = "SpecialKey",
	kind = "StyleSheetDerives",
	stage = "self",
	apply = function(_, apply_to: StyleSheet, derives: { Instance })
		apply_to:SetDerives(derives)
	end,
} :: rblx_instances.SpecialKey<"StyleSheetDerives">
