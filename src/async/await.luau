--!strict
--!native
--!optimize 2

const async = require("./types")
const core = require("@core/types")

const ExternalLogger = require("@core_external/ExternalLogger")
const log_error = ExternalLogger.log_error

const is_graph = require("@core_graph/is_graph")
const observe = require("@core_graph/observe")

--- Pauses the current thread until the subject receives an eager update
const function await(scope: core.Scope, subject: core.GraphNode)
	if not is_graph(subject) then
		-- i believe this should error, because if we didn't it would infitely yield a thread
		-- or cause loops that depend on it to spiral out of control
		log_error(async.invalid_await_type, nil, { type = typeof(subject) })
	end

	const current = coroutine.running()

	local disconnect
	disconnect = observe(scope, subject, function()
		coroutine.resume(current)

		if disconnect then
			disconnect()
		end
	end)

	coroutine.yield()
end

return await
