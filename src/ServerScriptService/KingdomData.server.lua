-- O Reino da Minha Princesa
-- Atualizacao 10 - Controlador de dados

local Players = game:GetService("Players")

local Modules = script.Parent:WaitForChild("Modules")
local PlayerData = require(Modules:WaitForChild("PlayerData"))
local KingdomStorage = require(Modules:WaitForChild("KingdomStorage"))

local loaded = {}
local loading = {}
local saving = {}

local function loadPlayer(player)
    local id = player.UserId

    if loading[id] or loaded[id] then
        return
    end

    loading[id] = true

    local data = KingdomStorage.Load(player)

    if data == nil then
        loading[id] = nil

        if player.Parent == Players then
            player:Kick("Falha ao carregar seus dados. Entre novamente.")
        end

        return
    end

    if player.Parent == Players then
        PlayerData.Setup(player, data)
        loaded[id] = true
        print("[Reino] Dados carregados: " .. player.Name)
    end

    loading[id] = nil
end

local function savePlayer(player)
    local id = player.UserId

    while loading[id] do
        task.wait(0.1)
    end

    if not loaded[id] then
        warn("[Reino] Salvamento cancelado: dados nao carregados.")
        return false
    end

    while saving[id] do
        task.wait(0.1)
    end

    saving[id] = true

    local data = PlayerData.Export(player)
    local success = KingdomStorage.Save(player, data)

    saving[id] = nil

    if success then
        print("[Reino] Dados salvos: " .. player.Name)
    end

    return success
end

Players.PlayerAdded:Connect(function(player)
    task.spawn(loadPlayer, player)
end)

Players.PlayerRemoving:Connect(function(player)
    savePlayer(player)
    loaded[player.UserId] = nil
end)

for _, player in ipairs(Players:GetPlayers()) do
    task.spawn(loadPlayer, player)
end

game:BindToClose(function()
    local pending = 0

    for _, player in ipairs(Players:GetPlayers()) do
        pending += 1

        task.spawn(function()
            savePlayer(player)
            pending -= 1
        end)
    end

    local deadline = os.clock() + 25

    while pending > 0 and os.clock() < deadline do
        task.wait(0.1)
    end
end)

print("[Reino] Controlador de dados iniciado.")	
