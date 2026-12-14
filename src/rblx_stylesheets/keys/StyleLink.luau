--!strict
--!native
--!optimize 2

const core = require("@core/types")
const rblx_instances = require("@rblx_instances/types")

const apply_instance_properties = require("@rblx_instances/apply_instance_properties")

return {
	type = "SpecialKey",
	kind = "StyleLink",
	stage = "descendants",
	apply = function(scope: core.Scope, apply_to: Instance, style: core.UsedAs<StyleSheet>)
		const link = Instance.new("StyleLink")

		apply_instance_properties(scope, link, {
			Parent = apply_to,
			StyleSheet = style,
		})

		table.insert(scope, link)
	end,
} :: rblx_instances.SpecialKey<"StyleLink">
