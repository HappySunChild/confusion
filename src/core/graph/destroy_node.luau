--!strict
--!native
--!optimize 2

const core = require("../types")

const function destroy_node(node: core.GraphNode)
	node.scope = nil

	const using = node.using

	for dependency in using do
		dependency.users[node] = nil
		using[dependency] = nil
	end

	const users = node.users

	for user in users do
		user.using[node] = nil
		users[user] = nil
	end
end

return destroy_node
