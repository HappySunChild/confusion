--!strict
--!native
--!optimize 2

const composition = require("../../composition/types")

const linear = require("../../composition/spaces/linear")

const LINEAR: composition.Compositor<Vector2> = {
	decompose = function(raw: Vector2): { number }
		return { raw.X, raw.Y }
	end,
	compose = function(vec: { number }): Vector2
		return Vector2.new(vec[1], vec[2])
	end,
	space = linear,
}

return {
	linear = LINEAR,
	default = LINEAR,
}
