--!strict

const core = require("@core/types")
const motion = require("@motion/types")

export type SpringConstructor = <T>(
	scope: core.Scope,
	goal: core.UsedAs<T>,
	speed: core.UsedAs<number>?,
	damping: core.UsedAs<number>?
) -> motion.OldMotion<T>

export type SpringMover = (damping: number, speed: number) -> motion.Transition

return nil
