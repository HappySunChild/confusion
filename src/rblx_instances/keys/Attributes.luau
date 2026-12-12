--!strict
--!native
--!optimize 2

const core = require("@core/types")
const rblx_instances = require("../types")

const cast_to_state = require("@core_state/cast_to_state")
const observe = require("@core_graph/observe")
const peek = require("@core_state/peek")

const function apply_attribute(scope: core.Scope, apply_to: Instance, attribute: string, value: core.UsedAs<any>)
	apply_to:SetAttribute(attribute, peek(value))

	if cast_to_state(value) ~= nil then
		observe(scope, value, function()
			apply_to:SetAttribute(attribute, peek(value))
		end)
	end
end

return {
	type = "SpecialKey",
	kind = "Attributes",
	stage = "self",
	apply = function(scope: core.Scope, apply_to: Instance, attributes: { [string]: core.UsedAs<any> })
		for attribute, value in attributes do
			apply_attribute(scope, apply_to, attribute, value)
		end
	end,
} :: rblx_instances.SpecialKey<"Attributes">
