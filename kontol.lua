-- Script Server Age - Notif UI Jam + Menit
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Bikin UI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ServerAgeUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 220, 0, 50)
frame.Position = UDim2.new(0.5, -110, 0, 20) -- atas tengah
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
frame.BackgroundTransparency = 0.3
frame.BorderSizePixel = 0
frame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = frame

local textLabel = Instance.new("TextLabel")
textLabel.Size = UDim2.new(1, -10, 1, -10)
textLabel.Position = UDim2.new(0, 5, 0, 5)
textLabel.BackgroundTransparency = 1
textLabel.TextColor3 = Color3.fromRGB(255, 255, 0) -- kuning
textLabel.TextScaled = true
textLabel.Font = Enum.Font.GothamBold
textLabel.Text = "Server Age: 00h 00m"
textLabel.Parent = frame

-- Fungsi hitung jam + menit
local function getServerAge()
	local ageSeconds = tick() -- umur server dalam detik
	local hours = math.floor(ageSeconds / 3600)
	local minutes = math.floor((ageSeconds % 3600) / 60)
	return string.format("%02dh %02dm", hours, minutes)
end

-- Update tiap 10 detik biar nggak spam
while task.wait(10) do
	textLabel.Text = "Server Age: " .. getServerAge()
end
