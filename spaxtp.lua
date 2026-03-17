-- Spax TP Script

local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local Mouse = Player:GetMouse()

-- Create a medium rectangle container
local ScreenGui = Instance.new("ScreenGui", Player:WaitForChild("PlayerGui"))
local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0, 300, 0, 150)
Frame.Position = UDim2.new(0.5, -150, 0.5, -75)
Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Frame.BackgroundTransparency = 0.5

-- Create LEFT button
local LeftButton = Instance.new("TextButton", Frame)
LeftButton.Size = UDim2.new(0.45, 0, 0.3, 0)
LeftButton.Position = UDim2.new(0.1, 0, 0.35, 0)
LeftButton.Text = "LEFT"

-- Create RIGHT button
local RightButton = Instance.new("TextButton", Frame)
RightButton.Size = UDim2.new(0.45, 0, 0.3, 0)
RightButton.Position = UDim2.new(0.55, 0, 0.35, 0)
RightButton.Text = "RIGHT"

-- Auto desync/reset on execution
function AutoDesync()
    -- Add logic for auto desync/reset
end

-- Dragging functionality for the frame
local dragging = false
local dragInput
local mousePos
local startPos

Frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        startPos = Frame.Position
        mousePos = input.Position
        dragInput = UserInputService.InputChanged:Connect(function(input)
            if dragging then
                Frame.Position = UDim2.new(0, startPos.X.Offset + (input.Position.X - mousePos.X),
                                         0, startPos.Y.Offset + (input.Position.Y - mousePos.Y))
            end
        end)
    end
end)

Frame.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
        dragInput:Disconnect()
    end
end)

-- Auto steal pet mechanics
function AutoStealPet()
    -- Add logic for auto stealing pets
end

-- Connecting button actions
LeftButton.MouseButton1Click:Connect(function()
    AutoStealPet()
end)

RightButton.MouseButton1Click:Connect(function()
    AutoDesync()
end

-- Starting scripts
AutoDesync()
AutoStealPet()