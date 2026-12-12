--!strict

const core = require("@core/types")

export type Disassembly<OK, OV> = {
	populate: (Disassembly<OK, OV>, use: core.Use, output: { [OK]: OV }) -> (),
} & core.GraphNode

export type Iter<K, V> = core.StateNode<{ [K]: V }>

return nil
