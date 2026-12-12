--!strict
--!native
--!optimize 2

const core = require("../types")

const ExternalLogger = require("@core_external/ExternalLogger")
const log_error = ExternalLogger.log_error

const cast_to_graph = require("@core_graph/cast_to_graph")
const depend = require("@core_graph/depend")
const peek = require("./peek")

const function generic_use(user: core.GraphNode): core.Use
	if cast_to_graph(user) == nil then
		log_error(core.invalid_user, nil, {
			type = typeof(user),
			value = user,
		})
	end

	const function use<T>(target: core.UsedAs<T>): T
		depend(user, target)
		return peek(target)
	end

	return use :: any
end

return generic_use
