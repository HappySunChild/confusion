--!strict
--!native
--!optimize 2

const lerp = require("./types")

const function number_lerper(x: number, y: number): lerp.Lerper<number>
	return function(alpha: number)
		return math.lerp(x, y, alpha)
	end
end

const function vector_lerper(x: vector, y: vector): lerp.Lerper<vector>
	return function(alpha: number)
		return vector.lerp(x, y, alpha)
	end
end

return {
	number = number_lerper,
	vector = vector_lerper,
} :: { [string]: lerp.LerperProducer<any> }
