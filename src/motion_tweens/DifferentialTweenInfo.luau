--!strict
--!native
--!optimize 2

const motion_tweens = require("./types")

const differential_easing_styles = require("./differential_easing_styles")

const CLASS_MT = table.freeze({
	__index = table.freeze({
		type = "DifferentialTweenInfo",
		time = 1,
		easing = differential_easing_styles.linear,
		repeat_count = 0,
		reverses = false,
		delay_time = 0,
	}),
})

const function DifferentialTweenInfo(
	time: number?,
	easing: motion_tweens.DifferentialEasingStyle?,
	repeat_count: number?,
	reverses: boolean?,
	delay_time: number?
): motion_tweens.DifferentialTweenInfo
	return setmetatable({
		time = time,
		easing = easing,
		repeat_count = repeat_count,
		reverses = reverses,
		delay_time = delay_time,
	}, CLASS_MT) :: any
end

return DifferentialTweenInfo
