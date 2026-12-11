--!strict
--!native
--!optimize 2

const memory = require("./types")

const ExternalDebugger = require("../core_external/ExternalDebugger")
const track_scope = ExternalDebugger.track_scope

const merge = require("./merge")

const function scoped<S, M>(base: S?, methods: M?): memory.Scope<S & M>
	const new_scope = if base == nil and methods == nil
		then {}
		else setmetatable({}, {
			__index = if base == nil and methods ~= nil
				then methods
				elseif base ~= nil and methods == nil then base
				else merge(table.clone(base) :: S, methods :: M),
		})

	track_scope(new_scope)

	return new_scope
end

return scoped
