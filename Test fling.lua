-- Mobile-friendly toggle menu (Delta / any executor)
-- Research / lab use only

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

-- === UI ===
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CHIP_MobileMenu"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 180, 0, 90)
Frame.Position = UDim2.new(0.02, 0, 0.35, 0)
Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Draggable = true
Frame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = Frame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 28)
Title.BackgroundTransparency = 1
Title.Text = "CHIP Control"
Title.TextColor3 = Color3.fromRGB(220, 220, 220)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.Parent = Frame

-- Toggle button
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0.9, 0, 0, 36)
ToggleBtn.Position = UDim2.new(0.05, 0, 0.4, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
ToggleBtn.Text = "Fling: OFF"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.Font = Enum.Font.Gotham
ToggleBtn.TextSize = 13
ToggleBtn.Parent = Frame

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 6)
ToggleCorner.Parent = ToggleBtn

-- State
local enabled = false

local function updateButton()
    if enabled then
        ToggleBtn.Text = "Fling: ON"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(40, 140, 70)
    else
        ToggleBtn.Text = "Fling: OFF"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
    end
end

ToggleBtn.MouseButton1Click:Connect(function()
    enabled = not enabled
    updateButton()
    -- сюда позже подключается сама функция
    print("[CHIP] Toggle state:", enabled)
end)

-- Минимальная поддержка тача
ToggleBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        enabled = not enabled
        updateButton()
        print("[CHIP] Toggle state:", enabled)
    end
end)

print("[CHIP] Mobile toggle menu loaded.")
