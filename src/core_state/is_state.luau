--!strict
--!native
--optimize 2

const xtypeof = require("../core_graph/xtypeof")

const function is_state(x: any): boolean
	return xtypeof(x) == "state"
end

return is_state
