-- O Reino da Minha Princesa - Atualizacao 7
-- Celular de bateria infinita, sapatos flutuantes e casa movel.
-- Prototipo Luau: testar no Roblox Studio antes de publicar.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local ROOT_NAME = "Atualizacao7_TecnologiaMobilidade"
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

local function prompt(host, action, object, hold)
    local p = Instance.new("ProximityPrompt")
    p.ActionText = action
    p.ObjectText = object
    p.MaxActivationDistance = 12
    p.HoldDuration = hold or 0.3
    p.Parent = host
    return p
end

local function sign(host, text)
    local gui = Instance.new("BillboardGui")
    gui.Size = UDim2.fromOffset(260, 65)
    gui.StudsOffset = Vector3.new(0, 3.3, 0)
    gui.AlwaysOnTop = true
    gui.Parent = host
    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundColor3 = Color3.fromRGB(235, 225, 255)
    label.BackgroundTransparency = 0.08
    label.TextColor3 = Color3.fromRGB(75, 60, 125)
    label.Font = Enum.Font.GothamBold
    label.TextScaled = true
    label.Text = text
    label.Parent = gui
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 14)
    corner.Parent = label
end

local function notify(player, title, body)
    local pg = player:FindFirstChildOfClass("PlayerGui")
    if not pg then return end
    local gui = Instance.new("ScreenGui")
    gui.Name = "TecnologiaDosSonhosAviso"
    gui.ResetOnSpawn = false
    gui.Parent = pg
    local frame = Instance.new("Frame")
    frame.AnchorPoint = Vector2.new(0.5, 0)
    frame.Position = UDim2.new(0.5, 0, 0.1, 0)
    frame.Size = UDim2.new(0.84, 0, 0, 100)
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
    local bodyLabel = Instance.new("TextLabel")
    bodyLabel.BackgroundTransparency = 1
    bodyLabel.Position = UDim2.fromOffset(12, 42)
    bodyLabel.Size = UDim2.new(1, -24, 0, 50)
    bodyLabel.Font = Enum.Font.Gotham
    bodyLabel.TextWrapped = true
    bodyLabel.TextScaled = true
    bodyLabel.TextColor3 = Color3.fromRGB(75, 60, 110)
    bodyLabel.Text = body
    bodyLabel.Parent = frame
    task.delay(4.5, function()
        if gui then gui:Destroy() end
    end)
end

-- Celular magico: interacao virtual de bateria infinita
local phoneStand = part("Pedestal do Celular", Vector3.new(7, 2, 5), Vector3.new(-30, 1, -245),
    Color3.fromRGB(175, 135, 235), Enum.Material.Neon)
local phone = part("Celular de Bateria Infinita", Vector3.new(2.4, 4, 0.35),
    Vector3.new(-30, 4, -245), Color3.fromRGB(40, 40, 55), Enum.Material.SmoothPlastic)
local screen = part("Tela Infinita", Vector3.new(2.1, 3.4, 0.08),
    Vector3.new(-30, 4, -244.78), Color3.fromRGB(155, 220, 255), Enum.Material.Neon)
sign(phone, "CELULAR INFINITO 📱")
prompt(phone, "Ativar", "Celular que nunca descarrega").Triggered:Connect(function(player)
    local stats = player:FindFirstChild("leaderstats")
    local charges = stats and stats:FindFirstChild("EnergiaInfinita")
    if charges then charges.Value += 1 end
    notify(player, "Bateria em 100% para sempre!", "Seu celular magico nunca fica sem bateria neste reino. Ativacoes: " ..
        tostring(charges and charges.Value or 1))
end)

-- Sapatos encantados: salto melhorado e flutuacao curta.
local shoeStand = part("Pedestal dos Sapatos", Vector3.new(8, 2, 5), Vector3.new(-10, 1, -245),
    Color3.fromRGB(255, 140, 195), Enum.Material.Neon)
local leftShoe = part("Sapato Encantado Esquerdo", Vector3.new(2.6, 1, 4),
    Vector3.new(-12, 2.8, -245), Color3.fromRGB(255, 215, 235), Enum.Material.SmoothPlastic)
local rightShoe = part("Sapato Encantado Direito", Vector3.new(2.6, 1, 4),
    Vector3.new(-8, 2.8, -245), Color3.fromRGB(255, 215, 235), Enum.Material.SmoothPlastic)
sign(shoeStand, "SAPATOS FLUTUANTES 👟")
local shoeCooldown = {}
prompt(shoeStand, "Experimentar", "Sapatos de salto e flutuacao").Triggered:Connect(function(player)
    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local hrp = character and character:FindFirstChild("HumanoidRootPart")
    if not humanoid or not hrp or shoeCooldown[player] then return end
    shoeCooldown[player] = true
    local oldJumpPower = humanoid.JumpPower
    local oldJumpHeight = humanoid.JumpHeight
    local oldUseJumpPower = humanoid.UseJumpPower
    humanoid.UseJumpPower = true
    humanoid.JumpPower = 95
    local attachment = Instance.new("Attachment")
    attachment.Name = "SapatosFlutuantesAttachment"
    attachment.Parent = hrp
    local force = Instance.new("VectorForce")
    force.Name = "FlutuacaoDosSapatos"
    force.Attachment0 = attachment
    force.RelativeTo = Enum.ActuatorRelativeTo.World
    force.ApplyAtCenterOfMass = true
    force.Force = Vector3.new(0, hrp.AssemblyMass * Workspace.Gravity * 0.72, 0)
    force.Parent = hrp
    notify(player, "Sapatos encantados!", "Seu salto ficou mais alto e voce vai flutuar por 8 segundos!")
    task.delay(8, function()
        if humanoid and humanoid.Parent then
            humanoid.UseJumpPower = oldUseJumpPower
            humanoid.JumpPower = oldJumpPower
            humanoid.JumpHeight = oldJumpHeight
        end
        if force then force:Destroy() end
        if attachment then attachment:Destroy() end
        shoeCooldown[player] = nil
    end)
end)

-- Casa movel: modelo cenografico que percorre um pequeno trajeto ao interagir.
local house = Instance.new("Model")
house.Name = "CasaMovelDaPrincesa"
house.Parent = root
local houseBase = part("Base da Casa", Vector3.new(20, 1.2, 14), Vector3.new(20, 1.2, -245),
    Color3.fromRGB(255, 230, 210), Enum.Material.Wood, house)
local body = part("Corpo da Casa", Vector3.new(18, 9, 12), Vector3.new(20, 6.3, -245),
    Color3.fromRGB(255, 245, 250), Enum.Material.SmoothPlastic, house)
local roof = part("Telhado Rosa", Vector3.new(20, 1.2, 14), Vector3.new(20, 11.4, -245),
    Color3.fromRGB(235, 100, 165), Enum.Material.Slate, house)
local door = part("Porta da Casa", Vector3.new(3, 6, 0.5), Vector3.new(20, 4.2, -238.7),
    Color3.fromRGB(150, 90, 175), Enum.Material.Wood, house)
for _, x in ipairs({14, 26}) do
    part("Janela da Casa", Vector3.new(3.5, 3, 0.35), Vector3.new(x, 7, -238.65),
        Color3.fromRGB(150, 220, 255), Enum.Material.Glass, house)
end
for _, x in ipairs({13, 27}) do
    local wheel = part("Roda Decorativa", Vector3.new(3, 3, 1), Vector3.new(x, 1.5, -251),
        Color3.fromRGB(65, 65, 80), Enum.Material.Rubber, house)
    wheel.Shape = Enum.PartType.Cylinder
    wheel.Orientation = Vector3.new(0, 0, 90)
end
house.PrimaryPart = houseBase
sign(body, "CASA MOVEL DA PRINCESA 🏡")
local ridePrompt = prompt(body, "Passear", "Casa que viaja pelo reino", 0.5)
local moving = false
local route = {
    CFrame.new(20, 1.2, -245),
    CFrame.new(20, 1.2, -275),
    CFrame.new(45, 1.2, -275),
    CFrame.new(45, 1.2, -245),
    CFrame.new(20, 1.2, -245)
}
ridePrompt.Triggered:Connect(function(player)
    if moving then
        notify(player, "A casinha ja esta passeando!", "Espere ela terminar o passeio.")
        return
    end
    moving = true
    notify(player, "Passeio iniciado!", "A casa vai fazer um pequeno tour pelo reino.")
    task.spawn(function()
        for i = 2, #route do
            if not house.Parent then break end
            local start = house:GetPivot()
            local target = route[i]
            local duration = 4
            local elapsed = 0
            while elapsed < duration and house.Parent do
                local dt = task.wait()
                elapsed += dt
                local alpha = math.clamp(elapsed / duration, 0, 1)
                house:PivotTo(start:Lerp(target, alpha))
            end
            if house.Parent then house:PivotTo(target) end
        end
        moving = false
        if player and player.Parent then
            notify(player, "Passeio concluido!", "A casa voltou ao jardim. Que tal mais uma volta?")
        end
    end)
end)

Players.PlayerAdded:Connect(function(player)
    local stats = player:FindFirstChild("leaderstats")
    if not stats then
        stats = Instance.new("Folder")
        stats.Name = "leaderstats"
        stats.Parent = player
    end
    if not stats:FindFirstChild("EnergiaInfinita") then
        local value = Instance.new("IntValue")
        value.Name = "EnergiaInfinita"
        value.Value = 0
        value.Parent = stats
    end
end)

for _, player in ipairs(Players:GetPlayers()) do
    local stats = player:FindFirstChild("leaderstats")
    if not stats then
        stats = Instance.new("Folder")
        stats.Name = "leaderstats"
        stats.Parent = player
    end
    if not stats:FindFirstChild("EnergiaInfinita") then
        local value = Instance.new("IntValue")
        value.Name = "EnergiaInfinita"
        value.Value = 0
        value.Parent = stats
    end
end

print("Atualizacao 7 carregada: celular infinito, sapatos flutuantes e casa movel.")
