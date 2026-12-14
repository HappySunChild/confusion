--!strict

const core = require("@core/types")

export type Eventual<T> = {
	is_pending: (Eventual<T>) -> boolean,
} & core.StateNode<T>

export type EventualProcessor<S, T> = (use: core.Use, scope: core.Scope<S>, become: (T) -> ()) -> ()
export type EventualConstructor = <S, T>(
	scope: core.Scope<S>,
	processor: EventualProcessor<S, T>,
	pending_value: T
) -> Eventual<T>

export type Await = (scope: core.Scope, subject: core.GraphNode) -> ()

return {
	invalid_await_type = "Invalid await type: expected a 'GraphNode' type, but got a '{given_type}' type.",
}
