--!strict

const motion = require("../motion/types")

export type DifferentialEasingStyle = (number) -> ...number
export type DifferentialEasingStyles = {
	linear: DifferentialEasingStyle,
	constant: DifferentialEasingStyle,
	quad_out: DifferentialEasingStyle,
	quad_in: DifferentialEasingStyle,
	quad_inout: DifferentialEasingStyle,
	cubic_out: DifferentialEasingStyle,
	cubic_in: DifferentialEasingStyle,
	cubic_inout: DifferentialEasingStyle,
	quart_out: DifferentialEasingStyle,
	quart_in: DifferentialEasingStyle,
	quart_inout: DifferentialEasingStyle,
	quint_out: DifferentialEasingStyle,
	quint_in: DifferentialEasingStyle,
	quint_inout: DifferentialEasingStyle,
	sine_out: DifferentialEasingStyle,
	sine_in: DifferentialEasingStyle,
	sine_inout: DifferentialEasingStyle,
	exponential_out: DifferentialEasingStyle,
	exponential_in: DifferentialEasingStyle,
	exponential_inout: DifferentialEasingStyle,
	circular_out: DifferentialEasingStyle,
	circular_in: DifferentialEasingStyle,
	circular_inout: DifferentialEasingStyle,
	back_out: DifferentialEasingStyle,
	back_in: DifferentialEasingStyle,
	back_inout: DifferentialEasingStyle,
	elastic_out: DifferentialEasingStyle,
	elastic_in: DifferentialEasingStyle,
	elastic_inout: DifferentialEasingStyle,
	bounce_out: DifferentialEasingStyle,
	bounce_in: DifferentialEasingStyle,
	bounce_inout: DifferentialEasingStyle,
}

export type DifferentialTweenInfo = {
	type: "DifferentialTweenInfo",

	time: number,
	easing: DifferentialEasingStyle,
	repeat_count: number,
	reverses: boolean,
	delay_time: number,
}
export type DifferentialTweenInfoConstructor = (
	time: number?,
	easing: DifferentialEasingStyle?,
	repeat_count: number?,
	reverses: boolean?,
	delay_time: number?
) -> DifferentialTweenInfo

export type TweenMover = (tween_info: DifferentialTweenInfo) -> motion.Transition

return nil
