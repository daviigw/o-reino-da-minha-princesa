-- O Reino da Minha Princesa
-- Atualização 10 - Sistema central de dados

local PlayerData = {}

local DEFAULT_DATA = {
    Doces = 0,
    Beleza = 0,
    Looks = 0,
    EnergiaInfinita = 0,
    AnimaisConhecidos = 0,
    Expedicoes = 0,
    MemoriasDoCasal = 0,
}

function PlayerData.Setup(player, savedData)
    savedData = savedData or {}

    local leaderstats = player:FindFirstChild("leaderstats")

    if not leaderstats then
        leaderstats = Instance.new("Folder")
        leaderstats.Name = "leaderstats"
        leaderstats.Parent = player
    end

    for name, defaultValue in pairs(DEFAULT_DATA) do
        local stat = leaderstats:FindFirstChild(name)

        if not stat then
            stat = Instance.new("IntValue")
            stat.Name = name
            stat.Parent = leaderstats
        end

        local savedValue = savedData[name]

        if typeof(savedValue) == "number" then
            stat.Value = math.max(0, math.floor(savedValue))
        else
            stat.Value = defaultValue
        end
    end

    return leaderstats
end

function PlayerData.Get(player, statName)
    local leaderstats = player:FindFirstChild("leaderstats")

    if not leaderstats then
        return nil
    end

    return leaderstats:FindFirstChild(statName)
end

function PlayerData.Increment(player, statName, amount)
    amount = amount or 1

    local stat = PlayerData.Get(player, statName)

    if not stat or not stat:IsA("IntValue") then
        return false
    end

    stat.Value = math.max(0, stat.Value + amount)
    return true
end

function PlayerData.Export(player)
    local data = {}
    local leaderstats = player:FindFirstChild("leaderstats")

    if not leaderstats then
        return data
    end

    for name in pairs(DEFAULT_DATA) do
        local stat = leaderstats:FindFirstChild(name)

        if stat and stat:IsA("IntValue") then
            data[name] = stat.Value
        end
    end

    return data
end


return PlayerData
