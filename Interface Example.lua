-- Load the interface（shell）
local Shell = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/StatLight-Team/Obsidian/refs/heads/main/Interface.lua"
))()

-- Create the window
local app = Shell.open({
    title = "mspaint",
    footer = "version: 2.0",
    icon = 95816097006870,
    theme = "Default",
    toastSide = "Right",
    cursor = true,
    layout = "Sidebar",

    -- dynamic island
    island = true,
    islandLabel = "mspaint",
    islandShut = "Tap to open UI",
    islandLive = "UI is active",
    islandOffset = 15,
    islandGlow = true,
    islandGlowColor = "WhiteColor",
    islandGlass = "iOS",

    -- window visuals
    glow = true,
    glowColor = "WhiteColor",
    shadow = true,
    gradient = true,
    borderWidth = 1.5,

    -- floating pages
    float = true,
    floatWidth = 390,
    floatHeight = 460,
})

-- Themes

-- switch to any built-in theme by name
app:theme("Nightmare")
app:theme("Tokyo Night")
app:theme("Gradient Aurora")

-- add a new theme at runtime
-- format: {order, colorTable}
app:addTheme("BBot", {
    50,
    {
        FontColor = "ffffff",
        MainColor = "1e1e1e",
        AccentColor = "7e48a3",
        BackgroundColor = "232323",
        OutlineColor = "141414",
    },
})

-- order is optional, defaults to 999
app:addTheme("Sunset", {
    FontColor = "ffffff",
    MainColor = "2b1b3d",
    AccentColor = "ff7a59",
    BackgroundColor = "14091f",
    OutlineColor = "3a2456",
})

-- tweak a single color of a built-in theme
app:setColor("Default", "AccentColor", "ff3b6b")

-- or several at once
app:recolor("Default", {
    AccentColor = "00d1ff",
    OutlineColor = "3a3a3a",
})

-- read back the current colors
local colors = app:readTheme("Default")
print("Default AccentColor:", colors.AccentColor)

-- apply the modified themes
app:theme("BBot")
app:theme("Sunset")
app:theme("Default")

-- Pages
local main = app:page("Main", "user")
local options = app:page("Options", "settings")

-- Groupboxes
local leftBar = app:bar(main, "left", "Groupbox", "boxes")
local rightBar = app:bar(main, "right", "Notifications", "bell")
local fullBar = app:bar(main, "wide", "Full Width", "sparkles")

-- Widgets
app:switch(leftBar, "AutoFarm", {
    Text = "Auto Farm",
    Tooltip = "Automatically farms resources",
    Default = false,
    Callback = function(value)
        print("AutoFarm:", value)
    end,
})

app:range(leftBar, "Speed", {
    Text = "Speed",
    Default = 16,
    Min = 0,
    Max = 100,
    Rounding = 1,
    Suffix = " studs",
    Callback = function(value)
        print("Speed:", value)
    end,
})

app:press(leftBar, {
    Text = "Reset",
    Tooltip = "Resets all values",
    Func = function()
        app:toast("ok", {
            Title = "Done",
            Description = "All values have been reset.",
        })
    end,
})

app:pick(leftBar, "Mode", {
    Text = "Mode",
    Values = { "Normal", "Turbo", "Silent" },
    Default = "Normal",
    Searchable = false,
    Callback = function(value)
        print("Mode selected:", value)
    end,
})

app:field(leftBar, "PlayerName", {
    Text = "Player Name",
    Default = "",
    Placeholder = "Enter a name",
    ClearTextOnFocus = true,
    Callback = function(value)
        print("Name:", value)
    end,
})

app:swatch(leftBar, "Tint", {
    Default = Color3.fromRGB(125, 85, 255),
    Title = "Tint Color",
    Transparency = 0,
    Callback = function(value)
        print("Color:", value)
    end,
})

app:key(leftBar, "ToggleKey", {
    Default = "X",
    Mode = "Press",
    Text = "Toggle Hotkey",
    Callback = function()
        app:toast("info", {
            Title = "Hotkey",
            Description = "The hotkey was pressed!",
        })
    end,
})

app:split(leftBar)

app:note(leftBar, "This is a label")
app:note(leftBar, "This label wraps its text.", true)

-- nested tabbox
local nestedTab = app:tabbed(leftBar, { Name = "Nested Tabs" })
local tabA = nestedTab:AddTab("Mining", "pickaxe")
tabA:AddToggle("NestedAutoMine", { Text = "Auto Mine", Default = false })
local tabB = nestedTab:AddTab("Gear", "settings")
tabB:AddToggle("NestedAutoEquip", { Text = "Auto Equip", Default = true })

-- Toasts
app:toast("ok", {
    Title = "Success",
    Description = "Operation completed successfully.",
    Time = 4,
})

app:toast("bad", {
    Title = "Error",
    Description = "Something went wrong.",
    Time = 4,
})

app:toast("info", {
    Title = "Information",
    Description = "Loading assets...",
    Time = 3,
})

app:toast("warn", {
    Title = "Warning",
    Description = "This action cannot be undone.",
    Time = 5,
})

-- Reading and listening to values
print("AutoFarm state:", app.flags.AutoFarm.Value)
print("Speed value:", app.values.Speed.Value)
print("Mode value:", app.values.Mode.Value)
print("Name input:", app.values.PlayerName.Value)

app.flags.AutoFarm:OnChanged(function()
    print("AutoFarm changed to:", app.flags.AutoFarm.Value)
end)

app.values.Speed:OnChanged(function()
    print("Speed changed to:", app.values.Speed.Value)
end)

app.values.Mode:OnChanged(function()
    print("Mode changed to:", app.values.Mode.Value)
end)

-- Runtime theme demo buttons
app:press(rightBar, {
    Text = "Switch to Nightmare",
    Func = function()
        app:theme("Nightmare")
        app:toast("info", {
            Title = "Theme",
            Description = "Switched to Nightmare",
        })
    end,
})

app:press(rightBar, {
    Text = "Switch to BBot",
    Func = function()
        app:theme("BBot")
    end,
})

app:press(rightBar, {
    Text = "Switch to Default",
    Func = function()
        app:theme("Default")
    end,
})

app:press(rightBar, {
    Text = "Make Default accent green",
    Func = function()
        app:setColor("Default", "AccentColor", "22c55e")
        app:theme("Default")
        app:toast("ok", {
            Title = "Theme Modified",
            Description = "Default accent color changed to green.",
        })
    end,
})

app:press(rightBar, {
    Text = "Create theme 'Red' on the fly",
    Func = function()
        app:addTheme("Red", {
            FontColor = "ffffff",
            MainColor = "2a1010",
            AccentColor = "ff3b3b",
            BackgroundColor = "0f0505",
            OutlineColor = "4a1a1a",
        })
        app:theme("Red")
        app:toast("ok", {
            Title = "Theme Created",
            Description = "Theme 'Red' created and applied.",
        })
    end,
})

-- UI settings page
local uiGroup = app:bar(options, "left", "Interface", "wrench")

app:switch(uiGroup, "ShowCursor", {
    Text = "Custom Cursor",
    Default = true,
    Callback = function(value)
        app.core.ShowCustomCursor = value
    end,
})

app:pick(uiGroup, "NotifySide", {
    Text = "Notification Side",
    Values = { "Left", "Right" },
    Default = "Right",
    Callback = function(value)
        app.core:SetNotifySide(value)
    end,
})

app:range(uiGroup, "CornerRadius", {
    Text = "Corner Radius",
    Default = 8,
    Min = 0,
    Max = 20,
    Rounding = 0,
    Callback = function(value)
        app.root:SetCornerRadius(value)
    end,
})

app:press(uiGroup, {
    Text = "Unload UI",
    Func = function()
        app:shutdown()
    end,
})

-- Wire theme & config managers to the Options page
app:wire("MyHub", "Options")

-- app:shutdown()
