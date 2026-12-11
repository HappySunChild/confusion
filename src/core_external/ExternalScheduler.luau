--!strict
--!native
--!optimize 2

const external = require("./types")

const ExternalLogger = require("./ExternalLogger")
const log_error = ExternalLogger.log_error
const log_warn = ExternalLogger.log_warn

const BOUND_CALLBACKS = {}

local last_update_time = os.clock()
local delta_time = 0

const function perform_update_step()
	-- should confusion keep track of its own time, or be reliant on the external scheduler's time?
	-- if the need ever arises we can change this, but for now i think its good to keep things consistent
	const now = os.clock()

	delta_time = now - last_update_time
	last_update_time = now

	for _, callback in BOUND_CALLBACKS do
		callback(now, delta_time)
	end
end

const function bind_to_update_step(callback: (t: number, dt: number) -> ()): () -> ()
	const unique_identifier = {}
	BOUND_CALLBACKS[unique_identifier] = callback

	return function()
		BOUND_CALLBACKS[unique_identifier] = nil
	end
end

const function get_delta_time(): number
	return delta_time
end

const function get_last_update(): number
	return last_update_time
end

-- default methods

const function default_schedule_task_immediate<A...>(resume: (A...) -> () | thread, ...: A...): thread?
	const thread: thread = if type(resume) == "thread" then resume else coroutine.create(resume)

	coroutine.resume(thread, ...)

	if coroutine.status(thread) == "suspended" then
		log_warn(external.scheduler_missing_spawn)
	end

	return thread
end

const function default_schedule_task_deferred<A...>(resume: (A...) -> () | thread, ...: A...): thread?
	return log_error(external.scheduler_missing_defer)
end

const function default_schedule_task_delayed<A...>(delay_sec: number, resume: (A...) -> () | thread, ...: A...): thread?
	return log_error(external.scheduler_missing_delay)
end

const function default_cancel_task(task: thread): boolean
	const success = coroutine.close(task)

	return success
end

return {
	perform_update_step = perform_update_step,
	bind_to_update_step = bind_to_update_step,
	get_delta_time = get_delta_time,
	get_last_update = get_last_update,

	-- overridable methods
	schedule_task_immediate = default_schedule_task_immediate,
	schedule_task_deferred = default_schedule_task_deferred,
	schedule_task_delayed = default_schedule_task_delayed,
	cancel_task = default_cancel_task,
}
