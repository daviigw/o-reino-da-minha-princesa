-- O Reino da Minha Princesa - Atualizacao 6
-- Camarim dos Sonhos: penteadeira rosa, kit de maquiagem virtual e guarda-roupa.
-- Prototipo Luau: teste no Roblox Studio antes de publicar.

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local ROOT_NAME = "Atualizacao6_Camarim"
local previous = Workspace:FindFirstChild(ROOT_NAME)
if previous then previous:Destroy() end

local root = Instance.new("Folder")
root.Name = ROOT_NAME
root.Parent = Workspace

local function makePart(name, size, position, color, material, parent)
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

local function addPrompt(part, action, object)
    local prompt = Instance.new("ProximityPrompt")
    prompt.ActionText = action
    prompt.ObjectText = object
    prompt.HoldDuration = 0.3
    prompt.MaxActivationDistance = 10
    prompt.Parent = part
    return prompt
end

local function addSign(part, title)
    local gui = Instance.new("BillboardGui")
    gui.Size = UDim2.fromOffset(250, 60)
    gui.StudsOffset = Vector3.new(0, 3, 0)
    gui.AlwaysOnTop = true
    gui.Parent = part
    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundColor3 = Color3.fromRGB(255, 224, 242)
    label.BackgroundTransparency = 0.08
    label.TextColor3 = Color3.fromRGB(130, 55, 105)
    label.Font = Enum.Font.GothamBold
    label.TextScaled = true
    label.Text = title
    label.Parent = gui
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 14)
    corner.Parent = label
end

local function message(player, title, body)
    local guiParent = player:FindFirstChildOfClass("PlayerGui")
    if not guiParent then return end
    local gui = Instance.new("ScreenGui")
    gui.Name = "CamarimAviso"
    gui.ResetOnSpawn = false
    gui.Parent = guiParent
    local frame = Instance.new("Frame")
    frame.AnchorPoint = Vector2.new(0.5, 0)
    frame.Position = UDim2.new(0.5, 0, 0.1, 0)
    frame.Size = UDim2.new(0.82, 0, 0, 105)
    frame.BackgroundColor3 = Color3.fromRGB(255, 224, 242)
    frame.BorderSizePixel = 0
    frame.Parent = gui
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 18)
    corner.Parent = frame
    local heading = Instance.new("TextLabel")
    heading.BackgroundTransparency = 1
    heading.Position = UDim2.fromOffset(10, 5)
    heading.Size = UDim2.new(1, -20, 0, 34)
    heading.Font = Enum.Font.GothamBold
    heading.TextScaled = true
    heading.TextColor3 = Color3.fromRGB(145, 55, 110)
    heading.Text = title
    heading.Parent = frame
    local text = Instance.new("TextLabel")
    text.BackgroundTransparency = 1
    text.Position = UDim2.fromOffset(12, 42)
    text.Size = UDim2.new(1, -24, 0, 54)
    text.Font = Enum.Font.Gotham
    text.TextColor3 = Color3.fromRGB(95, 55, 80)
    text.TextWrapped = true
    text.TextScaled = true
    text.Text = body
    text.Parent = frame
    task.delay(4.5, function()
        if gui then gui:Destroy() end
    end)
end

-- Piso e paredes cenograficas do camarim
makePart("Piso Rosa do Camarim", Vector3.new(54, 1, 38), Vector3.new(0, 0, -205),
    Color3.fromRGB(255, 205, 230), Enum.Material.Marble)

-- Penteadeira com espelho iluminado
local vanity = makePart("Penteadeira Rosa", Vector3.new(12, 3, 3), Vector3.new(-15, 2, -205),
    Color3.fromRGB(255, 125, 190), Enum.Material.SmoothPlastic)
makePart("Espelho da Penteadeira", Vector3.new(8, 8, 0.6), Vector3.new(-15, 7.2, -206),
    Color3.fromRGB(255, 235, 250), Enum.Material.Glass)
for _, offset in ipairs({-4.5, 4.5}) do
    local light = makePart("Luz do Espelho", Vector3.new(0.5, 7, 0.5),
        Vector3.new(-15 + offset, 7.2, -205.5), Color3.fromRGB(255, 245, 190), Enum.Material.Neon)
    local point = Instance.new("PointLight")
    point.Color = Color3.fromRGB(255, 190, 225)
    point.Brightness = 1.5
    point.Range = 12
    point.Parent = light
end
addSign(vanity, "PENTEADEIRA ROSA ✨")
addPrompt(vanity, "Usar", "Penteadeira com glitter").Triggered:Connect(function(player)
    message(player, "Brilho de princesa!", "A penteadeira esta pronta para seu momento de beleza. Voce merece brilhar!")
end)

-- Kit de maquiagem inspirado em uma bancada de beleza (itens virtuais)
local makeup = makePart("Kit de Maquiagem", Vector3.new(5, 2, 4), Vector3.new(-2, 1.5, -205),
    Color3.fromRGB(225, 90, 145), Enum.Material.SmoothPlastic)
addSign(makeup, "KIT DE MAQUIAGEM")
local makeupPrompt = addPrompt(makeup, "Abrir kit", "Maquiagem virtual")
makeupPrompt.Triggered:Connect(function(player)
    local stats = player:FindFirstChild("leaderstats")
    local count = stats and stats:FindFirstChild("Beleza")
    if count then count.Value += 1 end
    message(player, "Kit de beleza!", "Voce desbloqueou um visual virtual. Itens de beleza: " ..
        tostring(count and count.Value or 1))
end)

-- Guarda-roupa com portas, prateleiras e roupas decorativas
local closet = makePart("Guarda Roupa dos Sonhos", Vector3.new(16, 13, 4),
    Vector3.new(17, 6.5, -205), Color3.fromRGB(255, 240, 248), Enum.Material.Wood)
makePart("Porta Esquerda do Guarda Roupa", Vector3.new(7.5, 11.5, 0.5),
    Vector3.new(13.1, 6.5, -202.7), Color3.fromRGB(255, 160, 205), Enum.Material.SmoothPlastic)
makePart("Porta Direita do Guarda Roupa", Vector3.new(7.5, 11.5, 0.5),
    Vector3.new(20.9, 6.5, -202.7), Color3.fromRGB(255, 160, 205), Enum.Material.SmoothPlastic)
addSign(closet, "GUARDA-ROUPA MAGICO")
local clothes = {
    {"Vestido de Estrelas", Color3.fromRGB(150, 115, 230)},
    {"Vestido Rosa", Color3.fromRGB(255, 105, 180)},
    {"Look de Jardim", Color3.fromRGB(120, 195, 135)},
    {"Look da Lua", Color3.fromRGB(80, 105, 175)},
    {"Look de Princesa", Color3.fromRGB(255, 220, 140)}
}
local displayFolder = Instance.new("Folder")
displayFolder.Name = "LooksDecorativos"
displayFolder.Parent = root
for i, item in ipairs(clothes) do
    local x = 9 + (i - 1) * 4
    local hanger = makePart("Cabide", Vector3.new(2.5, 0.35, 0.35),
        Vector3.new(x, 10, -199.7), Color3.fromRGB(245, 210, 225), Enum.Material.Metal, displayFolder)
    local dress = makePart(item[1], Vector3.new(2.2, 4, 0.5),
        Vector3.new(x, 7.7, -199.7), item[2], Enum.Material.Fabric, displayFolder)
end

local closetPrompt = addPrompt(closet, "Escolher look", "Guarda-roupa dos sonhos")
closetPrompt.Triggered:Connect(function(player)
    local stats = player:FindFirstChild("leaderstats")
    local unlocked = stats and stats:FindFirstChild("Looks")
    if unlocked then unlocked.Value += 1 end
    message(player, "Closet magico!", "Voce experimentou um look dos sonhos! Looks experimentados: " ..
        tostring(unlocked and unlocked.Value or 1) .. ". Esta versao usa roupas decorativas no cenario.")
end)

Players.PlayerAdded:Connect(function(player)
    local stats = player:FindFirstChild("leaderstats")
    if not stats then
        stats = Instance.new("Folder")
        stats.Name = "leaderstats"
        stats.Parent = player
    end
    for _, name in ipairs({"Beleza", "Looks"}) do
        if not stats:FindFirstChild(name) then
            local value = Instance.new("IntValue")
            value.Name = name
            value.Value = 0
            value.Parent = stats
        end
    end
end)

-- Garante os contadores para jogadores que ja estejam conectados ao iniciar o script
for _, player in ipairs(Players:GetPlayers()) do
    local stats = player:FindFirstChild("leaderstats")
    if not stats then
        stats = Instance.new("Folder")
        stats.Name = "leaderstats"
        stats.Parent = player
    end
    for _, name in ipairs({"Beleza", "Looks"}) do
        if not stats:FindFirstChild(name) then
            local value = Instance.new("IntValue")
            value.Name = name
            value.Value = 0
            value.Parent = stats
        end
    end
end

print("Atualizacao 6 carregada: penteadeira, kit de maquiagem e guarda-roupa.")
