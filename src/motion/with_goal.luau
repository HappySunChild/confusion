const composition = require("@composition/types")
const core = require("@core/types")
const motion = require("./types")

const Computed = require("../core_state/Computed")

const function with_goal<T>(
	scope: core.Scope,
	transition: motion.Transition,
	goal: core.UsedAs<T>,
	compositor: composition.Compositor<T>
): core.Computed<motion.Mover>
	const decompose, space = compositor.decompose, compositor.space

	return Computed(scope, function(use: core.Use)
		return transition(decompose(use(goal)), space)
	end)
end

return with_goal
