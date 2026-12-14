--!strict
--!native
--!optimize 2

const core = require("@core/types")
const iter = require("@iter/types")
const iter_range = require("./types")

const Iter = require("@iter/Iter")
const RangeDisassembly = require("./RangeDisassembly")

const function ForRange<S, T>(
	scope: core.Scope<S>,
	start: core.UsedAs<number>,
	finish: core.UsedAs<number>,
	processor: iter_range.RangeDisassemblyProcessor<S, T>,
	step: core.UsedAs<number>?
): iter.Iter<number, T> | { T }
	step = step or 1

	return Iter(scope, RangeDisassembly(scope, processor, start, finish, step))
end

return ForRange
