--!strict
--!native
--!optimize 2

const core = require("../types")

const function insert<Tasks...>(scope: core.Scope, ...: Tasks...): Tasks...
	for i = 1, select("#", ...) do
		table.insert(scope, (select(i, ...)))
	end

	return ...
end

return insert
