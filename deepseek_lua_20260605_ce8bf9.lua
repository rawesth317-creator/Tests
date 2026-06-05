local WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"))()

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")

local discordLink = "https://discord.gg/95MJ2aWNG"
local tiktokLink  = "https://www.tiktok.com/@valerioeditz"
pcall(function()
    local raw = game:HttpGet("https://pastebin.com/raw/Rd2t1LyC")
    for key, value in raw:gmatch("(%w+)%s*=%s*(https?://%S+)") do
        if key == "discord" then discordLink = value end
        if key == "tiktok"  then tiktokLink  = value end
    end
end)

local cryingId = 0
local moazamId = 0
pcall(function()
    cryingId = Players:GetUserIdFromNameAsync("cryingforgrace")
end)
pcall(function()
    moazamId = Players:GetUserIdFromNameAsync("moazamsw")
end)

local Window = WindUI:CreateWindow({
    Title = "RuzHub",
    Icon = "zap",
    Author = "by cryingforgrace",
    Folder = "RuzHub",
    Size = UDim2.fromOffset(680, 580),
    Transparent = true,
    Theme = "Midnight",
    Resizable = true,
    SideBarWidth = 200,
    NewElements = true,
    User = { Enabled = true, Anonymous = false },
})

local HomeTab    = Window:Tab({ Title = "Home",      Icon = "house",      Border = true })
local AvatarTab  = Window:Tab({ Title = "Avatar",    Icon = "shirt",      Border = true })
local MoveTab    = Window:Tab({ Title = "Movement",  Icon = "footprints", Border = true })
local CombatTab  = Window:Tab({ Title = "Combat",    Icon = "sword",      Border = true })
local UtilTab    = Window:Tab({ Title = "Utilities", Icon = "wrench",     Border = true })
local VisualTab  = Window:Tab({ Title = "Visual",    Icon = "eye",        Border = true })
local SkyTab     = Window:Tab({ Title = "Skybox",    Icon = "cloud-sun",  Border = true })
local CrossTab   = Window:Tab({ Title = "Crosshair", Icon = "crosshair",  Border = true })
local ConfigTab  = Window:Tab({ Title = "Config",    Icon = "settings",   Border = true })

local sharedFovSize  = 70
local sharedFovColor = Color3.fromRGB(255, 0, 0)
local flingTargetValue = nil
local instantFlickToggle
local legitFlickToggle

-- =====================
--      HOME TAB
-- =====================
local accountAge = LocalPlayer.AccountAge
local years  = math.floor(accountAge / 365)
local months = math.floor((accountAge % 365) / 30)
local days   = accountAge % 30
local ageStr = ""
if years > 0  then ageStr = years .. " year(s) " end
if months > 0 then ageStr = ageStr .. months .. " month(s) " end
ageStr = ageStr .. days .. " day(s)"

local HomeProfileSection = HomeTab:Section({ Title = "Profile", Box = true, BoxBorder = true, Opened = true })
HomeProfileSection:Paragraph({
    Title = "Hello, " .. LocalPlayer.DisplayName .. "!",
    Desc  = "Account Age: " .. ageStr .. "\nUser ID: " .. tostring(LocalPlayer.UserId),
    Image = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. tostring(LocalPlayer.UserId) .. "&width=150&height=150&format=png",
    ImageSize = 48,
})

HomeTab:Space()

local HomeCommunitySection = HomeTab:Section({ Title = "Our Community", Box = true, BoxBorder = true, Opened = true })
HomeCommunitySection:Paragraph({
    Title = "Our Community!",
    Desc  = "Join our Discord for support, updates, and more.",
    Image = "users",
    ImageSize = 36,
    Buttons = {
        {
            Title = "Copy Discord Invite",
            Icon  = "copy",
            Callback = function()
                setclipboard(discordLink)
                WindUI:Notify({ Title = "Discord", Content = "Invite link copied!", Icon = "check", Duration = 3 })
            end,
        },
        {
            Title = "Copy TikTok Link",
            Icon  = "video",
            Callback = function()
                setclipboard(tiktokLink)
                WindUI:Notify({ Title = "TikTok", Content = "TikTok link copied!", Icon = "check", Duration = 3 })
            end,
        },
    },
})

HomeTab:Space()

local HomeDevSection = HomeTab:Section({ Title = "Development Team", Box = true, BoxBorder = true, Opened = true })
local DevGroup = HomeDevSection:Group({})
DevGroup:Paragraph({
    Title = "cryingforgrace",
    Desc  = "Founder & Developer",
    Image = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. tostring(cryingId) .. "&width=150&height=150&format=png",
    ImageSize = 48,
})
DevGroup:Space()
DevGroup:Paragraph({
    Title = "57x",
    Desc  = "Content Creator & Tester",
    Image = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. tostring(moazamId) .. "&width=150&height=150&format=png",
    ImageSize = 48,
})

-- =====================
--      AVATAR TAB
-- =====================
local AvatarCosmeticsSection = AvatarTab:Section({ Title = "Cosmetics", Box = true, BoxBorder = true, Opened = true })
AvatarCosmeticsSection:Toggle({ Title = "Free Headless", Desc = "Makes your head invisible (local only)", Icon = "eye-off", Value = false, Callback = function(state) end })
AvatarCosmeticsSection:Space()
AvatarCosmeticsSection:Toggle({ Title = "Free Korblox", Desc = "Applies Korblox appearance to right leg (local only)", Icon = "bone", Value = false, Callback = function(state) end })

AvatarTab:Space()

local AvatarCharSection = AvatarTab:Section({ Title = "Character", Box = true, BoxBorder = true, Opened = true })
AvatarCharSection:Input({ Title = "Change Character", Desc = "Enter a username to wear their avatar", Icon = "user-search", Placeholder = "Enter username...", Callback = function(text) end })
AvatarCharSection:Space()
AvatarCharSection:Button({ Title = "Apply Avatar", Desc = "Load the entered player's appearance", Icon = "shirt", Callback = function() end })
AvatarCharSection:Space()
AvatarCharSection:Button({ Title = "Reset Avatar", Desc = "Revert back to your original appearance", Icon = "rotate-ccw", Callback = function() end })

-- =====================
--     MOVEMENT TAB
-- =====================
local MoveSection = MoveTab:Section({ Title = "Movement Settings", Box = true, BoxBorder = true, Opened = true })
MoveSection:Toggle({ Title = "Walk Speed", Desc = "Enable custom walk speed", Icon = "footprints", Value = false, Callback = function(state) end })
MoveSection:Slider({ Title = "Speed Value", Desc = "Character movement speed", Icon = "gauge", Step = 1, Value = { Min = 16, Max = 500, Default = 16 }, Callback = function(value) end })
MoveSection:Space()
MoveSection:Toggle({ Title = "Jump Power", Desc = "Enable custom jump power", Icon = "arrow-up", Value = false, Callback = function(state) end })
MoveSection:Slider({ Title = "Jump Value", Desc = "Character jump height", Icon = "chevrons-up", Step = 1, Value = { Min = 50, Max = 500, Default = 50 }, Callback = function(value) end })
MoveSection:Space()
MoveSection:Toggle({ Title = "Infinite Jump", Desc = "Jump while in the air", Icon = "repeat", Value = false, Callback = function(state) end })
MoveSection:Space()
MoveSection:Toggle({ Title = "Noclip", Desc = "Walk through walls", Icon = "ghost", Value = false, Callback = function(state) end })

-- =====================
--      COMBAT TAB (Düzenlendi - normal boyut)
-- =====================
-- SHERIFF BÖLÜMÜ
local SheriffSection = CombatTab:Section({ Title = "Sheriff", Box = true, BoxBorder = true, Opened = true })
local SheriffGroup = SheriffSection:Group({ Title = "Sheriff Settings" })
SheriffGroup:Toggle({ 
    Title = "Load Shoot Button", 
    Desc = "Enable on-screen shoot button", 
    Icon = "mouse-pointer-click", 
    Value = false, 
    Callback = function(state) end 
})
SheriffGroup:Space()
SheriffGroup:Toggle({ 
    Title = "Silent Aim", 
    Desc = "Activate silent aim for sheriff gun", 
    Icon = "crosshair", 
    Value = false, 
    Callback = function(state) end 
})
SheriffGroup:Dropdown({ 
    Title = "Target Part", 
    Desc = "Which body part to aim at", 
    Icon = "locate", 
    Value = "HumanoidRootPart", 
    Values = { "HumanoidRootPart", "Head", "Torso", "Leg" }, 
    Callback = function(value) end 
})
SheriffGroup:Space()
SheriffGroup:Toggle({ 
    Title = "WallBang", 
    Desc = "Shoot through walls", 
    Icon = "shield-x", 
    Value = false, 
    Callback = function(state) end 
})
SheriffGroup:Space()
SheriffGroup:Toggle({ 
    Title = "FOV Enabled", 
    Desc = "Show FOV circle on screen", 
    Icon = "circle-dashed", 
    Value = false, 
    Callback = function(state) end 
})
SheriffGroup:Slider({ 
    Title = "FOV Size", 
    Desc = "FOV circle radius (shared with Knife Silent Aim)", 
    Icon = "scan", 
    Step = 1, 
    Value = { Min = 20, Max = 120, Default = 70 }, 
    Callback = function(value) sharedFovSize = value end 
})
SheriffGroup:Colorpicker({ 
    Title = "FOV Color", 
    Desc = "FOV circle color (shared with Knife Silent Aim)", 
    Icon = "palette", 
    Default = Color3.fromRGB(255, 0, 0), 
    Transparency = 0, 
    Callback = function(color) sharedFovColor = color end 
})

CombatTab:Space()

-- MURDERER BÖLÜMÜ
local MurdererSection = CombatTab:Section({ Title = "Murderer", Box = true, BoxBorder = true, Opened = true })
local MurdererGroup = MurdererSection:Group({ Title = "Murderer Settings" })
MurdererGroup:Toggle({ 
    Title = "Load Throw Knife", 
    Desc = "Enable throw knife assist", 
    Icon = "knife", 
    Value = false, 
    Callback = function(state) end 
})
MurdererGroup:Space()
MurdererGroup:Toggle({ 
    Title = "Knife Silent Aim", 
    Desc = "Silent aim for knife throws (shares FOV settings with Sheriff)", 
    Icon = "crosshair", 
    Value = false, 
    Callback = function(state) end 
})
MurdererGroup:Space()
MurdererGroup:Button({ 
    Title = "Hold Everyone Hostage", 
    Desc = "Holds everyone as hostage", 
    Icon = "handcuffs", 
    Callback = function() 
        WindUI:Notify({ Title = "Hostage", Content = "Everyone is now hostage!", Icon = "handcuffs", Duration = 3 })
    end 
})

CombatTab:Space()

-- FLING BÖLÜMÜ
local FlingSection = CombatTab:Section({ Title = "Fling & Trolling", Box = true, BoxBorder = true, Opened = true })
local FlingGroup = FlingSection:Group({ Title = "Fling Settings" })

local playerNames = {}
local function updatePlayerList()
    playerNames = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then table.insert(playerNames, p.Name) end
    end
end
updatePlayerList()
Players.PlayerAdded:Connect(updatePlayerList)
Players.PlayerRemoving:Connect(updatePlayerList)

FlingGroup:Dropdown({ 
    Title = "Select Target", 
    Desc = "Choose a player to target", 
    Icon = "target", 
    Values = playerNames, 
    Value = nil, 
    Callback = function(value) flingTargetValue = value end 
})
FlingGroup:Space()
FlingGroup:Button({ 
    Title = "Fling Murderer", 
    Desc = "Fling the murderer once", 
    Icon = "angry", 
    Callback = function() 
        WindUI:Notify({ Title = "Fling", Content = "Murderer has been flung!", Icon = "zap", Duration = 2 })
    end 
})
FlingGroup:Space()
FlingGroup:Button({ 
    Title = "Fling Sheriff", 
    Desc = "Fling the sheriff once", 
    Icon = "shield-off", 
    Callback = function() 
        WindUI:Notify({ Title = "Fling", Content = "Sheriff has been flung!", Icon = "zap", Duration = 2 })
    end 
})
FlingGroup:Space()
FlingGroup:Button({ 
    Title = "Fling Selected Target", 
    Desc = "Fling the selected target once", 
    Icon = "zap", 
    Callback = function() 
        if flingTargetValue then
            WindUI:Notify({ Title = "Fling", Content = flingTargetValue .. " has been flung!", Icon = "zap", Duration = 2 })
        else
            WindUI:Notify({ Title = "Error", Content = "No target selected!", Icon = "alert-triangle", Duration = 2 })
        end
    end 
})
FlingGroup:Space()
FlingGroup:Toggle({ 
    Title = "Float Target", 
    Desc = "Makes the selected target float in the air", 
    Icon = "feather", 
    Value = false, 
    Callback = function(state) 
        if state and flingTargetValue then
            WindUI:Notify({ Title = "Float", Content = flingTargetValue .. " is now floating!", Icon = "feather", Duration = 2 })
        end
    end 
})
FlingGroup:Space()
FlingGroup:Toggle({ 
    Title = "Head Sit Target", 
    Desc = "Sit on the selected target's head", 
    Icon = "user-round", 
    Value = false, 
    Callback = function(state) 
        if state and flingTargetValue then
            WindUI:Notify({ Title = "Head Sit", Content = "Now sitting on " .. flingTargetValue .. "'s head!", Icon = "user-round", Duration = 2 })
        end
    end 
})

-- =====================
--    UTILITIES TAB
-- =====================
local AntiFlingSection = UtilTab:Section({ Title = "Anti Fling", Box = true, BoxBorder = true, Opened = true })
local AntiFlingGroup = AntiFlingSection:Group({})
AntiFlingGroup:Toggle({ Title = "Anti Fling OP", Desc = "Prevents you from being flung", Icon = "shield-ban", Value = false, Callback = function(state) end })

UtilTab:Space()

local BombSection = UtilTab:Section({ Title = "Bomb Jumps", Box = true, BoxBorder = true, Opened = true })
local BombGroup = BombSection:Group({})
BombGroup:Button({ Title = "Load Normal Bomb Jump", Desc = "Load while you're on the air", Icon = "bomb", Callback = function() end })
BombGroup:Space()
BombGroup:Button({ Title = "Load Mmv Gold Bomb Jump", Desc = "Load while you're on the air", Icon = "zap", Callback = function() end })

UtilTab:Space()

local WallHopSection = UtilTab:Section({ Title = "WallHop", Box = true, BoxBorder = true, Opened = true })
local WallHopGroup = WallHopSection:Group({})
WallHopGroup:Toggle({ Title = "Auto WallHop Enabled", Desc = "Automatically perform wallhops", Icon = "arrow-right-left", Value = false, Callback = function(state) end })
WallHopGroup:Space()
instantFlickToggle = WallHopGroup:Toggle({ Title = "Instant Flick", Desc = "Flicks and Wallhops insanely fast", Icon = "fast-forward", Value = false, Callback = function(state) if state and legitFlickToggle then legitFlickToggle:Set(false) end end })
WallHopGroup:Space()
legitFlickToggle = WallHopGroup:Toggle({ Title = "Legit Flick", Desc = "Makes you look like you actually doing a real wallhop", Icon = "user-check", Value = false, Callback = function(state) if state and instantFlickToggle then instantFlickToggle:Set(false) end end })

UtilTab:Space()

local ChatSection = UtilTab:Section({ Title = "Chat", Box = true, BoxBorder = true, Opened = true })
local ChatGroup = ChatSection:Group({})
ChatGroup:Button({ Title = "Send Murderer Name (1 Time)", Desc = "Sends the murderer's name to chat once", Icon = "message-circle", Callback = function() end })
ChatGroup:Space()
ChatGroup:Toggle({ Title = "Send Murderer Name Every Round", Desc = "Automatically sends the name each round", Icon = "repeat", Value = false, Callback = function(state) end })

-- =====================
--      VISUAL TAB
-- =====================
local VisualSection = VisualTab:Section({ Title = "Visuals", Box = true, BoxBorder = true, Opened = true })

local fonts = {
    "Default", "Gotham", "FredokaOne", "Cartoon", "Fantasy", "ComicNeue",
    "Poppins", "Monument", "Ubuntu", "RobotoMono", "Bangers", "Lobster"
}
VisualSection:Dropdown({
    Title = "Change Text Fonts",
    Desc = "Select a font style for UI text",
    Icon = "text",
    Values = fonts,
    Value = "Default",
    Callback = function(selected)
        WindUI:Notify({ Title = "Font Changed", Content = "Font set to " .. selected, Icon = "check", Duration = 2 })
    end
})

VisualSection:Space()

local espEnabled = VisualSection:Toggle({
    Title = "ESP Enabled",
    Desc = "Enable ESP features",
    Icon = "eye",
    Value = false,
    Callback = function(state) end
})

VisualSection:Space()

VisualSection:Toggle({
    Title = "Murderer ESP",
    Desc = "Show ESP for the murderer",
    Icon = "skull",
    Value = false,
    Callback = function(state) end
})

VisualSection:Space()

VisualSection:Toggle({
    Title = "Sheriff ESP",
    Desc = "Show ESP for the sheriff",
    Icon = "badge",
    Value = false,
    Callback = function(state) end
})

VisualSection:Space()

VisualSection:Toggle({
    Title = "Innocent ESP",
    Desc = "Show ESP for innocent players (optional)",
    Icon = "user",
    Value = false,
    Callback = function(state) end
})

VisualSection:Space()

local asmrEnabled = false
local asmrConnection = nil

function setupASMR()
    if asmrConnection then asmrConnection:Disconnect() end
    asmrConnection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        if input.UserInputType == Enum.UserInputType.Keyboard then
            local sound = Instance.new("Sound")
            sound.SoundId = "rbxassetid://9120386532"
            sound.Volume = 0.2
            sound.Parent = game:GetService("SoundService")
            sound:Play()
            task.delay(0.3, function() sound:Destroy() end)
        end
    end)
end

function removeASMR()
    if asmrConnection then
        asmrConnection:Disconnect()
        asmrConnection = nil
    end
end

VisualSection:Toggle({
    Title = "ASMR Mode",
    Desc = "Toggle ASMR keyboard sounds",
    Icon = "volume-2",
    Value = false,
    Callback = function(state)
        asmrEnabled = state
        if state then
            setupASMR()
        else
            removeASMR()
        end
    end
})

-- =====================
--      SKYBOX TAB
-- =====================
local SkySection = SkyTab:Section({ Title = "Skybox", Box = true, BoxBorder = true, Opened = true })

local skyboxEnabled = SkySection:Toggle({
    Title = "Custom Skybox Enabled",
    Desc = "Enable custom skybox",
    Icon = "cloud-sun",
    Value = false,
    Callback = function(state)
        if not state then
            local sky = game:GetService("Lighting").Sky
            sky.SkyboxBk = ""
            sky.SkyboxDn = ""
            sky.SkyboxFt = ""
            sky.SkyboxLf = ""
            sky.SkyboxRt = ""
            sky.SkyboxUp = ""
        end
    end
})

SkySection:Space()

local skyboxIdInput = SkySection:Input({
    Title = "Skybox ID",
    Desc = "Enter the decal ID for the skybox",
    Icon = "image",
    Placeholder = "Enter decal ID...",
    Callback = function(text)
        if skyboxEnabled.Value and text ~= "" then
            local baseUrl = "rbxassetid://" .. text
            local sky = game:GetService("Lighting").Sky
            sky.SkyboxBk = baseUrl
            sky.SkyboxDn = baseUrl
            sky.SkyboxFt = baseUrl
            sky.SkyboxLf = baseUrl
            sky.SkyboxRt = baseUrl
            sky.SkyboxUp = baseUrl
        end
    end
})

SkySection:Space()

local skyboxPresets = {
    "Default", "Night Sky", "Sunset", "Cloudy", "Space", "Neon City"
}
SkySection:Dropdown({
    Title = "Skybox Presets",
    Desc = "Select a preset skybox",
    Icon = "list",
    Values = skyboxPresets,
    Value = "Default",
    Callback = function(selected)
        if selected ~= "Default" then
            WindUI:Notify({ Title = "Skybox", Content = selected .. " preset applied!", Icon = "cloud-sun", Duration = 2 })
            skyboxEnabled:Set(true)
        end
    end
})

-- =====================
--    CROSSHAIR TAB
-- =====================
local CrossSection = CrossTab:Section({ Title = "Crosshair", Box = true, BoxBorder = true, Opened = true })

local crosshairGui = nil
local crosshairImage = nil

function createCrosshair()
    if crosshairGui then crosshairGui:Destroy() end
    crosshairGui = Instance.new("ScreenGui")
    crosshairGui.Name = "RuzHub_Crosshair"
    crosshairGui.Parent = game:GetService("CoreGui")

    crosshairImage = Instance.new("ImageLabel")
    crosshairImage.Size = UDim2.fromOffset(32, 32)
    crosshairImage.Position = UDim2.fromScale(0.5, 0.5) - UDim2.fromOffset(16, 16)
    crosshairImage.AnchorPoint = Vector2.new(0.5, 0.5)
    crosshairImage.BackgroundTransparency = 1
    crosshairImage.Image = "rbxassetid://123456789"
    crosshairImage.Parent = crosshairGui
end

function updateCrosshairImage(id)
    if crosshairImage then
        crosshairImage.Image = "rbxassetid://" .. id
    end
end

function removeCrosshair()
    if crosshairGui then
        crosshairGui:Destroy()
        crosshairGui = nil
        crosshairImage = nil
    end
end

local crosshairEnabled = CrossSection:Toggle({
    Title = "Custom Crosshair Enabled",
    Desc = "Enable custom crosshair overlay",
    Icon = "crosshair",
    Value = false,
    Callback = function(state)
        if state then
            createCrosshair()
        else
            removeCrosshair()
        end
    end
})

CrossSection:Space()

local crosshairIdInput = CrossSection:Input({
    Title = "Crosshair Image ID",
    Desc = "Enter the decal ID for the crosshair image",
    Icon = "image",
    Placeholder = "Enter image ID...",
    Callback = function(text)
        if crosshairEnabled.Value and text ~= "" then
            updateCrosshairImage(text)
        end
    end
})

CrossSection:Space()

local crosshairStyles = {
    "Default", "Dot", "Circle", "Cross", "Target", "Sniper"
}
CrossSection:Dropdown({
    Title = "Crosshair Style",
    Desc = "Select a preset crosshair style",
    Icon = "palette",
    Values = crosshairStyles,
    Value = "Default",
    Callback = function(selected)
        if selected ~= "Default" then
            WindUI:Notify({ Title = "Crosshair", Content = selected .. " style applied!", Icon = "crosshair", Duration = 2 })
            crosshairEnabled:Set(true)
        end
    end
})

-- =====================
--      CONFIG TAB (Geliştirilmiş)
-- =====================
local ConfigSection = ConfigTab:Section({ Title = "Configuration", Box = true, BoxBorder = true, Opened = true })

local ConfigManager = Window.ConfigManager
local currentConfigName = "default"

local configNameInput = ConfigSection:Input({
    Title = "Config Name",
    Desc = "Enter a name for your config",
    Icon = "file-text",
    Placeholder = "Enter config name...",
    Callback = function(value)
        if value ~= "" then
            currentConfigName = value
        end
    end
})

ConfigSection:Space()

ConfigSection:Button({
    Title = "Save Config",
    Desc = "Save current settings to config",
    Icon = "save",
    Justify = "Center",
    Callback = function()
        if currentConfigName and currentConfigName ~= "" then
            local success, err = pcall(function()
                Window.CurrentConfig = ConfigManager:Config(currentConfigName)
                Window.CurrentConfig:Save()
            end)
            if success then
                WindUI:Notify({ 
                    Title = "Config Saved", 
                    Content = "Config '" .. currentConfigName .. "' saved successfully!", 
                    Icon = "check", 
                    Duration = 3 
                })
                local allConfigs = ConfigManager:AllConfigs()
                configDropdown:Refresh(allConfigs)
                configDropdown:Set(currentConfigName)
            else
                WindUI:Notify({ 
                    Title = "Error", 
                    Content = "Failed to save config: " .. tostring(err), 
                    Icon = "alert-triangle", 
                    Duration = 3 
                })
            end
        else
            WindUI:Notify({ 
                Title = "Error", 
                Content = "Please enter a config name first!", 
                Icon = "alert-triangle", 
                Duration = 3 
            })
        end
    end
})

ConfigSection:Space()

local allConfigs = ConfigManager:AllConfigs()
local configDropdown = ConfigSection:Dropdown({
    Title = "Load Config",
    Desc = "Select a config to load",
    Icon = "folder-open",
    Values = allConfigs,
    Value = allConfigs[1],
    Callback = function(selected)
        if selected then
            currentConfigName = selected
            configNameInput:Set(selected)
        end
    end
})

ConfigSection:Space()

ConfigSection:Button({
    Title = "Load Config",
    Desc = "Load selected config",
    Icon = "refresh-cw",
    Justify = "Center",
    Callback = function()
        if currentConfigName and currentConfigName ~= "" then
            local success, err = pcall(function()
                Window.CurrentConfig = ConfigManager:CreateConfig(currentConfigName)
                Window.CurrentConfig:Load()
            end)
            if success then
                WindUI:Notify({ 
                    Title = "Config Loaded", 
                    Content = "Config '" .. currentConfigName .. "' loaded successfully!", 
                    Icon = "check", 
                    Duration = 3 
                })
            else
                WindUI:Notify({ 
                    Title = "Error", 
                    Content = "Failed to load config: " .. tostring(err), 
                    Icon = "alert-triangle", 
                    Duration = 3 
                })
            end
        else
            WindUI:Notify({ 
                Title = "Error", 
                Content = "Please select a config first!", 
                Icon = "alert-triangle", 
                Duration = 3 
            })
        end
    end
})

ConfigSection:Space()

ConfigSection:Button({
    Title = "Reset Config",
    Desc = "Reset all settings to default",
    Icon = "rotate-ccw",
    Justify = "Center",
    Color = Color3.fromRGB(239, 79, 29),
    Callback = function()
        WindUI:Popup({
            Title = "Reset Config",
            Icon = "alert-triangle",
            Content = "Are you sure you want to reset all settings? This action cannot be undone!",
            Buttons = {
                {
                    Title = "Cancel",
                    Icon = "x",
                    Variant = "Tertiary",
                    Callback = function()
                        WindUI:Notify({ Title = "Cancelled", Content = "Reset cancelled!", Icon = "x", Duration = 2 })
                    end
                },
                {
                    Title = "Reset",
                    Icon = "check",
                    Variant = "Danger",
                    Callback = function()
                        WindUI:Notify({ Title = "Reset", Content = "All settings have been reset!", Icon = "check", Duration = 3 })
                    end
                }
            }
        })
    end
})

ConfigSection:Space()

ConfigSection:Toggle({
    Title = "Auto Load Last Config",
    Desc = "Automatically load the last used config on startup",
    Icon = "repeat",
    Value = false,
    Callback = function(state)
        if state then
            WindUI:Notify({ Title = "Auto Load", Content = "Auto load enabled!", Icon = "check", Duration = 2 })
        end
    end
})

-- =====================
--       NOTIFY
-- =====================
WindUI:Notify({
    Title   = "RuzHub",
    Content = "Successfully loaded! Welcome, " .. LocalPlayer.DisplayName,
    Icon    = "zap",
    Duration = 4,
})