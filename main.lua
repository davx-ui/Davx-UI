local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "DavxHub"
gui.Parent = player:WaitForChild("PlayerGui")

-- BUTTON OPEN
local openBtn = Instance.new("TextButton", gui)
openBtn.Size = UDim2.new(0,100,0,40)
openBtn.Position = UDim2.new(0,20,0,100)
openBtn.Text = "OPEN HUB"

-- FRAME MENU
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,260,0,320)
frame.Position = UDim2.new(0.5,-130,0.5,-160)
frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
frame.Visible = false

-- TITLE
local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1,0,0,40)
title.Text = "DAVX HUB"
title.BackgroundTransparency = 1
title.TextColor3 = Color3.new(1,1,1)

-- CLOSE BUTTON
local closeBtn = Instance.new("TextButton", frame)
closeBtn.Size = UDim2.new(0,40,0,30)
closeBtn.Position = UDim2.new(1,-45,0,5)
closeBtn.Text = "X"

-- STATUS
local noclipOn = false
local speedOn = false

-- NOCLIP BUTTON
local noclipBtn = Instance.new("TextButton", frame)
noclipBtn.Size = UDim2.new(0,200,0,40)
noclipBtn.Position = UDim2.new(0,30,0,60)
noclipBtn.Text = "Noclip: OFF"

-- SPEED BUTTON
local speedBtn = Instance.new("TextButton", frame)
speedBtn.Size = UDim2.new(0,200,0,40)
speedBtn.Position = UDim2.new(0,30,0,110)
speedBtn.Text = "Speed: OFF"

-- NOCLIP FUNCTION
game:GetService("RunService").Stepped:Connect(function()
	if noclipOn then
		local char = player.Character
		if char then
			for _,v in pairs(char:GetDescendants()) do
				if v:IsA("BasePart") then
					v.CanCollide = false
				end
			end
		end
	end
end)

-- TOGGLE NOCLIP
noclipBtn.MouseButton1Click:Connect(function()
	noclipOn = not noclipOn
	noclipBtn.Text = "Noclip: " .. (noclipOn and "ON" or "OFF")
end)

-- TOGGLE SPEED
speedBtn.MouseButton1Click:Connect(function()
	speedOn = not speedOn
	speedBtn.Text = "Speed: " .. (speedOn and "ON" or "OFF")
	
	local char = player.Character
	if char and char:FindFirstChildOfClass("Humanoid") then
		char:FindFirstChildOfClass("Humanoid").WalkSpeed = speedOn and 50 or 16
	end
end)

-- OPEN / CLOSE
openBtn.MouseButton1Click:Connect(function()
	frame.Visible = true
end)

closeBtn.MouseButton1Click:Connect(function()
	frame.Visible = false
end)
