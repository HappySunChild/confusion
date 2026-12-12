--!strict
--!native
--!optimize 2

const memory = require("@core_memory/types")
const rblx_instances = require("@rblx_instances/types")
const templates = require("./types")

const ExternalLogger = require("@core_external/ExternalLogger")
const log_error_nonfatal = ExternalLogger.log_error_nonfatal

const apply_instance_properties = require("@rblx_instances/apply_instance_properties")

const function QueryDescendants(scope: memory.Scope, selector: string, properties: rblx_instances.Properties)
	return function(parent: Instance): Instance?
		const descendants = parent:QueryDescendants(selector)
		const child = descendants[1]

		if child == nil then
			log_error_nonfatal(templates.missing_query_descendant, nil, { selector = selector })

			return nil
		end

		apply_instance_properties(scope, child, properties)

		return child
	end
end

return QueryDescendants
