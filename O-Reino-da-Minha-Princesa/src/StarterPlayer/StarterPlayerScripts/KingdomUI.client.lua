-- Interface do jogador.
-- Coloque como LocalScript em StarterPlayer > StarterPlayerScripts.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local remotes = ReplicatedStorage:WaitForChild("KingdomRemotes")
local updateEvent = remotes:WaitForChild("ProgressUpdated")
local getProgress = remotes:WaitForChild("GetProgress")

local gui = Instance.new("ScreenGui")
gui.Name = "KingdomHUD"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local panel = Instance.new("Frame")
panel.Name = "WishPanel"
panel.Size = UDim2.new(0, 300, 0, 360)
panel.Position = UDim2.new(0, 16, 0.5, -180)
panel.BackgroundColor3 = Color3.fromRGB(255, 224, 241)
panel.BackgroundTransparency = 0.08
panel.BorderSizePixel = 0
panel.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 16)
corner.Parent = panel

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 0, 48)
title.Position = UDim2.new(0, 10, 0, 8)
title.BackgroundTransparency = 1
title.Text = "O Reino da Minha Princesa"
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextColor3 = Color3.fromRGB(120, 35, 85)
title.TextWrapped = true
title.Parent = panel

local progressLabel = Instance.new("TextLabel")
progressLabel.Size = UDim2.new(1, -20, 0, 28)
progressLabel.Position = UDim2.new(0, 10, 0, 55)
progressLabel.BackgroundTransparency = 1
progressLabel.Text = "Desejos: carregando..."
progressLabel.Font = Enum.Font.GothamSemibold
progressLabel.TextSize = 14
progressLabel.TextColor3 = Color3.fromRGB(120, 35, 85)
progressLabel.Parent = panel

local list = Instance.new("ScrollingFrame")
list.Name = "WishList"
list.Size = UDim2.new(1, -20, 1, -100)
list.Position = UDim2.new(0, 10, 0, 90)
list.BackgroundColor3 = Color3.fromRGB(255, 245, 250)
list.BorderSizePixel = 0
list.ScrollBarThickness = 6
list.CanvasSize = UDim2.new(0, 0, 0, 0)
list.Parent = panel

local listCorner = Instance.new("UICorner")
listCorner.CornerRadius = UDim.new(0, 10)
listCorner.Parent = list

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 5)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = list

local function render(snapshot)
    if not snapshot then
        return
    end

    progressLabel.Text = string.format(
        "Desejos: %d/%d",
        snapshot.completedCount or 0,
        snapshot.totalCount or 0
    )

    for _, child in ipairs(list:GetChildren()) do
        if child:IsA("TextLabel") then
            child:Destroy()
        end
    end

    for index, wish in ipairs(snapshot.wishes or {}) do
        local item = Instance.new("TextLabel")
        item.Name = wish.id
        item.LayoutOrder = index
        item.Size = UDim2.new(1, -8, 0, 34)
        item.BackgroundColor3 = wish.completed
            and Color3.fromRGB(190, 245, 195)
            or Color3.fromRGB(255, 255, 255)
        item.BorderSizePixel = 0
        item.Font = Enum.Font.Gotham
        item.TextSize = 13
        item.TextXAlignment = Enum.TextXAlignment.Left
        item.TextColor3 = Color3.fromRGB(75, 45, 65)
        item.Text = (wish.completed and "✓  " or "○  ") .. wish.title
        item.Parent = list

        local itemCorner = Instance.new("UICorner")
        itemCorner.CornerRadius = UDim.new(0, 7)
        itemCorner.Parent = item
    end

    task.defer(function()
        list.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 8)
    end)
end

updateEvent.OnClientEvent:Connect(render)

local success, snapshot = pcall(function()
    return getProgress:InvokeServer()
end)

if success then
    render(snapshot)
else
    progressLabel.Text = "Não foi possível carregar os desejos."
    warn("[Reino] Erro ao buscar progresso:", snapshot)
end

print("[Reino] Interface carregada para " .. player.Name)
