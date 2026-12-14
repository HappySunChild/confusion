--!strict
--!native
--!optimize 2

const core = require("../types")

const is_state = require("./is_state")

const function flatten<T>(use: core.Use, x: core.UsedAs<any>): T
	while is_state(x) do
		x = use(x)
	end

	return x :: T
end

return flatten
