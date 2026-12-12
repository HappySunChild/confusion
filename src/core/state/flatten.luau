--!strict
--!native
--!optimize 2

const core = require("../types")

const cast_to_state = require("./cast_to_state")

const function flatten<T>(use: core.Use, x: core.UsedAs<T>): T
	while cast_to_state(x) ~= nil do
		x = use(x)
	end

	return x :: T
end

return flatten
