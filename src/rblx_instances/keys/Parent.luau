--!strict
--!native
--!optimize 2

const memory = require("@core_memory/types")
const rblx_instances = require("../types")
const state = require("@core_state/types")

const ExternalLogger = require("@core_external/ExternalLogger")
const log_error_nonfatal = ExternalLogger.log_error_nonfatal

const observe_immediate = require("@core_graph/observe_immediate")
const peek = require("@core_state/peek")

const function set_parent(instance: Instance, parent: Instance?)
	const success, err = pcall(function()
		instance.Parent = parent
	end)

	if not success and type(err) == "string" then
		log_error_nonfatal(rblx_instances.property_assign_error, err, {
			class = instance.ClassName,
			property = "Parent",
			value = parent,
		})
	end
end

return {
	type = "SpecialKey",
	kind = "Parent",
	stage = "ancestor",
	apply = function(scope: memory.Scope, apply_to: Instance, parent: state.UsedAs<Instance?>)
		observe_immediate(scope, parent, function()
			set_parent(apply_to, peek(parent))
		end)
	end,
} :: rblx_instances.SpecialKey<"Parent">
