local Repository = "https://raw.githubusercontent.com/StatLight-Team/Obsidian/main/"
local NONCE = tostring(os.time())

local function res(p)
    return Repository .. p .. "?v=" .. NONCE
end

local core = loadstring(game:HttpGet(res("Library.lua")))()
local theme = loadstring(game:HttpGet(res("addons/ThemeManager.lua")))()
local store = loadstring(game:HttpGet(res("addons/SaveManager.lua")))()

local Shell = {}
local Proto = {}
Proto.__index = Proto

function Shell.open(cfg)
    cfg = cfg or {}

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
    }, Proto)

    core:ApplyNewElements()
    return self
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

function Proto:note(bar, ...)
    return bar:AddLabel(...)
end

function Proto:split(bar)
    return bar:AddDivider()
end

function Proto:tabbed(bar, cfg)
    return bar:AddTabbox(cfg)
end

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

function Proto:wire(folder, optionsPageName)
    self.theme:SetLibrary(self.core)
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

function Proto:shutdown()
    self.core:Unload()
end

function Proto:setHotkeyPanel(open)
    self.core.KeybindFrame.Visible = open
end

return Shell
