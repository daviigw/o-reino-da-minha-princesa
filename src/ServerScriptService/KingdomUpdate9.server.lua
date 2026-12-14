-- O Reino da Minha Princesa - Atualizacao 9
-- Expedicao dos Sonhos: Lua, nuvem magica, Chernobyl ficticia e passeio do casal.
-- Prototipo Luau. Teste no Roblox Studio antes de publicar.

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local ROOT_NAME = "Atualizacao9_Expedicao"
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

local function sign(host, title)
    local gui = Instance.new("BillboardGui")
    gui.Size = UDim2.fromOffset(260, 62)
    gui.StudsOffset = Vector3.new(0, 3.4, 0)
    gui.AlwaysOnTop = true
    gui.Parent = host
    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundColor3 = Color3.fromRGB(235, 225, 255)
    label.BackgroundTransparency = 0.08
    label.TextColor3 = Color3.fromRGB(75, 55, 125)
    label.Font = Enum.Font.GothamBold
    label.TextScaled = true
    label.Text = title
    label.Parent = gui
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 14)
    corner.Parent = label
end

local function prompt(host, action, object, distance)
    local p = Instance.new("ProximityPrompt")
    p.ActionText = action
    p.ObjectText = object
    p.MaxActivationDistance = distance or 10
    p.HoldDuration = 0.3
    p.Parent = host
    return p
end

local function notify(player, title, message)
    local pg = player:FindFirstChildOfClass("PlayerGui")
    if not pg then return end
    local gui = Instance.new("ScreenGui")
    gui.Name = "ExpedicaoDosSonhosAviso"
    gui.ResetOnSpawn = false
    gui.Parent = pg
    local frame = Instance.new("Frame")
    frame.AnchorPoint = Vector2.new(0.5, 0)
    frame.Position = UDim2.new(0.5, 0, 0.1, 0)
    frame.Size = UDim2.new(0.84, 0, 0, 108)
    frame.BackgroundColor3 = Color3.fromRGB(235, 225, 255)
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
    heading.TextColor3 = Color3.fromRGB(85, 65, 145)
    heading.Text = title
    heading.Parent = frame
    local body = Instance.new("TextLabel")
    body.BackgroundTransparency = 1
    body.Position = UDim2.fromOffset(12, 42)
    body.Size = UDim2.new(1, -24, 0, 58)
    body.Font = Enum.Font.Gotham
    body.TextWrapped = true
    body.TextScaled = true
    body.TextColor3 = Color3.fromRGB(75, 60, 110)
    body.Text = message
    body.Parent = frame
    task.delay(5.5, function()
        if gui then gui:Destroy() end
    end)
end

local function addCounter(player)
    local stats = player:FindFirstChild("leaderstats")
    if not stats then
        stats = Instance.new("Folder")
        stats.Name = "leaderstats"
        stats.Parent = player
    end
    for _, name in ipairs({"Expedicoes", "MemoriasDoCasal"}) do
        if not stats:FindFirstChild(name) then
            local value = Instance.new("IntValue")
            value.Name = name
            value.Value = 0
            value.Parent = stats
        end
    end
end

Players.PlayerAdded:Connect(addCounter)
for _, player in ipairs(Players:GetPlayers()) do addCounter(player) end

local function record(player, counter)
    addCounter(player)
    local stat = player.leaderstats:FindFirstChild(counter)
    if stat then stat.Value += 1 end
end

-- Praca espacial / pedaco cenografico da Lua
local moonFloor = part("Plataforma Lunar", Vector3.new(42, 1, 34), Vector3.new(-45, 0, -500),
    Color3.fromRGB(125, 125, 145), Enum.Material.Slate)
local moon = part("Fragmento Lunar Exposto", Vector3.new(8, 5, 7), Vector3.new(-45, 4, -500),
    Color3.fromRGB(205, 205, 215), Enum.Material.Rock)
moon.Shape = Enum.PartType.Ball
sign(moon, "PEDACO DA LUA 🌕")
prompt(moon, "Examinar", "Fragmento lunar").Triggered:Connect(function(player)
    record(player, "Expedicoes")
    notify(player, "Museu Lunar", "Uma rocha cenografica inspirada na Lua! Imagine quantas historias esse pedacinho do espaco poderia contar.")
end)

-- Nuvem magica: experiencia de curiosidade, sem consumo real.
local cloudFloor = part("Ilha das Nuvens", Vector3.new(38, 1, 30), Vector3.new(5, 0, -500),
    Color3.fromRGB(210, 225, 250), Enum.Material.SmoothPlastic)
local cloud = part("Nuvem de Algodao", Vector3.new(15, 5, 9), Vector3.new(5, 5, -500),
    Color3.fromRGB(255, 255, 255), Enum.Material.Cloud)
cloud.Shape = Enum.PartType.Ball
sign(cloud, "NUVEM MISTERIOSA ☁️")
prompt(cloud, "Descobrir", "Curiosidade da nuvem").Triggered:Connect(function(player)
    record(player, "Expedicoes")
    notify(player, "Qual seria o sabor?", "Nuvens sao feitas de goticulas de agua ou cristais de gelo suspensos no ar. Esta nuvem magica tem gosto imaginario de algodao-doce!")
end)

-- Exposicao ficcional inspirada em Chernobyl: visita educativa e protegida.
local zone = part("Piso da Exposicao Historica", Vector3.new(46, 1, 34), Vector3.new(55, 0, -500),
    Color3.fromRGB(125, 135, 125), Enum.Material.Concrete)
local building = part("Predio Cenografico", Vector3.new(18, 16, 12), Vector3.new(55, 8.5, -500),
    Color3.fromRGB(150, 155, 145), Enum.Material.Concrete)
local roof = part("Telhado Cenografico", Vector3.new(20, 1, 14), Vector3.new(55, 17, -500),
    Color3.fromRGB(75, 80, 75), Enum.Material.Metal)
local warning = part("Painel de Exposicao", Vector3.new(5, 4, 1), Vector3.new(55, 4, -493),
    Color3.fromRGB(235, 205, 90), Enum.Material.SmoothPlastic)
sign(warning, "EXPOSICAO CHERNOBYL")
prompt(warning, "Visitar", "Exposicao historica protegida").Triggered:Connect(function(player)
    record(player, "Expedicoes")
    notify(player, "Visita virtual segura", "Esta e uma representacao educativa ficticia. A visita real a zonas restritas pode envolver riscos; aqui voce explora com seguranca.")
end)

-- Portal de arco-iris
local rainbowFloor = part("Praca do Arco Iris", Vector3.new(44, 1, 32), Vector3.new(110, 0, -500),
    Color3.fromRGB(245, 225, 245), Enum.Material.SmoothPlastic)
local colors = {
    Color3.fromRGB(255, 90, 110), Color3.fromRGB(255, 165, 80),
    Color3.fromRGB(255, 230, 90), Color3.fromRGB(100, 210, 130),
    Color3.fromRGB(90, 160, 255), Color3.fromRGB(160, 110, 235)
}
for i, color in ipairs(colors) do
    local strip = part("Faixa do Arco Iris", Vector3.new(3, 13, 1),
        Vector3.new(94 + i * 5, 7, -500), color, Enum.Material.Neon)
end
local portal = part("Portal das Cores", Vector3.new(5, 8, 1), Vector3.new(110, 4, -500),
    Color3.fromRGB(255, 220, 245), Enum.Material.Neon)
portal.Transparency = 0.2
sign(portal, "PORTAL DAS CORES 🌈")
prompt(portal, "Atravessar", "Portal magico").Triggered:Connect(function(player)
    record(player, "Expedicoes")
    local character = player.Character
    local hrp = character and character:FindFirstChild("HumanoidRootPart")
    if hrp then
        hrp.CFrame = CFrame.new(110, 4, -480)
    end
    notify(player, "Bem-vindo ao lado colorido!", "Voce atravessou o portal magico do reino!")
end)

-- Passeio de casal: dois pontos de encontro e lembranca de visita.
local garden = part("Mirante dos Dois", Vector3.new(26, 1, 20), Vector3.new(155, 0, -500),
    Color3.fromRGB(160, 190, 155), Enum.Material.Grass)
local bench = part("Banco do Casal", Vector3.new(10, 1, 2), Vector3.new(155, 2, -500),
    Color3.fromRGB(150, 95, 65), Enum.Material.Wood)
local back = part("Encosto do Banco", Vector3.new(10, 3, 0.7), Vector3.new(155, 3.5, -501),
    Color3.fromRGB(150, 95, 65), Enum.Material.Wood)
local heart = part("Coracao do Mirante", Vector3.new(3, 3, 1), Vector3.new(155, 6, -500),
    Color3.fromRGB(255, 105, 170), Enum.Material.Neon)
sign(heart, "UM LUGAR PARA DOIS 💗")
prompt(bench, "Guardar memoria", "Mirante do casal").Triggered:Connect(function(player)
    record(player, "MemoriasDoCasal")
    notify(player, "Memoria guardada!", "Mais um momento especial neste reino. Que voces tenham muitas aventuras juntos!")
end)

print("Atualizacao 9 carregada: expedicao lunar, nuvem, exposicao ficticia, portal e mirante.")
