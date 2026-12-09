const memory = require("../core_memory/types")

export type Validity =
	| "busy" -- currently reevaluating
	| "invalid" -- might need to be reevaluated
	| "dirty" -- definitely needs to be reevaluated
	| "valid" -- does not need to be reevaluated
export type Timeliness = "lazy" | "eager"

export type GraphNode = {
	scope: memory.Scope?,

	type: string,
	kind: string?,

	created_at: number,
	validity: Validity,
	timeliness: Timeliness,

	cached_version: number?,
	absolute_version: number?,

	users: { [GraphNode]: true }, -- aka dependentSet
	using: { [GraphNode]: true }, -- aka dependencySet

	observers: { () -> () }?,

	evaluate: (GraphNode) -> boolean,
	oldest_task: () -> (),
}

export type Observe = (scope: memory.Scope, subject: any, callback: () -> ()) -> (() -> ())?

--- docs?
export type Batch = <A...>(fn: (A...) -> ...any, A...) -> ()

return {
	infinite_loop = "Detected an infinite loop. Consider adding an explicit breakpoint to your code to prevent a cyclic dependency.",

	cannot_depend_dependency_frozen = "The user '{dependant}' cannot depend on '{dependency}', because the latter is frozen.",
	cannot_depend_user_frozen = "The user '{dependant}' cannot depend on '{dependency}', because the former is frozen.",

	batch_error = "An error occured inside a batch callback:\nERROR_MESSAGE",
}
