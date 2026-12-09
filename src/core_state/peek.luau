--!strict
--!native
--!optimize 2

const state = require("./types")

const evaluate_node = require("../core_graph/evaluate_node")
const is_state = require("./is_state")

const function peek<T>(x: state.UsedAs<T>): T
	-- should peek error with use_after_destroy on invalid objects?
	if is_state(x) then
		evaluate_node(x :: state.StateNode<T>)

		return (x :: state.StateNode<T>).cached_value
	end

	return x :: T
end

return peek
