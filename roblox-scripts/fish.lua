-- 🎣 Fish.lua (DrRay Compatible GUI)
-- Dibuat oleh Marlano - menggunakan DrRay UI Library

local StarterGui = game:GetService("StarterGui")

local function notify(title, text)
    local ok, err = pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = title,
            Text = text,
            Duration = 5
        })
    end)
    if not ok then
        warn("[Fish.lua] Gagal menampilkan notifikasi:", err)
    end
end

local success, Library = pcall(function()
    return loadstring(game:HttpGet("https://raw.githubusercontent.com/AZYsGithub/DrRay-UI-Library/main/DrRay.lua"))()
end)

if not success or not Library then
    notify("Fish.lua ❌", "Gagal memuat DrRay UI Library!")
    warn("[Fish.lua] Gagal memuat DrRay UI Library:", Library)
    return
end

-- Buat window utama
local Window = Library:CreateWindow("Fishing Hub 🎣")

-- TAB FISHING
local Fishing = Window:CreateFolder("🎣 Fishing Settings")
Fishing:Label("• Spam click during fishing (only legit)")
Fishing:Toggle("Instant Fishing", function(state)
    print("Instant Fishing:", state)
end)
Fishing:Button("Start Auto Fishing", function()
    print("Auto Fishing dimulai!")
end)
Fishing:Button("Stop Auto Fishing", function()
    print("Auto Fishing dihentikan!")
end)
Fishing:Label("How to use it?\nONLY WORKS ON ROD HIGHER SPEED!\n1. Ghostfin Rod\n2. Element Rod")

-- TAB AUTOMATICALLY
local Auto = Window:CreateFolder("⚙️ Automatically")
Auto:Toggle("Auto Sell Fish", function(state) print("Auto Sell:", state) end)
Auto:Toggle("Auto Equip Best Rod", function(state) print("Auto Equip:", state) end)

-- TAB QUEST
local Quest = Window:CreateFolder("📜 Quest")
Quest:Toggle("Auto Accept Quest", function(state) print("Auto Accept Quest:", state) end)
Quest:Button("Claim Quest Rewards", function() print("Quest Rewards claimed") end)

-- TAB TELEPORT
local Teleport = Window:CreateFolder("🧭 Teleport")
Teleport:Button("Go to Spawn", function() print("Teleport ke Spawn") end)
Teleport:Button("Go to Fishing Area", function() print("Teleport ke Fishing Area") end)

-- TAB WEBHOOK
local Webhook = Window:CreateFolder("🌐 Webhook")
Webhook:Label("Discord Webhook Settings")
Webhook:Button("Set Webhook URL", function() print("Webhook URL diset") end)

-- TAB MISC
local Misc = Window:CreateFolder("🧰 Misc")
Misc:Button("Rejoin Server", function()
    local ok, err = pcall(function()
        game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
    end)
    if not ok then
        notify("Fish.lua ❌", "Gagal rejoin server!")
        warn("[Fish.lua] Gagal rejoin server:", err)
    end
end)
Misc:Button("Unload GUI", function()
    local ok, err = pcall(function() Library:Unload() end)
    if not ok then
        warn("[Fish.lua] Gagal unload GUI:", err)
    end
end)

-- INISIALISASI
local initOk, initErr = pcall(function() Library:Init() end)
if not initOk then
    notify("Fish.lua ❌", "Gagal menginisialisasi GUI!")
    warn("[Fish.lua] Gagal menginisialisasi GUI:", initErr)
end
