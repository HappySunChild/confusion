--!strict
--!native
--!optimize 2

const core = require("@core/types")
const iter_range = require("./types")

const ExternalLogger = require("@core_external/ExternalLogger")
const log_error_nonfatal = ExternalLogger.log_error_nonfatal

const cleanup = require("@core_memory/cleanup")
const derive_scope = require("@core_memory/derive_scope")
const destroy_node = require("@core_graph/destroy_node")
const generic_use = require("@core_state/generic_use")
const is_similar = require("@core_state/is_similar")
const parse_error = require("@core_logging/parse_error")

type Self<T, S> = {
	inner_scope: core.Scope<S>,
	processor: iter_range.RangeDisassemblyProcessor<T, S>,
	use: core.Use,
} & iter_range.RangePair<T>

const CLASS_MT = table.freeze({
	__index = table.freeze({
		type = "state",
		kind = "RangePair",
		timeliness = "lazy",

		evaluate = function<T, S>(self: Self<T, S>)
			if self.scope == nil then
				return false
			end

			const inner_scope = derive_scope(self.scope)
			const ok, output_value = xpcall(self.processor, parse_error, self.use, inner_scope, self.input_index)

			cleanup(self.inner_scope)

			if not ok then
				self.cached_value = nil

				cleanup(inner_scope)

				log_error_nonfatal(core.callback_error, output_value :: core.Error)

				return false
			end

			self.inner_scope = inner_scope

			const old_value = self.cached_value

			self.cached_value = output_value

			return not is_similar(old_value, output_value)
		end,
	}),
})

const function RangePair<S, T>(
	scope: core.Scope<S>,
	initial_index: number,
	processor: iter_range.RangeDisassemblyProcessor<S, T>
): iter_range.RangePair<T>
	const new_rangepair: Self<T, S> = setmetatable({
		scope = scope,
		created_at = os.clock(),
		validity = "valid",
		using = {},
		users = {},
		cached_value = nil,

		input_index = initial_index,
		inner_scope = nil,
		processor = processor,
	}, CLASS_MT) :: any

	const function oldest_task()
		destroy_node(new_rangepair)
		cleanup(new_rangepair.inner_scope)
	end
	new_rangepair.oldest_task = oldest_task
	new_rangepair.use = generic_use(new_rangepair)
	table.insert(scope, oldest_task)

	return new_rangepair
end

return RangePair
