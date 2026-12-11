--!strict
--!native
--!optimize 2

const memory = require("../core_memory/types")

-- default methods (glorified noops)

const function default_track_scope(scope: memory.Scope) end

const function default_untrack_scope(scope: memory.Scope) end

const function default_begin_profile(label: string) end

const function default_end_profile() end

return {
	track_scope = default_track_scope,
	untrack_scope = default_untrack_scope,

	begin_profile = default_begin_profile,
	end_profile = default_end_profile,
}
