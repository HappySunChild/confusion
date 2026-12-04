--!strict

const composition = require("../composition/types")
const memory = require("../core_memory/types")
const state = require("../core_state/types")

--- A function that creates a `Mover` that converges to a specified goal.
export type Transition = (goal: { number }, space: composition.Space) -> Mover
--- A function that generates a `Curve` based off the initial parameters given to it.
export type Mover = (initial_values: { { number } }) -> Curve
--- A function that calculates the displacement, velocity, acceleration, etc. of a curve at a specific time.
export type Curve = (time_elapsed: number) -> { { number } }

export type Motion<T> = {
	set_derivative: (self: Motion<T>, degree: number, value: T) -> (),
	set_position: (self: Motion<T>, position: T) -> (),
	set_velocity: (self: Motion<T>, velocity: T) -> (),
	set_acceleration: (self: Motion<T>, acceleration: T) -> (),

	get_derivative: (self: Motion<T>, degree: number) -> T,
	get_velocity: (self: Motion<T>) -> T,
	get_acceleration: (self: Motion<T>) -> T,

	impulse_velocity: (self: Motion<T>, delta_velocity: T) -> (),

	is_settled: (self: Motion<T>) -> boolean,
} & state.StateNode<T>
export type MotionConstructor = <T>(
	scope: memory.Scope,
	mover: state.UsedAs<Mover>,
	compositor: composition.Compositor<T>,
	initial_values: { T }?
) -> Motion<T>

export type WithGoal = <T>(
	scope: memory.Scope,
	transition: Transition,
	goal: state.UsedAs<T>,
	compositor: composition.Compositor<T>
) -> state.Computed<T>

return nil
