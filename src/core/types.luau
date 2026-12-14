--!strict

export type LogContext = { [string]: any }

export type Error = {
	message: string,
	trace: string,
}

export type Scope<T = unknown> = T & { any }

export type Cleanup = (any?) -> ()
export type Scoped = <T, M>(base: T, methods: M?) -> Scope<T & M>
export type Insert = <Tasks...>(scope: Scope, Tasks...) -> Tasks...

export type Validity =
	| "busy" -- currently reevaluating
	| "invalid" -- might need to be reevaluated
	| "dirty" -- definitely needs to be reevaluated
	| "valid" -- does not need to be reevaluated
export type Timeliness = "lazy" | "eager"

export type GraphNode = {
	scope: Scope?,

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

export type Observe = (scope: Scope, subject: any, callback: () -> ()) -> (() -> ())?

export type StateNode<T> = {
	cached_value: T,
} & GraphNode

export type UsedAs<T> = StateNode<T> | T
export type Use = <T>(UsedAs<T>) -> T
export type Flatten = <T>(use: Use, x: UsedAs<any>) -> T

--- A state object whose value can be set by the user at any time.
export type Value<T> = {
	set: (Value<T>, new_value: T) -> T,
	update: (Value<T>, predicate: (T) -> T) -> T,
} & StateNode<T>
export type ValueConstructor = <T>(scope: Scope, initial_value: T) -> Value<T>

--- A state object whose value is derived from other objects using a callback.
export type Computed<T> = StateNode<T>

export type ComputedProcessor<S, T> = (use: Use, scope: Scope<S>) -> T
export type ComputedConstructor = <S, T>(scope: Scope<S>, processor: ComputedProcessor<S, T>) -> Computed<T>

return {
	use_after_destroy = "{subject_description} is no longer valid - it was destroyed before {case_description}.",

	destroyed_twice = "`cleanup()` was given something that it is already cleaning up. Unclear how to proceed.",
	unknown_cleanup_task = "`cleanup()` was given something it can't cleanup. Unclear how to proceed. ({value})",

	infinite_loop = "Detected an infinite loop. Consider adding an explicit breakpoint to your code to prevent a cyclic dependency.",

	cannot_depend_dependency_frozen = "The user '{dependant}' cannot depend on '{dependency}', because the latter is frozen.",
	cannot_depend_user_frozen = "The user '{dependant}' cannot depend on '{dependency}', because the former is frozen.",

	scheduler_missing_spawn = "A spawned thread yielded while not being connected to an external scheduler (or one that's incapable of spawning); the spawned thread will be yielded indefinitely.",
	scheduler_missing_defer = "Attempted to defer() a task with an external scheduler incapable of defering.",
	scheduler_missing_delay = "Attempted to delay() a task with an external scheduler incapable of delaying.",

	callback_error = "Error in callback:\nERROR_MESSAGE",
	invalid_user = "Unnable to create `use` callback for non-state user; got a value of type '{type}' ({value})",
}
