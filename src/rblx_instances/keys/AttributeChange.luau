--!strict
--!native
--!optimize 2

const core = require("@core/types")
const rblx_instances = require("../types")

const KEY_CACHE = {}

const function AttributeChange(attribute: string): rblx_instances.SpecialKey<"AttributeChange">
	local key = KEY_CACHE[attribute]

	if key == nil then
		key = {
			type = "SpecialKey",
			kind = "AttributeChange",
			stage = "observer",
			apply = function(scope: core.Scope, apply_to: Instance, callback: (any) -> ())
				const event = apply_to:GetAttributeChangedSignal(attribute)

				table.insert(
					scope,
					event:Connect(function()
						callback(apply_to:GetAttribute(attribute))
					end)
				)
			end,
		} :: rblx_instances.SpecialKey<"AttributeChange">

		KEY_CACHE[attribute] = key
	end

	return key
end

return AttributeChange
