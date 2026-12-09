--!strict
--!native
--!optimize 2

const chrono = require("./types")
const memory = require("../core_memory/types")

const ExternalTime = require("./ExternalTime")
const depend = require("../core_graph/depend")
const node_destructor = require("../core_graph/node_destructor")
const peek = require("../core_state/peek")
const stage_changes = require("../core_graph/stage_changes")

type Self = {
	external_time: chrono.ExternalTime,
} & chrono.Timer

const CLASS_MT = table.freeze({
	__index = table.freeze({
		type = "state",
		kind = "Timer",
		timeliness = "lazy",

		unpause = function(self: Self)
			if not self.is_paused then
				return
			end

			const external_time = self.external_time
			external_time:enable()

			self.reference_point = peek<<number>>(external_time) - self.cached_value
			self.is_paused = false

			stage_changes(self)
		end,
		pause = function(self: Self)
			if self.is_paused then
				return
			end

			self.external_time:disable()
			self.is_paused = true

			stage_changes(self)
		end,
		zero = function(self: Self)
			self.reference_point = peek<<number>>(self.external_time)
			self.cached_value = 0

			stage_changes(self)
		end,

		evaluate = function(self: Self)
			if self.is_paused then
				return false
			end

			const external_time = self.external_time

			depend(self, external_time)

			const now = peek<<number>>(external_time) :: number

			const old_value = self.cached_value
			const new_value = now - self.reference_point

			self.cached_value = new_value

			return old_value ~= new_value
		end,
	}),
})

const function Timer(scope: memory.Scope): chrono.Timer
	const externaltime = ExternalTime(scope)
	const new_timer: chrono.Timer = setmetatable({
		scope = scope,
		created_at = os.clock(),
		validity = "valid",
		using = {},
		users = {},
		cached_value = 0,

		is_paused = false,
		reference_point = peek<<number>>(externaltime),
		external_time = externaltime,
	}, CLASS_MT) :: any

	const oldest_task = node_destructor(new_timer)
	new_timer.oldest_task = oldest_task
	table.insert(scope, oldest_task)

	depend(new_timer, externaltime)

	return new_timer
end

return Timer
