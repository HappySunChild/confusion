--!strict
--!native
--!optimize 2

const LogService = game:GetService("LogService")

const logging = require("../core_logging/types")

const ExternalLogger = require("../core_external/ExternalLogger")

const format_error = require("../core_logging/format_error")

const function rbx_log_warn(message: string, context: logging.LogContext?)
	LogService:Warn(format_error(message, debug.traceback("WARN TRACEBACK", 3)), context)
end

const function rbx_log_error(message: string, err: (logging.Error | string)?, context: logging.LogContext?): never
	LogService:Error(format_error(message, err), context)
	error("something has gone horribly wrong!")
end

const function rbx_error_nonfatal(message: string, err: (logging.Error | string)?, context: logging.LogContext?)
	task.spawn(LogService.Error, LogService, format_error(message, err), context)
end

ExternalLogger.log_warn = rbx_log_warn
ExternalLogger.log_error = rbx_log_error
ExternalLogger.log_error_nonfatal = rbx_error_nonfatal

return nil
