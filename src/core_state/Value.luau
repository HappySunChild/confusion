--!strict
--!native
--!optimize 2

const memory = require("../core_memory/types")
const state = require("./types")

const is_similar = require("./is_similar")
const node_destructor = require("../core_graph/node_destructor")
const stage_changes = require("../core_graph/stage_changes")

type Self<T> = state.Value<T>

const CLASS_MT = table.freeze({
	__index = table.freeze({
		type = "state",
		kind = "Value",
		timeliness = "lazy",
		using = table.freeze({}),

		set = function<T>(self: Self<T>, new_value: T): T
			if not is_similar(new_value, self.cached_value) then
				self.cached_value = new_value

				stage_changes(self)
			end

			return new_value
		end,
		evaluate = function()
			return true
		end,
	}),
})

const function Value<T>(scope: memory.Scope, initial_value: T): state.Value<T>
	const new_value: Self<T> = setmetatable({
		scope = scope,
		created_at = os.clock(),
		validity = "valid",
		users = {},
		cached_value = initial_value,
	}, CLASS_MT) :: any

	const oldest_task = node_destructor(new_value)
	new_value.oldest_task = oldest_task
	table.insert(scope, oldest_task)

	return new_value
end

return Value
