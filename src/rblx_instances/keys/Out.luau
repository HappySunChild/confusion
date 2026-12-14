--!strict
--!native
--!optimize 2

const core = require("@core/types")
const rblx_instances = require("../types")

const ExternalLogger = require("@core_external/ExternalLogger")
const log_error = ExternalLogger.log_error

const xtypeof = require("@core_graph/xtypeof")

const KEY_CACHE = {}

const function Out(property: string): rblx_instances.SpecialKey<"Out">
	local key = KEY_CACHE[property]

	if key == nil then
		key = {
			type = "SpecialKey",
			kind = "Out",
			stage = "observer",
			apply = function(scope: core.Scope, apply_to: Instance, value: core.Value<any>)
				if xtypeof(value) ~= "core" or value.kind ~= "Value" then
					log_error(rblx_instances.invalid_out_type, nil, { given_type = typeof(value), given_value = value })
				end

				const event = apply_to:GetPropertyChangedSignal(property)

				table.insert(
					scope,
					event:Connect(function()
						value:set((apply_to :: any)[property])
					end)
				)
			end,
		} :: rblx_instances.SpecialKey<"Out">

		KEY_CACHE[property] = key
	end

	return key
end

return Out
