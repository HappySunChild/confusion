--!strict
--!native
--!optimize 2

const HALF_PI = math.pi / 2

const function linear(x: number): ...number
	return x, 1
end

const function constant(x: number): ...number
	return 1
end

const function quad_out(x: number): ...number
	return 1 - (1 - x) ^ 2, 2 * (1 - x), -2
end

const function quad_in(x: number): ...number
	return x ^ 2, 2 * x, 2
end

const function quad_inout(x: number): ...number
	if x < 0.5 then
		return 2 * x ^ 2, 4 * x, 4
	end

	return 1 - (-2 * x + 2) ^ 2 / 2, 4 - 4 * x, -4
end

const function cubic_out(x: number): ...number
	return 1 - (1 - x) ^ 3, 3 * (1 - x) ^ 2, -6 * (1 - x), 6
end

const function cubic_in(x: number): ...number
	return x ^ 3, 3 * x ^ 2, 6 * x, 6
end

const function cubic_inout(x: number): ...number
	if x < 0.5 then
		return 4 * x ^ 3, 12 * x ^ 2, 24 * x, 24
	end

	return 1 - (-2 * x + 2) ^ 3 / 2, 12 * (1 - x) ^ 2, -24 * (1 - x), 24
end

const function quart_out(x: number): ...number
	return 1 - (1 - x) ^ 4, 4 * (1 - x) ^ 3, -12 * (1 - x) ^ 2, 24 * (1 - x), -24
end

const function quart_in(x: number): ...number
	return x ^ 4, 4 * x ^ 3, 12 * x ^ 2, 24 * x, 24
end

const function quart_inout(x: number): ...number
	if x < 0.5 then
		return 8 * x ^ 4, 32 * x ^ 3, 96 * x ^ 2, 192 * x, 192
	end

	return 1 - (-2 * x + 2) ^ 4 / 2, 32 * (1 - x) ^ 3, -96 * (1 - x) ^ 2, 192 * (1 - x), -192
end

const function quint_out(x: number): ...number
	return 1 - (1 - x) ^ 5, 5 * (1 - x) ^ 4, -20 * (1 - x) ^ 3, 60 * (1 - x) ^ 2, -120 * (1 - x), 120
end

const function quint_in(x: number): ...number
	return x ^ 5, 5 * x ^ 4, 20 * x ^ 3, 60 * x ^ 2, 120 * x, 120
end

const function quint_inout(x: number): ...number
	return 1 - (1 - x) ^ 5, 5 * (1 - x) ^ 4, -20 * (1 - x) ^ 3, 60 * (1 - x) ^ 2, -120 * (1 - x), 120
end

const function sine_out(x: number): ...number
	return math.sin(x * HALF_PI),
		HALF_PI * math.cos(x * HALF_PI),
		0.25 * math.pi ^ 2 * -math.sin(x * HALF_PI),
		0.125 * math.pi ^ 3 * -math.cos(x * HALF_PI),
		0.0625 * math.pi ^ 4 * math.sin(x * HALF_PI),
		0.03125 * math.pi ^ 5 * math.cos(x * HALF_PI),
		0.015625 * math.pi ^ 6 * -math.sin(x * HALF_PI)
end

const function sine_in(x: number): ...number
	return 1 - math.cos(x * HALF_PI),
		HALF_PI * math.sin(x * HALF_PI),
		0.25 * math.pi ^ 2 * math.cos(x * HALF_PI),
		0.125 * math.pi ^ 3 * -math.sin(x * HALF_PI),
		0.0625 * math.pi ^ 4 * -math.cos(x * HALF_PI),
		0.03125 * math.pi ^ 5 * math.sin(x * HALF_PI),
		0.015625 * math.pi ^ 6 * math.cos(x * HALF_PI)
end

const function sine_inout(x: number): ...number
	return -(math.cos(x * math.pi) - 1) / 2,
		HALF_PI * math.sin(x * math.pi),
		0.5 * math.pi ^ 2 * math.cos(x * math.pi),
		0.5 * math.pi ^ 3 * -math.sin(x * math.pi),
		0.5 * math.pi ^ 4 * -math.cos(x * math.pi),
		0.5 * math.pi ^ 5 * math.sin(x * math.pi),
		0.5 * math.pi ^ 6 * math.cos(x * math.pi)
end

const function exponential_out(x: number): ...number
	return 1 - 2 ^ (-10 * x),
		2 ^ (1 - 10 * x) * math.log(32),
		-4 ^ (1 - 5 * x) * math.log(32) ^ 2,
		5 * 4 ^ (1 - 5 * x) * math.log(4) * math.log(32) ^ 2,
		-25 * 4 ^ (1 - 5 * x) * math.log(4) ^ 2 * math.log(32) ^ 2,
		125 * 4 ^ (1 - 5 * x) * math.log(4) ^ 3 * math.log(32) ^ 2,
		-625 * 4 ^ (1 - 5 * x) * math.log(4) ^ 4 * math.log(32) ^ 2,
		3125 * 4 ^ (1 - 5 * x) * math.log(4) ^ 5 * math.log(32) ^ 2,
		-15625 * 4 ^ (1 - 5 * x) * math.log(4) ^ 6 * math.log(32) ^ 2
end

const function exponential_in(x: number): ...number
	return 2 ^ (10 * x - 10),
		2 ^ (10 * x - 9) * math.log(32),
		4 ^ (5 * x - 4) * math.log(32) ^ 2,
		5 * 4 ^ (5 * x - 4) * math.log(4) * math.log(32) ^ 2,
		25 * 4 ^ (5 * x - 4) * math.log(2) ^ 2 * math.log(32) ^ 2,
		125 * 4 ^ (5 * x - 4) * math.log(2) ^ 3 * math.log(32) ^ 2,
		625 * 4 ^ (5 * x - 4) * math.log(2) ^ 4 * math.log(32) ^ 2,
		3125 * 4 ^ (5 * x - 4) * math.log(2) ^ 5 * math.log(32) ^ 2,
		15625 * 4 ^ (5 * x - 4) * math.log(2) ^ 6 * math.log(32) ^ 2
end

const function exponential_inout(x: number): ...number
	if x < 0.5 then
		return 2 ^ (20 * x - 10) / 2,
			2 ^ (20 * x - 9) * math.log(32),
			2 ^ (20 * x - 7) * math.log(32) ^ 2,
			32 ^ (4 * x - 1) * math.log(32) ^ 3,
			2 ^ (20 * x - 3) * math.log(32) ^ 4,
			2 ^ (20 * x - 1) * math.log(32) ^ 5,
			2 ^ (20 * x + 1) * math.log(32) ^ 6,
			2 ^ (20 * x + 3) * math.log(32) ^ 7,
			32 ^ (4 * x + 1) * math.log(32) ^ 8
	end

	return (2 - 2 ^ (-20 * x + 10)) / 2,
		2 ^ (11 - 20 * x) * math.log(32),
		-2 ^ (13 - 20 * x) * math.log(32) ^ 2,
		32 ^ (3 - 4 * x) * math.log(32) ^ 3,
		-2 ^ (17 - 20 * x) * math.log(32) ^ 4,
		2 ^ (19 - 20 * x) * math.log(32) ^ 5,
		-2 ^ (21 - 20 * x) * math.log(32) ^ 6,
		2 ^ (23 - 20 * x) * math.log(32) ^ 7,
		-2 ^ (25 - 20 * x) * math.log(32) ^ 8
end

const function circular_out(x: number): ...number
	return (-x * (x - 2)) ^ 0.5,
		(1 - x) / (-x * (x - 2)) ^ 0.5,
		-1 / (-x * (x - 2)) ^ 1.5,
		(3 - 3 * x) / (-x * (x - 2)) ^ 2.5,
		(15 - 24 * x + 12 * x ^ 2) / (-x * (x - 2)) ^ 3.5,
		(-105 + 225 * x - 180 * x ^ 2 + 60 * x ^ 3) / (-x * (x - 2)) ^ 4.5,
		(-945 + 2520 * x - 2700 * x ^ 2 + 1440 * x ^ 3 - 360 * x ^ 4) / (-x * (x - 2)) ^ 5.5
end

const function circular_in(x: number): ...number
	return 1 - math.sqrt(1 - x ^ 2),
		x / math.sqrt(1 - x ^ 2),
		1 / (1 - x ^ 2) ^ 1.5,
		(3 * x) / (1 - x ^ 2) ^ 2.5,
		3 * (4 * x ^ 2 + 1) / (1 - x ^ 2) ^ 3.5,
		15 * x * (4 * x ^ 2 + 3) / (1 - x ^ 2) ^ 4.5,
		45 * (8 * x ^ 4 + 12 * x ^ 2 + 1) / (1 - x ^ 2) ^ 5.5
end

const function circular_inout(x: number): ...number
	if x < 0.5 then
		const den_base1 = (1 - 4 * x ^ 2)

		return -math.sqrt(1 - (2 * x) ^ 2) / 2 - 0.5,
			(2 * x) / den_base1 ^ 0.5,
			2 / den_base1 ^ 1.5,
			(24 * x) / den_base1 ^ 2.5,
			24 * (16 * x ^ 2 + 1) / den_base1 ^ 3.5,
			480 * (16 * x ^ 2 + 3) / den_base1 ^ 4.5,
			1440 * (128 * x ^ 4 + 48 * x ^ 2 + 1) / den_base1 ^ 5.5
	end

	const den_base2 = -4 * x ^ 2 + 8 * x - 3

	return (math.sqrt(1 - (-2 * x + 2) ^ 2) + 1) / 2,
		(2 - 2 * x) / den_base2 ^ 0.5,
		-2 / den_base2 ^ 1.5,
		(24 - 24 * x) / den_base2 ^ 2.5,
		-24 * (16 * x ^ 2 - 32 * x + 17) / den_base2 ^ 3.5,
		-480 * (x - 1) * (16 * x ^ 2 - 32 * x + 19) / den_base2 ^ 4.5,
		-1440 * (128 * x ^ 4 - 512 * x ^ 3 + 816 * x ^ 2 - 608 * x + 177) / den_base2 ^ 5.5
end

const function back_out(x: number): ...number
	return 1 + 1.70158 * (x - 1) ^ 2 + 2.70158 * (x - 1) ^ 3,
		3.40316 * (x - 1) + 8.10474 * (x - 1) ^ 2,
		3.40316 + 16.20948 * (x - 1),
		16.20948
end

const function back_in(x: number): ...number
	return 2.70158 * x ^ 3 - 1.70158 * x ^ 2, x * (8.10474 * x - 3.40316), 16.20948 * x - 3.40316, 16.20948
end

const function back_inout(x: number): ...number -- this needs to be fixed, see tweens/easing_styles.luau
	if x < 0.5 then
		return ((2 * x) ^ 2 * (5.05 * x - 1.525)) / 2, x * (30.3 * x - 6.1), 60.6 * x - 6.1, 60.6
	end

	return ((2 * x - 2) ^ 2 * (2.525 * (2 * x - 2) + 1.525) + 2) / 2,
		30.3 * x ^ 2 - 54.5 * x + 24.2,
		60.6 * x - 54.5,
		60.6
end

const function elastic_out(x: number): ...number
	const theta = 20 * math.pi * x / 3
	return 1 - 2 ^ (-10 * x) * math.cos(theta),
		5 / 3 * 2 ^ (1 - 10 * x) * (math.cos(theta) * math.log(8) + math.sin(theta) * math.tau),
		25
			/ 9
			* 4 ^ (1 - 5 * x)
			* (math.cos(theta) * (4 * math.pi ^ 2 - math.log(8) ^ 2) - math.sin(theta) * math.tau * math.log(64)),
		125
			/ 27
			* 4 ^ (1 - 5 * x)
			* (
				math.cos(theta) * (-72 * math.pi ^ 2 * math.log(2) + 54 * math.log(2) ^ 3)
				+ math.sin(theta) * 4 * math.pi * (-4 * math.pi ^ 2 + 27 * math.log(2) ^ 2)
			),
		625
			/ 81
			* 4 ^ (2 - 5 * x)
			* (
				math.cos(theta) * (-16 * math.pi ^ 4 + 216 * math.pi ^ 2 * math.log(2) ^ 2 - 81 * math.log(2) ^ 4)
				+ math.sin(theta) * 24 * math.pi * math.log(2) * (4 * math.pi ^ 2 - 9 * math.log(2) ^ 2)
			),
		3125
			/ 243
			* 4 ^ (2 - 5 * x)
			* (
				math.cos(theta)
					* 6
					* math.log(2)
					* (80 * math.pi ^ 4 - 360 * math.pi ^ 2 * math.log(2) ^ 2 + 81 * math.log(2) ^ 4)
				+ math.sin(theta)
					* 4
					* math.pi
					* (16 * math.pi ^ 4 - 360 * math.pi ^ 2 - math.log(2) ^ 2 + 405 * math.log(2) ^ 4)
			)
end

const function elastic_in(x: number): ...number
	const theta = 121 * math.pi * x / 18
	return -2 ^ (10 * (x - 1)) * math.sin(math.pi * (121 * x - 126) / 18),
		1 / 9 * 2 ^ (10 * x - 11) * (121 * math.pi * math.cos(theta) + 180 * math.log(2) * math.sin(theta)),
		1
			/ 81
			* 4 ^ (5 * x - 6)
			* (
				(32400 * math.log(2) ^ 2 - 14641 * math.pi ^ 2) * math.sin(theta)
				+ 43560 * math.pi * math.log(2) * math.cos(theta)
			),
		1
			/ 729
			* 2 ^ (10 * x - 13)
			* (
				90 * (32400 * math.log(2) ^ 2 * math.log(4) - 14641 * math.pi ^ 2 * math.log(64)) * math.sin(theta)
				- 121 * (14641 * math.pi ^ 3 - 32400 * math.pi * math.log(2) * math.log(8)) * math.cos(theta)
			),
		1
			/ 6561
			* 4 ^ (5 * x - 7)
			* (
				(
						214358881 * math.pi ^ 4
						+ 524880000 * math.log(2) ^ 3 * math.log(4)
						- 237184200 * math.pi ^ 2 * math.log(2) * math.log(4096)
					)
					* math.sin(theta)
				- 10890
					* math.pi
					* (14641 * math.pi ^ 2 - 32400 * math.log(2) ^ 2)
					* math.log(256)
					* math.cos(theta)
			),
		1
			/ 59049
			* 32 ^ (2 * x - 3)
			* (
				90
					* (524880000 * math.log(2) ^ 3 * math.log(4) ^ 2 + 214358881 * math.pi ^ 4 * math.log(1024) - 237184200 * math.pi ^ 2 * math.log(
						2
					) * math.log(4) * math.log(1048576))
					* math.sin(theta)
				+ 121
					* (214358881 * math.pi ^ 5 + 262449999 * math.pi * math.log(2) ^ 2 * math.log(4) * math.log(1024) - 118592100 * math.pi ^ 3 * math.log(
						4
					) * math.log(1048576))
					* math.cos(theta)
			)
end

const function elastic_inout(x: number): ...number
	if x < 0.5 then
		const theta = (82 * math.pi * x + math.pi) / 6

		return -2 ^ (20 * x - 11) * math.sin(math.pi / 3 * (41 * x - 22)),
			1 / 3 * 2 ^ (20 * x - 11) * (41 * math.pi * math.sin(theta) - 60 * math.log(2) * math.cos(theta)),
			1
				/ 9
				* 2 ^ (20 * x - 11)
				* (
					4920 * math.pi * math.log(2) * math.sin(theta)
					+ (1682 * math.pi ^ 2 - 3500 * math.log(2) ^ 2) * math.cos(theta)
				),
			1 / 27 * 2 ^ (20 * x - 11) * (41 * math.pi * (10800 * math.log(2) ^ 2 - 1681 * math.pi ^ 2) * math.sin(
				theta
			) + 180 * (1681 * math.pi ^ 2 * math.log(2) - 1200 * math.log(2) ^ 3) * math.cos(theta)),
			1
				/ 81
				* 2 ^ (20 * x - 11)
				* (
					(-2825761 * math.pi ^ 4 - 12960000 * math.log(2) ^ 4 + 36309600 * math.pi * math.log(2) ^ 2)
						* math.cos(theta)
					- 9840 * math.pi * math.log(2) * (1681 * math.pi ^ 2 - 3600 * math.log(2) ^ 2) * math.sin(theta)
				),
			1
				/ 243
				* 2 ^ (20 * x - 11)
				* (
					41
						* math.pi
						* (2825761 * math.pi ^ 4 + 64800000 * math.log(2) ^ 4 - 60516000 * math.pi ^ 2 * math.log(2) ^ 2)
						* math.sin(theta)
					- 300
						* (2592000 * math.log(2) ^ 5 - 12103200 * math.pi ^ 2 * math.log(2) ^ 3 + 2825761 * math.pi ^ 4 * math.log(
							2
						))
						* math.cos(theta)
				)
	end

	const theta = 13 * math.pi * x

	return 1 - 2 ^ (-20 * x + 9) * math.sin(math.pi / 3 * (39 * x - 18)),
		2 ^ (-20 * x + 9) * (20 * math.log(2) * math.sin(theta) - 13 * math.pi * math.cos(theta)),
		2 ^ (-20 * x + 9)
			* (
				(169 * math.pi ^ 2 - 400 * math.log(2) ^ 2) * math.sin(theta)
				+ 520 * math.pi * math.log(2) * math.cos(theta)
			),
		2 ^ (-20 * x + 9)
			* (
				20 * math.log(2) * (400 * math.log(2) ^ 2 - 507 * math.pi ^ 2) * math.sin(theta)
				+ 13 * (169 * math.pi ^ 3 - 1200 * math.pi * math.log(2) ^ 2) * math.cos(theta)
			),
		-2 ^ (-20 * x + 9)
			* (
				(28561 * math.pi ^ 4 + 160000 * math.log(2) ^ 4 - 405600 * math.pi ^ 2 * math.log(2) ^ 2)
					* math.sin(theta)
				+ 1040 * (169 * math.pi ^ 3 * math.log(2) - 400 * math.pi * math.log(2) ^ 3) * math.cos(theta)
			),
		2 ^ (-20 * x + 9)
			* (
				100
					* math.log(2)
					* (28561 * math.pi ^ 4 + 32000 * math.log(2) ^ 4 - 135200 * math.pi ^ 2 * math.log(2) ^ 2)
					* math.sin(theta)
				- 13
					* (28561 * math.pi ^ 5 + 800000 * math.pi * math.log(2) ^ 4 - 676000 * math.pi ^ 3 * math.log(2) ^ 2)
					* math.cos(theta)
			),
		2 ^ (-20 * x + 9)
			* (
				(
						4826809 * math.pi ^ 6
						- 64000000 * math.log(2) ^ 6
						+ 405600000 * math.pi ^ 2 * math.log(2) ^ 4
						- 171366000 * math.pi ^ 4 * math.log(2) ^ 2
					)
					* math.sin(theta)
				+ 520
					* (480000 * math.pi * math.log(2) ^ 5 - 676000 * math.pi ^ 3 * math.log(2) ^ 3 + 85683 * math.pi ^ 5 * math.log(
						2
					))
					* math.cos(theta)
			)
end

const function bounce_out(x: number): ...number
	if x < 4 / 11 then
		return 121 / 16 * x ^ 2, 121 / 8 * x, 121 / 8
	elseif x < 8 / 11 then
		return 121 / 16 * (x - 6 / 11) ^ 2 + 3 / 4, 121 / 8 * (x - 6 / 11), 121 / 8
	elseif x < 10 / 11 then
		return 121 / 16 * (x - 9 / 11) ^ 2 + 15 / 16, 121 / 8 * (x - 9 / 11), 121 / 8
	end

	return 121 / 16 * (x - 21 / 22) ^ 2 + 63 / 64, 121 / 8 * (x - 21 / 22), 121 / 8
end

const function bounce_in(x: number): ...number
	if x < 1 / 11 then
		return 1 / 64 - 121 / 16 * (x - 1 / 22) ^ 2, -11 / 16 * (22 * x - 1), -121 / 8
	elseif x < 3 / 11 then
		return 1 / 16 - 121 / 16 * (x - 2 / 11) ^ 2, -11 / 8 * (11 * x - 2), -121 / 8
	elseif x < 7 / 11 then
		return 1 / 4 - 121 / 16 * (x - 5 / 11) ^ 2, -11 / 8 * (11 * x - 5), -121 / 8
	end

	return 1 - 121 / 16 * (x - 1) ^ 2, -121 / 8 * (x - 1), -121 / 8
end

const function bounce_inout(x: number): ...number
	if x < 0.5 then
		const a, b, c = bounce_in(1 - 2 * x)
		return (1 - a) / 2, (1 - b) / 2, (1 - c) / 2
	end

	const a, b, c = bounce_out(2 * x - 1)
	return (1 + a) / 2, (1 + b) / 2, (1 + c) / 2
end

return {
	linear = linear,
	constant = constant,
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
	sine_out = sine_out,
	sine_in = sine_in,
	sine_inout = sine_inout,
	exponential_out = exponential_out,
	exponential_in = exponential_in,
	exponential_inout = exponential_inout,
	circular_out = circular_out,
	circular_in = circular_in,
	circular_inout = circular_inout,
	back_out = back_out,
	back_in = back_in,
	back_inout = back_inout,
	elastic_out = elastic_out,
	elastic_in = elastic_in,
	elastic_inout = elastic_inout,
	bounce_out = bounce_out,
	bounce_in = bounce_in,
	bounce_inout = bounce_inout,
}
