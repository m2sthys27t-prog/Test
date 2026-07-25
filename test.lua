-- Создание базового исследовательского интерфейса (GUI)
local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer
local playerGui = localPlayer:WaitForChild("PlayerGui")

-- Удаляем старую версию, если она есть
if playerGui:FindFirstChild("ResearchTradeMenu") then
    playerGui.ResearchTradeMenu:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ResearchTradeMenu"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Главное окно панели
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 280, 0, 500)
mainFrame.Position = UDim2.new(0, 50, 0, 50)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(0, 8)
uiCorner.Parent = mainFrame

-- Заголовок меню
local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, 0, 0, 40)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "m0_3a Research Panel"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextSize = 16
titleLabel.Font = Enum.Font.SourceSansBold
titleLabel.Parent = mainFrame

-- Функция создания кнопок для исследования
local function createButton(name, positionY, color)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.9, 0, 0, 35)
    btn.Position = UDim2.new(0.05, 0, 0, positionY)
    btn.BackgroundColor3 = color or Color3.fromRGB(50, 50, 50)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 14
    btn.Font = Enum.Font.SourceSansSemibold
    btn.Text = name
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = btn
    
    btn.Parent = mainFrame
    return btn
end

-- Добавление элементов интерфейса (соответствует скриншоту)
createButton("Add Random Item", 60, Color3.fromRGB(80, 50, 120))
createButton("Clear Trade", 105, Color3.fromRGB(150, 50, 50))
createButton("Start Trade", 150, Color3.fromRGB(50, 120, 50))
createButton("Make Partner Accept", 195, Color3.fromRGB(50, 120, 50))
createButton("Toggle Noclip: OFF", 240, Color3.fromRGB(80, 50, 120))
createButton("Spawn Fake Player", 285, Color3.fromRGB(50, 50, 150))

print("Исследовательское меню успешно инициализировано.")
