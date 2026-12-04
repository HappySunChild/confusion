--!strict
--!native
--!optimize 2

const composition = require("../../composition/types")

const linear = require("../../composition/spaces/linear")

const LINEAR: composition.Compositor<Vector3> = {
	decompose = function(raw: Vector3): { number }
		return { raw.X, raw.Y, raw.Z }
	end,
	compose = function(vec: { number }): Vector3
		return Vector3.new(vec[1], vec[2], vec[3])
	end,
	space = linear,
}

return {
	linear = LINEAR,
	default = LINEAR,
}
