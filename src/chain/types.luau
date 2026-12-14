--!strict

const core = require("@core/types")
const iter_for = require("@iter_for/types")
const tweens = require("@motion_tweens/types")

export type Chain<S, T> = {
	type: "Chain",

	latent: T,

	map: <O>(Chain<S, T>, processor: (value: T, use: core.Use, scope: core.Scope<S>) -> O) -> Chain<S, T>,
	modify: <O>(Chain<S, T>, processor: (scope: core.Scope<S>, latent: T) -> O) -> Chain<S, T>,

	spring: (Chain<S, T>, speed: core.UsedAs<number>?, damping: core.UsedAs<number>?) -> Chain<S, T>,
	tween: (Chain<S, T>, info: core.UsedAs<tweens.TweenInfo>) -> Chain<S, T>,

	for_pairs: <IK, IV, OK, OV>(
		Chain<S, T>,
		processor: iter_for.ForPairsProcessor<S, IK, IV, OK, OV>
	) -> Chain<S, T>,
	for_values: <IK, IV, OV>(Chain<S, T>, processor: iter_for.ForValuesProcessor<S, IV, OV>) -> Chain<S, T>,
	for_keys: <IK, IV, OK>(Chain<S, T>, processor: iter_for.ForKeysProcessor<S, IK, OK>) -> Chain<S, T>,
}

export type ChainConstructor = <S, T>(scope: core.Scope<S>, initial_value: core.UsedAs<T>) -> Chain<S, T>

return nil
