--!strict
--!native
--!optimize 2

const core = require("@core/types")
const iter = require("@iter/types")
const iter_range = require("./types")

const RangePair = require("./RangePair")
const cleanup = require("@core_memory/cleanup")
const depend = require("@core_graph/depend")
const destroy_node = require("@core_graph/destroy_node")
const inner_scope = require("@core_memory/inner_scope")
const is_similar = require("@core_state/is_similar")
const peek = require("@core_state/peek")

type Self<S, T> = {
	start: core.UsedAs<number>,
	finish: core.UsedAs<number>,
	increment: core.UsedAs<number>,

	processor: iter_range.RangeDisassemblyProcessor<S, T>,
	pairs_scope: core.Scope<S>,
	current_pairs: { iter_range.RangePair<T> },
	ordered_pairs: { iter_range.RangePair<T> },
} & iter.Disassembly<number, T>

const function invalidate_index<T>(rangepair: iter_range.RangePair<T>, new_index: number)
	if is_similar(rangepair.input_index, new_index) then
		return
	end

	rangepair.input_index = new_index
	rangepair.validity = "dirty"
end

const CLASS_MT = table.freeze({
	__index = table.freeze({
		type = "graph",
		kind = "Disassembly",
		timeliness = "lazy",

		populate = function<S, T>(self: Self<S, T>, use: core.Use, output: { [number]: T })
			for index, pair in self.ordered_pairs do
				output[index] = use(pair)
			end
		end,
		evaluate = function<S, T>(self: Self<S, T>)
			depend(self, self.start)
			depend(self, self.finish)
			depend(self, self.increment)

			const old_rangepairs = self.current_pairs
			const new_rangepairs = {}

			const ordered_rangepairs = self.ordered_pairs
			table.clear(ordered_rangepairs)

			for new_index = peek<<number>>(self.start), peek<<number>>(self.finish), peek<<number>>(self.increment) do
				-- directly reuse objects that are the same
				const old_rangepair = old_rangepairs[new_index]

				if old_rangepair ~= nil then
					old_rangepairs[new_index] = nil
					new_rangepairs[new_index] = old_rangepair

					table.insert(ordered_rangepairs, old_rangepair)

					continue
				end

				-- reuse any existing objects that can be repurposed
				const old_index, reuse_rangepair = next(old_rangepairs)

				if old_index ~= nil and reuse_rangepair ~= nil then
					old_rangepairs[old_index] = nil
					new_rangepairs[new_index] = reuse_rangepair

					table.insert(ordered_rangepairs, reuse_rangepair)

					invalidate_index(reuse_rangepair, new_index)

					continue
				end

				-- create a new object if none are available
				const new_pair = RangePair(inner_scope(self.pairs_scope), new_index, self.processor)
				new_rangepairs[new_index] = new_pair

				table.insert(ordered_rangepairs, new_pair)
			end

			-- clean up remaining objects
			for _, rangepair in old_rangepairs do
				cleanup(rangepair.scope)
			end

			self.current_pairs = new_rangepairs

			return true
		end,
	}),
})

const function RangeDisassembly<S, T>(
	scope: core.Scope<S>,
	processor: iter_range.RangeDisassemblyProcessor<S, T>,
	start: core.UsedAs<number>,
	finish: core.UsedAs<number>,
	step: core.UsedAs<number>?
): iter.Disassembly<number, T>
	step = step or 1

	const new_disassembly: Self<S, T> = setmetatable({
		scope = scope,
		created_at = os.clock(),
		validity = "valid",
		users = {},
		using = {},

		start = start,
		finish = finish,
		increment = step,

		processor = processor,
		ordered_pairs = {},
		current_pairs = {},
		pairs_scope = inner_scope(scope),
	}, CLASS_MT) :: any

	const function oldest_task()
		destroy_node(new_disassembly)
		cleanup(new_disassembly.pairs_scope)
	end
	new_disassembly.oldest_task = oldest_task
	table.insert(scope, oldest_task)

	return new_disassembly
end

return RangeDisassembly
