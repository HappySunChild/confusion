--!strict
--!native
--!optimize 2

const core = require("../types")

const function node_destructor(node: core.GraphNode, auxiliary: (any) -> ()?): () -> ()
	const function destroy()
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

		if auxiliary ~= nil then
			auxiliary(node)
		end
	end

	return destroy
end

return node_destructor
