--!strict

const core = require("@core/types")

export type AnimationCurve<T> = (elapsed: number) -> (boolean, T, ...any)
export type CurveGenerator<T> = (goal: T, start: T, ...any) -> AnimationCurve<T>

export type Motion<T> = {
	set_dynamic: (self: Motion<T>, index: number, value: any) -> (),
	set_dynamics: (self: Motion<T>, dynamics: { any }, at_index: number?) -> (),
	get_dynamic: (self: Motion<T>, index: number) -> any?,
	get_dynamics: (self: Motion<T>) -> { any },
} & core.StateNode<T>
export type MotionConstructor = <T>(
	scope: core.Scope,
	goal: core.UsedAs<T>,
	curve_generator: core.UsedAs<CurveGenerator<T>>
) -> Motion<T>

return {
	motion_nan_goal = "A Motion was given a NaN goal. Ensure NaN isn't being passed anywhere!\nGoal: '{goal}'",
	motion_nan_motion = "A Motion encountered NaN during motion. Ensure NaN/inf isn't being passed anywhere!\nCurrent: '{current}'\nGoal: '{goal}'",
}
