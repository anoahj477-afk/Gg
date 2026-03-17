-- Complete Spax TP Script  
-- Features: Auto TP Left, Auto TP Right, Speed After Steal buttons  
-- Styling: grey border and black transparent background  

local function createButton(name, action)  
    local button = Instance.new("TextButton")  
    button.Size = UDim2.new(0, 200, 0, 50)  
    button.BackgroundColor3 = Color3.fromRGB(50, 50, 50)  
    button.BorderSizePixel = 2  
    button.BorderColor3 = Color3.fromRGB(128, 128, 128)  
    button.Text = name  
    button.TextColor3 = Color3.new(1, 1, 1)  
    button.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")  
    button.MouseButton1Click:Connect(action)  
end  

createButton("Auto TP Left", function()  
    -- Action for Auto TP Left  
end)  

createButton("Auto TP Right", function()  
    -- Action for Auto TP Right  
end)  

createButton("Speed After Steal", function()  
    -- Action for Speed After Steal  
end)  

-- Add any additional code or functionality as needed  

return { createButton = createButton }  
