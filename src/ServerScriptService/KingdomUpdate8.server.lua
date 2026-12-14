-- O Reino da Minha Princesa - Atualizacao 8
-- Zoologico das Maravilhas: habitats e animais interativos.
-- Prototipo Luau. Teste no Roblox Studio antes de publicar.

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local ROOT_NAME = "Atualizacao8_Zoologico"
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

local function sign(host, text)
    local gui = Instance.new("BillboardGui")
    gui.Size = UDim2.fromOffset(230, 58)
    gui.StudsOffset = Vector3.new(0, 3.5, 0)
    gui.AlwaysOnTop = true
    gui.Parent = host
    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundColor3 = Color3.fromRGB(235, 250, 225)
    label.BackgroundTransparency = 0.08
    label.TextColor3 = Color3.fromRGB(55, 100, 65)
    label.Font = Enum.Font.GothamBold
    label.TextScaled = true
    label.Text = text
    label.Parent = gui
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = label
end

local function prompt(host, action, object)
    local p = Instance.new("ProximityPrompt")
    p.ActionText = action
    p.ObjectText = object
    p.MaxActivationDistance = 10
    p.HoldDuration = 0.3
    p.Parent = host
    return p
end

local function tell(player, title, body)
    local pg = player:FindFirstChildOfClass("PlayerGui")
    if not pg then return end
    local gui = Instance.new("ScreenGui")
    gui.Name = "ZooAviso"
    gui.ResetOnSpawn = false
    gui.Parent = pg
    local frame = Instance.new("Frame")
    frame.AnchorPoint = Vector2.new(0.5, 0)
    frame.Position = UDim2.new(0.5, 0, 0.1, 0)
    frame.Size = UDim2.new(0.84, 0, 0, 100)
    frame.BackgroundColor3 = Color3.fromRGB(235, 250, 225)
    frame.BorderSizePixel = 0
    frame.Parent = gui
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 16)
    corner.Parent = frame
    local heading = Instance.new("TextLabel")
    heading.BackgroundTransparency = 1
    heading.Position = UDim2.fromOffset(10, 5)
    heading.Size = UDim2.new(1, -20, 0, 34)
    heading.Font = Enum.Font.GothamBold
    heading.TextScaled = true
    heading.TextColor3 = Color3.fromRGB(55, 100, 65)
    heading.Text = title
    heading.Parent = frame
    local bodyLabel = Instance.new("TextLabel")
    bodyLabel.BackgroundTransparency = 1
    bodyLabel.Position = UDim2.fromOffset(12, 42)
    bodyLabel.Size = UDim2.new(1, -24, 0, 50)
    bodyLabel.Font = Enum.Font.Gotham
    bodyLabel.TextWrapped = true
    bodyLabel.TextScaled = true
    bodyLabel.TextColor3 = Color3.fromRGB(55, 80, 60)
    bodyLabel.Text = body
    bodyLabel.Parent = frame
    task.delay(5, function()
        if gui then gui:Destroy() end
    end)
end

-- Terreno geral do zoologico
part("Praca Central do Zoologico", Vector3.new(110, 1, 95), Vector3.new(0, 0, -320),
    Color3.fromRGB(125, 185, 115), Enum.Material.Grass)
local entrance = part("Entrada do Zoologico", Vector3.new(16, 1, 5), Vector3.new(0, 1, -270),
    Color3.fromRGB(245, 225, 175), Enum.Material.Wood)
sign(entrance, "ZOOLOGICO DAS MARAVILHAS")
local welcome = prompt(entrance, "Conhecer", "Zoologico")
welcome.Triggered:Connect(function(player)
    tell(player, "Bem-vindo ao zoologico!", "Explore os habitats, conheca os animais e descubra curiosidades.")
end)

local function habitat(name, center, floorColor, title)
    local folder = Instance.new("Folder")
    folder.Name = name
    folder.Parent = root
    part(name .. " - Chao", Vector3.new(30, 1, 24), center,
        floorColor, Enum.Material.Grass, folder)
    for _, offset in ipairs({
        Vector3.new(-15, 2, 0), Vector3.new(15, 2, 0),
        Vector3.new(0, 2, -12), Vector3.new(0, 2, 12)
    }) do
        part("Cerca do Habitat", Vector3.new(1, 3, 1),
            center + offset, Color3.fromRGB(115, 80, 55), Enum.Material.Wood, folder)
    end
    local plaque = part("Placa do Habitat", Vector3.new(5, 2, 1),
        center + Vector3.new(0, 2, 14), Color3.fromRGB(245, 240, 205), Enum.Material.Wood, folder)
    sign(plaque, title)
    return folder
end

local function animal(folder, name, center, color, info, special)
    local model = Instance.new("Model")
    model.Name = name
    model.Parent = folder
    local body = part(name .. " - Corpo", Vector3.new(4, 3, 6), center,
        color, Enum.Material.SmoothPlastic, model)
    local head = part(name .. " - Cabeca", Vector3.new(3, 3, 3),
        center + Vector3.new(0, 1.2, -3.3), color, Enum.Material.SmoothPlastic, model)
    for _, dx in ipairs({-0.85, 0.85}) do
        local eye = part("Olho", Vector3.new(0.35, 0.35, 0.2),
            center + Vector3.new(dx, 1.5, -4.85), Color3.fromRGB(25, 25, 25), Enum.Material.SmoothPlastic, model)
    end
    for _, dx in ipairs({-1.2, 1.2}) do
        part("Perna", Vector3.new(0.8, 2, 0.8),
            center + Vector3.new(dx, -1.7, 1.5), color, Enum.Material.SmoothPlastic, model)
    end
    model.PrimaryPart = body
    sign(head, name)
    local interaction = prompt(head, "Conhecer", name)
    interaction.Triggered:Connect(function(player)
        tell(player, name, info)
    end)
    if special then
        local sparkle = Instance.new("PointLight")
        sparkle.Color = Color3.fromRGB(255, 225, 160)
        sparkle.Brightness = 1.2
        sparkle.Range = 10
        sparkle.Parent = head
    end
end

-- Habitat da savana: animais estilizados
local savanna = habitat("Habitat_Savana", Vector3.new(-35, 0.7, -300),
    Color3.fromRGB(205, 180, 110), "SAVANA")
animal(savanna, "Leao Dourado", Vector3.new(-42, 3, -300),
    Color3.fromRGB(220, 160, 65),
    "O leao e conhecido como um grande felino social. Este aqui e um guardiao gentil do reino.")
animal(savanna, "Elefante Amigo", Vector3.new(-28, 3, -300),
    Color3.fromRGB(145, 150, 160),
    "Elefantes possuem excelente memoria e vivem em grupos familiares.")

-- Habitat das florestas
local forest = habitat("Habitat_Floresta", Vector3.new(35, 0.7, -300),
    Color3.fromRGB(90, 155, 90), "FLORESTA")
animal(forest, "Raposa Encantada", Vector3.new(27, 3, -300),
    Color3.fromRGB(220, 115, 55),
    "A raposa encantada e curiosa e adora acompanhar visitantes pelo bosque.", true)
animal(forest, "Urso Panda", Vector3.new(43, 3, -300),
    Color3.fromRGB(225, 225, 220),
    "O panda-gigante se alimenta principalmente de bambu. Este adora tirar sonecas.")

-- Habitat aquatico cenografico
local water = habitat("Habitat_Aquatico", Vector3.new(-35, 0.7, -350),
    Color3.fromRGB(100, 190, 210), "MUNDO AQUATICO")
local pool = part("Lago Azul", Vector3.new(18, 0.4, 12), Vector3.new(-35, 1.5, -350),
    Color3.fromRGB(70, 175, 230), Enum.Material.Glass, water)
pool.Transparency = 0.25
animal(water, "Golfinho Brincalhao", Vector3.new(-35, 3, -350),
    Color3.fromRGB(115, 175, 205),
    "Golfinhos sao mamiferos marinhos inteligentes e comunicativos. Aqui vivem em um lago magico.", true)

-- Habitat polar, com pinguins
local polar = habitat("Habitat_Polar", Vector3.new(35, 0.7, -350),
    Color3.fromRGB(205, 235, 245), "ILHA POLAR")
part("Gelo Decorativo", Vector3.new(18, 1, 12), Vector3.new(35, 1.5, -350),
    Color3.fromRGB(225, 250, 255), Enum.Material.Ice, polar)
animal(polar, "Pinguim Explorador", Vector3.new(35, 3, -350),
    Color3.fromRGB(45, 55, 70),
    "Pinguins sao aves adaptadas a vida na agua e no frio. Nosso explorador adora conhecer novos amigos.", true)

-- Vale dos dinossauros: criaturas ficticias e amigaveis
local dinos = habitat("Habitat_Dinossauros", Vector3.new(0, 0.7, -390),
    Color3.fromRGB(130, 165, 105), "VALE DOS DINOSSAUROS")
animal(dinos, "T-Rex Bebezinho", Vector3.new(-8, 3, -390),
    Color3.fromRGB(95, 165, 100),
    "Este T-Rex de mentirinha e um filhote brincalhao. Ele gosta de acenar para os visitantes.", true)
animal(dinos, "Triceratops Amigo", Vector3.new(8, 3, -390),
    Color3.fromRGB(150, 170, 105),
    "O triceratops tinha tres chifres e uma grande gola ossea. Este so quer fazer amizade.")

-- Criatura fantastica rara
local fantasy = habitat("Habitat_Criaturas_Raras", Vector3.new(0, 0.7, -440),
    Color3.fromRGB(185, 145, 205), "CRIATURAS RARAS")
animal(fantasy, "Unicornio Arco-Iris", Vector3.new(0, 3, -440),
    Color3.fromRGB(245, 225, 255),
    "Um unicornio magico com brilho de arco-iris. Dizem que aparece para quem acredita nos sonhos.", true)

-- Contador de visitas a animais
local function setupStats(player)
    local stats = player:FindFirstChild("leaderstats")
    if not stats then
        stats = Instance.new("Folder")
        stats.Name = "leaderstats"
        stats.Parent = player
    end
    if not stats:FindFirstChild("AnimaisConhecidos") then
        local count = Instance.new("IntValue")
        count.Name = "AnimaisConhecidos"
        count.Value = 0
        count.Parent = stats
    end
end

Players.PlayerAdded:Connect(setupStats)
for _, player in ipairs(Players:GetPlayers()) do setupStats(player) end

-- Incrementa o contador quando um visitante interage com qualquer placa de animal.
for _, descendant in ipairs(root:GetDescendants()) do
    if descendant:IsA("ProximityPrompt") and descendant.ObjectText ~= "Zoologico" then
        descendant.Triggered:Connect(function(player)
            setupStats(player)
            local stat = player.leaderstats:FindFirstChild("AnimaisConhecidos")
            if stat then stat.Value += 1 end
        end)
    end
end

print("Atualizacao 8 carregada: zoologico com habitats e animais interativos.")
