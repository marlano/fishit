-- MARLANO shared utilities
-- Load remotely via: loadstring(game:HttpGet(".../util.lua"))()

local StarterGui = game:GetService("StarterGui")

local Util = {}

-- Show a Roblox core notification. Never errors.
function Util.notify(title, text, duration)
	pcall(function()
		StarterGui:SetCore("SendNotification", {
			Title = title,
			Text = text,
			Duration = duration or 5,
		})
	end)
end

-- Fetch raw source from a URL. Returns ok, source|error.
function Util.httpGet(url)
	return pcall(game.HttpGet, game, url)
end

-- Fetch, compile and run a remote script.
-- On success returns true, result.
-- On failure returns false, error, stage ("fetch" | "compile" | "run").
function Util.loadScript(url)
	local ok, src = Util.httpGet(url)
	if not ok then
		return false, src, "fetch"
	end

	local fn, compileErr = loadstring(src)
	if not fn then
		return false, compileErr, "compile"
	end

	local runOk, runResult = pcall(fn)
	if not runOk then
		return false, runResult, "run"
	end

	return true, runResult
end

return Util
