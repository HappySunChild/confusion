--!strict
--!native
--!optimize 2

const core = require("@core/types")
const iter = require("@iter/types")

export type RangePair<T> = {
	input_index: number,
} & core.StateNode<T?>

export type RangeDisassemblyProcessor<S, T> = (use: core.Use, scope: core.Scope<S>, index: number) -> T
export type ForRangeConstructor = <S, T>(
	scope: core.Scope<S>,
	start: core.UsedAs<number>,
	finish: core.UsedAs<number>,
	processor: RangeDisassemblyProcessor<S, T>,
	step: core.UsedAs<number>?
) -> iter.Iter<number, T>

return nil
