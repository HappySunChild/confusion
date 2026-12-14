--!strict
--!native
--!optimize 2

const core = require("../types")

const evaluate = require("@core_graph/evaluate")
const is_state = require("./is_state")

const function peek<T>(x: core.UsedAs<T>): T
	-- should peek error with use_after_destroy on invalid objects?
	if is_state(x) then
		evaluate(x :: core.StateNode<T>)

		return (x :: core.StateNode<T>).cached_value
	end

	return x :: T
end

return peek
