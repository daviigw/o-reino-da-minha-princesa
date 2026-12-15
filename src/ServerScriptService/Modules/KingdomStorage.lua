-- O Reino da Minha Princesa
-- Atualização 10 - Armazenamento permanente

local DataStoreService = game:GetService("DataStoreService")

local KingdomStorage = {}

local Store = DataStoreService:GetDataStore("KingdomData_v1")

function KingdomStorage.Load(player)
    local key = "Player_" .. player.UserId

    local success, data = pcall(function()
        return Store:GetAsync(key)
    end)

    if success then
        return data or {}
    end

    warn("[Reino] Erro ao carregar dados de " .. player.Name)
    return nil
end

function KingdomStorage.Save(player, data)
    local key = "Player_" .. player.UserId

    local success, err = pcall(function()
        Store:UpdateAsync(key, function()
            return data
        end)
    end)

    if not success then
        warn("[Reino] Erro ao salvar dados: " .. tostring(err))
    end

    return success
end

return KingdomStorage
