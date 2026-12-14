--!strict
--!native
--!optimize 2

const core = require("@core/types")
const rblx_instances = require("../types")

const ExternalLogger = require("@core_external/ExternalLogger")
const log_error = ExternalLogger.log_error

const xtypeof = require("@core_graph/xtypeof")

const KEY_CACHE = {}

const function AttributeOut(attribute: string): rblx_instances.SpecialKey<"AttributeOut">
	local key = KEY_CACHE[attribute]

	if key == nil then
		key = {
			type = "SpecialKey",
			kind = "AttributeOut",
			stage = "observer",
			apply = function(scope: core.Scope, apply_to: Instance, value: core.Value<any>)
				if xtypeof(value) ~= "core" or value.kind ~= "Value" then
					log_error(rblx_instances.invalid_out_type, nil, { given_type = typeof(value), given_value = value })
				end

				const event = apply_to:GetAttributeChangedSignal(attribute)

				table.insert(
					scope,
					event:Connect(function()
						value:set(apply_to:GetAttribute(attribute))
					end)
				)

				return
			end,
		} :: rblx_instances.SpecialKey<"AttributeOut">

		KEY_CACHE[attribute] = key
	end

	return key
end

return AttributeOut
