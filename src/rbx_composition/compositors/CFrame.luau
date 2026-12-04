--!strict
--!native
--!optimize 2

const composition = require("../../composition/types")

const linear = require("../../composition/spaces/linear")
const make_composite_space = require("../../composition/make_composite_space")
const quaternion = require("../spaces/quaternion")

const QUATERNION: composition.Compositor<CFrame> = {
	decompose = function(raw: CFrame): { number }
		const qx, qy, qz, qw = 0, 0, 0, 0 -- TODO: not this
		return { raw.X, raw.Y, raw.Z, qx, qy, qz, qw }
	end,
	compose = function(vec: { number }): CFrame
		return CFrame.new(vec[1], vec[2], vec[3], vec[4], vec[5], vec[6], vec[7])
	end,
	space = make_composite_space({ from = 1, to = 3, space = linear }, { from = 4, to = 7, space = quaternion }),
}

return {
	linear = QUATERNION,
	default = QUATERNION,
}
