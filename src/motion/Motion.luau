--!strict
--!native
--!optimize 2

const chrono = require("../chrono/types")
const memory = require("../core_memory/types")
const motion = require("./types")
const state = require("../core_state/types")

const ExternalScheduler = require("../core_external/ExternalScheduler")
const get_delta_time = ExternalScheduler.get_delta_time

const ExternalLogger = require("../core_external/ExternalLogger")
const log_warn = ExternalLogger.log_warn

const Timer = require("../chrono/Timer")
const depend = require("../core_graph/depend")
const evaluate_node = require("../core_graph/evaluate_node")
const is_similar = require("../core_state/is_similar")
const node_destructor = require("../core_graph/node_destructor")
const peek = require("../core_state/peek")
const stage_changes = require("../core_graph/stage_changes")

type Self<T> = {
	goal: state.UsedAs<T>,
	generator: state.UsedAs<motion.CurveGenerator<T>>,

	dynamics: { any },

	regenerate: boolean,

	active_goal: T,
	active_generator: motion.CurveGenerator<T>,
	active_curve: motion.AnimationCurve<T>,

	timer: chrono.Timer,
} & motion.Motion<T>

const function sync_dynamics<T>(motion_obj: Self<T>, should_sleep: boolean, output_value: T, ...: any): (T, boolean)
	const dynamics = motion_obj.dynamics

	table.clear(dynamics)

	if output_value ~= output_value then
		const goal = motion_obj.active_goal

		log_warn(motion.motion_nan_motion, { current = output_value, goal = goal })

		output_value = goal
	end

	dynamics[1] = output_value

	for i = 1, select("#", ...) do
		dynamics[i + 1] = select(i, ...)
	end

	return output_value, should_sleep
end

const CLASS_MT = table.freeze({
	__index = table.freeze({
		type = "state",
		kind = "Motion",
		timeliness = "eager",

		set_dynamic = function<T>(self: Self<T>, index: number, value: any)
			self.dynamics[index] = value
			self.regenerate = true

			stage_changes(self)
		end,
		set_dynamics = function<T>(self: Self<T>, new_dynamics: { any }, at_index: number?)
			table.move(new_dynamics, 1, #new_dynamics, at_index or 1, self.dynamics)
			self.regenerate = true

			stage_changes(self)
		end,
		get_dynamic = function<T>(self: Self<T>, index: number)
			return self.dynamics[index]
		end,
		get_dynamics = function<T>(self: Self<T>): { any }
			-- considered cloning, but i don't think it's worth it
			-- WARNING TO ANYONE USING THIS, DIRECTLY MODIFYING THE DYNAMICS TABLE
			-- IS VERY MUCH NOT RECOMMENDED, DO NOT DO IT UNLESS YOU KNOW WHAT YOU'RE DOING!!!
			return self.dynamics
		end,

		evaluate = function<T>(self: Self<T>)
			const timer = self.timer
			const goal = self.goal
			const generator = self.generator

			const new_goal = peek<<T>>(goal)

			depend(self, goal)

			-- protect against NaN goals
			if new_goal ~= new_goal then
				log_warn(motion.motion_nan_goal, { goal = new_goal })

				return false
			end

			const new_generator = peek<<motion.CurveGenerator<T>>>(generator)

			depend(self, generator)
			depend(self, timer)

			-- wake
			if new_goal ~= self.active_goal or new_generator ~= self.active_generator or self.regenerate then
				self.active_goal = new_goal
				self.active_generator = new_generator
				self.active_curve = new_generator(new_goal, unpack(self.dynamics))

				self.regenerate = false

				timer:zero()
				timer:unpause()
			end

			local elapsed = peek<<number>>(timer)

			-- fix Motions following eachother
			if elapsed == 0 then -- usually means we got a new goal/curve generator
				elapsed = get_delta_time()
			end

			const old_value = self.cached_value :: any
			const new_value, should_sleep = sync_dynamics(self, self.active_curve(elapsed))

			self.cached_value = new_value

			if should_sleep then
				timer:pause()
			end

			return not is_similar(old_value, new_value)
		end,
	}),
})

const function Motion<T>(
	scope: memory.Scope,
	goal: state.UsedAs<T>,
	curve_generator: state.UsedAs<motion.CurveGenerator<T>>
): motion.Motion<T>
	const new_motion: Self<T> = setmetatable({
		scope = scope,
		created_at = os.clock(),
		validity = "valid",
		using = {},
		users = {},
		cached_value = nil, -- this is handled by the evaluate call below, so we can just leave this nil :3

		goal = goal,
		generator = curve_generator,
		dynamics = { peek(goal) },
		regenerate = false,
		active_goal = nil,
		active_generator = nil,
		active_move = nil,
		timer = Timer(scope),
	}, CLASS_MT) :: any

	const oldest_task = node_destructor(new_motion)

	new_motion.oldest_task = oldest_task

	table.insert(scope, oldest_task)

	evaluate_node(new_motion, true)

	return new_motion
end

return Motion
