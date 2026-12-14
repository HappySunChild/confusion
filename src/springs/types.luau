--!strict
const core = require("@core/types")

export type Spring<T> = core.StateNode<T> & {
	set_position: (self: Spring<T>, new_position: T) -> (),
	set_velocity: (self: Spring<T>, new_velocity: T) -> (),
	add_velocity: (self: Spring<T>, delta: T) -> (),
}
export type SpringConstructor = <T>(
	scope: core.Scope,
	goal: core.UsedAs<T>,
	speed: core.UsedAs<number>?,
	damping: core.UsedAs<number>?
) -> Spring<T>

return {
	unknown_packing_datatype = "Unable to pack value of unknown type '{type}'; returning nil.",
	unknown_unpacking_datatype = "Unable to unpack value of unknown type '{type}'; returning empty array.",
}
