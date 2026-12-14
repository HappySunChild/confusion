--!strict
--!native
--!optimize 2

const core = require("@core/types")
const iter = require("@iter/types")
const iter_for = require("./types")

const Iter = require("@iter/Iter")

const ComputedPair = require("./ComputedPair")
const ForDisassembly = require("./ForDisassembly")

const function ForValues<S, IK, IV, OV>(
	scope: core.Scope<S>,
	input_table: core.UsedAs<{ [IK]: IV }>,
	processor: iter_for.ForValuesProcessor<S, IV, OV>
): iter.Iter<IK, OV> | { [IK]: OV }
	const augmented_processor = function(use: core.Use, scope: core.Scope<S>, input_key: IK, input_value: IV)
		const new_value = processor(use, scope, input_value)

		return input_key, new_value
	end

	const augmented_constructor = function(scope: core.Scope<S>, initial_key: IK, initial_value: IV)
		return ComputedPair(
			scope,
			initial_key,
			initial_value,
			true, -- ignore key invalidations
			false,
			augmented_processor
		)
	end

	return Iter(scope, ForDisassembly(scope, input_table, augmented_constructor))
end

return ForValues
