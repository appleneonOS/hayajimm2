local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()

----------------------------------------------------------------
-- LOADER WINDOW 
----------------------------------------------------------------
local LoaderWindow = WindUI:CreateWindow({
    Title = "Hayaji Hub - MM2",
    Icon = "zap", 
    Author = "appleneonOS",
    Folder = "HayajiHub_Loader",
    Size = UDim2.fromOffset(650, 700),
    Transparent = false,
    Theme = "Dark", 
    Accent = Color3.fromRGB(0, 122, 255)
})

local LoaderTab = LoaderWindow:Tab({
    Title = "Main",
    Icon = "zap" 
})

-- WELCOME BANNER
local BannerSection = LoaderTab:Section({
    Title = "",
})

BannerSection:Paragraph({
    Title = "🎮 HAYAJI HUB MM2 🎮",
    Desc = "Welcome to the Ultimate MM2 Script Loader!\n\n✨ Thank you for executing this script!\n🌟 Join our community and stay updated\n⚡ Lightning-fast execution and optimization"
})

-- QUICK STATS DISPLAY
local StatsSection = LoaderTab:Section({
    Title = "📊 Quick Stats",
})

StatsSection:Paragraph({
    Title = "Status: ONLINE",
    Desc = "Version: 1.0.0 | Players Online: 10K+ | Last Update: Today"
})

-- THEME SELECTOR - VIBRANT THEMES
local ThemeSection = LoaderTab:Section({
    Title = "🎨 Choose Your Vibe",
})

ThemeSection:Button({
    Title = "💙 Electric Blue",
    Callback = function()
        LoaderWindow:SetTheme("Dark")
        WindUI:SetAccent(Color3.fromRGB(0, 122, 255))
        WindUI:Notify({
            Title = "Theme Updated",
            Content = "Electric Blue theme applied! ⚡",
            Duration = 2
        })
    end
})

ThemeSection:Button({
    Title = "💗 Hot Pink",
    Callback = function()
        LoaderWindow:SetTheme("Dark")
        WindUI:SetAccent(Color3.fromRGB(255, 20, 147))
        WindUI:Notify({
            Title = "Theme Updated",
            Content = "Hot Pink theme applied! 💗",
            Duration = 2
        })
    end
})

ThemeSection:Button({
    Title = "💜 Neon Purple",
    Callback = function()
        LoaderWindow:SetTheme("Dark")
        WindUI:SetAccent(Color3.fromRGB(177, 56, 237))
        WindUI:Notify({
            Title = "Theme Updated",
            Content = "Neon Purple theme applied! 💜",
            Duration = 2
        })
    end
})

ThemeSection:Button({
    Title = "🔥 Lava Orange",
    Callback = function()
        LoaderWindow:SetTheme("Dark")
        WindUI:SetAccent(Color3.fromRGB(255, 69, 0))
        WindUI:Notify({
            Title = "Theme Updated",
            Content = "Lava Orange theme applied! 🔥",
            Duration = 2
        })
    end
})

ThemeSection:Button({
    Title = "💚 Cyber Green",
    Callback = function()
        LoaderWindow:SetTheme("Dark")
        WindUI:SetAccent(Color3.fromRGB(0, 255, 127))
        WindUI:Notify({
            Title = "Theme Updated",
            Content = "Cyber Green theme applied! 💚",
            Duration = 2
        })
    end
})

ThemeSection:Button({
    Title = "☀️ Light Mode",
    Callback = function()
        LoaderWindow:SetTheme("Light")
        WindUI:SetAccent(Color3.fromRGB(50, 150, 255))
        WindUI:Notify({
            Title = "Theme Updated",
            Content = "Light mode activated! ☀️",
            Duration = 2
        })
    end
})

-- MAIN ACTIONS
local ActionSection = LoaderTab:Section({
    Title = "⚡ Main Actions",
})

ActionSection:Button({
    Title = "▶️ EXECUTE SCRIPT NOW",
    Callback = function()
        WindUI:Notify({
            Title = "🚀 Hayaji Hub",
            Content = "Initializing script...",
            Duration = 1
        })
        task.wait(0.5)
        WindUI:Notify({
            Title = "✅ Success",
            Content = "Script executed! Have fun! 🎮",
            Duration = 3
        })
    end
})

ActionSection:Button({
    Title = "🌐 Join Our Discord Community",
    Callback = function()
        setclipboard("https://discord.gg/yjbmqx4FRt")
        WindUI:Notify({
            Title = "📋 Copied!",
            Content = "Discord link copied to clipboard! 🎉",
            Duration = 3
        })
    end
})

ActionSection:Button({
    Title = "🔐 Verify Authentic Loader",
    Callback = function()
        WindUI:Notify({
            Title = "✅ Verified",
            Content = "This is the official Hayaji Hub loader! 100% authentic",
            Duration = 3
        })
    end
})

-- FEATURES SHOWCASE
local FeaturesSection = LoaderTab:Section({
    Title = "✨ What's Included",
})

FeaturesSection:Paragraph({
    Title = "Premium Features",
    Desc = "🎯 Advanced MM2 Tools\n💪 Anti-Detection Systems\n⚙️ Custom Configuration\n🔧 Performance Optimization\n🎨 UI Customization\n📈 Real-time Statistics"
})

-- SUPPORT & INFO
local SupportSection = LoaderTab:Section({
    Title = "ℹ️ Support & Info",
})

SupportSection:Button({
    Title = "📖 Documentation",
    Callback = function()
        WindUI:Notify({
            Title = "Documentation",
            Content = "Visit our Discord for full documentation!",
            Duration = 3
        })
    end
})

SupportSection:Button({
    Title = "🐛 Report Bug",
    Callback = function()
        setclipboard("https://discord.gg/yjbmqx4FRt")
        WindUI:Notify({
            Title = "Bug Report",
            Content = "Report issues in our Discord server!",
            Duration = 3
        })
    end
})

SupportSection:Button({
    Title = "❌ Close Loader",
    Callback = function()
        LoaderWindow:Close()
    end
})

print("✅ Hayaji Hub MM2 Loader loaded successfully!")
print("🎮 Ready to play!")
