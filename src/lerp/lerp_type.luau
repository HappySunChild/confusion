--!strict
--!native
--!optimize 2

const lerp = require("./types")

const lerp_functions = require("./lerp_functions")

const function lerp_type<T, U>(a: T, b: U): lerp.Lerper<T | U>
	if typeof(a) ~= typeof(b) then
		return function(alpha: number)
			return if alpha < 0.5 then a else b
		end
	end

	return lerp_functions[typeof(a)](a, b)
end

return lerp_type
