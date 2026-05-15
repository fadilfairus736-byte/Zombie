-- REMOTE SPAWN ZOMBIE - CHAT COMMAND VERSION
-- Cara pakai: ketik di chat:
-- /zombie NamaTarget Jumlah Mode
-- Contoh: /zombie FadzNesiaa 10 1
-- Mode: 1 = (nama, jumlah) | 2 = (player object, jumlah) | 3 = (nama saja) | 4 = (posisi, jumlah)

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local replicatedStorage = game:GetService("ReplicatedStorage")

-- Cari remote SpawnZombie
local remoteSpawn = replicatedStorage:FindFirstChild("Remotes"):FindFirstChild("TrollRemotes"):FindFirstChild("SpawnZombie")

if not remoteSpawn then
    warn("Remote SpawnZombie tidak ditemukan!")
    return
end

-- Fungsi panggil remote
local function spawnZombie(targetName, jumlah, mode)
    local target = nil
    for _, p in pairs(Players:GetPlayers()) do
        if p.Name:lower() == targetName:lower() then
            target = p
            break
        end
    end
    if not target then
        LocalPlayer:Chat("❌ Target " .. targetName .. " tidak ditemukan", "All")
        return
    end
    if not target.Character then
        LocalPlayer:Chat("❌ Target tidak punya karakter", "All")
        return
    end
    
    local success = false
    if mode == 1 then
        remoteSpawn:FireServer(target.Name, jumlah)
        success = true
    elseif mode == 2 then
        remoteSpawn:FireServer(target, jumlah)
        success = true
    elseif mode == 3 then
        remoteSpawn:FireServer(target.Name)
        success = true
    elseif mode == 4 then
        local pos = target.Character.HumanoidRootPart.Position
        remoteSpawn:FireServer(pos, jumlah)
        success = true
    else
        LocalPlayer:Chat("⚠️ Mode harus 1,2,3,4", "All")
        return
    end
    
    if success then
        LocalPlayer:Chat("🧟 Memanggil " .. jumlah .. " zombie ke " .. target.Name .. " (mode " .. mode .. ")", "All")
    end
end

-- Listener chat command
LocalPlayer.Chatted:Connect(function(msg)
    if msg:sub(1, 8) == "/zombie " then
        local parts = {}
        for w in msg:gmatch("%S+") do table.insert(parts, w) end
        if #parts >= 4 then
            local targetName = parts[2]
            local jumlah = tonumber(parts[3]) or 5
            local mode = tonumber(parts[4]) or 1
            if jumlah > 20 then jumlah = 20 end
            spawnZombie(targetName, jumlah, mode)
        else
            LocalPlayer:Chat("⚠️ Format: /zombie NamaTarget Jumlah Mode (1-4)", "All")
        end
    end
end)

LocalPlayer:Chat("🔥 Remote Zombie aktif! Ketik /zombie NamaTarget Jumlah Mode", "All")