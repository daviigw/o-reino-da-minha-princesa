-- O Reino da Minha Princesa - Atualizacao 5
-- Coloque este Script em ServerScriptService.
-- Cria um cinema de dinossauros, maquina de acai, trampolim de voo e biblioteca.
-- Prototipo: teste e ajuste no Roblox Studio antes de publicar.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local ROOT_NAME = "Atualizacao5_Reino"
local old = Workspace:FindFirstChild(ROOT_NAME)
if old then old:Destroy() end

local root = Instance.new("Folder")
root.Name = ROOT_NAME
root.Parent = Workspace

local function part(name, size, position, color, material, parent)
    local p = Instance.new("Part")
    p.Name = name
    p.Size = size
    p.Position = position
    p.Anchored = true
    p.Color = color
    p.Material = material or Enum.Material.SmoothPlastic
    p.TopSurface = Enum.SurfaceType.Smooth
    p.BottomSurface = Enum.SurfaceType.Smooth
    p.Parent = parent or root
    return p
end

local function prompt(host, action, object, distance)
    local pr = Instance.new("ProximityPrompt")
    pr.ActionText = action
    pr.ObjectText = object
    pr.MaxActivationDistance = distance or 10
    pr.HoldDuration = 0.35
    pr.Parent = host
    return pr
end

local function sign(host, text, color)
    local gui = Instance.new("BillboardGui")
    gui.Name = "Placa"
    gui.Size = UDim2.fromOffset(260, 70)
    gui.StudsOffset = Vector3.new(0, 3.2, 0)
    gui.AlwaysOnTop = true
    gui.Parent = host
    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundColor3 = Color3.fromRGB(255, 235, 246)
    label.BackgroundTransparency = 0.12
    label.TextColor3 = color or Color3.fromRGB(120, 45, 95)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Text = text
    label.Parent = gui
end

local function notify(player, title, message, duration)
    local pg = player:FindFirstChildOfClass("PlayerGui")
    if not pg then return end
    local gui = Instance.new("ScreenGui")
    gui.Name = "ReinoAviso"
    gui.ResetOnSpawn = false
    gui.Parent = pg
    local frame = Instance.new("Frame")
    frame.AnchorPoint = Vector2.new(0.5, 0)
    frame.Position = UDim2.new(0.5, 0, 0.08, 0)
    frame.Size = UDim2.new(0.82, 0, 0, 105)
    frame.BackgroundColor3 = Color3.fromRGB(255, 220, 239)
    frame.BorderSizePixel = 0
    frame.Parent = gui
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 18)
    corner.Parent = frame
    local heading = Instance.new("TextLabel")
    heading.BackgroundTransparency = 1
    heading.Size = UDim2.new(1, -20, 0, 35)
    heading.Position = UDim2.fromOffset(10, 5)
    heading.Font = Enum.Font.GothamBold
    heading.TextScaled = true
    heading.TextColor3 = Color3.fromRGB(135, 50, 105)
    heading.Text = title
    heading.Parent = frame
    local body = Instance.new("TextLabel")
    body.BackgroundTransparency = 1
    body.Size = UDim2.new(1, -24, 0, 55)
    body.Position = UDim2.fromOffset(12, 42)
    body.Font = Enum.Font.Gotham
    body.TextWrapped = true
    body.TextScaled = true
    body.TextColor3 = Color3.fromRGB(85, 45, 75)
    body.Text = message
    body.Parent = frame
    task.delay(duration or 4, function()
        if gui then gui:Destroy() end
    end)
end

-- Area de cinema
local cinemaFloor = part("Piso do Cinema", Vector3.new(58, 1, 38), Vector3.new(0, 0, -85),
    Color3.fromRGB(48, 39, 65), Enum.Material.Slate)
local screen = part("Tela do Cinema", Vector3.new(30, 17, 1), Vector3.new(0, 12, -102),
    Color3.fromRGB(20, 22, 35), Enum.Material.Neon)
sign(screen, "CINEMA DOS DINOSSAUROS", Color3.fromRGB(255, 90, 160))

local seatsFolder = Instance.new("Folder")
seatsFolder.Name = "Poltronas"
seatsFolder.Parent = root
for row = 1, 3 do
    for col = -3, 3 do
        local x = col * 6
        local z = -94 + row * 8
        part("Poltrona", Vector3.new(4, 2, 3), Vector3.new(x, 1.5, z),
            Color3.fromRGB(170, 55, 115), Enum.Material.Fabric, seatsFolder)
        part("Encosto", Vector3.new(4, 4, 1), Vector3.new(x, 3.5, z + 1.5),
            Color3.fromRGB(190, 75, 135), Enum.Material.Fabric, seatsFolder)
    end
end

local playMovie = part("Controle do Filme", Vector3.new(3, 3, 2), Vector3.new(20, 2, -88),
    Color3.fromRGB(255, 105, 170), Enum.Material.Neon)
sign(playMovie, "Assistir ao filme")
local movieLines = {
    "Uma pequena exploradora encontra pegadas gigantes na floresta...",
    "Um dinossauro gentil aparece e guia a dupla por um vale secreto.",
    "No final, todos descobrem que a amizade e a maior aventura!"
}
local movieIndex = 0
prompt(playMovie, "Assistir", "Filme de dinossauros").Triggered:Connect(function(player)
    movieIndex = movieIndex % #movieLines + 1
    notify(player, "Cinema dos Dinossauros", movieLines[movieIndex], 6)
end)

-- Maquina de acai 24 horas (item virtual)
local machine = part("Maquina de Acai 24h", Vector3.new(6, 8, 5), Vector3.new(36, 4, -78),
    Color3.fromRGB(145, 75, 190), Enum.Material.SmoothPlastic)
local window = part("Visor da Maquina", Vector3.new(4, 2.5, 0.25), Vector3.new(36, 5, -75.35),
    Color3.fromRGB(245, 170, 235), Enum.Material.Glass)
sign(machine, "ACAI 24H 🍧")
local acaiPrompt = prompt(machine, "Pegar acai", "Maquina de acai")
acaiPrompt.Triggered:Connect(function(player)
    local stats = player:FindFirstChild("leaderstats")
    local treats = stats and stats:FindFirstChild("Doces")
    if treats then treats.Value += 1 end
    notify(player, "Açai prontinho!", "Voce ganhou um acai virtual! Doces: " ..
        tostring(treats and treats.Value or 1), 4)
end)

-- Trampolim: impulso de voo por 9,7 segundos
local trampoline = part("Trampolim Voador", Vector3.new(14, 1, 14), Vector3.new(-36, 1, -78),
    Color3.fromRGB(255, 105, 190), Enum.Material.Neon)
trampoline.Shape = Enum.PartType.Cylinder
trampoline.Orientation = Vector3.new(0, 0, 90)
sign(trampoline, "Pule e voe por 9,7 segundos!")
local debounce = {}
trampoline.Touched:Connect(function(hit)
    local character = hit:FindFirstAncestorOfClass("Model")
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local hrp = character and character:FindFirstChild("HumanoidRootPart")
    if not humanoid or not hrp or debounce[character] then return end
    debounce[character] = true
    local player = Players:GetPlayerFromCharacter(character)
    local attachment = Instance.new("Attachment")
    attachment.Name = "ImpulsoDoTrampolim"
    attachment.Parent = hrp
    local velocity = Instance.new("LinearVelocity")
    velocity.Name = "VooDoTrampolim"
    velocity.Attachment0 = attachment
    velocity.RelativeTo = Enum.ActuatorRelativeTo.World
    velocity.VectorVelocity = Vector3.new(0, 62, 0)
    velocity.MaxForce = 100000
    velocity.Parent = hrp
    if player then notify(player, "UUUHUUU!", "Voando por 9,7 segundos!", 3) end
    task.delay(9.7, function()
        if velocity then velocity:Destroy() end
        if attachment then attachment:Destroy() end
        debounce[character] = nil
    end)
end)

-- Biblioteca e livros colecionaveis
local libraryFloor = part("Piso da Biblioteca", Vector3.new(42, 1, 30), Vector3.new(0, 0, -145),
    Color3.fromRGB(120, 76, 100), Enum.Material.WoodPlanks)
local shelf = part("Estante de Livros", Vector3.new(28, 10, 2), Vector3.new(0, 5, -157),
    Color3.fromRGB(100, 55, 45), Enum.Material.Wood)
sign(shelf, "BIBLIOTECA DOS SONHOS")
local bookColors = {
    Color3.fromRGB(220, 80, 130), Color3.fromRGB(80, 150, 210),
    Color3.fromRGB(130, 190, 120), Color3.fromRGB(235, 180, 75),
    Color3.fromRGB(160, 110, 210), Color3.fromRGB(245, 130, 180)
}
for i = 1, 12 do
    local x = -12 + (i - 1) * 2.15
    local y = (i <= 6) and 3.5 or 7.3
    part("Livro Decorativo", Vector3.new(1.4, 3, 1), Vector3.new(x, y, -155.4),
        bookColors[(i - 1) % #bookColors + 1], Enum.Material.SmoothPlastic)
end

local bookStand = part("Livro Interativo", Vector3.new(3, 1, 2), Vector3.new(0, 1.2, -143),
    Color3.fromRGB(255, 220, 150), Enum.Material.Wood)
sign(bookStand, "Livro de historias")
prompt(bookStand, "Ler", "Livro encantado").Triggered:Connect(function(player)
    notify(player, "Livro encantado", "Era uma vez uma princesa que transformou seus sonhos em um reino onde tudo era possivel.", 7)
end)

-- Contador simples de doces virtuais
Players.PlayerAdded:Connect(function(player)
    local leaderstats = Instance.new("Folder")
    leaderstats.Name = "leaderstats"
    leaderstats.Parent = player
    local treats = Instance.new("IntValue")
    treats.Name = "Doces"
    treats.Value = 0
    treats.Parent = leaderstats
end)

print("Atualizacao 5 carregada: cinema, acai, trampolim e biblioteca.")
