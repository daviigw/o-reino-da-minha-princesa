-- Servidor principal: praça, castelo branco, LEDs vermelhos e jardim de rosas.
-- Coloque como Script em ServerScriptService.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")

local WishList = require(ReplicatedStorage:WaitForChild("Modules"):WaitForChild("WishList"))

local remotesFolder = ReplicatedStorage:FindFirstChild("KingdomRemotes") or Instance.new("Folder")
remotesFolder.Name = "KingdomRemotes"
remotesFolder.Parent = ReplicatedStorage

local updateEvent = remotesFolder:FindFirstChild("ProgressUpdated") or Instance.new("RemoteEvent")
updateEvent.Name = "ProgressUpdated"
updateEvent.Parent = remotesFolder

local getProgress = remotesFolder:FindFirstChild("GetProgress") or Instance.new("RemoteFunction")
getProgress.Name = "GetProgress"
getProgress.Parent = remotesFolder

-- Progresso compartilhado durante a sessão. Salvamento permanente virá depois.
local completed = {}

local function countCompleted()
    local count = 0
    for _ in pairs(completed) do count += 1 end
    return count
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
    return { wishes = snapshot, completedCount = countCompleted(), totalCount = #WishList }
end

local function broadcastProgress()
    updateEvent:FireAllClients(makeSnapshot())
end

getProgress.OnServerInvoke = function()
    return makeSnapshot()
end

local function completeWish(wishId)
    if completed[wishId] then return false end
    completed[wishId] = true
    print("[Reino] Desejo concluído:", wishId)
    broadcastProgress()
    return true
end

local function makePart(parent, name, size, position, color, material)
    local part = Instance.new("Part")
    part.Name = name
    part.Size = size
    part.Position = position
    part.Anchored = true
    part.TopSurface = Enum.SurfaceType.Smooth
    part.BottomSurface = Enum.SurfaceType.Smooth
    part.Color = color
    part.Material = material or Enum.Material.SmoothPlastic
    part.Parent = parent
    return part
end

local function makeRose(parent, position, petalColor)
    local stem = makePart(parent, "RoseStem", Vector3.new(0.18, 2, 0.18),
        position + Vector3.new(0, 1, 0), Color3.fromRGB(45, 130, 65), Enum.Material.Grass)
    stem.Shape = Enum.PartType.Cylinder
    local flower = makePart(parent, "RoseBloom", Vector3.new(0.9, 0.55, 0.9),
        position + Vector3.new(0, 2.1, 0), petalColor, Enum.Material.Neon)
    flower.Shape = Enum.PartType.Ball
    local center = makePart(parent, "RoseCenter", Vector3.new(0.25, 0.25, 0.25),
        position + Vector3.new(0, 2.15, 0), Color3.fromRGB(255, 235, 130), Enum.Material.Neon)
    center.Shape = Enum.PartType.Ball
end

local function createCastle(parent)
    local white = Color3.fromRGB(248, 245, 255)
    local red = Color3.fromRGB(255, 35, 95)
    local castle = Instance.new("Folder")
    castle.Name = "PrincessCastle"
    castle.Parent = parent

    -- Corpo central e telhado.
    makePart(castle, "MainHall", Vector3.new(30, 18, 22), Vector3.new(0, 10, -42), white)
    makePart(castle, "MainRoof", Vector3.new(34, 2, 26), Vector3.new(0, 20, -42), Color3.fromRGB(225, 215, 240))
    makePart(castle, "FrontDoor", Vector3.new(5, 9, 1), Vector3.new(0, 5.5, -30.5), Color3.fromRGB(160, 90, 145), Enum.Material.Wood)

    -- Torres nos quatro cantos, com faixas neon vermelhas.
    local towerPositions = {
        Vector3.new(-17, 12, -55), Vector3.new(17, 12, -55),
        Vector3.new(-17, 12, -29), Vector3.new(17, 12, -29),
    }
    for index, pos in ipairs(towerPositions) do
        local tower = makePart(castle, "CastleTower" .. index, Vector3.new(8, 24, 8), pos, white)
        local cap = makePart(castle, "TowerCap" .. index, Vector3.new(10, 2, 10),
            pos + Vector3.new(0, 13, 0), Color3.fromRGB(225, 215, 240))
        local band = makePart(castle, "RedLED" .. index, Vector3.new(8.3, 0.45, 8.3),
            pos + Vector3.new(0, 3, 0), red, Enum.Material.Neon)
        band.Transparency = 0.05
    end

    local frontLed = makePart(castle, "FrontRedLED", Vector3.new(30, 0.5, 0.5),
        Vector3.new(0, 18.5, -30.7), red, Enum.Material.Neon)
    local leftLed = makePart(castle, "LeftRedLED", Vector3.new(0.5, 0.5, 22),
        Vector3.new(-15, 18.5, -42), red, Enum.Material.Neon)
    local rightLed = makePart(castle, "RightRedLED", Vector3.new(0.5, 0.5, 22),
        Vector3.new(15, 18.5, -42), red, Enum.Material.Neon)

    -- Placa de boas-vindas.
    local sign = makePart(castle, "WelcomeSign", Vector3.new(18, 5, 0.7),
        Vector3.new(0, 5, -25), Color3.fromRGB(255, 190, 225))
    local gui = Instance.new("SurfaceGui")
    gui.Face = Enum.NormalId.Front
    gui.Parent = sign
    local text = Instance.new("TextLabel")
    text.Size = UDim2.fromScale(1, 1)
    text.BackgroundTransparency = 1
    text.Text = "BEM-VINDA, MINHA PRINCESA!\nSeu reino foi construído pensando em você. ♥"
    text.TextWrapped = true
    text.TextScaled = true
    text.Font = Enum.Font.GothamBold
    text.TextColor3 = Color3.fromRGB(120, 35, 85)
    text.Parent = gui
end

local function createStartingArea()
    local old = Workspace:FindFirstChild("KingdomStartingArea")
    if old then old:Destroy() end

    local area = Instance.new("Folder")
    area.Name = "KingdomStartingArea"
    area.Parent = Workspace

    -- Iluminação de noite com céu rosado.
    Lighting.ClockTime = 19.15
    Lighting.Brightness = 2
    Lighting.Ambient = Color3.fromRGB(125, 105, 150)
    Lighting.OutdoorAmbient = Color3.fromRGB(145, 105, 155)
    Lighting.ColorShift_Top = Color3.fromRGB(255, 170, 210)
    Lighting.ColorShift_Bottom = Color3.fromRGB(115, 85, 145)

    local oldAtmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
    if oldAtmosphere then oldAtmosphere:Destroy() end
    local atmosphere = Instance.new("Atmosphere")
    atmosphere.Density = 0.28
    atmosphere.Offset = 0.15
    atmosphere.Color = Color3.fromRGB(255, 180, 220)
    atmosphere.Decay = Color3.fromRGB(110, 95, 165)
    atmosphere.Glare = 0.15
    atmosphere.Haze = 1.5
    atmosphere.Parent = Lighting

    makePart(area, "KingdomGround", Vector3.new(180, 2, 180),
        Vector3.new(0, -1, 0), Color3.fromRGB(105, 185, 115), Enum.Material.Grass)
    makePart(area, "CastlePath", Vector3.new(12, 0.25, 55),
        Vector3.new(0, 0.15, -5), Color3.fromRGB(235, 215, 230), Enum.Material.Slate)

    -- Spawn para os dois jogadores.
    local spawn = Instance.new("SpawnLocation")
    spawn.Name = "KingdomSpawn"
    spawn.Size = Vector3.new(8, 1, 8)
    spawn.Position = Vector3.new(0, 1, 25)
    spawn.Anchored = true
    spawn.Neutral = true
    spawn.Duration = 0
    spawn.Color = Color3.fromRGB(255, 190, 225)
    spawn.Material = Enum.Material.Neon
    spawn.Parent = area

    createCastle(area)

    -- Canteiros simétricos com rosas de várias cores.
    local colors = {
        Color3.fromRGB(255, 70, 130),
        Color3.fromRGB(255, 110, 210),
        Color3.fromRGB(255, 220, 80),
        Color3.fromRGB(150, 100, 255),
        Color3.fromRGB(255, 255, 255),
        Color3.fromRGB(255, 125, 75),
    }
    for side = -1, 1, 2 do
        for i = 1, 6 do
            local x = side * (13 + (i % 2) * 2)
            local z = 4 - i * 5
            makePart(area, "FlowerBed", Vector3.new(5, 0.4, 4),
                Vector3.new(x, 0.25, z), Color3.fromRGB(65, 125, 65), Enum.Material.Grass)
            makeRose(area, Vector3.new(x - 1, 0.5, z), colors[((i - 1) % #colors) + 1])
            makeRose(area, Vector3.new(x + 1, 0.5, z), colors[(i % #colors) + 1])
        end
    end

    -- Primeiro presente: livro colecionável.
    local book = makePart(area, "FirstBookGift", Vector3.new(2, 0.5, 1.5),
        Vector3.new(0, 2, 12), Color3.fromRGB(255, 225, 90), Enum.Material.Neon)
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
            book:Destroy()
        end
    end)
end

createStartingArea()

Players.PlayerAdded:Connect(function(player)
    task.wait(1)
    updateEvent:FireClient(player, makeSnapshot())
end)

print("[Reino] Castelo, jardim e praça criados. Desejos cadastrados: " .. #WishList)
