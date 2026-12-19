-- V-Suite UI Clone // Rob-Rush Panel
-- Fidèle à la capture : tabs, sidebar, Preview, ESP, Brand Banner, Appearance, Ragebot paused

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local PG = LocalPlayer:WaitForChild("PlayerGui")

-- ========== PALETTE ==========
local P = {
    bg        = Color3.fromRGB(17, 17, 21),
    panel     = Color3.fromRGB(24, 24, 29),
    card      = Color3.fromRGB(29, 29, 35),
    row       = Color3.fromRGB(33, 33, 40),
    border    = Color3.fromRGB(42, 42, 50),
    borderHi  = Color3.fromRGB(58, 58, 68),
    accent    = Color3.fromRGB(126, 112, 240),
    accentDim = Color3.fromRGB(96, 86, 190),
    text      = Color3.fromRGB(232, 232, 238),
    dim       = Color3.fromRGB(128, 128, 140),
    dimmer    = Color3.fromRGB(86, 86, 98),
    off       = Color3.fromRGB(52, 52, 62),
    green     = Color3.fromRGB(120, 230, 170),
    red       = Color3.fromRGB(240, 96, 96),
    gold      = Color3.fromRGB(235, 200, 90),
}

local function corner(o, r) local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, r or 8); c.Parent = o; return c end
local function stroke(o, col, t) local s = Instance.new("UIStroke"); s.Color = col or P.border; s.Thickness = t or 1; s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; s.Parent = o; return s end
local function pad(o, p) local u = Instance.new("UIPadding"); u.PaddingTop=UDim.new(0,p); u.PaddingBottom=UDim.new(0,p); u.PaddingLeft=UDim.new(0,p); u.PaddingRight=UDim.new(0,p); u.Parent=o; return u end
local function new(class, props, children)
    local i = Instance.new(class)
    for k,v in pairs(props or {}) do i[k] = v end
    for _,c in ipairs(children or {}) do c.Parent = i end
    return i
end

-- ========== ROOT ==========
local gui = new("ScreenGui", {
    Name = "VSuiteUI", IgnoreGuiInset = true, ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder = 50,
}, {})
gui.Parent = PG

local root = new("Frame", {
    Name = "Root",
    Size = UDim2.fromOffset(920, 660),
    Position = UDim2.new(0.5, -460, 0.5, -330),
    BackgroundColor3 = P.bg,
    BorderSizePixel = 0,
    Active = true, Draggable = true,
}, {})
root.Parent = gui
corner(root, 10)
stroke(root, P.border, 1)

-- ========== SIDEBAR (icônes à gauche) ==========
local sidebar = new("Frame", {
    Size = UDim2.new(0, 56, 1, 0),
    BackgroundColor3 = P.bg,
    BorderSizePixel = 0,
}, {})
sidebar.Parent = root

local sidebarLine = new("Frame", {
    Size = UDim2.new(0, 1, 1, -20),
    Position = UDim2.new(0, 56, 0, 10),
    BackgroundColor3 = P.border,
    BorderSizePixel = 0,
}, {})
sidebarLine.Parent = root

local sidebarIcons = {
    {t="▦", active=false},   -- grid
    {t="◎", active=false},   -- crosshair/aim
    {t="∞", active=false},   -- infinity
    {t="◉", active=true},    -- person (active dans la photo)
    {t="◍", active=false},   -- radar
    {t="✚", active=false},   -- medical/health
    {t="✦", active=false},   -- stars
    {t="✧", active=false},   -- spark
    {t="⚙", active=false},   -- gear
}

for i, ic in ipairs(sidebarIcons) do
    local btn = new("TextButton", {
        Size = UDim2.fromOffset(36, 36),
        Position = UDim2.new(0.5, -18, 0, 14 + (i-1) * 46),
        BackgroundColor3 = ic.active and P.accent or Color3.fromRGB(30,30,36),
        BorderSizePixel = 0,
        Text = ic.t,
        TextColor3 = ic.active and Color3.new(1,1,1) or P.dim,
        TextSize = 18,
        Font = Enum.Font.GothamBold,
        AutoButtonColor = false,
    }, {})
    btn.Parent = sidebar
    corner(btn, 8)
    if ic.active then stroke(btn, P.accent, 1) end
end

-- avatar en bas de sidebar (petit)
local avatar = new("Frame", {
    Size = UDim2.fromOffset(30, 30),
    Position = UDim2.new(0.5, -15, 1, -42),
    BackgroundColor3 = Color3.fromRGB(45,45,55),
    BorderSizePixel = 0,
}, {})
avatar.Parent = sidebar
corner(avatar, 15)
stroke(avatar, P.accent, 1)
local avLbl = new("TextLabel", {
    Size = UDim2.fromScale(1,1), BackgroundTransparency = 1,
    Text = "V", TextColor3 = P.accent, TextSize = 14, Font = Enum.Font.GothamBold,
}, {})
avLbl.Parent = avatar

-- ========== TOP TABS ==========
local tabBar = new("Frame", {
    Size = UDim2.new(1, -60, 0, 40),
    Position = UDim2.new(0, 60, 0, 0),
    BackgroundColor3 = P.bg, BorderSizePixel = 0,
}, {})
tabBar.Parent = root

local tabs = {"Criminals", "Cops", "Civilians", "Whitelisted", "Local"}
local tabState = {current = "Local", buttons = {}}

local tabUnderlineHolder = new("Frame", {
    Size = UDim2.fromOffset(1, 2),
    BackgroundColor3 = P.accent,
    BorderSizePixel = 0,
    Position = UDim2.new(0,0,1,-2),
    Visible = false,
}, {})
tabUnderlineHolder.Parent = tabBar

local tabX = 0
for i, name in ipairs(tabs) do
    local isActive = (name == "Local")
    local btn = new("TextButton", {
        Size = UDim2.fromOffset(86, 40),
        Position = UDim2.fromOffset(tabX, 0),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = isActive and P.text or P.dimmer,
        TextSize = 11,
        Font = Enum.Font.GothamMedium,
        AutoButtonColor = false,
    }, {})
    btn.Parent = tabBar
    tabX = tabX + 92
    tabState.buttons[name] = btn

    local ul = new("Frame", {
        Size = UDim2.new(0, 20, 0, 2),
        Position = UDim2.new(0.5, -10, 1, -2),
        BackgroundColor3 = P.accent,
        BorderSizePixel = 0,
        Visible = isActive,
    }, {})
    ul.Parent = btn
    corner(ul, 1)
    btn._ul = ul

    btn.MouseButton1Click:Connect(function()
        for n, b in pairs(tabState.buttons) do
            b.TextColor3 = P.dimmer
            if b._ul then b._ul.Visible = false end
        end
        btn.TextColor3 = P.text
        ul.Visible = true
        tabState.current = name
    end)
end

-- ========== CONTENT ==========
local content = new("Frame", {
    Size = UDim2.new(1, -60, 1, -40),
    Position = UDim2.fromOffset(60, 40),
    BackgroundColor3 = P.bg,
    BorderSizePixel = 0,
}, {})
content.Parent = root

-- LEFT COLUMN
local leftCol = new("Frame", {
    Size = UDim2.new(0, 360, 1, 0),
    Position = UDim2.fromOffset(0, 0),
    BackgroundTransparency = 1,
}, {})
leftCol.Parent = content

-- Preview Card
local previewCard = new("Frame", {
    Size = UDim2.new(1, 0, 0, 320),
    Position = UDim2.fromOffset(0, 0),
    BackgroundColor3 = P.card,
    BorderSizePixel = 0,
}, {})
previewCard.Parent = leftCol
corner(previewCard, 10); stroke(previewCard, P.border, 1)

local previewTitle = new("TextLabel", {
    Size = UDim2.new(1, -24, 0, 24),
    Position = UDim2.fromOffset(14, 10),
    BackgroundTransparency = 1,
    Text = "Preview",
    TextColor3 = P.dim,
    TextSize = 11,
    Font = Enum.Font.GothamMedium,
    TextXAlignment = Enum.TextXAlignment.Left,
}, {})
previewTitle.Parent = previewCard

-- mini refresh icon
local refresh = new("TextButton", {
    Size = UDim2.fromOffset(20, 20),
    Position = UDim2.new(1, -32, 0, 12),
    BackgroundTransparency = 1,
    Text = "↻", TextColor3 = P.dim, TextSize = 13,
    Font = Enum.Font.GothamBold,
}, {})
refresh.Parent = previewCard

-- Viewport preview
local vpFrame = new("Frame", {
    Size = UDim2.new(1, -28, 0, 190),
    Position = UDim2.fromOffset(14, 40),
    BackgroundColor3 = Color3.fromRGB(22,22,27),
    BorderSizePixel = 0,
    ClipsDescendants = true,
}, {})
vpFrame.Parent = previewCard
corner(vpFrame, 8); stroke(vpFrame, P.border, 1)

local vp = new("ViewportFrame", {
    Size = UDim2.fromScale(1,1),
    BackgroundColor3 = Color3.fromRGB(22,22,27),
    BackgroundTransparency = 0.35,
}, {})
vp.Parent = vpFrame

-- Character rig (blocky placeholder)
local rigModel = Instance.new("Model")
rigModel.Parent = vp
local function buildRig()
    local function part(name, size, color, pos)
        local p = Instance.new("Part")
        p.Name = name; p.Size = size
        p.Color = color; p.Material = Enum.Material.Plastic
        p.Anchored = true; p.CanCollide = false
        p.Position = pos
        p.Parent = rigModel
        return p
    end
    part("Head", Vector3.new(1.2, 1.2, 1.2), Color3.fromRGB(60,60,70), Vector3.new(0, 1.6, 0))
    part("Torso", Vector3.new(2, 2, 1), Color3.fromRGB(55,55,65), Vector3.new(0, 0, 0))
    part("LimbL", Vector3.new(0.9, 2, 0.9), Color3.fromRGB(50,50,60), Vector3.new(-1.5, 0, 0))
    part("LimbR", Vector3.new(0.9, 2, 0.9), Color3.fromRGB(50,50,60), Vector3.new(1.5, 0, 0))
    part("LegL", Vector3.new(0.9, 2, 0.9), Color3.fromRGB(45,45,55), Vector3.new(-0.55, -2, 0))
    part("LegR", Vector3.new(0.9, 2, 0.9), Color3.fromRGB(45,45,55), Vector3.new(0.55, -2, 0))
end
buildRig()

local cam = Instance.new("Camera")
cam.FieldOfView = 45
cam.CFrame = CFrame.new(5, 2.2, 7) * CFrame.Angles(0, math.rad(180), 0)
cam.Parent = vp
vp.CurrentCamera = cam

-- Overlay text sur preview
local cheatLbl = new("TextLabel", {
    Size = UDim2.new(0, 100, 0, 14),
    Position = UDim2.new(0.5, -30, 0, 66),
    BackgroundTransparency = 1,
    Text = "V-Suite",
    TextColor3 = P.text, TextSize = 10, Font = Enum.Font.GothamBold,
}, {})
cheatLbl.Parent = vpFrame

-- bottom info (24m / Rifle)
local distLbl = new("TextLabel", {
    Size = UDim2.new(1, 0, 0, 14),
    Position = UDim2.new(0, 0, 1, -44),
    BackgroundTransparency = 1,
    Text = "24m",
    TextColor3 = P.dim, TextSize = 10, Font = Enum.Font.GothamMedium,
}, {})
distLbl.Parent = vpFrame
local weaponLbl = new("TextLabel", {
    Size = UDim2.new(1, 0, 0, 14),
    Position = UDim2.new(0, 0, 1, -28),
    BackgroundTransparency = 1,
    Text = "Rifle",
    TextColor3 = P.accent, TextSize = 10, Font = Enum.Font.GothamMedium,
}, {})
weaponLbl.Parent = vpFrame

-- Auto Spin + Spin Speed rows
local function smallToggleRow(parent, y, label, state, onChanged)
    local row = new("Frame", {
        Size = UDim2.new(1, -28, 0, 30),
        Position = UDim2.fromOffset(14, y),
        BackgroundTransparency = 1,
    }, {})
    row.Parent = parent
    local lbl = new("TextLabel", {
        Size = UDim2.new(1, -60, 1, 0),
        BackgroundTransparency = 1,
        Text = label, TextColor3 = P.text, TextSize = 11,
        Font = Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, {})
    lbl.Parent = row
    local pill = new("Frame", {
        Size = UDim2.fromOffset(34, 18),
        Position = UDim2.new(1, -38, 0.5, -9),
        BackgroundColor3 = state and P.accent or P.off,
        BorderSizePixel = 0,
    }, {})
    pill.Parent = row; corner(pill, 9)
    local knob = new("Frame", {
        Size = UDim2.fromOffset(14, 14),
        Position = state and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7),
        BackgroundColor3 = Color3.new(1,1,1),
        BorderSizePixel = 0,
    }, {})
    knob.Parent = pill; corner(knob, 7)
    local btn = new("TextButton", {
        Size = UDim2.fromScale(1,1), BackgroundTransparency = 1, Text = "",
    }, {})
    btn.Parent = pill
    local cur = state
    btn.MouseButton1Click:Connect(function()
        cur = not cur
        pill.BackgroundColor3 = cur and P.accent or P.off
        knob:TweenPosition(cur and UDim2.new(1,-16,0.5,-7) or UDim2.new(0,2,0.5,-7), "Out","Quad",0.12,true)
        if onChanged then onChanged(cur) end
    end)
    return row, btn
end

local autoSpinRow = smallToggleRow(previewCard, 244, "Auto Spin", true)
local spinSpeedLbl = new("TextLabel", {
    Size = UDim2.new(0, 80, 0, 16),
    Position = UDim2.fromOffset(14, 280),
    BackgroundTransparency = 1,
    Text = "Spin Speed", TextColor3 = P.dim, TextSize = 11,
    Font = Enum.Font.GothamMedium,
    TextXAlignment = Enum.TextXAlignment.Left,
}, {})
spinSpeedLbl.Parent = previewCard

local spinVal = new("TextLabel", {
    Size = UDim2.new(0, 60, 0, 16),
    Position = UDim2.new(1, -74, 0, 280),
    BackgroundTransparency = 1,
    Text = "45°/s", TextColor3 = P.dim, TextSize = 11,
    Font = Enum.Font.GothamMedium,
    TextXAlignment = Enum.TextXAlignment.Right,
}, {})
spinVal.Parent = previewCard

-- slider track
local sliderTrack = new("Frame", {
    Size = UDim2.new(1, -28, 0, 4),
    Position = UDim2.fromOffset(14, 300),
    BackgroundColor3 = P.row,
    BorderSizePixel = 0,
}, {})
sliderTrack.Parent = previewCard
corner(sliderTrack, 2)
local sliderFill = new("Frame", {
    Size = UDim2.new(0.35, 0, 1, 0),
    BackgroundColor3 = P.accent,
    BorderSizePixel = 0,
}, {})
sliderFill.Parent = sliderTrack; corner(sliderFill, 2)
local sliderKnob = new("Frame", {
    Size = UDim2.fromOffset(12, 12),
    Position = UDim2.new(0.35, -6, 0.5, -6),
    BackgroundColor3 = Color3.new(1,1,1),
    BorderSizePixel = 0,
}, {})
sliderKnob.Parent = sliderTrack; corner(sliderKnob, 6)
local sBtn = new("TextButton", {
    Size = UDim2.fromScale(1,1), BackgroundTransparency = 1, Text = "",
}, {})
sBtn.Parent = sliderTrack

-- Brand Banner Card
local bannerCard = new("Frame", {
    Size = UDim2.new(1, 0, 0, 70),
    Position = UDim2.fromOffset(0, 336),
    BackgroundColor3 = P.card,
    BorderSizePixel = 0,
}, {})
bannerCard.Parent = leftCol
corner(bannerCard, 10); stroke(bannerCard, P.border, 1)

local bannerTitle = new("TextLabel", {
    Size = UDim2.new(1, -24, 0, 18),
    Position = UDim2.fromOffset(14, 8),
    BackgroundTransparency = 1,
    Text = "Brand Banner",
    TextColor3 = P.dim, TextSize = 11,
    Font = Enum.Font.GothamMedium,
    TextXAlignment = Enum.TextXAlignment.Left,
}, {})
bannerTitle.Parent = bannerCard

local bannerLbl = new("TextLabel", {
    Size = UDim2.new(1, -60, 0, 20),
    Position = UDim2.fromOffset(14, 32),
    BackgroundTransparency = 1,
    Text = "Brand Banner",
    TextColor3 = P.text, TextSize = 12,
    Font = Enum.Font.GothamMedium,
    TextXAlignment = Enum.TextXAlignment.Left,
}, {})
bannerLbl.Parent = bannerCard

local bannerIcons = new("Frame", {
    Size = UDim2.fromOffset(60, 20),
    Position = UDim2.new(1, -74, 0, 32),
    BackgroundTransparency = 1,
}, {})
bannerIcons.Parent = bannerCard
local infoIco = new("TextLabel", {Size=UDim2.fromOffset(18,18), BackgroundTransparency=1, Text="ⓘ", TextColor3=P.dim, TextSize=12, Font=Enum.Font.GothamBold}, {})
infoIco.Parent = bannerIcons
local gearIco = new("TextLabel", {Size=UDim2.fromOffset(18,18), Position=UDim2.fromOffset(20,0), BackgroundTransparency=1, Text="⚙", TextColor3=P.dim, TextSize=12, Font=Enum.Font.GothamBold}, {})
gearIco.Parent = bannerIcons
local bToggle = new("Frame", {
    Size = UDim2.fromOffset(30, 16),
    Position = UDim2.fromOffset(40, 1),
    BackgroundColor3 = P.accent,
    BorderSizePixel = 0,
}, {})
bToggle.Parent = bannerIcons
corner(bToggle, 8)

-- RIGHT COLUMN
local rightCol = new("Frame", {
    Size = UDim2.new(1, -380, 1, 0),
    Position = UDim2.fromOffset(380, 0),
    BackgroundTransparency = 1,
}, {})
rightCol.Parent = content

-- ESP Card
local espCard = new("Frame", {
    Size = UDim2.new(1, 0, 0, 380),
    Position = UDim2.fromOffset(0, 0),
    BackgroundColor3 = P.card,
    BorderSizePixel = 0,
}, {})
espCard.Parent = rightCol
corner(espCard, 10); stroke(espCard, P.border, 1)

local espTitle = new("TextLabel", {
    Size = UDim2.new(1, -24, 0, 24),
    Position = UDim2.fromOffset(14, 10),
    BackgroundTransparency = 1,
    Text = "ESP",
    TextColor3 = P.dim, TextSize = 11,
    Font = Enum.Font.GothamMedium,
    TextXAlignment = Enum.TextXAlignment.Left,
}, {})
espTitle.Parent = espCard

-- ESP rows
local espRows = {
    {label="Enabled", state=true, hasInfo=true},
    {label="Box", state=true},
    {label="Name", state=false},
    {label="Distance", state=true},
    {label="Health Bar", state=true},
    {label="Armor Bar", state=true},
    {label="Ammo Bar", state=false},
    {label="Avatar", state=false},
    {label="Skeleton", state=false},
    {label="Weapon", state=false},
}
local yOffset = 40
for i, data in ipairs(espRows) do
    local row = new("Frame", {
        Size = UDim2.new(1, -28, 0, 30),
        Position = UDim2.fromOffset(14, yOffset),
        BackgroundTransparency = 1,
    }, {})
    row.Parent = espCard
    local lbl = new("TextLabel", {
        Size = UDim2.new(1, -80, 1, 0),
        BackgroundTransparency = 1,
        Text = data.label, TextColor3 = P.text, TextSize = 11,
        Font = Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, {})
    lbl.Parent = row

    -- icons: info + gear
    local iconBox = new("Frame", {
        Size = UDim2.fromOffset(40, 16),
        Position = UDim2.new(1, -48, 0.5, -8),
        BackgroundTransparency = 1,
    }, {})
    iconBox.Parent = row
    if data.hasInfo then
        local info = new("TextLabel", {Size=UDim2.fromOffset(16,16), BackgroundTransparency=1, Text="ⓘ", TextColor3=P.dim, TextSize=11, Font=Enum.Font.GothamBold}, {})
        info.Parent = iconBox
    end
    local gear = new("TextLabel", {Size=UDim2.fromOffset(16,16), Position=UDim2.fromOffset(18,0), BackgroundTransparency=1, Text="⚙", TextColor3=P.dim, TextSize=11, Font=Enum.Font.GothamBold}, {})
    gear.Parent = iconBox

    -- toggle
    local pill = new("Frame", {
        Size = UDim2.fromOffset(34, 18),
        Position = UDim2.new(1, -38, 0.5, -9),
        BackgroundColor3 = data.state and P.accent or P.off,
        BorderSizePixel = 0,
    }, {})
    pill.Parent = row; corner(pill, 9)
    local knob = new("Frame", {
        Size = UDim2.fromOffset(14, 14),
        Position = data.state and UDim2.new(1,-16,0.5,-7) or UDim2.new(0,2,0.5,-7),
        BackgroundColor3 = Color3.new(1,1,1),
        BorderSizePixel = 0,
    }, {})
    knob.Parent = pill; corner(knob, 7)
    local btn = new("TextButton", {Size=UDim2.fromScale(1,1), BackgroundTransparency=1, Text=""}, {})
    btn.Parent = pill
    local cur = data.state
    btn.MouseButton1Click:Connect(function()
        cur = not cur
        pill.BackgroundColor3 = cur and P.accent or P.off
        knob:TweenPosition(cur and UDim2.new(1,-16,0.5,-7) or UDim2.new(0,2,0.5,-7), "Out","Quad",0.12,true)
    end)
    yOffset = yOffset + 32
end

-- Appearance Card
local appCard = new("Frame", {
    Size = UDim2.new(1, 0, 0, 150),
    Position = UDim2.fromOffset(0, 392),
    BackgroundColor3 = P.card,
    BorderSizePixel = 0,
}, {})
appCard.Parent = rightCol
corner(appCard, 10); stroke(appCard, P.border, 1)

local appTitle = new("TextLabel", {
    Size = UDim2.new(1, -24, 0, 24),
    Position = UDim2.fromOffset(14, 10),
    BackgroundTransparency = 1,
    Text = "Appearance",
    TextColor3 = P.dim, TextSize = 11,
    Font = Enum.Font.GothamMedium,
    TextXAlignment = Enum.TextXAlignment.Left,
}, {})
appTitle.Parent = appCard

local appRows = {
    {label="Character", state=true},
    {label="Held Item", state=false},
}
local ay = 42
for i, data in ipairs(appRows) do
    local row = new("Frame", {
        Size = UDim2.new(1, -28, 0, 30),
        Position = UDim2.fromOffset(14, ay),
        BackgroundTransparency = 1,
    }, {})
    row.Parent = appCard
    local lbl = new("TextLabel", {
        Size = UDim2.new(1, -80, 1, 0),
        BackgroundTransparency = 1,
        Text = data.label, TextColor3 = P.text, TextSize = 11,
        Font = Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, {})
    lbl.Parent = row
    local gear = new("TextLabel", {Size=UDim2.fromOffset(16,16), Position=UDim2.new(1,-64,0.5,-8), BackgroundTransparency=1, Text="⚙", TextColor3=P.dim, TextSize=11, Font=Enum.Font.GothamBold}, {})
    gear.Parent = row
    local pill = new("Frame", {
        Size = UDim2.fromOffset(34, 18),
        Position = UDim2.new(1, -38, 0.5, -9),
        BackgroundColor3 = data.state and P.accent or P.off,
        BorderSizePixel = 0,
    }, {})
    pill.Parent = row; corner(pill, 9)
    local knob = new("Frame", {
        Size = UDim2.fromOffset(14, 14),
        Position = data.state and UDim2.new(1,-16,0.5,-7) or UDim2.new(0,2,0.5,-7),
        BackgroundColor3 = Color3.new(1,1,1),
        BorderSizePixel = 0,
    }, {})
    knob.Parent = pill; corner(knob, 7)
    local btn = new("TextButton", {Size=UDim2.fromScale(1,1), BackgroundTransparency=1, Text=""}, {})
    btn.Parent = pill
    local cur = data.state
    btn.MouseButton1Click:Connect(function()
        cur = not cur
        pill.BackgroundColor3 = cur and P.accent or P.off
        knob:TweenPosition(cur and UDim2.new(1,-16,0.5,-7) or UDim2.new(0,2,0.5,-7), "Out","Quad",0.12,true)
    end)
    ay = ay + 32
end

-- ========== STATUS BOTTOM ==========
local statusBar = new("Frame", {
    Size = UDim2.fromOffset(150, 26),
    Position = UDim2.new(0.5, -75, 1, -32),
    BackgroundColor3 = P.panel,
    BorderSizePixel = 0,
}, {})
statusBar.Parent = root
corner(statusBar, 6); stroke(statusBar, P.border, 1)
local statusLbl = new("TextLabel", {
    Size = UDim2.fromScale(1,1), BackgroundTransparency = 1,
    Text = "Ragebot paused",
    TextColor3 = P.dim, TextSize = 11, Font = Enum.Font.GothamMedium,
}, {})
statusLbl.Parent = statusBar

-- ========== ANIMATION PREVIEW SPIN ==========
local spinEnabled = true
local spinSpeed = 45
local angle = 0
RunService.RenderStepped:Connect(function(dt)
    if not spinEnabled then return end
    angle = angle + math.rad(spinSpeed) * dt
    local dist = 7
    local cx = math.sin(angle) * dist
    local cz = math.cos(angle) * dist
    cam.CFrame = CFrame.new(Vector3.new(cx, 2.2, cz), Vector3.new(0, 0.5, 0))
end)

-- slider drag logic
local dragging = false
sBtn.MouseButton1Down:Connect(function() dragging = true end)
UIS.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)
UIS.InputChanged:Connect(function(i)
    if not dragging then return end
    if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
        local rel = math.clamp((i.Position.X - sliderTrack.AbsolutePosition.X) / sliderTrack.AbsoluteSize.X, 0, 1)
        sliderFill.Size = UDim2.new(rel, 0, 1, 0)
        sliderKnob.Position = UDim2.new(rel, -6, 0.5, -6)
        spinSpeed = math.floor(rel * 200)
        spinVal.Text = tostring(spinSpeed).."°/s"
    end
end)

-- toggle auto spin
autoSpinRow.MouseButton1Click:Connect(function()
    spinEnabled = not spinEnabled
end)

-- keybind Insert pour hide
UIS.InputBegan:Connect(function(inp, processed)
    if processed then return end
    if inp.KeyCode == Enum.KeyCode.Insert then
        root.Visible = not root.Visible
    end
end)

warn("[V-Suite UI Clone] Loaded — Press Insert to toggle.")
