--!strict
--!native
--!optimize 2

const graph = require("./types")

const ExternalLogger = require("../core_external/ExternalLogger")
const log_error = ExternalLogger.log_error

const scheduler = require("./scheduler")
const begin_batch, finish_batch = scheduler.begin_batch, scheduler.finish_batch

const parse_error = require("../core_logging/parse_error")

const function batch<A...>(fn: (A...) -> ...any, ...: A...)
	begin_batch()

	const ok, err = xpcall(fn, parse_error, ...)

	finish_batch()

	if not ok then
		log_error(graph.batch_error, err)
	end
end

return batch
