--!strict
--!native
--!optimize 2

const function is_graph(x: any): boolean
	return typeof(x) == "table" and x.created_at ~= nil and x.users ~= nil and x.using ~= nil
end

return is_graph
