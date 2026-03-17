-- Spax TP Script

-- Create the medium rectangle container
local container = Instance.new("Frame")
container.Size = UDim2.new(0.3, 0, 0.2, 0)
container.Position = UDim2.new(0.35, 0, 0.4, 0)
container.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
container.BorderSizePixel = 0
container.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

-- Create Auto Desync/Reset Button
local autoDesyncButton = Instance.new("TextButton")
autoDesyncButton.Size = UDim2.new(0.4, 0, 0.5, 0)
autoDesyncButton.Position = UDim2.new(0.1, 0, 0.1, 0)
autoDesyncButton.Text = "Auto Desync/Reset"
autoDesyncButton.Parent = container

autoDesyncButton.MouseButton1Click:Connect(function()
    -- Auto Desync/Reset Functionality
    print("Auto desync/reset activated.")
end)

-- Create Auto Steal Button
local autoStealButton = Instance.new("TextButton")
autoStealButton.Size = UDim2.new(0.4, 0, 0.5, 0)
autoStealButton.Position = UDim2.new(0.55, 0, 0.1, 0)
autoStealButton.Text = "Auto Steal"
autoStealButton.Parent = container

autoStealButton.MouseButton1Click:Connect(function()
    -- Auto Steal Functionality
    print("Auto steal activated.")
end)