--!strict

const core = require("@core/types")

export type Keyframes<T> = core.StateNode<T>
export type KeyframesConstructor = <T>(
	scope: core.Scope,
	alpha: core.UsedAs<number>,
	keyframes: { [number]: T }
) -> Keyframes<T>

return nil
