-- Escape Tsunami For Brainrots
-- Created by Streak Killer

-- ================================
-- RAYFIELD
-- ================================
local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

-- ================================
-- SERVICES
-- ================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer

-- ================================
-- WINDOW
-- ================================
local Window = Rayfield:CreateWindow({
	Name = "Escape Tsunami For Brainrots",
	LoadingTitle = "Escape Tsunami",
	LoadingSubtitle = "Created by Streak Killer",
	KeySystem = false
})

-- ================================
-- MAIN TAB
-- ================================
local MainTab = Window:CreateTab("Main", 4483362458)

-- ================================
-- VARIABLES
-- ================================
local speedEnabled = false
local speedValue = 80
local savedSpawn = nil
local flyLoaded = false

-- ================================
-- SLIDER VELOCIDAD
-- ================================
MainTab:CreateSlider({
	Name = "Velocidad",
	Range = {1, 500},
	Increment = 1,
	Suffix = "Speed",
	CurrentValue = 80,
	Callback = function(Value)
		speedValue = Value
	end
})

-- ================================
-- TOGGLE VELOCIDAD
-- ================================
MainTab:CreateToggle({
	Name = "⚡ Velocidad",
	CurrentValue = false,
	Callback = function(Value)
		speedEnabled = Value
	end
})

-- ================================
-- GUARDAR SPAWN
-- ================================
MainTab:CreateButton({
	Name = "Guardar Spawn",
	Callback = function()
		local char = player.Character
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		if hrp then
			savedSpawn = hrp.CFrame
			Rayfield:Notify({
				Title = "Spawn",
				Content = "Spawn guardado correctamente",
				Duration = 2
			})
		end
	end
})

-- ================================
-- TPA A SPAWN
-- ================================
MainTab:CreateButton({
	Name = "TPA a Spawn",
	Callback = function()
		local char = player.Character
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		if hrp and savedSpawn then
			hrp.CFrame = savedSpawn
		end
	end
})

-- ================================
-- FLY + NOCLIP (FLY V3)
-- ================================
MainTab:CreateToggle({
	Name = "✈️ Fly + Noclip (Fly V3)",
	CurrentValue = false,
	Callback = function(Value)
		if Value and not flyLoaded then
			flyLoaded = true
			loadstring(game:HttpGet(
				"https://rawscripts.net/raw/Universal-Script-Fly-v3-64434"
			))()
			Rayfield:Notify({
				Title = "Fly V3",
				Content = "Fly ejecutado",
				Duration = 2
			})
		end
	end
})

-- ================================
-- LOOP PRINCIPAL
-- ================================
RunService.Heartbeat:Connect(function()
	local char = player.Character
	local hum = char and char:FindFirstChild("Humanoid")
	local hrp = char and char:FindFirstChild("HumanoidRootPart")

	if speedEnabled and hum and hrp then
		local d = hum.MoveDirection
		hrp.AssemblyLinearVelocity = Vector3.new(
			d.X * speedValue,
			hrp.AssemblyLinearVelocity.Y,
			d.Z * speedValue
		)
	end
end)
