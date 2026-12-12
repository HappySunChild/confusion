--!strict
--!native
--!optimize 2

const rblx_instances = require("./types")

const ExternalLogger = require("@core_external/ExternalLogger")
const log_warn = ExternalLogger.log_warn

const STAGE_ORDER = table.freeze({
	self = 1,
	descendants = 2,
	properties = 4,
	ancestor = 8,
	observer = 16,
	last = math.huge,
}) :: { read [string]: number }

const function sort_keys(a: rblx_instances.SpecialKey, b: rblx_instances.SpecialKey): boolean
	const a_order = STAGE_ORDER[a.stage]
	const b_order = STAGE_ORDER[b.stage]

	if a_order == nil then
		log_warn(
			if a.stage == nil then rblx_instances.missing_specialkey_stage else rblx_instances.invalid_specialkey_stage,
			{ kind = a.kind, stage = a.stage }
		)

		return true
	elseif b_order == nil then
		log_warn(
			if b.stage == nil then rblx_instances.missing_specialkey_stage else rblx_instances.invalid_specialkey_stage,
			{ kind = b.kind, stage = b.stage }
		)

		return false
	end

	return a_order < b_order
end

return sort_keys
