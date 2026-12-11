--!strict
--!native
--!optimize 2

const memory = require("./types")

const ExternalDebugger = require("../core_external/ExternalDebugger")
const track_scope = ExternalDebugger.track_scope

const merge = require("./merge")

const function derive_scope<S, M>(existing: memory.Scope<S>, methods: M?): memory.Scope<S & M>
	const old_metatable = getmetatable(existing) -- until __index metatable types respect intersections
	const new_metatable = if methods == nil
		then old_metatable -- reuse old metatable because nothing is being changed.
		else {
			__index = if type(old_metatable) ~= "table" or type(old_metatable.__index) ~= "table"
				then methods -- just use the methods since we don't have anything to merge with.
				else merge(table.clone(old_metatable.__index :: any), methods), -- merge since both __index and methods are valid.
		}

	const derived_scope = setmetatable({}, new_metatable)

	track_scope(derived_scope)

	return derived_scope
end

return derive_scope
