const state = require("./types")

const is_state = require("./is_state")

const function flatten<T>(use: state.Use, x: state.UsedAs<T>): T
	while is_state(x) do
		x = use(x)
	end

	return x :: T
end

return flatten
