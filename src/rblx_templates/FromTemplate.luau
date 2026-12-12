--!strict
--!native
--!optimize 2

const memory = require("@core_memory/types")
const rblx_instances = require("@rblx_instances/types")
const templates = require("./types")

const ExternalLogger = require("@core_external/ExternalLogger")
const log_error = ExternalLogger.log_error

const Hydrate = require("@rblx_instances/Hydrate")

const function FromTemplate<InstanceT>(
	scope: memory.Scope,
	template: Instance & InstanceT,
	properties: rblx_instances.Properties
): InstanceT
	template = template :: Instance

	const new_instance = template:Clone()

	if new_instance == nil then
		log_error(
			if template.Archivable
				then templates.cannot_clone_template
				else templates.cannot_clone_template_unarchivable,
			nil,
			{
				class = template.ClassName,
				name = template:GetFullName(),
			}
		)
	end

	return Hydrate(scope, template, properties)
end

return FromTemplate
