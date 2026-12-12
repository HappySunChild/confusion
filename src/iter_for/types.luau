--!strict

const core = require("@core/types")
const iter = require("@iter/types")

export type ComputedPair<IK, IV, OK, OV> = {
	input_key: IK?,
	input_value: IV?,

	roam_keys: boolean,
	roam_values: boolean,
} & core.StateNode<{ key: OK?, value: OV? }>

export type ForPairsProcessor<S, IK, IV, OK, OV> = (
	use: core.Use,
	scope: core.Scope<S>,
	input_key: IK,
	input_value: IV
) -> (OK, OV)
export type ForPairsConstructor = <S, IK, IV, OK, OV>(
	scope: core.Scope<S>,
	input_table: core.UsedAs<{ [IK]: IV }>,
	processor: ForPairsProcessor<S, IK, IV, OK, OV>
) -> iter.Iter<OK, OV>

export type ForKeysProcessor<S, IK, OK> = (use: core.Use, scope: core.Scope<S>, input_key: IK) -> OK
export type ForKeysConstructor = <S, IK, IV, OK>(
	scope: core.Scope<S>,
	input_table: core.UsedAs<{ [IK]: IV }>,
	processor: ForKeysProcessor<S, IK, OK>
) -> iter.Iter<OK, IV>

export type ForValuesProcessor<S, IV, OV> = (use: core.Use, scope: core.Scope<S>, input_value: IV) -> OV
export type ForValuesConstructor = <S, IK, IV, OV>(
	scope: core.Scope<S>,
	input_table: core.UsedAs<{ [IK]: IV }>,
	processor: ForValuesProcessor<S, IV, OV>
) -> iter.Iter<IK, OV>

return {
	for_key_collision = "The key '{output_key}' was returned multiple times simultaneously, which is not allowed in `For` objects.\nInput:\n\tKey: {input_key}\n\tValue: {input_value}\n\nOutput:\n\tKey: {output_key}\n\tValue: {output_value}",
}
