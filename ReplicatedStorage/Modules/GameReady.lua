-- Single "game started" signal. LocalScripts wait on it before starting.

local GameReady = {}

local bindable = Instance.new("BindableEvent")
local fired    = false

function GameReady.Fire()
	if fired then return end
	fired = true
	bindable:Fire()
	print("[GameReady] game started")
end

function GameReady.Wait()
	if fired then return end
	bindable.Event:Wait()
end

function GameReady.IsReady()
	return fired
end

return GameReady