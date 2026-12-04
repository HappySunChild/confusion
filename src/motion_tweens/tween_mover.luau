--!strict
--!native
--!optimize 2

const composition = require("../composition/types")
const motion = require("../motion/types")
const motion_tweens = require("./types")

const function tween_mover(tween_info: motion_tweens.DifferentialTweenInfo): motion.Transition
	const easing_style = tween_info.easing
	const delay_time = tween_info.delay_time
	const tween_time = tween_info.time
	const reverses = tween_info.reverses
	const repeat_count = math.round(tween_info.repeat_count)

	local tween_duration = tween_time + delay_time

	if reverses then
		tween_duration += tween_time
	end

	const cycle_duration = tween_duration
	const inverse_cycle_duration = 1 / cycle_duration

	tween_duration *= repeat_count + 1

	if repeat_count < 0 then
		tween_duration = math.huge
	end

	return function(goal_position: { number }, space: composition.Space): motion.Mover
		const dimension = #goal_position
		const to_displacement, to_position = space.to_displacement, space.to_position

		return function(initial_values: { { number } }): motion.Curve
			const initial_displacement = to_displacement(initial_values[1], goal_position)

			return function(time_elapsed: number): { { number } }
				if time_elapsed <= 0 then
					return { initial_values[1] }
				elseif time_elapsed >= tween_duration then
					return { goal_position }
				end

				const cycle_time = time_elapsed % cycle_duration
				local alpha = 0

				if cycle_time >= delay_time then
					alpha = (cycle_time - delay_time) / tween_time

					if alpha > 1 then
						alpha = 2 - alpha
					end
				end

				const sample_jet = { easing_style(alpha) }
				const output = {}

				for derivative, component in sample_jet do
					const differential = table.create(dimension, 0)
					const derivative_coeff = inverse_cycle_duration ^ (derivative - 1)

					for index = 1, dimension do
						const height = initial_displacement[index]

						differential[index] = component * -height * derivative_coeff
							+ if derivative == 1 then height else 0
					end

					output[derivative] = differential
				end

				output[1] = to_position(output[1], goal_position)

				return output
			end
		end
	end
end

return tween_mover
