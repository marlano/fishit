-- MARLANO Custom Loader v1.1 (Fixed)

local Util = loadstring(game:HttpGet("https://raw.githubusercontent.com/marlano/yes/main/util.lua"))()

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

-- MAIN
local placeId = game.PlaceId
local loader = GameLoaders[placeId] or DefaultLoader

Util.notify("Loader", "Memuat script: " .. loader.name)

local ok, err, stage = Util.loadScript(loader.url)
if not ok then
	if stage == "fetch" then
		Util.notify("Loader ❌", "Gagal mengambil script:\n" .. tostring(err))
	elseif stage == "compile" then
		Util.notify("Loader ❌", "Gagal compile:\n" .. tostring(err))
		warn("[Loader Error]:", err)
	else
		Util.notify("Loader ❌", "Gagal dijalankan:\n" .. tostring(err))
		warn("[Loader Runtime]:", err)
	end
end
