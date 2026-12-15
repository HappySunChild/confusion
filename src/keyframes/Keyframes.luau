--!strict
--!native
--!optimize 2

const core = require("@core/types")
const keyframes = require("./types")

const destroy_node = require("@core_graph/destroy_node")
const evaluate_keyframes = require("./evaluate_keyframes")
const generic_use = require("@core_state/generic_use")
const is_similar = require("@core_state/is_similar")

type Self<T> = {
	alpha: core.UsedAs<number>,
	keyframes: { [number?]: T },
	use: core.Use,
} & keyframes.Keyframes<T>

const CLASS_MT = table.freeze({
	__index = table.freeze({
		type = "state",
		kind = "Keyframes",
		timeliness = "lazy",

		evaluate = function(self: Self<unknown>): boolean
			if self.scope == nil then
				return false
			end

			const use = self.use

			const old_value = self.cached_value
			const new_value = evaluate_keyframes(use(self.alpha), self.keyframes, use)

			self.cached_value = new_value

			return not is_similar(old_value, new_value)
		end,
	}),
})

const function Keyframes<T>(scope: core.Scope, alpha: core.UsedAs<number>, keyframes: { T }): keyframes.Keyframes<T>
	const new_keyframes: Self<T> = setmetatable({
		scope = scope,
		created_at = os.clock(),
		validity = "valid",
		users = {},
		using = {},
		cached_value = nil,

		alpha = alpha,
		keyframes = keyframes,
	}, CLASS_MT) :: any

	new_keyframes.use = generic_use(new_keyframes)

	const function oldest_task()
		destroy_node(new_keyframes)
	end
	new_keyframes.oldest_task = oldest_task
	table.insert(scope, oldest_task)

	return new_keyframes
end

return Keyframes
