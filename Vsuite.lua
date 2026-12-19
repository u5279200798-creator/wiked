-- V-Suite UI Clone v2 // Rob-Rush Panel (fixed)
-- Layout pixel-fixe, icônes géométriques, aucune dépendance externe

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local PG = LocalPlayer:WaitForChild("PlayerGui")

local P = {
    bg      = Color3.fromRGB(17,17,21),
    panel   = Color3.fromRGB(24,24,29),
    card    = Color3.fromRGB(29,29,35),
    row     = Color3.fromRGB(34,34,41),
    border  = Color3.fromRGB(43,43,52),
    accent  = Color3.fromRGB(126,112,240),
    accent2 = Color3.fromRGB(150,138,255),
    text    = Color3.fromRGB(232,232,238),
    dim     = Color3.fromRGB(128,128,140),
    dimmer  = Color3.fromRGB(84,84,96),
    off     = Color3.fromRGB(52,52,62),
    green   = Color3.fromRGB(120,230,170),
    red     = Color3.fromRGB(240,96,96),
}

local function mk(class, props, parent)
    local i = Instance.new(class)
    for k,v in pairs(props or {}) do i[k] = v end
    if parent then i.Parent = parent end
    return i
end
local function corner(o,r) local c=Instance.new("UICorner"); c.CornerRadius=UDim.new(0,r or 8); c.Parent=o; return c end
local function stroke(o,c,t) local s=Instance.new("UIStroke"); s.Color=c or P.border; s.Thickness=t or 1; s.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; s.Parent=o; return s end

-- purge ancien
local old = PG:FindFirstChild("VSuiteUI"); if old then old:Destroy() end

local gui = mk("ScreenGui", {
    Name="VSuiteUI", IgnoreGuiInset=true, ResetOnSpawn=false,
    ZIndexBehavior=Enum.ZIndexBehavior.Sibling, DisplayOrder=50,
}, PG)

local root = mk("Frame", {
    Name="Root", Size=UDim2.fromOffset(920,660),
    Position=UDim2.new(0.5,-460,0.5,-330),
    BackgroundColor3=P.bg, BorderSizePixel=0,
    Active=true, Draggable=true, ZIndex=1,
}, gui)
corner(root,10); stroke(root,P.border,1)

-- ===== SIDEBAR =====
local sidebar = mk("Frame", {
    Size=UDim2.fromOffset(56,660), BackgroundColor3=P.bg,
    BorderSizePixel=0, ZIndex=2,
}, root)

mk("Frame", {
    Size=UDim2.new(0,1,1,-20), Position=UDim2.new(0,55,0,10),
    BackgroundColor3=P.border, BorderSizePixel=0, ZIndex=3,
}, root)

local function iconButton(y, kind, active)
    local btn = mk("Frame", {
        Size=UDim2.fromOffset(36,36), Position=UDim2.fromOffset(10,y),
        BackgroundColor3 = active and P.accent or Color3.fromRGB(29,29,35),
        BorderSizePixel=0, ZIndex=4,
    }, sidebar)
    corner(btn,9)
    if active then stroke(btn,P.accent2,1) end
    local function child(props) return mk("Frame", props, btn) end
    if kind=="grid" then
        for ix=0,1 do for iy=0,1 do
            child({Size=UDim2.fromOffset(6,6), Position=UDim2.fromOffset(9+ix*9,9+iy*9), BackgroundColor3=active and Color3.new(1,1,1) or P.dim, BorderSizePixel=0, ZIndex=5})
        end end
    elseif kind=="target" then
        local ring = child({Size=UDim2.fromOffset(16,16), Position=UDim2.fromOffset(10,10), BackgroundTransparency=1, ZIndex=5})
        corner(ring,8); stroke(ring, active and Color3.new(1,1,1) or P.dim, 2)
        local dot = child({Size=UDim2.fromOffset(4,4), Position=UDim2.fromOffset(16,16), BackgroundColor3=active and Color3.new(1,1,1) or P.dim, BorderSizePixel=0, ZIndex=5}); corner(dot,2)
    elseif kind=="inf" then
        local a = child({Size=UDim2.fromOffset(10,10), Position=UDim2.fromOffset(7,13), BackgroundTransparency=1, ZIndex=5}); corner(a,5); stroke(a, active and Color3.new(1,1,1) or P.dim,2)
        local b = child({Size=UDim2.fromOffset(10,10), Position=UDim2.fromOffset(19,13), BackgroundTransparency=1, ZIndex=5}); corner(b,5); stroke(b, active and Color3.new(1,1,1) or P.dim,2)
    elseif kind=="person" then
        local h = child({Size=UDim2.fromOffset(10,10), Position=UDim2.fromOffset(13,8), BackgroundColor3=active and Color3.new(1,1,1) or P.dim, BorderSizePixel=0, ZIndex=5}); corner(h,5)
        local body = child({Size=UDim2.fromOffset(18,10), Position=UDim2.fromOffset(9,19), BackgroundColor3=active and Color3.new(1,1,1) or P.dim, BorderSizePixel=0, ZIndex=5}); corner(body,5)
    elseif kind=="radar" then
        local c = child({Size=UDim2.fromOffset(18,18), Position=UDim2.fromOffset(9,9), BackgroundTransparency=1, ZIndex=5}); corner(c,9); stroke(c, active and Color3.new(1,1,1) or P.dim,2)
        child({Size=UDim2.fromOffset(2,8), Position=UDim2.fromOffset(17,10), BackgroundColor3=active and Color3.new(1,1,1) or P.dim, BorderSizePixel=0, ZIndex=5})
    elseif kind=="plus" then
        child({Size=UDim2.fromOffset(16,3), Position=UDim2.fromOffset(10,16), BackgroundColor3=active and Color3.new(1,1,1) or P.dim, BorderSizePixel=0, ZIndex=5})
        child({Size=UDim2.fromOffset(3,16), Position=UDim2.fromOffset(16,10), BackgroundColor3=active and Color3.new(1,1,1) or P.dim, BorderSizePixel=0, ZIndex=5})
    elseif kind=="star" then
        local s = child({Size=UDim2.fromOffset(18,18), Position=UDim2.fromOffset(9,9), BackgroundTransparency=1, ZIndex=5})
        mk("TextLabel",{Size=UDim2.fromScale(1,1), BackgroundTransparency=1, Text="✦", TextColor3=active and Color3.new(1,1,1) or P.dim, TextSize=14, Font=Enum.Font.GothamBold, ZIndex=6}, s)
    elseif kind=="star2" then
        local s = child({Size=UDim2.fromOffset(18,18), Position=UDim2.fromOffset(9,9), BackgroundTransparency=1, ZIndex=5})
        mk("TextLabel",{Size=UDim2.fromScale(1,1), BackgroundTransparency=1, Text="✧", TextColor3=active and Color3.new(1,1,1) or P.dim, TextSize=14, Font=Enum.Font.GothamBold, ZIndex=6}, s)
    elseif kind=="gear" then
        local ring = child({Size=UDim2.fromOffset(14,14), Position=UDim2.fromOffset(11,11), BackgroundTransparency=1, ZIndex=5}); corner(ring,7); stroke(ring, active and Color3.new(1,1,1) or P.dim,2)
        local dot = child({Size=UDim2.fromOffset(4,4), Position=UDim2.fromOffset(16,16), BackgroundColor3=active and Color3.new(1,1,1) or P.dim, BorderSizePixel=0, ZIndex=5}); corner(dot,2)
        for a=0,3 do
            local ang = math.rad(a*90)
            child({Size=UDim2.fromOffset(3,5), Position=UDim2.fromOffset(16.5 + math.cos(ang)*8 - 1.5, 16.5 + math.sin(ang)*8 - 2.5), BackgroundColor3=active and Color3.new(1,1,1) or P.dim, BorderSizePixel=0, ZIndex=5})
        end
    end
    return btn
end

local iconKinds = {"grid","target","inf","person","radar","plus","star","star2","gear"}
for i,k in ipairs(iconKinds) do
    iconButton(14 + (i-1)*46, k, k=="person")
end

local avatar = mk("Frame", {
    Size=UDim2.fromOffset(28,28), Position=UDim2.fromOffset(14,618),
    BackgroundColor3=Color3.fromRGB(38,38,48), BorderSizePixel=0, ZIndex=4,
}, sidebar)
corner(avatar,14); stroke(avatar,P.accent,1)
mk("TextLabel", {Size=UDim2.fromScale(1,1), BackgroundTransparency=1, Text="V", TextColor3=P.accent, TextSize=12, Font=Enum.Font.GothamBold, ZIndex=5}, avatar)

-- ===== TOP TABS =====
local tabBar = mk("Frame", {
    Size=UDim2.new(1,-60,0,42), Position=UDim2.fromOffset(60,4),
    BackgroundTransparency=1, ZIndex=2,
}, root)

local tabs = {"Criminals","Cops","Civilians","Whitelisted","Local"}
local tabRefs = {}
local activeTab = "Local"

local function refreshTabs()
    for name,b in pairs(tabRefs) do
        local isA = (name==activeTab)
        b.btn.TextColor3 = isA and P.text or P.dimmer
        b.ul.Visible = isA
    end
end

local tx = 6
for _,name in ipairs(tabs) do
    local btn = mk("TextButton", {
        Size=UDim2.fromOffset(88,42), Position=UDim2.fromOffset(tx,0),
        BackgroundTransparency=1, Text=name,
        TextColor3 = (name==activeTab) and P.text or P.dimmer,
        TextSize=11, Font=Enum.Font.GothamMedium, AutoButtonColor=false, ZIndex=3,
    }, tabBar)
    local ul = mk("Frame", {
        Size=UDim2.fromOffset(22,2), Position=UDim2.new(0.5,-11,1,-6),
        BackgroundColor3=P.accent, BorderSizePixel=0,
        Visible=(name==activeTab), ZIndex=4,
    }, btn)
    corner(ul,1)
    tabRefs[name] = {btn=btn, ul=ul}
    btn.MouseButton1Click:Connect(function()
        activeTab = name
        refreshTabs()
    end)
    tx = tx + 92
end

-- ===== CONTENT =====
local content = mk("Frame", {
    Size=UDim2.fromOffset(860,610), Position=UDim2.fromOffset(60,46),
    BackgroundTransparency=1, ZIndex=2,
}, root)

-- helper card
local function card(x,y,w,h,parent)
    local c = mk("Frame", {
        Size=UDim2.fromOffset(w,h), Position=UDim2.fromOffset(x,y),
        BackgroundColor3=P.card, BorderSizePixel=0, ZIndex=3,
    }, parent or content)
    corner(c,10); stroke(c,P.border,1)
    return c
end

-- toggle row (label + optional info/gear + pill)
local function toggleRow(parent, y, label, state, hasInfo, onChanged)
    local row = mk("Frame", {
        Size=UDim2.new(1,-28,0,30), Position=UDim2.fromOffset(14,y),
        BackgroundTransparency=1, ZIndex=4,
    }, parent)
    mk("TextLabel", {
        Size=UDim2.new(1,-96,1,0), Position=UDim2.fromOffset(0,0),
        BackgroundTransparency=1, Text=label, TextColor3=P.text,
        TextSize=11, Font=Enum.Font.GothamMedium,
        TextXAlignment=Enum.TextXAlignment.Left, ZIndex=5,
    }, row)
    if hasInfo then
        mk("TextLabel", {Size=UDim2.fromOffset(14,14), Position=UDim2.new(1,-84,0.5,-7), BackgroundTransparency=1, Text="i", TextColor3=P.dim, TextSize=10, Font=Enum.Font.GothamBold, ZIndex=5}, row)
    end
    mk("TextLabel", {Size=UDim2.fromOffset(14,14), Position=UDim2.new(1,-64,0.5,-7), BackgroundTransparency=1, Text="⚙", TextColor3=P.dim, TextSize=11, Font=Enum.Font.GothamBold, ZIndex=5}, row)
    local pill = mk("Frame", {
        Size=UDim2.fromOffset(34,18), Position=UDim2.new(1,-38,0.5,-9),
        BackgroundColor3 = state and P.accent or P.off, BorderSizePixel=0, ZIndex=5,
    }, row)
    corner(pill,9)
    local knob = mk("Frame", {
        Size=UDim2.fromOffset(14,14),
        Position = state and UDim2.new(1,-16,0.5,-7) or UDim2.new(0,2,0.5,-7),
        BackgroundColor3=Color3.new(1,1,1), BorderSizePixel=0, ZIndex=6,
    }, pill)
    corner(knob,7)
    local hit = mk("TextButton", {Size=UDim2.fromScale(1,1), BackgroundTransparency=1, Text="", ZIndex=7}, pill)
    local cur = state
    hit.MouseButton1Click:Connect(function()
        cur = not cur
        pill.BackgroundColor3 = cur and P.accent or P.off
        knob:TweenPosition(cur and UDim2.new(1,-16,0.5,-7) or UDim2.new(0,2,0.5,-7), "Out","Quad",0.12,true)
        if onChanged then onChanged(cur) end
    end)
    return row, hit
end

-- ===== LEFT COLUMN =====
local leftX = 14
local preview = card(leftX, 0, 356, 336)

mk("TextLabel", {
    Size=UDim2.new(1,-28,0,20), Position=UDim2.fromOffset(14,10),
    BackgroundTransparency=1, Text="Preview", TextColor3=P.dim,
    TextSize=11, Font=Enum.Font.GothamMedium,
    TextXAlignment=Enum.TextXAlignment.Left, ZIndex=5,
}, preview)

local refreshBtn = mk("TextButton", {
    Size=UDim2.fromOffset(20,20), Position=UDim2.new(1,-32,0,10),
    BackgroundTransparency=1, Text="↻", TextColor3=P.dim,
    TextSize=14, Font=Enum.Font.GothamBold, ZIndex=6,
}, preview)

local vpFrame = mk("Frame", {
    Size=UDim2.fromOffset(328,196), Position=UDim2.fromOffset(14,38),
    BackgroundColor3=Color3.fromRGB(21,21,26), BorderSizePixel=0,
    ClipsDescendants=true, ZIndex=5,
}, preview)
corner(vpFrame,8); stroke(vpFrame,P.border,1)

local vp = mk("ViewportFrame", {
    Size=UDim2.fromScale(1,1), BackgroundColor3=Color3.fromRGB(21,21,26),
    BackgroundTransparency=0.2, ZIndex=6,
}, vpFrame)

local rig = Instance.new("Model"); rig.Parent = vp
local function rigPart(name, size, pos, col)
    local p = Instance.new("Part")
    p.Name=name; p.Size=size; p.Anchored=true; p.CanCollide=false
    p.Material=Enum.Material.Neon; p.Color=col; p.Position=pos; p.Parent=rig
    return p
end
rigPart("Head", Vector3.new(1.2,1.2,1.2), Vector3.new(0,1.7,0), Color3.fromRGB(120,110,170))
rigPart("Torso", Vector3.new(2.0,2.0,1.0), Vector3.new(0,0.1,0), Color3.fromRGB(88,82,125))
rigPart("LimbL", Vector3.new(0.9,2.0,0.9), Vector3.new(-1.5,0.1,0), Color3.fromRGB(78,72,112))
rigPart("LimbR", Vector3.new(0.9,2.0,0.9), Vector3.new(1.5,0.1,0), Color3.fromRGB(78,72,112))
rigPart("LegL", Vector3.new(0.9,2.0,0.9), Vector3.new(-0.55,-1.9,0), Color3.fromRGB(66,62,96))
rigPart("LegR", Vector3.new(0.9,2.0,0.9), Vector3.new(0.55,-1.9,0), Color3.fromRGB(66,62,96))

local vpCam = Instance.new("Camera")
vpCam.FieldOfView = 42
vpCam.Parent = vp
vp.CurrentCamera = vpCam

mk("TextLabel", {
    Size=UDim2.fromOffset(120,14), Position=UDim2.fromOffset(110,22),
    BackgroundTransparency=1, Text="V-Suite", TextColor3=P.text,
    TextSize=10, Font=Enum.Font.GothamBold, ZIndex=8,
}, vpFrame)

-- bars gauche (health/armor style)
mk("Frame", {Size=UDim2.fromOffset(2,70), Position=UDim2.fromOffset(26,104), BackgroundColor3=P.gold, BorderSizePixel=0, ZIndex=7}, vpFrame)
mk("Frame", {Size=UDim2.fromOffset(2,70), Position=UDim2.fromOffset(30,104), BackgroundColor3=P.accent, BorderSizePixel=0, ZIndex=7}, vpFrame)
mk("Frame", {Size=UDim2.fromOffset(2,70), Position=UDim2.fromOffset(34,104), BackgroundColor3=P.green, BorderSizePixel=0, ZIndex=7}, vpFrame)

mk("TextLabel", {
    Size=UDim2.fromOffset(100,14), Position=UDim2.fromOffset(128,150),
    BackgroundTransparency=1, Text="24m", TextColor3=P.dim,
    TextSize=10, Font=Enum.Font.GothamMedium, ZIndex=8,
}, vpFrame)
mk("TextLabel", {
    Size=UDim2.fromOffset(100,14), Position=UDim2.fromOffset(128,164),
    BackgroundTransparency=1, Text="Rifle", TextColor3=P.accent2,
    TextSize=10, Font=Enum.Font.GothamMedium, ZIndex=8,
}, vpFrame)

-- Auto Spin
toggleRow(preview, 244, "Auto Spin", true, false)
mk("TextLabel", {
    Size=UDim2.fromOffset(100,14), Position=UDim2.fromOffset(14,282),
    BackgroundTransparency=1, Text="Spin Speed", TextColor3=P.dim,
    TextSize=11, Font=Enum.Font.GothamMedium,
    TextXAlignment=Enum.TextXAlignment.Left, ZIndex=5,
}, preview)
local spinVal = mk("TextLabel", {
    Size=UDim2.fromOffset(60,14), Position=UDim2.new(1,-74,0,282),
    BackgroundTransparency=1, Text="45°/s", TextColor3=P.dim,
    TextSize=11, Font=Enum.Font.GothamMedium,
    TextXAlignment=Enum.TextXAlignment.Right, ZIndex=5,
}, preview)

local track = mk("Frame", {
    Size=UDim2.fromOffset(328,4), Position=UDim2.fromOffset(14,304),
    BackgroundColor3=P.row, BorderSizePixel=0, ZIndex=5,
}, preview)
corner(track,2)
local fill = mk("Frame", {
    Size=UDim2.new(0.35,0,1,0), BackgroundColor3=P.accent,
    BorderSizePixel=0, ZIndex=6,
}, track); corner(fill,2)
local knob = mk("Frame", {
    Size=UDim2.fromOffset(12,12), Position=UDim2.new(0.35,-6,0.5,-6),
    BackgroundColor3=Color3.new(1,1,1), BorderSizePixel=0, ZIndex=7,
}, track); corner(knob,6)
local trackHit = mk("TextButton", {Size=UDim2.fromScale(1,1), BackgroundTransparency=1, Text="", ZIndex=8}, track)

-- Brand Banner
local banner = card(leftX, 350, 356, 78)
mk("TextLabel", {
    Size=UDim2.new(1,-28,0,18), Position=UDim2.fromOffset(14,10),
    BackgroundTransparency=1, Text="Brand Banner", TextColor3=P.dim,
    TextSize=11, Font=Enum.Font.GothamMedium,
    TextXAlignment=Enum.TextXAlignment.Left, ZIndex=5,
}, banner)
mk("TextLabel", {
    Size=UDim2.new(1,-70,0,18), Position=UDim2.fromOffset(14,36),
    BackgroundTransparency=1, Text="Brand Banner", TextColor3=P.text,
    TextSize=11, Font=Enum.Font.GothamMedium,
    TextXAlignment=Enum.TextXAlignment.Left, ZIndex=5,
}, banner)
mk("TextLabel", {Size=UDim2.fromOffset(14,14), Position=UDim2.new(1,-86,0,38), BackgroundTransparency=1, Text="i", TextColor3=P.dim, TextSize=10, Font=Enum.Font.GothamBold, ZIndex=5}, banner)
mk("TextLabel", {Size=UDim2.fromOffset(14,14), Position=UDim2.new(1,-66,0,38), BackgroundTransparency=1, Text="⚙", TextColor3=P.dim, TextSize=11, Font=Enum.Font.GothamBold, ZIndex=5}, banner)
local bp = mk("Frame", {Size=UDim2.fromOffset(34,18), Position=UDim2.new(1,-42,0,36), BackgroundColor3=P.accent, BorderSizePixel=0, ZIndex=5}, banner)
corner(bp,9)
mk("Frame", {Size=UDim2.fromOffset(14,14), Position=UDim2.new(1,-16,0.5,-7), BackgroundColor3=Color3.new(1,1,1), BorderSizePixel=0, ZIndex=6}, bp)

-- ===== RIGHT COLUMN =====
local rx = 382
local esp = card(rx, 0, 464, 404)

mk("TextLabel", {
    Size=UDim2.new(1,-28,0,20), Position=UDim2.fromOffset(14,10),
    BackgroundTransparency=1, Text="ESP", TextColor3=P.dim,
    TextSize=11, Font=Enum.Font.GothamMedium,
    TextXAlignment=Enum.TextXAlignment.Left, ZIndex=5,
}, esp)

local espList = {
    {"Enabled", true, true},
    {"Box", true, false},
    {"Name", false, false},
    {"Distance", true, false},
    {"Health Bar", true, false},
    {"Armor Bar", true, false},
    {"Ammo Bar", false, false},
    {"Avatar", false, false},
    {"Skeleton", false, false},
    {"Weapon", false, false},
}
local ey = 38
for _,d in ipairs(espList) do
    toggleRow(esp, ey, d[1], d[2], d[3])
    ey = ey + 35
end

local app = card(rx, 418, 464, 132)
mk("TextLabel", {
    Size=UDim2.new(1,-28,0,20), Position=UDim2.fromOffset(14,10),
    BackgroundTransparency=1, Text="Appearance", TextColor3=P.dim,
    TextSize=11, Font=Enum.Font.GothamMedium,
    TextXAlignment=Enum.TextXAlignment.Left, ZIndex=5,
}, app)
toggleRow(app, 40, "Character", true, false)
toggleRow(app, 76, "Held Item", false, false)

-- ===== PILL BAS = =====
local pill = mk("Frame", {
    Size=UDim2.fromOffset(150,26), Position=UDim2.new(0.5,-75,1,-34),
    BackgroundColor3=P.panel, BorderSizePixel=0, ZIndex=10,
}, root)
corner(pill,7); stroke(pill,P.border,1)
mk("TextLabel", {
    Size=UDim2.fromScale(1,1), BackgroundTransparency=1,
    Text="Ragebot paused", TextColor3=P.dim,
    TextSize=11, Font=Enum.Font.GothamMedium, ZIndex=11,
}, pill)

-- ===== INTERACTIONS =====
local spinEnabled = true
local spinSpeed = 45
local ang = 0
RunService.RenderStepped:Connect(function(dt)
    if not spinEnabled then return end
    ang = ang + math.rad(spinSpeed) * dt
    local r = 7
    vpCam.CFrame = CFrame.new(Vector3.new(math.sin(ang)*r, 1.8, math.cos(ang)*r), Vector3.new(0,0.2,0))
end)

local dragging = false
trackHit.MouseButton1Down:Connect(function() dragging = true end)
UIS.InputEnded:Connect(function(i)
    if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragging=false end
end)
UIS.InputChanged:Connect(function(i)
    if not dragging then return end
    if i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch then
        local rel = math.clamp((i.Position.X - track.AbsolutePosition.X)/track.AbsoluteSize.X, 0, 1)
        fill.Size = UDim2.new(rel,0,1,0)
        knob.Position = UDim2.new(rel,-6,0.5,-6)
        spinSpeed = math.floor(rel*200)
        spinVal.Text = tostring(spinSpeed).."°/s"
    end
end)

refreshBtn.MouseButton1Click:Connect(function()
    ang = 0
end)

UIS.InputBegan:Connect(function(inp, processed)
    if processed then return end
    if inp.KeyCode == Enum.KeyCode.Insert then root.Visible = not root.Visible end
end)

warn("[V-Suite UI v2] Loaded — Insert pour hide.")
