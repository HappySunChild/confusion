--!strict

const core = require("@core/types")

export type ExternalTime = core.StateNode<number> & {
	enable: (ExternalTime) -> (),
	disable: (ExternalTime) -> (),
	is_enabled: (ExternalTime) -> boolean,
}

export type Timer = core.StateNode<number> & {
	is_paused: boolean,
	reference_point: number,

	pause: (Timer) -> (),
	unpause: (Timer) -> (),
	zero: (Timer) -> (),
}
export type TimerConstructor = (scope: core.Scope) -> Timer

return nil
