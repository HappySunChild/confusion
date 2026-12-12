--!strict
--!native
--!optimize 2

const core = require("../types")

const change = require("@core_graph/change")
const destroy_node = require("@core_graph/destroy_node")
const is_similar = require("./is_similar")

type Self<T> = core.Value<T>

const CLASS_MT = table.freeze({
	__index = table.freeze({
		type = "state",
		kind = "Value",
		timeliness = "lazy",
		using = table.freeze({}),

		set = function<T>(self: Self<T>, new_value: T): T
			if not is_similar(new_value, self.cached_value) then
				self.cached_value = new_value

				change(self)
			end

			return new_value
		end,
		evaluate = function()
			return true
		end,
	}),
})

const function Value<T>(scope: core.Scope, initial_value: T): core.Value<T>
	const new_value: Self<T> = setmetatable({
		scope = scope,
		created_at = os.clock(),
		validity = "valid",
		users = {},
		cached_value = initial_value,
	}, CLASS_MT) :: any

	const function oldest_task()
		destroy_node(new_value)
	end
	new_value.oldest_task = oldest_task
	table.insert(scope, oldest_task)

	return new_value
end

return Value
