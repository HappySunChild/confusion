--!strict
--!native
--!optimize 2

const composition = require("../../composition/types")

const QUATERNION: composition.Space = { -- todo: not this
	to_displacement = function() end,
	to_position = function() end,
}

return QUATERNION
