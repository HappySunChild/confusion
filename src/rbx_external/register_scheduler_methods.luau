--!strict
--!native
--!optimize 2

const HttpService = game:GetService("HttpService")
const RunService = game:GetService("RunService")

const IS_SERVER = RunService:IsClient()

const ExternalScheduler = require("../core_external/ExternalScheduler")

if IS_SERVER then
	RunService.Heartbeat:Connect(ExternalScheduler.perform_update_step)
else
	RunService:BindToRenderStep(
		`confusion_update_step_{HttpService:GenerateGUID(false)}`,
		Enum.RenderPriority.First.Value,
		ExternalScheduler.perform_update_step
	)
end

ExternalScheduler.schedule_task_immediate = task.spawn
ExternalScheduler.schedule_task_deferred = task.defer
ExternalScheduler.schedule_task_delayed = task.delay
ExternalScheduler.cancel_task = function(thread: thread): boolean
	const success = pcall(task.cancel, thread)

	return success
end

return nil
