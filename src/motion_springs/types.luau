--!strict

const core = require("@core/types")
const motion = require("@motion/types")

export type SpringConstructor = <T>(
	scope: core.Scope,
	goal: core.UsedAs<T>,
	speed: core.UsedAs<number>?,
	damping: core.UsedAs<number>?
) -> motion.Motion<T>

return {
	unknown_packing_datatype = "Unable to pack value of unknown type '{type}'; returning nil.",
	unknown_unpacking_datatype = "Unable to unpack value of unknown type '{type}'; returning empty array.",
}
