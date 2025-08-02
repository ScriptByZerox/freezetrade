local player = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.Name = "GardenTradeUI"

-- UI Frame
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 300, 0, 220)
frame.Position = UDim2.new(0.5, -150, 0.5, -110)
frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
frame.BorderSizePixel = 0

-- UI Buttons and Labels
local plantButton = Instance.new("TextButton", frame)
plantButton.Size = UDim2.new(0, 260, 0, 40)
plantButton.Position = UDim2.new(0, 20, 0, 20)
plantButton.Text = "Plant Seed"
plantButton.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
plantButton.TextColor3 = Color3.new(1, 1, 1)
plantButton.Font = Enum.Font.GothamBold
plantButton.TextSize = 20

local giftButton = Instance.new("TextButton", frame)
giftButton.Size = UDim2.new(0, 260, 0, 40)
giftButton.Position = UDim2.new(0, 20, 0, 70)
giftButton.Text = "Gift Plant"
giftButton.BackgroundColor3 = Color3.fromRGB(255, 170, 0)
giftButton.TextColor3 = Color3.new(1, 1, 1)
giftButton.Font = Enum.Font.GothamBold
giftButton.TextSize = 20

local freezeButton = Instance.new("TextButton", frame)
freezeButton.Size = UDim2.new(0, 260, 0, 40)
freezeButton.Position = UDim2.new(0, 20, 0, 120)
freezeButton.Text = "❄️ Freeze Trade"
freezeButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
freezeButton.TextColor3 = Color3.new(1, 1, 1)
freezeButton.Font = Enum.Font.GothamBold
freezeButton.TextSize = 20

local statusLabel = Instance.new("TextLabel", frame)
statusLabel.Size = UDim2.new(0, 260, 0, 30)
statusLabel.Position = UDim2.new(0, 20, 0, 170)
statusLabel.Text = "Trade: Active"
statusLabel.TextColor3 = Color3.new(1, 1, 1)
statusLabel.BackgroundTransparency = 1
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextSize = 18

-- Internal Storage
local isTradeFrozen = false
local gardenFolder = Instance.new("Folder", workspace)
gardenFolder.Name = player.Name .. "_Garden"

-- Plant Button Logic
plantButton.MouseButton1Click:Connect(function()
	local plant = Instance.new("Part")
	plant.Size = Vector3.new(2, 2, 2)
	plant.Position = player.Character and (player.Character.PrimaryPart.Position + Vector3.new(0, 4, 0)) or Vector3.new(0, 5, 0)
	plant.Anchored = true
	plant.BrickColor = BrickColor.new("Bright green")
	plant.Shape = Enum.PartType.Ball
	plant.Name = "Plant"
	plant.Parent = gardenFolder

	statusLabel.Text = "You planted a seed!"
end)

-- Gift Button Logic
giftButton.MouseButton1Click:Connect(function()
	if isTradeFrozen then
		statusLabel.Text = "❌ Trade is frozen!"
		return
	end

	for _, plant in pairs(gardenFolder:GetChildren()) do
		plant:Destroy()
	end
	statusLabel.Text = "🎁 You gifted your plant!"
end)

-- Freeze Toggle Logic
freezeButton.MouseButton1Click:Connect(function()
	isTradeFrozen = not isTradeFrozen
	if isTradeFrozen then
		statusLabel.Text = "❄️ Trade: Frozen"
		freezeButton.Text = "🔓 Unfreeze Trade"
	else
		statusLabel.Text = "✅ Trade: Active"
		freezeButton.Text = "❄️ Freeze Trade"
	end
end)

-- Cleanup on Exit (optional)
player.AncestryChanged:Connect(function(_, parent)
	if not parent then
		gardenFolder:Destroy()
	end
end)
