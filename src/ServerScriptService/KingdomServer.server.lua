-- Servidor principal do protótipo.
-- Coloque como Script em ServerScriptService.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local modulesFolder = ReplicatedStorage:WaitForChild("Modules")
local WishList = require(modulesFolder:WaitForChild("WishList"))

local remotesFolder = ReplicatedStorage:FindFirstChild("KingdomRemotes")
if not remotesFolder then
    remotesFolder = Instance.new("Folder")
    remotesFolder.Name = "KingdomRemotes"
    remotesFolder.Parent = ReplicatedStorage
end

local updateEvent = remotesFolder:FindFirstChild("ProgressUpdated")
if not updateEvent then
    updateEvent = Instance.new("RemoteEvent")
    updateEvent.Name = "ProgressUpdated"
    updateEvent.Parent = remotesFolder
end

local getProgress = remotesFolder:FindFirstChild("GetProgress")
if not getProgress then
    getProgress = Instance.new("RemoteFunction")
    getProgress.Name = "GetProgress"
    getProgress.Parent = remotesFolder
end

-- Estado compartilhado por todos os jogadores desta sessão.
-- O DataStore será adicionado em uma etapa posterior.
local completed = {}

local function countCompleted()
    local total = 0
    for _ in pairs(completed) do
        total += 1
    end
    return total
end

local function makeSnapshot()
    local snapshot = {}
    for _, wish in ipairs(WishList) do
        table.insert(snapshot, {
            id = wish.id,
            title = wish.title,
            description = wish.description,
            completed = completed[wish.id] == true,
        })
    end
    return {
        wishes = snapshot,
        completedCount = countCompleted(),
        totalCount = #WishList,
    }
end

local function broadcastProgress()
    updateEvent:FireAllClients(makeSnapshot())
end

getProgress.OnServerInvoke = function(_player)
    return makeSnapshot()
end

local function completeWish(wishId)
    if completed[wishId] then
        return false
    end

    completed[wishId] = true
    print("[Reino] Desejo concluído:", wishId)
    broadcastProgress()
    return true
end

-- Cria uma praça simples para o protótipo.
local function createStartingArea()
    local existing = Workspace:FindFirstChild("KingdomStartingArea")
    if existing then
        existing:Destroy()
    end

    local area = Instance.new("Folder")
    area.Name = "KingdomStartingArea"
    area.Parent = Workspace

    local platform = Instance.new("Part")
    platform.Name = "CastlePlaza"
    platform.Size = Vector3.new(42, 1, 42)
    platform.Position = Vector3.new(0, 0, 0)
    platform.Anchored = true
    platform.Material = Enum.Material.Grass
    platform.Color = Color3.fromRGB(105, 190, 110)
    platform.Parent = area

    local sign = Instance.new("Part")
    sign.Name = "WishBoard"
    sign.Size = Vector3.new(12, 7, 1)
    sign.Position = Vector3.new(0, 4, -12)
    sign.Anchored = true
    sign.Material = Enum.Material.SmoothPlastic
    sign.Color = Color3.fromRGB(255, 190, 225)
    sign.Parent = area

    local surface = Instance.new("SurfaceGui")
    surface.Face = Enum.NormalId.Front
    surface.Parent = sign

    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundTransparency = 1
    label.Text = "O REINO DA MINHA PRINCESA\n\nA lista de desejos está no seu celular!"
    label.TextWrapped = true
    label.Font = Enum.Font.GothamBold
    label.TextScaled = true
    label.TextColor3 = Color3.fromRGB(120, 35, 85)
    label.Parent = surface

    local book = Instance.new("Part")
    book.Name = "FirstBookGift"
    book.Size = Vector3.new(2, 0.5, 1.5)
    book.Position = Vector3.new(0, 2, 5)
    book.Anchored = true
    book.Material = Enum.Material.Neon
    book.Color = Color3.fromRGB(255, 225, 90)
    book.Parent = area

    local prompt = Instance.new("ProximityPrompt")
    prompt.ActionText = "Pegar livro"
    prompt.ObjectText = "Primeiro presente da princesa"
    prompt.HoldDuration = 0.5
    prompt.MaxActivationDistance = 12
    prompt.Parent = book

    prompt.Triggered:Connect(function(player)
        if completeWish("books") then
            book:Destroy()
            print("[Reino] " .. player.Name .. " entregou o primeiro presente!")
        else
            prompt.Enabled = false
            book:Destroy()
        end
    end)
end

createStartingArea()

Players.PlayerAdded:Connect(function(player)
    task.wait(1)
    updateEvent:FireClient(player, makeSnapshot())
end)

print("[Reino] Protótipo iniciado com " .. #WishList .. " desejos.")
