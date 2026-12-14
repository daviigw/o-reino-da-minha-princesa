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

local function makeVehiclePart(model, name, size, offset, color, material, shape)
    local part = Instance.new("Part")
    part.Name = name
    part.Size = size
    part.CFrame = model.PrimaryPart.CFrame * CFrame.new(offset)
    part.Color = color
    part.Material = material or Enum.Material.SmoothPlastic
    part.Anchored = false
    part.CanCollide = true
    if shape then part.Shape = shape end
    part.Parent = model

    local weld = Instance.new("WeldConstraint")
    weld.Part0 = model.PrimaryPart
    weld.Part1 = part
    weld.Parent = part
    return part
end

local function addDriverSeat(model, seatName, offset, seatColor)
    local seat = Instance.new("VehicleSeat")
    seat.Name = seatName
    seat.Size = Vector3.new(2, 1, 2)
    seat.CFrame = model.PrimaryPart.CFrame * CFrame.new(offset)
    seat.Color = seatColor
    seat.Anchored = false
    seat.MaxSpeed = 0
    seat.Parent = model

    local weld = Instance.new("WeldConstraint")
    weld.Part0 = model.PrimaryPart
    weld.Part1 = seat
    weld.Parent = seat
    return seat
end

local function addVehiclePrompt(displayPart, displayName, spawnFunction)
    local prompt = Instance.new("ProximityPrompt")
    prompt.ActionText = "Receber"
    prompt.ObjectText = displayName
    prompt.HoldDuration = 0.5
    prompt.MaxActivationDistance = 12
    prompt.Parent = displayPart
    prompt.Triggered:Connect(function(player)
        spawnFunction(player)
    end)
end

local function spawnRide(player, rideType)
    local character = player.Character
    local rootPart = character and character:FindFirstChild("HumanoidRootPart")
    if not rootPart then return end

    local oldRide = Workspace:FindFirstChild("Ride_" .. player.UserId)
    if oldRide then oldRide:Destroy() end

    local model = Instance.new("Model")
    model.Name = "Ride_" .. player.UserId
    model.Parent = Workspace

    local spawnCFrame = rootPart.CFrame * CFrame.new(0, 2, -12)
    local base = Instance.new("Part")
    base.Name = "Chassis"
    base.Size = rideType == "Unicorn" and Vector3.new(4, 1.5, 6) or Vector3.new(5, 1, 8)
    base.CFrame = spawnCFrame
    base.Color = rideType == "Unicorn" and Color3.fromRGB(255, 160, 225) or Color3.fromRGB(255, 220, 245)
    base.Material = Enum.Material.SmoothPlastic
    base.Anchored = false
    base.Parent = model
    base:SetNetworkOwner(player)
    model.PrimaryPart = base

    if rideType == "Unicorn" then
        makeVehiclePart(model, "Body", Vector3.new(3.4, 2.4, 4.5), Vector3.new(0, 1.6, 0), Color3.fromRGB(255, 245, 255))
        makeVehiclePart(model, "Head", Vector3.new(2.2, 2.2, 2.2), Vector3.new(0, 3.1, -2.5), Color3.fromRGB(255, 245, 255), nil, Enum.PartType.Ball)
        makeVehiclePart(model, "RainbowMane", Vector3.new(2.4, 0.7, 2.8), Vector3.new(0, 3.5, -1.2), Color3.fromRGB(255, 80, 180), Enum.Material.Neon)
        makeVehiclePart(model, "Horn", Vector3.new(0.45, 2, 0.45), Vector3.new(0, 4.9, -3), Color3.fromRGB(255, 225, 90), Enum.Material.Neon)
        local colors = {
            Color3.fromRGB(255, 70, 100), Color3.fromRGB(255, 160, 60),
            Color3.fromRGB(255, 235, 80), Color3.fromRGB(80, 220, 130),
            Color3.fromRGB(80, 170, 255), Color3.fromRGB(180, 100, 255),
        }
        for i, color in ipairs(colors) do
            makeVehiclePart(model, "RainbowTail" .. i, Vector3.new(0.45, 0.45, 2.2),
                Vector3.new(-1.3 + (i - 1) * 0.52, 2.4, 2.8), color, Enum.Material.Neon)
        end
        for x = -1, 1, 2 do
            for z = -1, 1, 2 do
                makeVehiclePart(model, "Leg", Vector3.new(0.65, 2.3, 0.65),
                    Vector3.new(x * 1.1, -0.3, z * 1.5), Color3.fromRGB(255, 245, 255))
            end
        end
        addDriverSeat(model, "UnicornSeat", Vector3.new(0, 3, 0.4), Color3.fromRGB(255, 170, 220))
    elseif rideType == "FlyingCar" then
        makeVehiclePart(model, "CarBody", Vector3.new(5, 1.2, 7), Vector3.new(0, 1, 0), Color3.fromRGB(255, 110, 190))
        makeVehiclePart(model, "Windshield", Vector3.new(4, 1.8, 2), Vector3.new(0, 2, -1.4), Color3.fromRGB(120, 220, 255), Enum.Material.Glass)
        for x = -1, 1, 2 do
            for z = -1, 1, 2 do
                makeVehiclePart(model, "NeonThruster", Vector3.new(1, 0.5, 1),
                    Vector3.new(x * 2.8, 0.1, z * 3.1), Color3.fromRGB(90, 220, 255), Enum.Material.Neon)
            end
        end
        addDriverSeat(model, "PilotSeat", Vector3.new(0, 2.1, 1), Color3.fromRGB(255, 170, 220))
    else -- XRE-inspired blocky motorcycle
        makeVehiclePart(model, "BikeFrame", Vector3.new(1.1, 1.2, 4.5), Vector3.new(0, 1, 0), Color3.fromRGB(255, 90, 65))
        for z = -1, 1, 2 do
            local wheel = makeVehiclePart(model, "Wheel", Vector3.new(2.1, 2.1, 0.65),
                Vector3.new(0, 0, z * 2.2), Color3.fromRGB(35, 35, 40), Enum.Material.Rubber, Enum.PartType.Cylinder)
            wheel.CFrame = model.PrimaryPart.CFrame * CFrame.new(0, 0, z * 2.2) * CFrame.Angles(0, 0, math.rad(90))
        end
        makeVehiclePart(model, "Handlebar", Vector3.new(3, 0.25, 0.25), Vector3.new(0, 2, -1.7), Color3.fromRGB(220, 220, 230), Enum.Material.Metal)
        addDriverSeat(model, "BikeSeat", Vector3.new(0, 2, 0.5), Color3.fromRGB(35, 35, 40))
    end

    -- Controles básicos: assento padrão do Roblox; carro voador ganha impulso vertical.
    local seat = model:FindFirstChildWhichIsA("VehicleSeat", true)
    if seat then
        local RunService = game:GetService("RunService")
        local connection
        connection = RunService.Heartbeat:Connect(function(dt)
            if not model.Parent or not seat.Parent then
                if connection then connection:Disconnect() end
                return
            end
            if seat.Occupant then
                local throttle = seat.ThrottleFloat
                local steer = seat.SteerFloat
                local speed = rideType == "FlyingCar" and 48 or 34
                local vertical = rideType == "FlyingCar" and (throttle > 0 and 10 or 0) or 0
                base.AssemblyLinearVelocity = base.CFrame.LookVector * throttle * speed + Vector3.new(0, vertical, 0)
                if math.abs(steer) > 0.05 then
                    base.CFrame = base.CFrame * CFrame.Angles(0, -steer * dt * 1.8, 0)
                end
            else
                base.AssemblyLinearVelocity = base.AssemblyLinearVelocity * 0.92
            end
        end)
    end
end

local function createVehicleDisplays(parent)
    local displayData = {
        {name = "RainbowUnicornStand", label = "UNICÓRNIO ARCO-ÍRIS", position = Vector3.new(-28, 2, 18), color = Color3.fromRGB(255, 120, 210), ride = "Unicorn"},
        {name = "FlyingCarStand", label = "CARRO VOADOR", position = Vector3.new(0, 2, 48), color = Color3.fromRGB(100, 210, 255), ride = "FlyingCar"},
        {name = "XREStand", label = "XRE", position = Vector3.new(28, 2, 18), color = Color3.fromRGB(255, 100, 75), ride = "XRE"},
    }

    for _, data in ipairs(displayData) do
        local stand = makePart(parent, data.name, Vector3.new(8, 1, 8),
            data.position, data.color, Enum.Material.Neon)
        addVehiclePrompt(stand, data.label, function(player)
            spawnRide(player, data.ride)
        end)
    end
end

local TweenService = game:GetService("TweenService")

local function addFloatingLabel(part, title, subtitle, color)
    local billboard = Instance.new("BillboardGui")
    billboard.Name = "CharacterLabel"
    billboard.Size = UDim2.fromOffset(220, 62)
    billboard.StudsOffset = Vector3.new(0, 3.2, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = part

    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundTransparency = 1
    label.Text = title .. "\n" .. subtitle
    label.TextColor3 = color
    label.TextStrokeTransparency = 0.35
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Parent = billboard
end

local function makeTeddy(parent, name, position, bodyColor, greeting)
    local bear = Instance.new("Model")
    bear.Name = name
    bear.Parent = parent

    local body = makePart(bear, "Body", Vector3.new(2.5, 2.5, 1.5),
        position + Vector3.new(0, 1.8, 0), bodyColor)
    body.Shape = Enum.PartType.Ball
    local head = makePart(bear, "Head", Vector3.new(2.2, 2.2, 2.0),
        position + Vector3.new(0, 3.7, 0), bodyColor)
    head.Shape = Enum.PartType.Ball
    bear.PrimaryPart = body

    for side = -1, 1, 2 do
        local ear = makePart(bear, "Ear", Vector3.new(0.85, 0.85, 0.7),
            position + Vector3.new(side * 0.78, 4.55, 0), bodyColor)
        ear.Shape = Enum.PartType.Ball
        local eye = makePart(bear, "Eye", Vector3.new(0.22, 0.22, 0.12),
            position + Vector3.new(side * 0.42, 3.9, -0.94), Color3.fromRGB(35, 25, 35))
        eye.Shape = Enum.PartType.Ball
    end

    local muzzle = makePart(bear, "Muzzle", Vector3.new(0.75, 0.55, 0.35),
        position + Vector3.new(0, 3.45, -1.02), Color3.fromRGB(255, 220, 225))
    muzzle.Shape = Enum.PartType.Ball
    local nose = makePart(bear, "Nose", Vector3.new(0.25, 0.2, 0.15),
        position + Vector3.new(0, 3.55, -1.32), Color3.fromRGB(80, 45, 55))
    nose.Shape = Enum.PartType.Ball

    addFloatingLabel(head, name, "Pelúcia com vida própria", Color3.fromRGB(255, 220, 245))

    local prompt = Instance.new("ProximityPrompt")
    prompt.ActionText = "Conversar"
    prompt.ObjectText = name
    prompt.HoldDuration = 0.2
    prompt.MaxActivationDistance = 10
    prompt.Parent = head
    prompt.Triggered:Connect(function(player)
        print("[Ursinho] " .. player.Name .. ": " .. greeting)
        local old = head:FindFirstChild("BearSpeech")
        if old then old:Destroy() end
        local speech = Instance.new("BillboardGui")
        speech.Name = "BearSpeech"
        speech.Size = UDim2.fromOffset(280, 70)
        speech.StudsOffset = Vector3.new(0, 5, 0)
        speech.AlwaysOnTop = true
        speech.Parent = head
        local bubble = Instance.new("TextLabel")
        bubble.Size = UDim2.fromScale(1, 1)
        bubble.BackgroundColor3 = Color3.fromRGB(255, 235, 247)
        bubble.BackgroundTransparency = 0.08
        bubble.TextColor3 = Color3.fromRGB(110, 45, 90)
        bubble.TextWrapped = true
        bubble.TextScaled = true
        bubble.Font = Enum.Font.GothamBold
        bubble.Text = greeting
        bubble.Parent = speech
        task.delay(4, function()
            if speech.Parent then speech:Destroy() end
        end)
    end)

    -- Movimento suave de respiração/vida própria.
    local start = body.Position
    local up = TweenService:Create(body, TweenInfo.new(1.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
        {Position = start + Vector3.new(0, 0.25, 0)})
    up:Play()
    return bear
end

local function createTeddyGarden(parent)
    local area = Instance.new("Folder")
    area.Name = "TalkingTeddyGarden"
    area.Parent = parent

    local platform = makePart(area, "TeddyPlatform", Vector3.new(34, 1, 20),
        Vector3.new(-42, 0.1, 38), Color3.fromRGB(255, 205, 230), Enum.Material.SmoothPlastic)
    local sign = makePart(area, "TeddySign", Vector3.new(20, 5, 0.8),
        Vector3.new(-42, 4, 27), Color3.fromRGB(255, 160, 210))
    addFloatingLabel(sign, "JARDIM DOS URSINHOS", "Chegue perto para conversar!", Color3.fromRGB(255, 255, 255))

    makeTeddy(area, "Pudim", Vector3.new(-51, 0.8, 37), Color3.fromRGB(190, 125, 85),
        "Oiii! Eu sou o Pudim. Quer um abraço? 🧸")
    makeTeddy(area, "Algodão", Vector3.new(-42, 0.8, 37), Color3.fromRGB(245, 235, 245),
        "Eu adoro histórias e noites estreladas!")
    makeTeddy(area, "Moranguinho", Vector3.new(-33, 0.8, 37), Color3.fromRGB(255, 145, 185),
        "Bem-vinda ao reino! Você está linda hoje!")
end

local function createPenguinRoom(parent)
    local room = Instance.new("Folder")
    room.Name = "PenguinIceRoom"
    room.Parent = parent

    local ice = Color3.fromRGB(165, 225, 255)
    local snow = Color3.fromRGB(240, 250, 255)
    makePart(room, "IceFloor", Vector3.new(34, 1, 30),
        Vector3.new(43, 0.1, 39), snow, Enum.Material.Ice)
    makePart(room, "BackIceWall", Vector3.new(34, 12, 1),
        Vector3.new(43, 6, 54), ice, Enum.Material.Glass)
    makePart(room, "LeftIceWall", Vector3.new(1, 12, 30),
        Vector3.new(26, 6, 39), ice, Enum.Material.Glass)
    makePart(room, "RightIceWall", Vector3.new(1, 12, 30),
        Vector3.new(60, 6, 39), ice, Enum.Material.Glass)
    makePart(room, "IceRoof", Vector3.new(34, 1, 30),
        Vector3.new(43, 12, 39), snow, Enum.Material.Ice)

    local pool = makePart(room, "FrozenPool", Vector3.new(12, 0.35, 7),
        Vector3.new(43, 0.8, 46), Color3.fromRGB(90, 190, 240), Enum.Material.Ice)
    pool.Transparency = 0.12

    local penguin = Instance.new("Model")
    penguin.Name = "Pinguim"
    penguin.Parent = room
    local body = makePart(penguin, "Body", Vector3.new(3, 4, 2.5),
        Vector3.new(43, 3, 37), Color3.fromRGB(30, 40, 55))
    body.Shape = Enum.PartType.Ball
    penguin.PrimaryPart = body
    local belly = makePart(penguin, "WhiteBelly", Vector3.new(2.1, 2.8, 0.45),
        Vector3.new(43, 2.8, 35.8), snow)
    belly.Shape = Enum.PartType.Ball
    local beak = makePart(penguin, "Beak", Vector3.new(0.8, 0.45, 0.7),
        Vector3.new(43, 3.3, 34.5), Color3.fromRGB(255, 170, 40))
    beak.Shape = Enum.PartType.Wedge
    for side = -1, 1, 2 do
        local eye = makePart(penguin, "Eye", Vector3.new(0.2, 0.2, 0.12),
            Vector3.new(43 + side * 0.48, 3.7, 34.65), Color3.fromRGB(15, 15, 20))
        eye.Shape = Enum.PartType.Ball
    end
    addFloatingLabel(body, "Pinguim", "Seu amigo do gelo!", Color3.fromRGB(220, 245, 255))

    local prompt = Instance.new("ProximityPrompt")
    prompt.ActionText = "Fazer carinho"
    prompt.ObjectText = "Pinguim"
    prompt.HoldDuration = 0.3
    prompt.MaxActivationDistance = 10
    prompt.Parent = body
    prompt.Triggered:Connect(function(player)
        completeWish("penguin")
        completeWish("penguin_room")
        print("[Pinguim] " .. player.Name .. " visitou o habitat gelado!")
    end)

    -- Cristais decorativos de gelo.
    for i = 1, 8 do
        local crystal = makePart(room, "IceCrystal", Vector3.new(0.8, 3 + (i % 3), 0.8),
            Vector3.new(29 + i * 4, 2, 51), ice, Enum.Material.Neon)
        crystal.Shape = Enum.PartType.Ball
        crystal.Transparency = 0.15
    end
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
    createVehicleDisplays(area)
    createTeddyGarden(area)
    createPenguinRoom(area)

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
