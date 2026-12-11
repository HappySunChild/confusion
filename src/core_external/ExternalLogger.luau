--!strict
--!native
--!optimize 2

const logging = require("../core_logging/types")

const format_error = require("../core_logging/format_error")

-- default methods

const function default_log_warn(message: string, context: logging.LogContext?)
	print(format_error(message, debug.traceback(nil, 3), context))
end

const function default_log_error(message: string, err: (logging.Error | string)?, context: logging.LogContext?): never
	error(format_error(message, err, context))
end

const function default_log_error_nonfatal(message: string, err: (logging.Error | string)?, context: logging.LogContext?)
	print(format_error(message, err, context))
end

return {
	log_warn = default_log_warn,
	log_error = default_log_error,
	log_error_nonfatal = default_log_error_nonfatal,
}
