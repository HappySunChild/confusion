--!strict
--!native
--!optimize 2

const core = require("@core/types")
const rblx_instances = require("@rblx_instances/types")

export type FromTemplateConstructor = <InstanceT>(
	scope: core.Scope,
	template: InstanceT,
	properties: rblx_instances.Properties
) -> InstanceT

export type QueryDescendants = (
	scope: core.Scope,
	selector: string,
	properties: rblx_instances.Properties
) -> (parent: Instance) -> Instance?

return {
	cannot_clone_template = "Unable to clone {class} '{name}'.",
	cannot_clone_template_unarchivable = "Unable to clone {class} '{name}', because it's Archivable property is false.",
	missing_query_descendant = "Could not find descendants with query '{selector}'",
}
