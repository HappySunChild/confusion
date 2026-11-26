--!strict

const memory = require("../core_memory/types")
const state = require("../core_state/types")

export type EasingStyle = (number) -> number
export type EasingStyles = {
	linear: EasingStyle,
	constant_out: EasingStyle,
	constant_in: EasingStyle,
	constant_inout: EasingStyle,
	exponential_out: EasingStyle,
	exponential_in: EasingStyle,
	exponential_inout: EasingStyle,
	circular_out: EasingStyle,
	circular_in: EasingStyle,
	circular_inout: EasingStyle,
	sine_out: EasingStyle,
	sine_in: EasingStyle,
	sine_inout: EasingStyle,
	bounce_out: EasingStyle,
	bounce_in: EasingStyle,
	bound_inout: EasingStyle,
	back_out: EasingStyle,
	back_in: EasingStyle,
	back_inout: EasingStyle,
	elastic_out: EasingStyle,
	elastic_in: EasingStyle,
	elastic_inout: EasingStyle,
	quad_out: EasingStyle,
	quad_in: EasingStyle,
	quad_inout: EasingStyle,
	cubic_out: EasingStyle,
	cubic_in: EasingStyle,
	cubic_inout: EasingStyle,
	quart_out: EasingStyle,
	quart_in: EasingStyle,
	quart_inout: EasingStyle,
	quint_out: EasingStyle,
	quint_in: EasingStyle,
	quint_inout: EasingStyle,
}

-- not to be confused with TweenInfo, this is TweenInfo. got that?
export type TweenInfo = {
	type: "TweenInfo",

	time: number,
	easing: (number) -> number,
	repeat_count: number,
	reverses: boolean,
	delay_time: number,
}
export type TweenInfoConstructor = (
	time: number?,
	easing: ((number) -> number)?,
	repeat_count: number?,
	reverses: boolean?,
	delay_time: number?
) -> TweenInfo

export type Tween<T> = state.StateNode<T>
export type TweenConstructor = <T>(
	scope: memory.Scope,
	goal: state.UsedAs<T>,
	info: state.UsedAs<TweenInfo>
) -> Tween<T>

return nil
