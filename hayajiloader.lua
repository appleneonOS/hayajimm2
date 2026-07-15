-- Hayaji Hub Loader with WindUI
-- Made for appleneonOS

local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local mouse = player:GetMouse()

-- WindUI Library Import
local WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Syntaxe/WindUI/main/main.lua"))()

-- Create Window
local Window = WindUI:CreateWindow({
	Title = "Hayaji Hub",
	Icon = "rbxassetid://7733950649",
	Author = "appleneonOS",
	Closable = true,
	Size = UDim2.new(0, 500, 0, 650),
	HasExitButton = true,
	NotifDirection = "Top"
})

-- Home Tab
local HomeTab = Window:CreateTab({
	Title = "Home",
	Icon = "rbxassetid://7734073147"
})

local HomeSection = HomeTab:CreateSection({
	Title = "Welcome"
})

HomeSection:CreateLabel({
	Title = "Welcome to Hayaji Hub!",
	Desc = "Your ultimate script collection"
})

HomeSection:CreateLabel({
	Title = "Version: 1.0.0",
	Desc = "Stable Release"
})

HomeSection:CreateButton({
	Title = "Join Discord",
	Desc = "Join our community",
	Callback = function()
		setclipboard("https://discord.gg/hayaji") -- Replace with your actual Discord link
		WindUI:SendNotification({
			Title = "Hayaji Hub",
			Desc = "Discord link copied to clipboard!",
			Type = "Success",
			Duration = 3
		})
	end
})

-- Scripts Tab
local ScriptsTab = Window:CreateTab({
	Title = "Scripts",
	Icon = "rbxassetid://7734074663"
})

local ScriptsSection = ScriptsTab:CreateSection({
	Title = "Available Scripts"
})

ScriptsSection:CreateButton({
	Title = "Script 1",
	Desc = "Description of your first script",
	Callback = function()
		WindUI:SendNotification({
			Title = "Hayaji Hub",
			Desc = "Script 1 loaded!",
			Type = "Success",
			Duration = 2
		})
		-- Add your script loading code here
	end
})

ScriptsSection:CreateButton({
	Title = "Script 2",
	Desc = "Description of your second script",
	Callback = function()
		WindUI:SendNotification({
			Title = "Hayaji Hub",
			Desc = "Script 2 loaded!",
			Type = "Success",
			Duration = 2
		})
		-- Add your script loading code here
	end
})

ScriptsSection:CreateButton({
	Title = "Script 3",
	Desc = "Description of your third script",
	Callback = function()
		WindUI:SendNotification({
			Title = "Hayaji Hub",
			Desc = "Script 3 loaded!",
			Type = "Success",
			Duration = 2
		})
		-- Add your script loading code here
	end
})

-- Settings Tab
local SettingsTab = Window:CreateTab({
	Title = "Settings",
	Icon = "rbxassetid://7733956185"
})

local SettingsSection = SettingsTab:CreateSection({
	Title = "UI Settings"
})

SettingsSection:CreateToggle({
	Title = "Dark Mode",
	Desc = "Enable dark mode",
	Default = true,
	Callback = function(Value)
		WindUI:SendNotification({
			Title = "Hayaji Hub",
			Desc = "Dark Mode " .. (Value and "Enabled" or "Disabled"),
			Type = "Info",
			Duration = 2
		})
	end
})

SettingsSection:CreateSlider({
	Title = "UI Scale",
	Desc = "Adjust the UI scale",
	Min = 0.5,
	Max = 2,
	Default = 1,
	Step = 0.1,
	Callback = function(Value)
		-- Add scaling logic here if desired
	end
})

local CreditSection = SettingsTab:CreateSection({
	Title = "Credits"
})

CreditSection:CreateLabel({
	Title = "Created by appleneonOS",
	Desc = "Hayaji Hub - 2025"
})

CreditSection:CreateButton({
	Title = "Close GUI",
	Desc = "Close this interface",
	Callback = function()
		Window:Destroy()
	end
})

-- Notification on load
WindUI:SendNotification({
	Title = "Hayaji Hub",
	Desc = "Loader initialized successfully!",
	Type = "Success",
	Duration = 3
})

print("Hayaji Hub Loader loaded successfully!")
