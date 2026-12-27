--====================================
--          ARSYAD HUB
--             V1.0
--====================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- Hapus UI lama
local Old = PlayerGui:FindFirstChild("ARSYAD_HUB")
if Old then
    Old:Destroy()
end

-- ScreenGui
local Gui = Instance.new("ScreenGui")
Gui.Name = "ARSYAD_HUB"
Gui.ResetOnSpawn = false
Gui.Parent = PlayerGui

-- Main Frame
local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(320, 240)
Main.Position = UDim2.new(0.5, -160, 0.5, -120)
Main.BackgroundColor3 = Color3.fromRGB(18, 20, 30)
Main.BorderSizePixel = 0
Main.Parent = Gui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = Main

-- Header
local Header = Instance.new("TextLabel")
Header.Size = UDim2.new(1, 0, 0, 45)
Header.BackgroundColor3 = Color3.fromRGB(35, 65, 120)
Header.Text = "ARSYAD HUB"
Header.TextColor3 = Color3.new(1,1,1)
Header.TextSize = 20
Header.Font = Enum.Font.GothamBold
Header.Parent = Main

-- Status
local Status = Instance.new("TextLabel")
Status.Position = UDim2.fromOffset(10, 55)
Status.Size = UDim2.new(1, -20, 0, 30)
Status.BackgroundTransparency = 1
Status.Text = "Welcome to ARSYAD HUB!"
Status.TextColor3 = Color3.fromRGB(180, 220, 255)
Status.TextSize = 14
Status.Parent = Main

-- Button creator
local function CreateButton(name, y, callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -20, 0, 38)
    Button.Position = UDim2.fromOffset(10, y)
    Button.BackgroundColor3 = Color3.fromRGB(35, 65, 120)
    Button.Text = name
    Button.TextColor3 = Color3.new(1,1,1)
    Button.TextSize = 14
    Button.Font = Enum.Font.GothamBold
    Button.Parent = Main

    local C = Instance.new("UICorner")
    C.CornerRadius = UDim.new(0, 8)
    C.Parent = Button

    Button.MouseButton1Click:Connect(callback)
end

CreateButton("FARM", 95, function()
    Status.Text = "Farm menu selected"
end)

CreateButton("SETTINGS", 140, function()
    Status.Text = "Settings selected"
end)

CreateButton("CLOSE", 185, function()
    Gui:Destroy()
end)

print("ARSYAD HUB LOADED")
