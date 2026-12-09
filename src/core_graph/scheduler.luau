--!strict
--!native
--!optimize 2

const graph = require("./types")

const ExternalScheduler = require("../core_external/ExternalScheduler")
const schedule_task_immediate = ExternalScheduler.schedule_task_immediate

const evaluate_node = require("./evaluate_node")

const STAGED_NODES: { [graph.GraphNode]: true } = {}

local global_batch_depth = 0

const function fire_node_observers(node: graph.GraphNode)
	if node.observers == nil then
		return
	end

	for _, callback in node.observers do
		schedule_task_immediate(callback)
	end
end

const function commit()
	const sorted_nodes: { graph.GraphNode } = {}

	for node in STAGED_NODES do
		table.insert(sorted_nodes, node)
	end

	table.sort(sorted_nodes, function(x: graph.GraphNode, y: graph.GraphNode)
		return x.created_at < y.created_at
	end)

	for _, node in sorted_nodes do
		if evaluate_node(node) then
			fire_node_observers(node)
		end
	end

	table.clear(STAGED_NODES)
end

const function soft_commit()
	if global_batch_depth > 0 then
		return
	end

	commit()
end

const function stage_nodes(nodes: { graph.GraphNode })
	for _, node in nodes do
		STAGED_NODES[node] = true
	end
end

const function begin_batch()
	global_batch_depth += 1
end

const function finish_batch()
	if global_batch_depth <= 0 then
		return
	end

	global_batch_depth -= 1

	if global_batch_depth == 0 then
		commit()
	end
end

return {
	begin_batch = begin_batch,
	finish_batch = finish_batch,

	stage_nodes = stage_nodes,
	commit = commit,
	soft_commit = soft_commit,
}
