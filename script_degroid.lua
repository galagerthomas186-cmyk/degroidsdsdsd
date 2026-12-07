-- Создаем главное окно
local GUI = Instance.new("ScreenGui", game.Players.LocalPlayer.PlayerGui)
GUI.Name = "Xeno GUI"
GUI.Visible = false
GUI.ResetOnSpawn = false

-- Создаем основное окно
local MainFrame = Instance.new("Frame", GUI)
MainFrame.Size = UDim2.new(0, 400, 0, 300)
MainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
MainFrame.BackgroundTransparency = 0.5
MainFrame.Position = UDim2.new(0.5, -200, 0.5, -150)
MainFrame.CornerRadius = UDim.new(0, 10)

-- Создаем блоки и функции
local Blocks = {}
local SelectedBlock = nil

local function CreateBlock(name)
    local BlockFrame = Instance.new("Frame", MainFrame)
    BlockFrame.Size = UDim2.new(0, 100, 0, 100)
    BlockFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    BlockFrame.BackgroundTransparency = 0.5
    BlockFrame.Position = UDim2.new(0.1, (table.getn(Blocks) - 1) * 110, 0.1, 0)
    BlockFrame.CornerRadius = UDim.new(0, 10)

    local BlockLabel = Instance.new("TextLabel", BlockFrame)
    BlockLabel.Text = name
    BlockLabel.Size = UDim2.new(1, 0, 1, 0)
    BlockLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    BlockLabel.BackgroundTransparency = 1

    table.insert(Blocks, BlockFrame)

    BlockFrame.MouseButton1Click:Connect(function()
        if SelectedBlock then
            SelectedBlock.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        end
        SelectedBlock = BlockFrame
        BlockFrame.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
    end)
end

CreateBlock("Aim")
CreateBlock("Visuals")
CreateBlock("Movement")

-- Создаем область для функций
local FunctionsFrame = Instance.new("Frame", MainFrame)
FunctionsFrame.Size = UDim2.new(0, 300, 0, 280)
FunctionsFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
FunctionsFrame.BackgroundTransparency = 0.5
FunctionsFrame.Position = UDim2.new(0.32, 0, 0.1, 0)
FunctionsFrame.CornerRadius = UDim.new(0, 10)

-- Функции блока Aim
local AimFrame = Instance.new("Frame", FunctionsFrame)
AimFrame.Size = UDim2.new(0, 280, 0, 270)
AimFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
AimFrame.BackgroundTransparency = 0.5
AimFrame.Visible = false

-- Silent Aim
local SilentAimToggle = Instance.new("TextButton", AimFrame)
SilentAimToggle.Size = UDim2.new(0, 280, 0, 50)
SilentAimToggle.Text = "Silent Aim"
SilentAimToggle.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
SilentAimToggle.BackgroundTransparency = 0.5
SilentAimToggle.TextColor3 = Color3.fromRGB(0, 0, 0)
SilentAimToggle.CornerRadius = UDim.new(0, 10)

local FovSlider = Instance.new("Slider", SilentAimToggle)
FovSlider.Size = UDim2.new(0, 280, 0, 50)
FovSlider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
FovSlider.BackgroundTransparency = 0.5
FovSlider.Position = UDim2.new(0, 0, 1, -50)
FovSlider.MinValue = 0
FovSlider.MaxValue = 100
FovSlider.DefaultValue = 50

-- Target Part
local TargetPartToggle = Instance.new("TextButton", AimFrame)
TargetPartToggle.Size = UDim2.new(0, 280, 0, 50)
TargetPartToggle.Text = "Target Part"
TargetPartToggle.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
TargetPartToggle.BackgroundTransparency = 0.5
TargetPartToggle.TextColor3 = Color3.fromRGB(0, 0, 0)
TargetPartToggle.CornerRadius = UDim.new(0, 10)

-- Функции блока Visuals
local VisualsFrame = Instance.new("Frame", FunctionsFrame)
VisualsFrame.Size = UDim2.new(0, 280, 0, 270)
VisualsFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
VisualsFrame.BackgroundTransparency = 0.5
VisualsFrame.Visible = false

-- Full Bright
local FullBrightSlider = Instance.new("Slider", VisualsFrame)
FullBrightSlider.Size = UDim2.new(0, 280, 0, 50)
FullBrightSlider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
FullBrightSlider.BackgroundTransparency = 0.5
FullBrightSlider.Position = UDim2.new(0, 0, 1, -50)
FullBrightSlider.MinValue = 0
FullBrightSlider.MaxValue = 100
FullBrightSlider.DefaultValue = 50

-- No Fog
local NoFogToggle = Instance.new("TextButton", VisualsFrame)
NoFogToggle.Size = UDim2.new(0, 280, 0, 50)
NoFogToggle.Text = "No Fog"
NoFogToggle.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
NoFogToggle.BackgroundTransparency = 0.5
NoFogToggle.TextColor3 = Color3.fromRGB(0, 0, 0)
NoFogToggle.CornerRadius = UDim.new(0, 10)

-- Функции блока Movement
local MovementFrame = Instance.new("Frame", FunctionsFrame)
MovementFrame.Size = UDim2.new(0, 280, 0, 270)
MovementFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
MovementFrame.BackgroundTransparency = 0.5
MovementFrame.Visible = false

-- Speed
local SpeedSlider = Instance.new("Slider", MovementFrame)
SpeedSlider.Size = UDim2.new(0, 280, 0, 50)
SpeedSlider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
SpeedSlider.BackgroundTransparency = 0.5
SpeedSlider.Position = UDim2.new(0, 0, 1, -50)
SpeedSlider.MinValue = 1
SpeedSlider.MaxValue = 10
SpeedSlider.DefaultValue = 1

-- Bind
local BindFrame = Instance.new("Frame", FunctionsFrame)
BindFrame.Size = UDim2.new(0, 280, 0, 270)
BindFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
BindFrame.BackgroundTransparency = 0.5
BindFrame.Visible = false

-- Создаем кнопку для открытия GUI
local OpenButton = Instance.new("TextButton", game.Players.LocalPlayer.PlayerGui.ScreenGui)
OpenButton.Size = UDim2.new(0, 100, 0, 50)
OpenButton.Position = UDim2.new(0.5, -50, 0.5, -25)
OpenButton.Text = "Open GUI"
OpenButton.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
OpenButton.BackgroundTransparency = 0.5
OpenButton.TextColor3 = Color3.fromRGB(0, 0, 0)
OpenButton.CornerRadius = UDim.new(0, 10)

OpenButton.MouseButton1Click:Connect(function()
    GUI.Visible = not GUI.Visible
end)

-- Обработка нажатия на кнопку Right Shift для открытия GUI
game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessed)
    if input.KeyCode == Enum.KeyCode.RightShift and not gameProcessed then
        GUI.Visible = not GUI.Visible
    end
end)

-- Закрытие GUI по нажатию на крестик
local CloseButton = Instance.new("TextButton", GUI)
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -35, 0, 5)
CloseButton.Text = "X"
CloseButton.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
CloseButton.BackgroundTransparency = 0.5
CloseButton.TextColor3 = Color3.fromRGB(0, 0, 0)
CloseButton.CornerRadius = UDim.new(0, 15)

CloseButton.MouseButton1Click:Connect(function()
    GUI.Visible = false
end)
