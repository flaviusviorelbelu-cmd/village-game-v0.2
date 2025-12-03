-- FULLY FIXED VILLAGE GAME MANAGER
-- Fixes: Terrain/ground, proper spacing, trading system
print("?? Starting Village Game - FULLY FIXED VERSION...")
-- Create RemoteEvents folder
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local remoteEventsFolder = Instance.new("Folder")
remoteEventsFolder.Name = "RemoteEvents"
remoteEventsFolder.Parent = ReplicatedStorage
-- Create all RemoteEvents
local remoteEvents = {"BuyItem", "SellItem", "ShowShop", "UpdateCurrency", "ShowMessage", "UpdatePlayerData"}
for _, eventName in ipairs(remoteEvents) do
	local remoteEvent = Instance.new("RemoteEvent")
	remoteEvent.Name = eventName
	remoteEvent.Parent = remoteEventsFolder
end
print("? Created RemoteEvents")
wait(1)
-- ============================================
-- VILLAGE BUILDER WITH PROPER TERRAIN
-- ============================================
local function buildVillage()
	print("??? Building Village...")
	local workspace = game.Workspace
	-- CREATE GROUND - FIXED!
	local baseplate = Instance.new("Part")
	baseplate.Name = "Baseplate"
	baseplate.Size = Vector3.new(500, 2, 500)
	baseplate.Position = Vector3.new(0, -1, 0)
	baseplate.Anchored = true
	baseplate.BrickColor = BrickColor.new("Bright green")
	baseplate.Material = Enum.Material.Grass
	baseplate.Parent = workspace
	print("? Created ground/terrain")

	-- Create village folder
	local villageFolder = Instance.new("Folder")
	villageFolder.Name = "Village"
	villageFolder.Parent = workspace

	-- PROPER SPACING VALUES
	local houseRadius = 150
	local shopRadius = 90
	local marketRadius = 40

	-- Create 12 Houses (outer ring)
	for i = 1, 12 do
		local angle = (2 * math.pi / 12) * (i - 1)
		local x = math.cos(angle) * houseRadius
		local z = math.sin(angle) * houseRadius

		local house = Instance.new("Part")
		house.Name = "House_" .. i
		house.Size = Vector3.new(20, 15, 20)
		house.Position = Vector3.new(x, 7.5, z)
		house.Anchored = true
		house.BrickColor = BrickColor.new("Bright red")
		house.Parent = villageFolder

		local roof = Instance.new("WedgePart")
		roof.Size = Vector3.new(20, 8, 22)
		roof.Position = Vector3.new(x, 19, z)
		roof.Anchored = true
		roof.BrickColor = BrickColor.new("Reddish brown")
		roof.Orientation = Vector3.new(0, 90, 0)
		roof.Parent = house
	end
	print("?? Created 12 houses")

	-- Create 4 Shops (middle ring)
	local shops = {
		{name = "General Store", color = "Bright blue", angle = 0},
		{name = "Weapon Shop", color = "Bright red", angle = math.pi/2},
		{name = "Food Store", color = "Bright green", angle = math.pi},
		{name = "Clothing Shop", color = "Bright violet", angle = 3*math.pi/2}
	}

	for _, shopData in ipairs(shops) do
		local x = math.cos(shopData.angle) * shopRadius
		local z = math.sin(shopData.angle) * shopRadius

		local shop = Instance.new("Part")
		shop.Name = shopData.name
		shop.Size = Vector3.new(25, 20, 25)
		shop.Position = Vector3.new(x, 10, z)
		shop.Anchored = true
		shop.BrickColor = BrickColor.new(shopData.color)
		shop.Parent = villageFolder

		local clickDetector = Instance.new("ClickDetector")
		clickDetector.MaxActivationDistance = 15
		clickDetector.Parent = shop
	end
	print("?? Created 4 shops")

	-- Create 6 Market Stalls (inner ring)
	for i = 1, 6 do
		local angle = (2 * math.pi / 6) * (i - 1)
		local x = math.cos(angle) * marketRadius
		local z = math.sin(angle) * marketRadius

		local platform = Instance.new("Part")
		platform.Name = "MarketStall_" .. i
		platform.Size = Vector3.new(10, 1, 10)
		platform.Position = Vector3.new(x, 0.5, z)
		platform.Anchored = true
		platform.BrickColor = BrickColor.new("Dark oak")
		platform.Parent = villageFolder
	end
	print("?? Created 6 market stalls")

	-- Roads
	local roadH = Instance.new("Part")
	roadH.Size = Vector3.new(400, 0.5, 20)
	roadH.Position = Vector3.new(0, 0.25, 0)
	roadH.Anchored = true
	roadH.BrickColor = BrickColor.new("Dark stone grey")
	roadH.Material = Enum.Material.Concrete
	roadH.Parent = villageFolder

	local roadV = Instance.new("Part")
	roadV.Size = Vector3.new(20, 0.5, 400)
	roadV.Position = Vector3.new(0, 0.25, 0)
	roadV.Anchored = true
	roadV.BrickColor = BrickColor.new("Dark stone grey")
	roadV.Material = Enum.Material.Concrete
	roadV.Parent = villageFolder

	-- Fountain
	local fountain = Instance.new("Part")
	fountain.Size = Vector3.new(12, 8, 12)
	fountain.Position = Vector3.new(0, 4, 0)
	fountain.Anchored = true
	fountain.BrickColor = BrickColor.new("Medium blue")
	fountain.Shape = Enum.PartType.Cylinder
	fountain.Orientation = Vector3.new(0, 0, 90)
	fountain.Parent = villageFolder

	-- Trees
	for i = 1, 20 do
		local angle = (2 * math.pi / 20) * (i - 1)
		local x = math.cos(angle) * 180
		local z = math.sin(angle) * 180

		local trunk = Instance.new("Part")
		trunk.Size = Vector3.new(3, 12, 3)
		trunk.Position = Vector3.new(x, 6, z)
		trunk.Anchored = true
		trunk.BrickColor = BrickColor.new("Dark oak")
		trunk.Parent = villageFolder

		local foliage = Instance.new("Part")
		foliage.Size = Vector3.new(10, 10, 10)
		foliage.Position = Vector3.new(x, 15, z)
		foliage.Anchored = true
		foliage.BrickColor = BrickColor.new("Dark green")
		foliage.Shape = Enum.PartType.Ball
		foliage.Parent = trunk
	end
	print("?? Created trees")

	-- Spawn
	local spawn = Instance.new("SpawnLocation")
	spawn.Size = Vector3.new(10, 1, 10)
	spawn.Position = Vector3.new(0, 0.5, -15)
	spawn.Anchored = true
	spawn.Transparency = 0.5
	spawn.BrickColor = BrickColor.new("Bright green")
	spawn.CanCollide = false
	spawn.Parent = villageFolder

	print("? Village Created!")

end
-- ============================================
-- TRADING SYSTEM
-- ============================================
local shopInventories = {
	["General Store"] = {
		{name = "Health Potion", price = 50},
		{name = "Rope", price = 20},
		{name = "Torch", price = 15},
		{name = "Backpack", price = 100}
	},
	["Weapon Shop"] = {
		{name = "Wooden Sword", price = 150},
		{name = "Iron Sword", price = 300},
		{name = "Bow", price = 200},
		{name = "Shield", price = 250}
	},
	["Food Store"] = {
		{name = "Bread", price = 10},
		{name = "Apple", price = 5},
		{name = "Cooked Meat", price = 25},
		{name = "Water", price = 3}
	},
	["Clothing Shop"] = {
		{name = "Leather Armor", price = 200},
		{name = "Iron Helmet", price = 150},
		{name = "Boots", price = 75},
		{name = "Cloak", price = 100}
	}
}
local function initializeTradingSystem()
	print("?? Initializing Trading...")
	local buyEvent = remoteEventsFolder:WaitForChild("BuyItem")
	local showShopEvent = remoteEventsFolder:WaitForChild("ShowShop")
	local updateCurrencyEvent = remoteEventsFolder:WaitForChild("UpdateCurrency")
	local showMessageEvent = remoteEventsFolder:WaitForChild("ShowMessage")

	-- Shop clicks
	for _, shop in pairs(workspace.Village:GetChildren()) do
		if shop:IsA("Part") and shop:FindFirstChild("ClickDetector") then
			shop.ClickDetector.MouseClick:Connect(function(player)
				if shopInventories[shop.Name] then
					showShopEvent:FireClient(player, shop.Name, shopInventories[shop.Name])
				end
			end)
		end
	end

	-- Buy handler
	buyEvent.OnServerEvent:Connect(function(player, shopName, itemName, price)
		local leaderstats = player:FindFirstChild("leaderstats")
		if not leaderstats then return end
		local coins = leaderstats:FindFirstChild("Coins")
		if not coins then return end

		if coins.Value >= price then
			coins.Value = coins.Value - price

			local inventory = player:FindFirstChild("Inventory")
			if not inventory then
				inventory = Instance.new("Folder")
				inventory.Name = "Inventory"
				inventory.Parent = player
			end

			local item = Instance.new("StringValue")
			item.Name = itemName
			item.Value = shopName
			item.Parent = inventory

			updateCurrencyEvent:FireClient(player, coins.Value)
			showMessageEvent:FireClient(player, "? Purchased " .. itemName .. "!", "success")
		else
			showMessageEvent:FireClient(player, "? Not enough coins!", "error")
		end
	end)

	print("? Trading Ready!")

end
-- ============================================
-- PLAYER MANAGEMENT
-- ============================================
local function setupPlayer(player)
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"
	leaderstats.Parent = player
	local coins = Instance.new("IntValue")
	coins.Name = "Coins"
	coins.Value = 1000
	coins.Parent = leaderstats

	local level = Instance.new("IntValue")
	level.Name = "Level"
	level.Value = 1
	level.Parent = leaderstats

	wait(1)
	remoteEventsFolder.UpdateCurrency:FireClient(player, 1000)

end
-- ============================================
-- INITIALIZE
-- ============================================
buildVillage()
initializeTradingSystem()
game.Players.PlayerAdded:Connect(setupPlayer)
print("? Game Ready!")
