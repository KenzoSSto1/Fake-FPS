-- Fake FPS GUI Script

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Buat ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "FakeFPSGui"
screenGui.Parent = playerGui

-- Buat Frame utama
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 200, 0, 100)
frame.Position = UDim2.new(0, 10, 0, 10)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.BorderSizePixel = 0
frame.Parent = screenGui

-- Buat TextLabel untuk judul
local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, 0, 0, 30)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "Fake FPS"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.Font = Enum.Font.SourceSansBold
titleLabel.TextSize = 20
titleLabel.Parent = frame

-- Buat TextBox untuk input FPS
local fpsInput = Instance.new("TextBox")
fpsInput.Size = UDim2.new(1, -20, 0, 30)
fpsInput.Position = UDim2.new(0, 10, 0, 40)
fpsInput.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
fpsInput.TextColor3 = Color3.fromRGB(255, 255, 255)
fpsInput.PlaceholderText = "Masukkan FPS (misal: 1)"
fpsInput.ClearTextOnFocus = false
fpsInput.Parent = frame

-- Buat Label untuk menampilkan fake FPS
local fpsLabel = Instance.new("TextLabel")
fpsLabel.Size = UDim2.new(1, 0, 0, 30)
fpsLabel.Position = UDim2.new(0, 0, 0, 75)
fpsLabel.BackgroundTransparency = 1
fpsLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
fpsLabel.Font = Enum.Font.SourceSansBold
fpsLabel.TextSize = 20
fpsLabel.Text = "FPS: 60"
fpsLabel.Parent = frame

-- Fungsi untuk update fake FPS
local function updateFPS()
    local input = fpsInput.Text
    local fpsValue = tonumber(input)
    if fpsValue and fpsValue > 0 then
        fpsLabel.Text = "FPS: " .. fpsValue
    else
        fpsLabel.Text = "FPS: 60" -- default normal
    end
end

fpsInput.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        updateFPS()
    end
end)
