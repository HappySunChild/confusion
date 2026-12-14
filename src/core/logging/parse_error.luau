--!strict
--!native
--!optimize 2

const core = require("../types")

const function parse_error(err: unknown): core.Error
	return {
		message = tostring(err),
		trace = debug.traceback(nil, 2),
	}
end

return parse_error
