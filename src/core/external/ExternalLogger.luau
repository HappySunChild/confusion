--!strict
--!native
--!optimize 2

const core = require("../types")

const format_error = require("@core_logging/format_error")

-- default methods

const function default_log_warn(message: string, context: core.LogContext?)
	print(format_error(message, debug.traceback(nil, 3), context))
end

const function default_log_error(message: string, err: (core.Error | string)?, context: core.LogContext?): never
	error(format_error(message, err, context))
end

const function default_log_error_nonfatal(message: string, err: (core.Error | string)?, context: core.LogContext?)
	print(format_error(message, err, context))
end

return {
	log_warn = default_log_warn,
	log_error = default_log_error,
	log_error_nonfatal = default_log_error_nonfatal,
}
