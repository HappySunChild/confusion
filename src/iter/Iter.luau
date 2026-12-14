--!strict
--!native
--!optimize 2

const core = require("@core/types")
const iter = require("./types")

const depend = require("@core_graph/depend")
const destroy_node = require("@core_graph/destroy_node")
const generic_use = require("@core_state/generic_use")

type Self<K, V> = {
	use: core.Use,
	disassembly: iter.Disassembly<K, V>,
} & iter.Iter<K, V>

const CLASS_MT = table.freeze({
	__index = table.freeze({
		type = "state",
		kind = "Iter",
		timeliness = "lazy",

		evaluate = function<K, V>(self: Self<K, V>): boolean
			if self.scope == nil then
				return false
			end

			const output = self.cached_value
			const disassembly = self.disassembly

			depend(self, disassembly)

			table.clear(output)

			disassembly:populate(self.use, output)

			return true
		end,
	}),
})

const function Iter<K, V>(scope: core.Scope, disassembly: iter.Disassembly<K, V>): iter.Iter<K, V>
	const new_iter: Self<K, V> = setmetatable({
		scope = scope,
		created_at = os.clock(),
		validity = "valid",
		using = {},
		users = {},
		cached_value = {},

		disassembly = disassembly,
	}, CLASS_MT) :: any

	new_iter.use = generic_use(new_iter)

	const function oldest_task()
		destroy_node(new_iter)
	end
	new_iter.oldest_task = oldest_task
	table.insert(scope, oldest_task)

	return new_iter
end

return Iter
