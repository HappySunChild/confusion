--!strict
--!native
--!optimize 2

const core = require("../types")

const function cast_to_graph(x: any): core.GraphNode?
	if typeof(x) == "table" and x.created_at ~= nil and x.users ~= nil and x.using ~= nil then
		return x :: core.GraphNode
	end

	return nil
end

return cast_to_graph
