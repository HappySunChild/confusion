--!strict
--!native
--!optimize 2

const core = require("@core/types")
const iter_for = require("./types")

const ExternalLogger = require("@core_external/ExternalLogger")
const log_error_nonfatal = ExternalLogger.log_error_nonfatal

const cleanup = require("@core_memory/cleanup")
const derive_scope = require("@core_memory/derive_scope")
const destroy_node = require("@core_graph/destroy_node")
const generic_use = require("@core_state/generic_use")
const is_similar = require("@core_state/is_similar")
const parse_error = require("@core_logging/parse_error")

type ComputedPairProcessor<S, IK, IV, OK, OV> = (
	use: core.Use,
	scope: core.Scope<S>,
	key: IK,
	value: IV
) -> (OK?, OV?)

type Self<S, IK, IV, OK, OV> = iter_for.ComputedPair<IK, IV, OK, OV> & {
	roam_keys: boolean,
	roam_values: boolean,
	inner_scope: core.Scope<S>?,
	processor: ComputedPairProcessor<S, IK, IV, OK, OV>,
	use: core.Use,
}

const CLASS_MT = table.freeze({
	__index = table.freeze({
		type = "state",
		kind = "ComputedPair",

		evaluate = function<S, IK, IV, OK, OV>(self: Self<S, IK, IV, OK, OV>)
			if self.scope == nil then
				return false
			end

			const output = self.cached_value

			const inner_scope = derive_scope(self.scope)
			const ok, new_key_or_err, new_value =
				xpcall(self.processor, parse_error, self.use, inner_scope, self.input_key, self.input_value)

			cleanup(self.inner_scope) -- for some reason the spec also calls for clearing the current scope as well? I guess it makes it consistent with omitting the pair. this is all weird

			if not ok then
				output.key, output.value = nil, nil -- this behavior isn't congruent with how Computeds work, but the spec says that this is how it should work...

				cleanup(inner_scope)

				log_error_nonfatal(core.callback_error, new_key_or_err :: core.Error)

				return false
			end

			self.inner_scope = inner_scope

			const old_key, old_value = output.key, output.value

			output.key, output.value = new_key_or_err, new_value

			return not (is_similar(old_key, new_key_or_err) and is_similar(old_value, new_value))
		end,
	}),
})

const function ComputedPair<S, IK, IV, OK, OV>(
	scope: core.Scope<S>,
	initial_key: IK,
	initial_value: IV,
	roam_keys: boolean,
	roam_values: boolean,
	processor: ComputedPairProcessor<S, IK, IV, OK, OV>
): iter_for.ComputedPair<IK, IV, OK, OV>
	const new_computedpair: Self<S, IK, IV, OK, OV> = setmetatable({
		scope = scope,
		created_at = os.clock(),
		validity = "valid",
		users = {},
		using = {},
		cached_value = { key = nil, value = nil },

		input_key = initial_key,
		input_value = initial_value,
		roam_keys = roam_keys,
		roam_values = roam_values,
		inner_scope = nil,
		processor = processor,
	}, CLASS_MT) :: any

	const function oldest_task()
		destroy_node(new_computedpair)

		cleanup(new_computedpair.inner_scope)
	end
	new_computedpair.oldest_task = oldest_task
	new_computedpair.use = generic_use(new_computedpair)
	table.insert(scope, oldest_task)

	return new_computedpair
end

return ComputedPair
