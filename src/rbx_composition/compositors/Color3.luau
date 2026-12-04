--!strict
--!native
--!optimize 2

const composition = require("../../composition/types")

const colour = require("../../colour/colour")
const srgb_to_linear, linear_to_srgb = colour.srgb_to_linear, colour.linear_to_srgb
const srgb_to_oklab, oklab_to_srgb = colour.srgb_to_oklab, colour.oklab_to_srgb

const Roblox = require("../../colour/Roblox")
const vector_to_Color3, Color3_to_vector = Roblox.vector_to_Color3, Roblox.Color3_to_vector

const linear = require("../../composition/spaces/linear")

const GAMMA: composition.Compositor<Color3> = {
	decompose = function(raw: Color3): { number }
		return { raw.R, raw.G, raw.B }
	end,
	compose = function(vec: { number }): Color3
		return Color3.new(vec[1], vec[2], vec[3])
	end,
	space = linear,
}

const LINEAR: composition.Compositor<Color3> = {
	decompose = function(raw: Color3): { number }
		const linear = srgb_to_linear(Color3_to_vector(raw))
		return { linear.x, linear.y, linear.z }
	end,
	compose = function(vec: { number }): Color3
		const srgb = linear_to_srgb(vector.create(vec[1], vec[2], vec[3]))
		return vector_to_Color3(srgb)
	end,
	space = linear,
}

const OKLAB: composition.Compositor<Color3> = {
	decompose = function(raw: Color3): { number }
		const oklab = srgb_to_oklab(Color3_to_vector(raw))
		return { oklab.x, oklab.y, oklab.z }
	end,
	compose = function(vec: { number }): Color3
		const srgb = oklab_to_srgb(vector.create(vec[1], vec[2], vec[3]))
		return vector_to_Color3(srgb)
	end,
	space = linear,
}

return {
	gamma = GAMMA,
	linear = LINEAR,
	oklab = OKLAB,

	default = GAMMA,
}
