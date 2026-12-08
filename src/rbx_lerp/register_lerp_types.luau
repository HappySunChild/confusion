--!strict
--!native
--!optimize 2

const lerp = require("../lerp/types")

const colour = require("../colour/colour")
const srgb_to_oklab, oklab_to_srgb = colour.srgb_to_oklab, colour.oklab_to_srgb
const lerp_srgb_as_oklab = colour.lerp_srgb_as_oklab

const Roblox = require("../colour/Roblox")
const Color3_to_vector, vector_to_Color3 = Roblox.Color3_to_vector, Roblox.vector_to_Color3

const lerp_functions = require("../lerp/lerp_functions")

const _cframe_lerp = CFrame.identity.Lerp
const _vector2_lerp = Vector2.zero.Lerp
const _vector3_lerp = Vector3.zero.Lerp
const _udim2_lerp = UDim2.new().Lerp

const function CFrame_lerper(x: CFrame, y: CFrame): lerp.Lerper<CFrame>
	return function(alpha: number): CFrame
		return _cframe_lerp(x, y, alpha)
	end
end

const function Color3_lerper(x: Color3, y: Color3): lerp.Lerper<Color3>
	const x_oklab = srgb_to_oklab(Color3_to_vector(x))
	const y_oklab = srgb_to_oklab(Color3_to_vector(y))

	return function(alpha: number): Color3
		return vector_to_Color3(oklab_to_srgb(vector.lerp(x_oklab, y_oklab, alpha)))
	end
end

const function ColorSequence_lerper(x: ColorSequence, y: ColorSequence): lerp.Lerper<ColorSequence>
	const x_keypoints = x.Keypoints
	const y_keypoints = y.Keypoints

	if #x_keypoints == #y_keypoints then
		return function(alpha: number): ColorSequence
			return if alpha < 0.5 then x else y
		end
	end

	const interpolated_keypoints = table.create(#x_keypoints) :: { ColorSequenceKeypoint }

	return function(alpha: number): ColorSequence
		for index = 1, #x_keypoints do
			const x_keypoint, y_keypoint = x_keypoints[index], y_keypoints[index]

			interpolated_keypoints[index] = ColorSequenceKeypoint.new(
				math.lerp(x_keypoint.Time, y_keypoint.Time, alpha),
				vector_to_Color3(
					lerp_srgb_as_oklab(
						Color3_to_vector(x_keypoint.Value),
						Color3_to_vector(y_keypoint.Value),
						alpha,
						true
					)
				)
			)
		end

		return ColorSequence.new(interpolated_keypoints)
	end
end

const function ColorSequenceKeypoint_lerper(
	x: ColorSequenceKeypoint,
	y: ColorSequenceKeypoint
): lerp.Lerper<ColorSequenceKeypoint>
	return function(alpha: number): ColorSequenceKeypoint
		return ColorSequenceKeypoint.new(
			math.lerp(x.Time, y.Time, alpha),
			vector_to_Color3(lerp_srgb_as_oklab(Color3_to_vector(x.Value), Color3_to_vector(y.Value), alpha, true))
		)
	end
end

const function NumberRange_lerper(x: NumberRange, y: NumberRange): lerp.Lerper<NumberRange>
	return function(alpha: number): NumberRange
		return NumberRange.new(math.lerp(x.Min, y.Min, alpha), math.lerp(x.Max, y.Max, alpha))
	end
end

const function NumberSequence_lerper(x: NumberSequence, y: NumberSequence): lerp.Lerper<NumberSequence>
	const x_keypoints = x.Keypoints
	const y_keypoints = y.Keypoints

	if #x_keypoints ~= #y_keypoints then
		return function(alpha: number): NumberSequence
			return if alpha < 0.5 then x else y
		end
	end

	const interpolated_keypoints = table.create(#x_keypoints) :: { NumberSequenceKeypoint }

	return function(alpha: number): NumberSequence
		for index = 1, #x_keypoints do
			const x_keypoint, y_keypoint = x_keypoints[index], y_keypoints[index]

			interpolated_keypoints[index] = NumberSequenceKeypoint.new(
				math.lerp(x_keypoint.Time, y_keypoint.Time, alpha),
				math.lerp(x_keypoint.Value, y_keypoint.Value, alpha),
				math.lerp(x_keypoint.Envelope, y_keypoint.Envelope, alpha)
			)
		end

		return NumberSequence.new(interpolated_keypoints)
	end
end

const function NumberSequenceKeypoint_lerper(
	x: NumberSequenceKeypoint,
	y: NumberSequenceKeypoint
): lerp.Lerper<NumberSequenceKeypoint>
	return function(alpha: number): NumberSequenceKeypoint
		return NumberSequenceKeypoint.new(
			math.lerp(x.Time, y.Time, alpha),
			math.lerp(x.Value, y.Value, alpha),
			math.lerp(x.Envelope, y.Envelope, alpha)
		)
	end
end

const function Rect_lerper(x: Rect, y: Rect): lerp.Lerper<Rect>
	return function(alpha: number): Rect
		return Rect.new(_vector2_lerp(x.Min, y.Min, alpha), _vector2_lerp(x.Max, y.Max, alpha))
	end
end

const function UDim_lerper(x: UDim, y: UDim): lerp.Lerper<UDim>
	return function(alpha: number): UDim
		return UDim.new(math.lerp(x.Scale, y.Scale, alpha), math.lerp(x.Offset, y.Offset, alpha))
	end
end

const function UDim2_lerper(x: UDim2, y: UDim2): lerp.Lerper<UDim2>
	return function(alpha: number): UDim2
		return _udim2_lerp(x, y, alpha)
	end
end

const function Vector2_lerper(x: Vector2, y: Vector2): lerp.Lerper<Vector2>
	return function(alpha: number): Vector2
		return _vector2_lerp(x, y, alpha)
	end
end

const function Vector3_lerper(x: Vector3, y: Vector3): lerp.Lerper<Vector3>
	return function(alpha: number): Vector3
		return _vector3_lerp(x, y, alpha)
	end
end

lerp_functions.CFrame = CFrame_lerper
lerp_functions.Color3 = Color3_lerper
lerp_functions.ColorSequence = ColorSequence_lerper
lerp_functions.ColorSequenceKeypoint = ColorSequenceKeypoint_lerper
lerp_functions.NumberRange = NumberRange_lerper
lerp_functions.NumberSequence = NumberSequence_lerper
lerp_functions.NumberSequenceKeypoint = NumberSequenceKeypoint_lerper
lerp_functions.Rect = Rect_lerper
lerp_functions.UDim = UDim_lerper
lerp_functions.UDim2 = UDim2_lerper
lerp_functions.Vector2 = Vector2_lerper
lerp_functions.Vector3 = Vector3_lerper

return nil
