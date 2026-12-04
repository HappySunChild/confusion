const composition = require("../composition/types")
const memory = require("../core_memory/types")
const motion = require("./types")
const state = require("../core_state/types")

const Computed = require("../core_state/Computed")

const function with_goal<T>(
	scope: memory.Scope,
	transition: motion.Transition,
	goal: state.UsedAs<T>,
	compositor: composition.Compositor<T>
): state.Computed<motion.Mover>
	const decompose, space = compositor.decompose, compositor.space

	return Computed(scope, function(use: state.Use)
		return transition(decompose(use(goal)), space)
	end)
end

return with_goal
