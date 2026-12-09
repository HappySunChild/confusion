--!strict
--!native
--!optimize 2

const graph = require("./types")

const scheduler = require("./scheduler")
const stage_nodes = scheduler.stage_nodes
const soft_commit = scheduler.soft_commit

const ExternalLogger = require("../core_external/ExternalLogger")
const log_error = ExternalLogger.log_error

const evaluate_node = require("./evaluate_node")

--[[
	Prompts the given nodes to be reevaluated. If any meaningfully
	changed, the dependents will be marked invalid and will have to be
	reevaluated at a later point (or immediately if it is eager).

	https://fluff.blog/2024/04/16/monotonic-painting.html
]]
const function stage_changes(...: graph.GraphNode)
	const scheduled_users: { graph.GraphNode } = {}

	for _, node in { ... } do
		if evaluate_node(node, true) then
			table.insert(scheduled_users, node)
		end
	end

	local search_now: { graph.GraphNode } = table.clone(scheduled_users)
	local search_next: { graph.GraphNode } = {}

	local is_finished = false

	while not is_finished do
		is_finished = true

		for _, pnode in search_now do
			for user in pnode.users do
				if user.validity == "valid" then
					is_finished = false

					user.validity = "invalid"

					table.insert(search_next, user)

					if user.timeliness == "eager" or (user.observers ~= nil and #user.observers > 0) then
						table.insert(scheduled_users, user)
					end
				elseif user.validity == "busy" then
					log_error(graph.infinite_loop)
				end
			end
		end

		table.clear(search_now)
		search_now, search_next = search_next, search_now
	end

	stage_nodes(scheduled_users)
	soft_commit()
end

return stage_changes
