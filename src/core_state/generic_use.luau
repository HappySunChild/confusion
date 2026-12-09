const graph = require("../core_graph/types")
const state = require("./types")

const ExternalLogger = require("../core_external/ExternalLogger")
const log_error = ExternalLogger.log_error

const depend = require("../core_graph/depend")
const is_graph = require("../core_graph/is_graph")
const peek = require("./peek")

const function generic_use(user: graph.GraphNode): state.Use
	if not is_graph(user) then
		log_error(state.invalid_user, nil, {
			type = typeof(user),
			value = user,
		})
	end

	const function use<T>(target: state.UsedAs<T>): T
		depend(user, target)
		return peek(target)
	end

	return use
end

return generic_use
