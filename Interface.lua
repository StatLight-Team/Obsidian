local Repository = "https://raw.githubusercontent.com/StatLight-Team/Obsidian/main/"
local NONCE = tostring(os.time())

local function res(p)
    return Repository .. p .. "?v=" .. NONCE
end

local core = loadstring(game:HttpGet(res("Library.lua")))()
local theme = loadstring(game:HttpGet(res("addons/ThemeManager.lua")))()
local store = loadstring(game:HttpGet(res("addons/SaveManager.lua")))()

local THEME_SETUP = {
    themes = {
        ["Default"] = { 1, { FontColor = "ffffff", MainColor = "191919", AccentColor = "7d55ff", BackgroundColor = "0f0f0f", OutlineColor = "282828" } },
        ["BBot"] = { 2, { FontColor = "ffffff", MainColor = "1e1e1e", AccentColor = "7e48a3", BackgroundColor = "232323", OutlineColor = "141414" } },
        ["Fatality"] = { 3, { FontColor = "ffffff", MainColor = "1e1842", AccentColor = "c50754", BackgroundColor = "191335", OutlineColor = "3c355d" } },
        ["Jester"] = { 4, { FontColor = "ffffff", MainColor = "242424", AccentColor = "db4467", BackgroundColor = "1c1c1c", OutlineColor = "373737" } },
        ["Mint"] = { 5, { FontColor = "ffffff", MainColor = "242424", AccentColor = "3db488", BackgroundColor = "1c1c1c", OutlineColor = "373737" } },
        ["Tokyo Night"] = { 6, { FontColor = "ffffff", MainColor = "191925", AccentColor = "6759b3", BackgroundColor = "16161f", OutlineColor = "323232" } },
        ["Ubuntu"] = { 7, { FontColor = "ffffff", MainColor = "3e3e3e", AccentColor = "e2581e", BackgroundColor = "323232", OutlineColor = "191919" } },
        ["Quartz"] = { 8, { FontColor = "ffffff", MainColor = "232330", AccentColor = "426e87", BackgroundColor = "1d1b26", OutlineColor = "27232f" } },
        ["Nord"] = { 9, { FontColor = "eceff4", MainColor = "3b4252", AccentColor = "88c0d0", BackgroundColor = "2e3440", OutlineColor = "4c566a" } },
        ["Dracula"] = { 10, { FontColor = "f8f8f2", MainColor = "44475a", AccentColor = "ff79c6", BackgroundColor = "282a36", OutlineColor = "6272a4" } },
        ["Monokai"] = { 11, { FontColor = "f8f8f2", MainColor = "272822", AccentColor = "f92672", BackgroundColor = "1e1f1c", OutlineColor = "49483e" } },
        ["Gruvbox"] = { 12, { FontColor = "ebdbb2", MainColor = "3c3836", AccentColor = "fb4934", BackgroundColor = "282828", OutlineColor = "504945" } },
        ["Solarized"] = { 13, { FontColor = "839496", MainColor = "073642", AccentColor = "cb4b16", BackgroundColor = "002b36", OutlineColor = "586e75" } },
        ["Catppuccin"] = { 14, { FontColor = "d9e0ee", MainColor = "302d41", AccentColor = "f5c2e7", BackgroundColor = "1e1e2e", OutlineColor = "575268" } },
        ["One Dark"] = { 15, { FontColor = "abb2bf", MainColor = "282c34", AccentColor = "c678dd", BackgroundColor = "21252b", OutlineColor = "5c6370" } },
        ["Cyberpunk"] = { 16, { FontColor = "f9f9f9", MainColor = "262335", AccentColor = "00ff9f", BackgroundColor = "1a1a2e", OutlineColor = "413c5e" } },
        ["Oceanic Next"] = { 17, { FontColor = "d8dee9", MainColor = "1b2b34", AccentColor = "6699cc", BackgroundColor = "16232a", OutlineColor = "343d46" } },
        ["Material"] = { 18, { FontColor = "eeffff", MainColor = "212121", AccentColor = "82aaff", BackgroundColor = "151515", OutlineColor = "424242" } },
        ["Gradient Violet Storm"] = { 19, { FontColor = "ffffff", MainColor = "21182f", AccentColor = "9b5cff", BackgroundColor = "100b1a", OutlineColor = "4d3a73", GradientColor1 = "9b5cff", GradientColor2 = "120c28", GradientRotation = 35 } },
        ["Gradient Aurora"] = { 20, { FontColor = "f4fff8", MainColor = "102522", AccentColor = "42f5b3", BackgroundColor = "071514", OutlineColor = "236b62", GradientColor1 = "42f5b3", GradientColor2 = "2d7dff", GradientRotation = 25 } },
        ["Gradient Sunset"] = { 21, { FontColor = "fff8f0", MainColor = "2b181d", AccentColor = "ff8a5b", BackgroundColor = "140b12", OutlineColor = "704057", GradientColor1 = "ff8a5b", GradientColor2 = "a855f7", GradientRotation = 32 } },
        ["Gradient Ocean"] = { 22, { FontColor = "eaf8ff", MainColor = "102033", AccentColor = "38bdf8", BackgroundColor = "07111f", OutlineColor = "24577a", GradientColor1 = "38bdf8", GradientColor2 = "2563eb", GradientRotation = 42 } },
        ["Gradient Forest"] = { 23, { FontColor = "f0fdf4", MainColor = "0f1f14", AccentColor = "4ade80", BackgroundColor = "051009", OutlineColor = "1f5c33", GradientColor1 = "4ade80", GradientColor2 = "16a34a", GradientRotation = 28 } },
        ["Gradient Fire"] = { 24, { FontColor = "fff7ed", MainColor = "2b1209", AccentColor = "f97316", BackgroundColor = "150804", OutlineColor = "7c2d12", GradientColor1 = "f97316", GradientColor2 = "dc2626", GradientRotation = 22 } },
        ["Gradient Neon"] = { 25, { FontColor = "f0fff4", MainColor = "0c1a1a", AccentColor = "a3e635", BackgroundColor = "0c1208", OutlineColor = "556f20", GradientColor1 = "a3e635", GradientColor2 = "06b6d4", GradientRotation = 20 } },
        ["Gradient Sakura"] = { 26, { FontColor = "fff7fb", MainColor = "2d1b27", AccentColor = "f9a8d4", BackgroundColor = "140b12", OutlineColor = "7a4562", GradientColor1 = "f9a8d4", GradientColor2 = "f472b6", GradientRotation = 34 } },
        ["Gradient Royal"] = { 27, { FontColor = "f5f3ff", MainColor = "1d1b35", AccentColor = "8b5cf6", BackgroundColor = "0e0b1f", OutlineColor = "5546a0", GradientColor1 = "8b5cf6", GradientColor2 = "3b82f6", GradientRotation = 45 } },
        ["Gradient Ice"] = { 28, { FontColor = "f8fbff", MainColor = "172435", AccentColor = "93c5fd", BackgroundColor = "0b1320", OutlineColor = "496987", GradientColor1 = "93c5fd", GradientColor2 = "67e8f9", GradientRotation = 18 } },
        ["Gradient Amber"] = { 29, { FontColor = "fffbeb", MainColor = "2b2112", AccentColor = "f59e0b", BackgroundColor = "151006", OutlineColor = "72501d", GradientColor1 = "f59e0b", GradientColor2 = "ef4444", GradientRotation = 30 } },
        ["Gradient Matrix"] = { 30, { FontColor = "dcfce7", MainColor = "101c12", AccentColor = "22c55e", BackgroundColor = "050c07", OutlineColor = "276749", GradientColor1 = "22c55e", GradientColor2 = "14532d", GradientRotation = 22 } },
        ["Gradient Galaxy"] = { 31, { FontColor = "f5f5ff", MainColor = "1b1734", AccentColor = "c084fc", BackgroundColor = "090819", OutlineColor = "53427a", GradientColor1 = "c084fc", GradientColor2 = "312e81", GradientRotation = 48 } },
        ["Gradient Lava"] = { 32, { FontColor = "fff7ed", MainColor = "2c1910", AccentColor = "fb923c", BackgroundColor = "160a05", OutlineColor = "7c3a17", GradientColor1 = "fb923c", GradientColor2 = "b91c1c", GradientRotation = 36 } },
        ["Gradient Minty"] = { 33, { FontColor = "f0fdfa", MainColor = "13221f", AccentColor = "5eead4", BackgroundColor = "071311", OutlineColor = "2b7169", GradientColor1 = "5eead4", GradientColor2 = "14b8a6", GradientRotation = 26 } },
        ["Gradient Candy"] = { 34, { FontColor = "fff7ff", MainColor = "29172a", AccentColor = "f0abfc", BackgroundColor = "130812", OutlineColor = "7a3f7d", GradientColor1 = "f0abfc", GradientColor2 = "fb7185", GradientRotation = 40 } },
        ["Gradient Midnight"] = { 35, { FontColor = "e0f2fe", MainColor = "111827", AccentColor = "60a5fa", BackgroundColor = "030712", OutlineColor = "334155", GradientColor1 = "60a5fa", GradientColor2 = "7c3aed", GradientRotation = 46 } },
        ["Gradient Amethyst Glass"] = { 36, { FontColor = "f8f5ff", MainColor = "181326", AccentColor = "a78bfa", BackgroundColor = "090614", OutlineColor = "4c3a7a", GradientColor1 = "a78bfa", GradientColor2 = "c084fc", GradientRotation = 30 } },
        ["Gradient Prism Void"] = { 38, { FontColor = "f6f0ff", MainColor = "171123", AccentColor = "c084fc", BackgroundColor = "07050e", OutlineColor = "5b3d84", GradientColor1 = "c084fc", GradientColor2 = "fb7185", GradientRotation = 24, GradientTransparencyStart = 0.82, GradientTransparencyEnd = 0.97 } },
        ["Gradient Arctic Pulse"] = { 39, { FontColor = "f0fbff", MainColor = "10202a", AccentColor = "67e8f9", BackgroundColor = "061018", OutlineColor = "245b6a", GradientColor1 = "67e8f9", GradientColor2 = "818cf8", GradientRotation = 18, GradientTransparencyStart = 0.8, GradientTransparencyEnd = 0.96 } },
        ["Gradient Rose Quartz"] = { 40, { FontColor = "fff7fb", MainColor = "261421", AccentColor = "f9a8d4", BackgroundColor = "10070d", OutlineColor = "6f3556", GradientColor1 = "f9a8d4", GradientColor2 = "f43f5e", GradientRotation = 34, GradientTransparencyStart = 0.81, GradientTransparencyEnd = 0.97 } },
        ["Gradient Jade Circuit"] = { 41, { FontColor = "ecfff8", MainColor = "10221c", AccentColor = "2dd4bf", BackgroundColor = "06100d", OutlineColor = "236657", GradientColor1 = "2dd4bf", GradientColor2 = "84cc16", GradientRotation = 27, GradientTransparencyStart = 0.82, GradientTransparencyEnd = 0.97 } },
        ["Gradient Solar Flare"] = { 42, { FontColor = "fff9ed", MainColor = "27190c", AccentColor = "fbbf24", BackgroundColor = "110906", OutlineColor = "735221", GradientColor1 = "fbbf24", GradientColor2 = "fb7185", GradientRotation = 36, GradientTransparencyStart = 0.8, GradientTransparencyEnd = 0.96 } },
        ["Gradient Deep Space"] = { 43, { FontColor = "eef2ff", MainColor = "111428", AccentColor = "8b5cf6", BackgroundColor = "050712", OutlineColor = "38406f", GradientColor1 = "8b5cf6", GradientColor2 = "0ea5e9", GradientRotation = 44, GradientTransparencyStart = 0.79, GradientTransparencyEnd = 0.97 } },
        ["Nightmare"] = { 44, { FontColor = "f8f4ff", MainColor = "151020", AccentColor = "b86cff", BackgroundColor = "05040a", OutlineColor = "3f2a63", GradientColor1 = "b86cff", GradientColor2 = "0ea5e9", GradientRotation = 38, GradientTransparencyStart = 0.76, GradientTransparencyEnd = 0.97 } },
    },
}

local COLOR_KEYS = { "FontColor", "MainColor", "AccentColor", "BackgroundColor", "OutlineColor" }
local GRADIENT_KEYS = { "GradientColor1", "GradientColor2", "GradientRotation", "GradientTransparencyStart", "GradientTransparencyEnd" }

local function toHex(c)
    if typeof(c) == "Color3" then
        return string.format("%02x%02x%02x",
            math.floor(c.R * 255 + 0.5),
            math.floor(c.G * 255 + 0.5),
            math.floor(c.B * 255 + 0.5))
    end
    return tostring(c)
end

local function schemeColors(c)
    local s = c.Scheme
    return {
        FontColor = toHex(s.FontColor),
        MainColor = toHex(s.MainColor),
        AccentColor = toHex(s.AccentColor),
        BackgroundColor = toHex(s.BackgroundColor),
        OutlineColor = toHex(s.OutlineColor),
    }
end

local function normColors(t, base)
    local out = {}
    for _, k in ipairs(COLOR_KEYS) do
        out[k] = tostring((t and t[k]) or (base and base[k]) or "000000")
    end
    if t then
        for _, k in ipairs(GRADIENT_KEYS) do
            if t[k] ~= nil then
                out[k] = t[k]
            end
        end
    end
    return out
end

local function splitDef(def, order)
    if type(def) == "table" and type(def[1]) == "number" and type(def[2]) == "table" then
        return def[1], def[2]
    end
    return order or 999, def or {}
end

local Shell = {}
local Proto = {}
Proto.__index = Proto

Shell.Interface = {
    Library = core,
    SaveManager = store,
    ThemeManager = theme,
}

function Shell.mount(name)
    if type(name) ~= "string" or name == "" then
        return false
    end
    if type(getgenv) ~= "function" then
        return false
    end
    local env = getgenv()
    if type(env) ~= "table" then
        return false
    end
    env[name] = Shell
    return true
end

function Shell.open(cfg)
    cfg = cfg or {}

    if cfg.name then
        Shell.mount(cfg.name)
    end

    local root = core:CreateWindow({
        Title = cfg.title or "Menu",
        Footer = cfg.footer or "",
        Icon = cfg.icon,
        NotifySide = cfg.toastSide or "Right",
        ShowCustomCursor = cfg.cursor ~= false,

        MethodToggle = cfg.islandMode or "DynamicIsland",
        DynamicIsland = cfg.island ~= false,
        DynamicIslandText = cfg.islandLabel or cfg.title or "Menu",
        DynamicIslandClosedText = cfg.islandShut or "Tap to open",
        DynamicIslandOpenText = cfg.islandLive or "Active",
        DynamicIslandTopOffset = cfg.islandOffset or 15,
        DynamicIslandGlow = cfg.islandGlow ~= false,
        DynamicIslandGlowColor = cfg.islandGlowColor or "WhiteColor",
        DynamicIslandGlowTransparency = cfg.islandGlowAlpha or 0.86,
        DynamicIslandShadow = cfg.islandShadow ~= false,
        DynamicIslandGlassStyle = cfg.islandGlass or "iOS",
        DynamicIslandIdleDelay = cfg.islandIdle or 2.2,
        DynamicIslandIdleTransparency = cfg.islandIdleAlpha or 0.56,
        DynamicIslandHoldDuration = cfg.islandHold or 0.45,

        FloatingPages = cfg.float ~= false,
        FloatingPageHoldDuration = cfg.floatHold or 5,
        FloatingPageWidth = cfg.floatWidth or 390,
        FloatingPageMaxHeight = cfg.floatHeight or 460,

        WindowGlow = cfg.glow ~= false,
        WindowGlowColor = cfg.glowColor or "WhiteColor",
        WindowGlowTransparency = cfg.glowAlpha or 0.91,
        WindowShadow = cfg.shadow ~= false,
        BackgroundImage = cfg.backdrop,
        BackgroundImageTransparency = cfg.backdropAlpha or 0.12,
        BackgroundImageContentTransparency = cfg.backdropContent or 0.2,
        BackgroundImagePanelTransparency = cfg.backdropPanel or 0.08,
        Gradient = cfg.gradient ~= false,
        GradientColorSequence = cfg.gradientStops,
        GradientTransparency = cfg.gradientFade,
        GradientRotation = cfg.gradientAngle or 35,
        BorderColor = cfg.border,
        BorderThickness = cfg.borderWidth or 1.5,

        TabsMode = cfg.layout or "Sidebar",
        SideBarAllowBeta = cfg.dock ~= false,
        SideBarDockThreshold = cfg.dockThreshold or 54,
        SideBarDockCenterPage = cfg.dockCenter ~= false,
        SideBarDockWidth = cfg.dockWidth or 58,
        SideBarDockGap = cfg.dockGap or 10,
        SideBarDockGrabSize = cfg.dockGrab or UDim2.fromOffset(5, 48),
        SideBarDockGrabHitSize = cfg.dockGrabHit or UDim2.fromOffset(34, 104),
        SideBarDockHiddenTransparency = cfg.dockAlpha or 0.6,
        SideBarDockDestroyDynamicIsland = cfg.dockKillIsland ~= false,
        SideBarDockGlass = cfg.dockGlass ~= false,
        SideBarDockTabBackground = cfg.dockTabBg or false,
        SideBarDockAnimationTime = cfg.dockAnim or 0.32,
        SideBarDockTabSize = cfg.dockTabSize or 44,

        KeybindMenuWidth = cfg.hotkeyWidth or 360,
        KeybindMenuMaxHeight = cfg.hotkeyHeight or 240,

        FullscreenBackground = cfg.fullscreen ~= false,
        FullscreenBackgroundTransparency = cfg.fullscreenAlpha or 1,
    })

    local self = setmetatable({
        root = root,
        core = core,
        theme = theme,
        store = store,
        values = core.Options,
        flags = core.Toggles,
        pages = {},
        _currentTheme = nil,
    }, Proto)

    core:ApplyNewElements()
    theme:SetLibrary(core)

    if cfg.setup ~= false then
        self:_applySetup(THEME_SETUP)
    end

    self:theme(cfg.theme or "Default")
    return self
end

function Proto:_applySetup(setup)
    if type(setup) ~= "table" then return end

    if type(setup.themes) == "table" then
        for name, def in pairs(setup.themes) do
            local ord, colors = splitDef(def)
            local c = normColors(colors)
            if type(self.theme.BuiltInThemes) == "table" then
                self.theme.BuiltInThemes[name] = { ord, c }
            elseif type(self.theme.SaveCustomTheme) == "function" then
                pcall(function()
                    self.theme:SaveCustomTheme(name, c)
                end)
            end
        end
    end
end

function Proto:page(name, glyph)
    local tab = self.root:AddTab(name, glyph)
    self.pages[name] = tab
    return tab
end

function Proto:bar(page, side, label, glyph)
    if side == "left" then
        return page:AddLeftGroupbox(label, glyph)
    elseif side == "right" then
        return page:AddRightGroupbox(label, glyph)
    end
    return page:AddFullGroupbox(label, glyph)
end

function Proto:switch(bar, id, cfg) return bar:AddToggle(id, cfg) end
function Proto:range(bar, id, cfg) return bar:AddSlider(id, cfg) end
function Proto:press(bar, cfg) return bar:AddButton(cfg) end
function Proto:pick(bar, id, cfg) return bar:AddDropdown(id, cfg) end
function Proto:field(bar, id, cfg) return bar:AddInput(id, cfg) end
function Proto:swatch(bar, id, cfg) return bar:AddColorPicker(id, cfg) end
function Proto:key(bar, id, cfg) return bar:AddKeyPicker(id, cfg) end

function Proto:note(bar, ...) return bar:AddLabel(...) end
function Proto:split(bar) return bar:AddDivider() end
function Proto:tabbed(bar, cfg) return bar:AddTabbox(cfg) end

function Proto:toast(level, cfg)
    local map = {
        ok = "NotifySuccess",
        bad = "NotifyError",
        info = "NotifyInfo",
        warn = "NotifyWarning",
    }
    local fn = map[level]
    if fn then
        return self.core[fn](self.core, cfg)
    end
end

function Proto:theme(name)
    self._currentTheme = name
    return self.theme:ApplyTheme(name)
end

function Proto:addTheme(name, def, order)
    local ord, colors = splitDef(def, order)
    local c = normColors(colors)

    if type(self.theme.BuiltInThemes) == "table" then
        self.theme.BuiltInThemes[name] = { ord, c }
    elseif type(self.theme.SaveCustomTheme) == "function" then
        pcall(function()
            self.theme:SaveCustomTheme(name, c)
        end)
    end

    if self._currentTheme == name then
        self.theme:ApplyTheme(name)
    end
    return c
end

function Proto:setColor(name, key, value)
    if not table.find(COLOR_KEYS, key) then return nil end

    if type(self.theme.BuiltInThemes) == "table" and self.theme.BuiltInThemes[name] then
        self.theme.BuiltInThemes[name][2][key] = tostring(value)
    else
        self.theme:ApplyTheme(name)
        local base = schemeColors(self.core)
        base[key] = tostring(value)
        if type(self.theme.SaveCustomTheme) == "function" then
            pcall(function()
                self.theme:SaveCustomTheme(name, base)
            end)
        end
    end

    if self._currentTheme == name then
        self.theme:ApplyTheme(name)
    end
    return true
end

function Proto:recolor(name, patch)
    for k, v in pairs(patch) do
        if table.find(COLOR_KEYS, k) then
            self:setColor(name, k, v)
        end
    end
end

function Proto:wire(folder, optionsPageName)
    self.store:SetLibrary(self.core)
    self.store:IgnoreThemeSettings()
    self.theme:SetFolder(folder or "Shell")
    self.store:SetFolder((folder or "Shell") .. "/state")

    local page = self.pages[optionsPageName or "Options"]
    if page then
        self.theme:ApplyToTab(page)
        self.store:BuildConfigSection(page)
    end
end

function Proto:shutdown() self.core:Unload() end
function Proto:setHotkeyPanel(open) self.core.KeybindFrame.Visible = open end

return Shell
