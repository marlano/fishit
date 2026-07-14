-- MARLANO Custom Loader v1.1 (Fixed)

local HttpService = game:GetService("HttpService")
local StarterGui = game:GetService("StarterGui")

-- CONFIG
local GameLoaders = {
    [121864768012064] = {
        name = "Fish It",
        url = "https://raw.githubusercontent.com/marlano/yes/main/fish.lua", -- ✅ Diperbaiki
        version = "1.0.0",
        author = "marlano",
    },
    [6911148748] = {
        name = "Cedit",
        url = "https://raw.githubusercontent.com/marlano/yes/main/cedit.lua", -- Sesuaikan kalau ada file ini
        version = "4.2.5",
        author = "marlano",
    }
}

local DefaultLoader = {
    name = "Universal Loader",
    url = "https://raw.githubusercontent.com/marlano/yes/main/universal.lua", -- Sesuaikan kalau ada
    version = "1.0.0",
    author = "marlano",
}

-- UTILITIES
local function notify(title, text)
	local ok, err = pcall(function()
		StarterGui:SetCore("SendNotification", {
			Title = title,
			Text = text,
			Duration = 5
		})
	end)
	if not ok then
		warn("[Loader] Gagal menampilkan notifikasi:", err)
	end
end

local function loadScript(url)
	local success, src = pcall(game.HttpGet, game, url)
	if not success then
		notify("Loader ❌", "Gagal mengambil script:\n" .. tostring(src))
		return false
	end

	local fn, compileErr = loadstring(src)
	if not fn then
		notify("Loader ❌", "Gagal compile:\n" .. tostring(compileErr))
		warn("[Loader Error]:", compileErr)
		return false
	end

	local ok, runtimeErr = pcall(fn)
	if not ok then
		notify("Loader ❌", "Gagal dijalankan:\n" .. tostring(runtimeErr))
		warn("[Loader Runtime]:", runtimeErr)
		return false
	end

	return true
end

-- MAIN
local placeId = game.PlaceId
local loader = GameLoaders[placeId] or DefaultLoader

notify("Loader", "Memuat script: " .. loader.name)
local loaded = loadScript(loader.url)
if not loaded then
	warn("[Loader] Gagal memuat script:", loader.name, loader.url)
end
