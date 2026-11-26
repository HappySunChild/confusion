--!strict
--!native
--!optimize 2

const HALF_PI = math.pi / 2

const function linear(x: number): number
	return x
end

const function constant_out(x: number): number
	return 1
end

const function constant_in(x: number): number
	return 0
end

const function constant_inout(x: number): number
	return if x < 0.5 then 0 else 1
end

const function exponential_out(x: number): number
	return if x == 1 then 1 else 1 - 2 ^ (-10 * x)
end

const function exponential_in(x: number): number
	return if x == 0 then 0 else 2 ^ (10 * x - 10)
end

const function exponential_inout(x: number): number
	return if x <= 0
		then 0
		elseif x >= 1 then 1
		else if x < 0.5 then 2 ^ (20 * x - 10) / 2 else (2 - 2 ^ (-20 * x + 10)) / 2
end

const function circular_out(x: number): number
	return math.sqrt(1 - (x - 1) ^ 2)
end

const function circular_in(x: number): number
	return 1 - math.sqrt(1 - x ^ 2)
end

const function circular_inout(x: number): number
	return if x < 0.5 then 1 - math.sqrt(1 - (2 * x) ^ 2) / 2 - 0.5 else (math.sqrt(1 - (-2 * x + 2) ^ 2) + 1) / 2
end

const function sine_out(x: number): number
	return math.sin(x * HALF_PI)
end

const function sine_in(x: number): number
	return 1 - math.cos(x * HALF_PI)
end

const function sine_inout(x: number): number
	return -(math.cos(x * math.pi) - 1) / 2
end

const function bounce_out(x: number): number
	return if x < 1 / 2.75
		then 7.5625 * x ^ 2
		elseif x < 2 / 2.75 then 7.5625 * (x - 1.5 / 2.75) ^ 2 + 0.75
		elseif x < 2.5 / 2.75 then 7.5625 * (x - 2.25 / 2.75) ^ 2 + 0.9375
		else 7.5625 * (x - 2.625 / 2.75) ^ 2 + 0.984375
end

const function bounce_in(x: number): number
	return 1 - bounce_out(1 - x)
end

const function bounce_inout(x: number): number
	return if x < 0.5 then (1 - bounce_out(1 - 2 * x)) / 2 else (1 + bounce_out(2 * x - 1)) / 2
end

const function back_out(x: number): number
	return 1 + 2 * (x - 1) ^ 3 + (x - 1) ^ 2
end

const function back_in(x: number): number
	return 2 * x ^ 3 - x ^ 2
end

const function back_inout(x: number): number
	return if x < 0.5
		then ((2 * x) ^ 2 * ((1.525 + 1) * 2 * x - 1.525)) / 2
		else ((2 * x - 2) ^ 2 * ((1.525 + 1) * (x * 2 - 2) + 1.525) + 2) / 2
end

const function elastic_out(x: number): number
	return if x <= 0
		then 0
		elseif x >= 1 then 1
		else 2 ^ (-10 * x) * math.sin((-x - (3 - x) * (0.3 / 12)) * (math.tau / 0.3)) + 1
end

const function elastic_in(x: number): number
	return if x <= 0
		then 0
		elseif x >= 1 then 1
		else -2 ^ (10 * (x - 1)) * math.sin((x - 1 - (2 + x) * (0.3 / 12)) * (math.tau / 0.3))
end

const function elastic_inout(x: number): number
	const shift = (1.5 - math.abs(x - 0.5)) * (0.3 / 6)
	return if x < 0.5
		then -2 ^ (10 * (2 * x - 1)) * math.sin((2 * x - 1 - shift) * (math.tau / 0.3)) * 0.5
		else 2 ^ (-10 * (2 * x - 1)) * math.sin((2 * x - 1 + shift) * (math.tau / 0.3)) * -0.5 + 1
end

const function quad_out(x: number): number
	return 1 - (1 - x) ^ 2
end

const function quad_in(x: number): number
	return x ^ 2
end

const function quad_inout(x: number): number
	return if x < 0.5 then 2 * x ^ 2 else 1 - (-2 * x + 2) ^ 2 / 2
end

const function cubic_out(x: number): number
	return 1 - (1 - x) ^ 3
end

const function cubic_in(x: number): number
	return x ^ 3
end

const function cubic_inout(x: number): number
	return if x < 0.5 then 4 * x ^ 3 else 1 - (-2 * x + 2) ^ 3 / 2
end

const function quart_out(x: number): number
	return 1 - (1 - x) ^ 4
end

const function quart_in(x: number): number
	return x ^ 4
end

const function quart_inout(x: number): number
	return if x < 0.5 then 8 * x ^ 4 else 1 - (-2 * x + 2) ^ 4 / 2
end

const function quint_out(x: number): number
	return 1 - (1 - x) ^ 5
end

const function quint_in(x: number): number
	return x ^ 5
end

const function quint_inout(x: number): number
	return if x < 0.5 then 16 * x ^ 5 else 1 - (-2 * x + 2) ^ 5 / 2
end

return {
	linear = linear,
	constant_out = constant_out,
	constant_in = constant_in,
	constant_inout = constant_inout,
	exponential_out = exponential_out,
	exponential_in = exponential_in,
	exponential_inout = exponential_inout,
	circular_out = circular_out,
	circular_in = circular_in,
	circular_inout = circular_inout,
	sine_out = sine_out,
	sine_in = sine_in,
	sine_inout = sine_inout,
	bounce_out = bounce_out,
	bounce_in = bounce_in,
	bounce_inout = bounce_inout,
	back_out = back_out,
	back_in = back_in,
	back_inout = back_inout,
	elastic_out = elastic_out,
	elastic_in = elastic_in,
	elastic_inout = elastic_inout,
	quad_out = quad_out,
	quad_in = quad_in,
	quad_inout = quad_inout,
	cubic_out = cubic_out,
	cubic_in = cubic_in,
	cubic_inout = cubic_inout,
	quart_out = quart_out,
	quart_in = quart_in,
	quart_inout = quart_inout,
	quint_out = quint_out,
	quint_in = quint_in,
	quint_inout = quint_inout,
}
