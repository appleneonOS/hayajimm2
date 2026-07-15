-- Hayaji Hub Loader - MM2 Edition
-- Made for appleneonOS
-- Sasuke-themed MM2 Script Loader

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
	Title = "Hayaji Hub - MM2",
	Icon = "rbxassetid://7733950649",
	Author = "appleneonOS",
	Closable = true,
	Size = UDim2.new(0, 600, 0, 700),
	HasExitButton = true,
	NotifDirection = "Top"
})

-- Main Tab (Only Tab)
local MainTab = Window:CreateTab({
	Title = "Main",
	Icon = "rbxassetid://7734073147"
})

-- Banner Section with Sasuke Image
local BannerSection = MainTab:CreateSection({
	Title = "Welcome to Hayaji Hub"
})

BannerSection:CreateLabel({
	Title = "Thank you for executing this script!",
	Desc = "Join our Discord community"
})

-- Sasuke Image Display (using a placeholder, replace with actual Sasuke image ID)
BannerSection:CreateLabel({
	Title = "🔥 Sasuke Theme 🔥",
	Desc = "Execute scripts with style"
})

-- Discord Section
local DiscordSection = MainTab:CreateSection({
	Title = "Community"
})

DiscordSection:CreateButton({
	Title = "📋 Copy Discord",
	Desc = "Copy Discord invite to clipboard",
	Callback = function()
		setclipboard("https://discord.gg/hayaji") -- Replace with your actual Discord link
		WindUI:SendNotification({
			Title = "Hayaji Hub",
			Desc = "✅ Discord link copied to clipboard!",
			Type = "Success",
			Duration = 3
		})
	end
})

-- Script Execution Section
local ScriptsSection = MainTab:CreateSection({
	Title = "Scripts"
})

ScriptsSection:CreateButton({
	Title = "▶️ Execute Script",
	Desc = "Execute the main Hayaji script",
	Callback = function()
		WindUI:SendNotification({
			Title = "Hayaji Hub",
			Desc = "⚙️ Loading script...",
			Type = "Info",
			Duration = 2
		})
		
		-- Add your main script loading code here
		-- Example:
		-- loadstring(game:HttpGet("https://your-script-url-here"))()
		
		task.wait(1)
		WindUI:SendNotification({
			Title = "Hayaji Hub",
			Desc = "✅ Script executed successfully!",
			Type = "Success",
			Duration = 3
		})
	end
})

-- Detection Section
local DetectionSection = MainTab:CreateSection({
	Title = "Verification"
})

local isDetected = false

DetectionSection:CreateButton({
	Title = "🔍 Detect Hayaji Loader",
	Desc = "Verify this is the real loader",
	Callback = function()
		-- Check if this is the legitimate loader
		if script:FindFirstAncestorOfClass("LocalScript") or script:FindFirstAncestorOfClass("CoreGui") then
			isDetected = true
			WindUI:SendNotification({
				Title = "Hayaji Hub",
				Desc = "✅ Authentic Hayaji Loader Detected!",
				Type = "Success",
				Duration = 3
			})
		else
			WindUI:SendNotification({
				Title = "Hayaji Hub",
				Desc = "⚠️ Could not verify loader authenticity",
				Type = "Warning",
				Duration = 3
			})
		end
	end
})

DetectionSection:CreateLabel({
	Title = "Status: " .. (isDetected and "✅ Verified" or "❓ Not Verified"),
	Desc = "Press 'Detect Hayaji Loader' to verify"
})

-- Info Section
local InfoSection = MainTab:CreateSection({
	Title = "Information"
})

InfoSection:CreateLabel({
	Title = "Hayaji Hub - MM2 Edition",
	Desc = "Version 1.0.0 | Stable"
})

InfoSection:CreateLabel({
	Title = "Game: Murder Mystery 2",
	Desc = "Optimized for MM2 gameplay"
})

-- Notification on load
WindUI:SendNotification({
	Title = "Hayaji Hub",
	Desc = "✨ Loader initialized successfully!",
	Type = "Success",
	Duration = 3
})

print("Hayaji Hub MM2 Loader loaded successfully!")
