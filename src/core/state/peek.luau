--!strict
--!native
--!optimize 2

const core = require("../types")

const cast_to_state = require("./cast_to_state")
const evaluate = require("@core_graph/evaluate")

const function peek<T>(x: core.UsedAs<T>): T
	-- should peek error with use_after_destroy on invalid objects?
	if cast_to_state(x) ~= nil then
		evaluate(x :: core.StateNode<T>)

		return (x :: core.StateNode<T>).cached_value
	end

	return x :: T
end

return peek
