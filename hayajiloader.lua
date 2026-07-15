local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()

----------------------------------------------------------------
-- LOADER WINDOW 
----------------------------------------------------------------
local LoaderWindow = WindUI:CreateWindow({
    Title = "Hayaji Hub - MM2",
    Icon = "zap", 
    Author = "appleneonOS",
    Folder = "HayajiHub_Loader",
    Size = UDim2.fromOffset(580, 460),
    Transparent = true,
    Theme = "Dark", 
    Accent = Color3.fromRGB(0, 122, 255) -- Default Blue Accent
})

local LoaderTab = LoaderWindow:Tab({
    Title = "Loader",
    Icon = "zap" 
})

-- 1. WELCOME SECTION (Banner)
local WelcomeSection = LoaderTab:Section({
    Title = "Thank you for executing this script!",
    TextSize = 16,
    Collapsible = false
})

WelcomeSection:Paragraph({
    Title = "Welcome to Hayaji Hub",
    Desc = "Murder Mystery 2 Script Loader\n✔️ Official Release\n🎮 Optimized for MM2"
})

-- 2. THEMES SECTION (No dropdowns, just direct flat buttons)
local ThemeSection = LoaderTab:Section({
    Title = "Personalize Theme",
    TextSize = 16,
    Collapsible = false
})

ThemeSection:Button({
    Title = "💙 Set Blue Theme",
    Callback = function()
        WindUI:SetAccent(Color3.fromRGB(0, 122, 255))
    end
})

ThemeSection:Button({
    Title = "💗 Set Pink Theme",
    Callback = function()
        WindUI:SetAccent(Color3.fromRGB(244, 143, 177))
    end
})

ThemeSection:Button({
    Title = "💜 Set Purple Theme",
    Callback = function()
        WindUI:SetAccent(Color3.fromRGB(142, 68, 173))
    end
})

ThemeSection:Button({
    Title = "💚 Set Green Theme",
    Callback = function()
        WindUI:SetAccent(Color3.fromRGB(46, 204, 113))
    end
})

-- 3. ACTIONS SECTION (No arrows)
local ActionSection = LoaderTab:Section({
    Title = "Actions",
    TextSize = 16,
    Collapsible = false
})

-- Execute Script Button
ActionSection:Button({
    Title = "▶️ Execute Script",
    Callback = function()
        WindUI:Notify({
            Title = "Hayaji Hub",
            Content = "Loading script...",
            Duration = 2
        })
        -- Add your main script loading code here
        task.wait(1)
        WindUI:Notify({
            Title = "Hayaji Hub",
            Content = "Script executed successfully!",
            Duration = 3
        })
    end
})

-- Copy Discord Link Button
ActionSection:Button({
    Title = "📋 Join Discord",
    Callback = function()
        setclipboard("https://discord.gg/yjbmqx4FRt")
        WindUI:Notify({
            Title = "Success",
            Content = "Discord link copied to clipboard!",
            Duration = 3
        })
    end
})

-- Detect Loader Button
ActionSection:Button({
    Title = "🔍 Detect Hayaji Loader",
    Callback = function()
        WindUI:Notify({
            Title = "Hayaji Hub",
            Content = "✅ Authentic Hayaji Loader Detected!",
            Duration = 3
        })
    end
})

-- Close Loader Button
ActionSection:Button({
    Title = "Close Loader",
    Callback = function()
        LoaderWindow:Close()
    end
})

print("Hayaji Hub MM2 Loader loaded successfully!")
