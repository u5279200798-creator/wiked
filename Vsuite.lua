-- ROB-RUSH // V-Suite v6.1 (Interactive UI fix)
-- Hitbox Box simplifié : Enable + Size uniquement

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local StarterGui = game:GetService("StarterGui")
local TextChatService = game:GetService("TextChatService")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = Players.LocalPlayer

local function getUiParent()
    if typeof(gethui) == "function" then
        local ok, hui = pcall(gethui)
        if ok and hui then return hui end
    end
    local okCore, core = pcall(function() return game:GetService("CoreGui") end)
    if okCore and core then
        local okTest = pcall(function()
            local f = Instance.new("Folder")
            f.Parent = core
            f:Destroy()
        end)
        if okTest then return core end
    end
    return LocalPlayer:WaitForChild("PlayerGui")
end

local uiParent = getUiParent()

local P = {
    bg=Color3.fromRGB(20,20,24), panel=Color3.fromRGB(26,26,32),
    row=Color3.fromRGB(30,30,38), border=Color3.fromRGB(46,46,56),
    accent=Color3.fromRGB(139,127,245), text=Color3.fromRGB(228,228,235),
    dim=Color3.fromRGB(130,130,145), off=Color3.fromRGB(45,45,55),
    green=Color3.fromRGB(120,240,180), gold=Color3.fromRGB(240,200,80),
    red=Color3.fromRGB(240,90,90),
}

local function corner(o,r) local c=Instance.new("UICorner"); c.CornerRadius=UDim.new(0,r or 8); c.Parent=o; return c end
local function stroke(o,c,t) local s=Instance.new("UIStroke"); s.Color=c or P.border; s.Thickness=t or 1; s.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; s.Parent=o; return s end
local function getLocalChar() return LocalPlayer.Character end
local function getLocalRoot() local c=getLocalChar(); return c and c:FindFirstChild("HumanoidRootPart") or nil end
local function getLocalHum() local c=getLocalChar(); return c and c:FindFirstChildOfClass("Humanoid") or nil end

-- ========== CONFIG ==========
local Config = {
    PreviewAutoSpin=true, PreviewSpinSpeed=45,
    Wallbang=false, WallbangAllWalls=false, WallbangAllCars=false,
    WallbangDowned=false, WallbangForceTarget=false,
    SilentAim=false, SilentAimDistance=500, SilentAimFOV=80,
    SilentAimTeamCheck=true, Ragebot=false, RagebotFOV=60,
    RagebotRange=300, RagebotAutoFire=true,
    RapidFire=false, RapidFireInterval=0.02, NoReload=false,
    NoSpread=false, NoRecoil=false, FullAuto=false,
    InstantEquip=false, InstantHit=false, ShootThroughVehicles=false,
    HitPlayersInCars=false, FasterReload=false, FasterReloadMult=8,
    NoEquipDelay=false, BulletTracers=false, Hitmarkers=false,
    AutoTrigger=false, TriggerbotFOV=40, DamageMultiplier=1,
    HeadDownKill=false,
    AimbotEnabled=false, AimbotMode="Silent", AimbotKey=Enum.KeyCode.E,
    AimbotKeyMode="Hold", AimbotFOV=100, AimbotMaxDistance=500,
    AimbotPriority="Crosshair", AimbotBone="Head", AimbotSmooth=0,
    AimbotHitChance=100, AimbotHumanize=false, AimbotPrediction=false,
    AimbotPredictionValue=0.15, AimbotCircleFOV=true,
    GodMode=false, Noclip=false, NoclipSpeed=60,
    SpeedBoostEnabled=false, WalkSpeed=16, JumpBoostEnabled=false,
    JumpPower=50, Spinbot=false, SpinbotSpeed=20, NoRagdoll=false,
    InvisibleEnabled=false, InvisibleHideAccessories=true,
    InvisibleBlockOtherESP=true, InvisibleHideName=true, InvisibleOpacity=1,
    FreezeAuraEnabled=false, FreezeAuraRadius=25,
    VehicleFly=false, VehicleFlySpeed=150, VehicleJump=false,
    VehicleJumpPower=90, VehicleShoot=false, RainbowCar=false,
    VehicleSpawnEnabled=false, VehicleAssetId="",
    InstantEnterExit=false, NitroJumpKey=Enum.KeyCode.N,
    VillaTeleportEnabled=false, VillaTeleportKey=Enum.KeyCode.H,
    VillaSaveKey=Enum.KeyCode.J, VillaSavedPosition=nil,
    BankTPEnabled=false, BankTPKey=Enum.KeyCode.B, BankPosition=nil,
    FakeLagEnabled=false, FakeLagMs=350, FakeLagKey=Enum.KeyCode.L,
    FakeLagMode="Hold",
    WeaponSkinEnabled=false, WeaponSkinColor=Color3.fromRGB(139,127,245),
    NameSpoofEnabled=false, NameSpoofDisplay="Guest_1337",
    UIToggleKey=Enum.KeyCode.Insert, TooltipsEnabled=true,
    UnlockMouseWhileOpen=true,

    -- ANTI
    AntiFlycarEnabled=false, AntiFlycarKillDriver=true,
    AntiFlycarDeleteCar=false, AntiFlycarRange=2000,
    AntiFlycarNotify=true, AntiFlycarIgnoreWhitelist=false,
    AntiAFK=true, AntiKick=true, AntiArrest=true, AntiKnock=true,
    AntiSlow=true, AntiRagdoll=true, AntiGod=false,
    AntiSpeed=false, AntiSpeedMax=32,
    AntiFlyChar=false, AntiFlyCharY=10,

    -- ANTI-AIM
    AntiAimDetectEnabled=false, AntiAimDetectRange=500,
    AntiAimDetectInterval=0.25, AntiAimSpinThreshold=360,
    AntiAimHeadSnapThreshold=720, AntiAimJitterThreshold=4,
    AntiAimDesyncDot=-0.5, AntiAimDetectESP=true,
    AntiAimDetectNotify=true, AntiAimDetectKill=false,
    AntiAimDetectIgnoreWhitelist=false,

    -- HITBOX BOX (SIMPLIFIÉ)
    HitboxBoxEnabled = false,
    HitboxBoxSize = 10,

    -- CHEATER PRIORITY
    PrioritizeCheaters=false, CheaterPriorityBonus=200,

    -- OMNI MOVE
    OmniMoveEnabled=false, OmniMoveSpeed=16,

    -- SUPER JUMP
    SuperJumpEnabled=false, SuperJumpPower=200,
    SuperJumpCarEnabled=false, SuperJumpCarPower=150,
    SuperJumpCooldown=0.5,

    -- FREECAM
    FreecamEnabled=false, FreecamSpeed=60,
    FreecamKillEnabled=true, FreecamKillKey=Enum.KeyCode.X,
    FreecamToggleKey=Enum.KeyCode.F,

    -- CAR BOOST
    CarBoostEnabled=false, CarBoostPower=15000,
    CarBoostKey=Enum.KeyCode.Q,

    -- SHOP ESP
    ShopESPEnabled=false, ShopESPRange=500,
    ShopESPShowRarity=true, ShopESPShowName=true,
    ShopESPShowValue=false, ShopESPNotify=false,
    ShopESPIgnoreCommon=false,

    -- STRETCHED RES
    StretchEnabled=false, StretchRatio=1.33, StretchMode="Stretch",
    StretchFOV=100, StretchUseFOV=true, StretchLockFOV=true,
}

-- Valeurs en dur pour Hitbox Box
local HITBOX_DAMAGE = 10
local HITBOX_INTERVAL = 0.1
local HITBOX_RANGE = 500
local HITBOX_TRANSPARENCY = 0.6
local HITBOX_ONLY_INSIDE = true
local HITBOX_FOLLOW = true
local HITBOX_IGNORE_WHITELIST = true

-- ========== STATE ==========
local espFolder = Instance.new("Folder"); espFolder.Name="VSuiteESP"; espFolder.Parent=Workspace
local hitboxFolder = Instance.new("Folder"); hitboxFolder.Name="VSuiteHitbox"; hitboxFolder.Parent=Workspace
local Win, OptionsScroll, StatusLbl
local tabButtons, tabUnderlines = {}, {}
local tabState = { current = "Combat" }
local aimState = { holding=false, toggled=false }
local godConn, noclipConn
local freezeState = { frozen={} }
local whitelist, whitelistNames = {}, {}
local weaponSkinState = { origData={}, charConn=nil, childConn=nil, lastApply=0 }
local nameSpoofState = { active=false, chatConn=nil, customListGui=nil, customListRebuild=nil }
local invisibleState = { origTransp={}, origNameDisplay=nil, charConn=nil, active=false }
local fakeLagState = { hooked=false, origNamecall=nil, holding=false, toggled=false, burstUntil=0, lastBurst=0, queue={} }
local villaState = { bindingMode=nil, lastTeleport=0 }
local bankState = { lastTP=0 }
local vehicleSpawnState = { lastSpawn=0 }
local antiState = { lastAFK=0, lastScan=0, killed={}, flycarLog=0, lastSpeedKick=0 }
local antiAimState = { lastScan=0, players={}, killed={}, notified={}, log=0, cleanupAccum=0 }
local cheaterState = { detected = {}, log = 0 }
local omniState = { origAutoRotate = nil }
local superJumpState = { lastPlayer = 0, lastCar = 0 }
local freecamState = { active=false, cf=nil, lastKill=0 }
local carBoostState = { lastBoost = 0 }
local shopState = { items = {}, lastScan = 0, espRefs = {}, lastCount = 0 }
local stretchState = { active=false, origFOV=nil, gui=nil, leftBar=nil, rightBar=nil, lastApply=0 }
local hitboxState = { boxes = {}, damageLog = 0, lastCleanup = 0 }
local uiInputState = { mouseUnlocked = false, prevBehavior = nil, prevIconEnabled = nil, draggingSlider = false }

-- ========== TOOLTIP ==========
local ttGui, ttFrame, ttLabel
local function ensureTT()
    if ttGui and ttGui.Parent then return end
    ttGui = Instance.new("ScreenGui")
    ttGui.Name="VSuiteTT"; ttGui.IgnoreGuiInset=true
    ttGui.ResetOnSpawn=false; ttGui.DisplayOrder=5000
    ttGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ttGui.Parent=uiParent
    ttFrame = Instance.new("Frame")
    ttFrame.Size=UDim2.fromOffset(240,50)
    ttFrame.BackgroundColor3=Color3.fromRGB(30,30,40)
    ttFrame.BorderSizePixel=0; ttFrame.Visible=false; ttFrame.ZIndex=5010
    ttFrame.Parent=ttGui
    corner(ttFrame,6); stroke(ttFrame,P.accent,1)
    ttLabel = Instance.new("TextLabel")
    ttLabel.Size=UDim2.new(1,-16,1,-12); ttLabel.Position=UDim2.fromOffset(8,6)
    ttLabel.BackgroundTransparency=1; ttLabel.TextColor3=P.text
    ttLabel.TextSize=11; ttLabel.Font=Enum.Font.Gotham
    ttLabel.TextWrapped=true; ttLabel.TextXAlignment=Enum.TextXAlignment.Left
    ttLabel.TextYAlignment=Enum.TextYAlignment.Top; ttLabel.Text=""
    ttLabel.ZIndex=5011
    ttLabel.Parent=ttFrame
end
local function showTT(text)
    if not Config.TooltipsEnabled then return end
    ensureTT()
    ttLabel.Text=text
    local lines = math.ceil(#text/32)
    ttFrame.Size = UDim2.fromOffset(240, 14 + lines*14)
    local mp = UIS:GetMouseLocation()
    local x = mp.X + 14
    local y = mp.Y + 14
    if x + 240 > ttGui.AbsoluteSize.X then x = mp.X - 254 end
    if y + ttFrame.Size.Y.Offset > ttGui.AbsoluteSize.Y then y = mp.Y - ttFrame.Size.Y.Offset - 10 end
    ttFrame.Position = UDim2.fromOffset(x, y)
    ttFrame.Visible = true
end
local function hideTT() if ttFrame then ttFrame.Visible = false end end
local function attachTT(row, desc)
    if not desc then return end
    local q = Instance.new("TextButton")
    q.Text="?"; q.TextColor3=P.dim; q.TextSize=11; q.Font=Enum.Font.GothamBold
    q.BackgroundColor3=Color3.fromRGB(40,40,50); q.BorderSizePixel=0
    q.AutoButtonColor=false
    q.Size=UDim2.fromOffset(14,14); q.Position=UDim2.new(1,-20,0,4)
    q.TextXAlignment=Enum.TextXAlignment.Center
    q.TextYAlignment=Enum.TextYAlignment.Center
    q.ZIndex=5; q.Parent=row; corner(q,7)
    q.MouseEnter:Connect(function() showTT(desc) end)
    q.MouseLeave:Connect(hideTT)
end

-- ========== WHITELIST / CHEATER ==========
local function isWhitelisted(plr)
    if not plr then return false end
    if plr == LocalPlayer then return true end
    return whitelist[plr] or whitelistNames[plr.Name] or false
end
local function isEnemy(plr)
    if plr == LocalPlayer then return false end
    if isWhitelisted(plr) then return false end
    if Config.SilentAimTeamCheck and plr.Team and LocalPlayer.Team and plr.Team == LocalPlayer.Team then return false end
    return true
end
local function isCheater(plr)
    if not plr then return false end
    local t = cheaterState.detected[plr.UserId]
    if not t then return false end
    return (os.clock() - t) < 30
end
local function markCheater(plr)
    if not plr then return end
    if not cheaterState.detected[plr.UserId] then
        cheaterState.log = cheaterState.log + 1
    end
    cheaterState.detected[plr.UserId] = os.clock()
end

-- ========== HITBOX BOX ==========
local function createHitboxBox(plr, hrp)
    local part = Instance.new("Part")
    part.Name = "VSuiteHitbox_" .. plr.Name
    part.Size = Vector3.new(Config.HitboxBoxSize, Config.HitboxBoxSize, Config.HitboxBoxSize)
    part.Anchored = true
    part.CanCollide = false
    part.CanTouch = false
    part.CanQuery = false
    part.Material = Enum.Material.Neon
    part.Color = Color3.fromRGB(255, 40, 40)
    part.Transparency = HITBOX_TRANSPARENCY
    part.CastShadow = false
    part.Parent = hitboxFolder
    part.CFrame = CFrame.new(hrp.Position)
    return part
end

local function destroyHitboxBox(plr)
    local box = hitboxState.boxes[plr]
    if box and box.part then
        pcall(function() box.part:Destroy() end)
    end
    hitboxState.boxes[plr] = nil
end

local function isPointInBox(point, boxCFrame, boxSize)
    local local_pt = boxCFrame:PointToObjectSpace(point)
    local half = boxSize / 2
    return math.abs(local_pt.X) <= half.X
        and math.abs(local_pt.Y) <= half.Y
        and math.abs(local_pt.Z) <= half.Z
end

local function damageTarget(hum, box)
    if not hum or hum.Health <= 0 then return end
    local now = os.clock()
    if now - box.lastDamage < HITBOX_INTERVAL then return end
    box.lastDamage = now
    pcall(function()
        hum.Health = hum.Health - HITBOX_DAMAGE
        if hum.TakeDamage then hum:TakeDamage(HITBOX_DAMAGE) end
        if hum.Health <= 0 then hum.Health = 0 end
    end)
    hitboxState.damageLog = hitboxState.damageLog + 1
end

local function updateHitboxBox()
    if not Config.HitboxBoxEnabled then
        if next(hitboxState.boxes) ~= nil then
            for plr, _ in pairs(hitboxState.boxes) do destroyHitboxBox(plr) end
        end
        return
    end

    local localRoot = getLocalRoot()
    if not localRoot then
        if next(hitboxState.boxes) ~= nil then
            for plr, _ in pairs(hitboxState.boxes) do destroyHitboxBox(plr) end
        end
        return
    end
    local myPos = localRoot.Position
    local now = os.clock()
    local size = Config.HitboxBoxSize

    if now - hitboxState.lastCleanup > 2 then
        hitboxState.lastCleanup = now
        for plr, _ in pairs(hitboxState.boxes) do
            if not plr or not plr.Parent then destroyHitboxBox(plr) end
        end
    end

    for _, plr in ipairs(Players:GetPlayers()) do
        if plr == LocalPlayer then destroyHitboxBox(plr); continue end
        if HITBOX_IGNORE_WHITELIST and isWhitelisted(plr) then destroyHitboxBox(plr); continue end

        local char = plr.Character
        if not char then destroyHitboxBox(plr); continue end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum or hum.Health <= 0 then destroyHitboxBox(plr); continue end
        if (hrp.Position - myPos).Magnitude > HITBOX_RANGE then destroyHitboxBox(plr); continue end

        local box = hitboxState.boxes[plr]
        if not box or not box.part or not box.part.Parent then
            local part = createHitboxBox(plr, hrp)
            box = { part = part, lastDamage = 0 }
            hitboxState.boxes[plr] = box
        else
            box.part.Size = Vector3.new(size, size, size)
            box.part.Transparency = HITBOX_TRANSPARENCY
        end

        if HITBOX_FOLLOW and box.part then
            box.part.CFrame = CFrame.new(hrp.Position)
        end

        local localInBox = false
        if box.part then
            localInBox = isPointInBox(myPos, box.part.CFrame, box.part.Size)
        end

        if not HITBOX_ONLY_INSIDE or localInBox then
            damageTarget(hum, box)
        end
    end
end

-- ========== STRETCHED RESOLUTION ==========
local function ensureStretchGui()
    if stretchState.gui and stretchState.gui.Parent then return end
    local sg = Instance.new("ScreenGui")
    sg.Name = "VSuiteStretch"; sg.IgnoreGuiInset = true
    sg.ResetOnSpawn = false; sg.DisplayOrder = 9
    sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    sg.Parent = uiParent
    local function makeBar()
        local f = Instance.new("Frame")
        f.BackgroundColor3 = Color3.new(0, 0, 0)
        f.BorderSizePixel = 0; f.Visible = false
        f.ZIndex = 50; f.Parent = sg
        return f
    end
    stretchState.leftBar = makeBar()
    stretchState.rightBar = makeBar()
    stretchState.gui = sg
end

local function applyStretch()
    local cam = Workspace.CurrentCamera
    if not cam then return end
    if not Config.StretchEnabled then
        if stretchState.active then
            if stretchState.origFOV then
                pcall(function() cam.FieldOfView = stretchState.origFOV end)
            end
            stretchState.origFOV = nil
            if stretchState.leftBar then stretchState.leftBar.Visible = false end
            if stretchState.rightBar then stretchState.rightBar.Visible = false end
            stretchState.active = false
        end
        return
    end
    if stretchState.origFOV == nil then stretchState.origFOV = cam.FieldOfView end
    stretchState.active = true
    if Config.StretchUseFOV then
        local targetFOV = Config.StretchLockFOV and Config.StretchFOV
            or (Config.StretchFOV * (1 / math.clamp(Config.StretchRatio, 0.5, 2.0)))
        cam.FieldOfView = math.clamp(targetFOV, 20, 140)
    end
    ensureStretchGui()
    local vs = cam.ViewportSize
    if Config.StretchMode == "Bars" then
        local ratio = math.clamp(Config.StretchRatio, 0.5, 2.0)
        local targetW = vs.Y * ratio
        local barW = math.max(0, (vs.X - targetW) / 2)
        if barW > 0 then
            stretchState.leftBar.Visible = true; stretchState.rightBar.Visible = true
            stretchState.leftBar.Size = UDim2.fromOffset(barW, vs.Y)
            stretchState.leftBar.Position = UDim2.fromOffset(0, 0)
            stretchState.rightBar.Size = UDim2.fromOffset(barW, vs.Y)
            stretchState.rightBar.Position = UDim2.new(1, -barW, 0, 0)
        else
            stretchState.leftBar.Visible = false
            stretchState.rightBar.Visible = false
        end
    else
        stretchState.leftBar.Visible = false
        stretchState.rightBar.Visible = false
    end
    stretchState.lastApply = os.clock()
end

-- ========== ANTI-FLYCAR ==========
local FLYCAR_MARKERS = {
    "BodyVelocity","BodyGyro","BodyPosition","BodyForce","BodyThrust","BodyAngularVelocity",
    "VectorForce","LineForce","Torque","AlignPosition","AlignOrientation",
    "AngularVelocity","LinearVelocity","RocketPropulsion",
}
local function vehicleHasFlyMarker(vehicle)
    if not vehicle then return false end
    for _, m in ipairs(FLYCAR_MARKERS) do
        local found = vehicle:FindFirstChildWhichIsA(m, true)
        if found then
            if found:IsA("BodyVelocity") or found:IsA("BodyGyro") then
                local mf = found.MaxForce
                if mf and (mf.X > 1e4 or mf.Y > 1e4 or mf.Z > 1e4) then return true end
            else return true end
        end
    end
    return false
end
local function vehicleIsFlying(vehicle)
    if not vehicle then return false end
    local root = vehicle:FindFirstChild("HumanoidRootPart", true) or vehicle.PrimaryPart
    if not root then return false end
    local v = root.AssemblyLinearVelocity
    local absY = math.abs(v.Y)
    local absXZ = math.sqrt(v.X*v.X + v.Z*v.Z)
    if absY > 30 and absXZ > 20 then return true end
    if absY > 80 then return true end
    return false
end
local function getVehicleOfPlayer(plr)
    if not plr then return nil, nil end
    local char = plr.Character
    if not char then return nil, nil end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or not hum.SeatPart then return nil, nil end
    local vehicle = hum.SeatPart.Parent
    if not vehicle then return nil, nil end
    if not vehicle:IsA("Model") then
        local p = vehicle.Parent
        if p and p:IsA("Model") then vehicle = p end
    end
    return vehicle, hum
end
local function killCharacter(plr, hum)
    if not plr or not hum then return end
    pcall(function()
        hum.Health = 0
        if hum.TakeDamage then hum:TakeDamage(99999) end
    end)
end
local function checkAntiFlycar()
    if not Config.AntiFlycarEnabled then return end
    local root = getLocalRoot()
    if not root then return end
    local now = os.clock()
    if now - antiState.lastScan < 0.4 then return end
    antiState.lastScan = now
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr == LocalPlayer then continue end
        if Config.AntiFlycarIgnoreWhitelist and isWhitelisted(plr) then continue end
        local vehicle, hum = getVehicleOfPlayer(plr)
        if vehicle and hum then
            local vr = vehicle:FindFirstChild("HumanoidRootPart", true) or vehicle.PrimaryPart
            local dist = vr and (vr.Position - root.Position).Magnitude or 0
            if dist <= Config.AntiFlycarRange then
                if vehicleHasFlyMarker(vehicle) or vehicle:FindFirstChild("VSuiteBV", true) or vehicleIsFlying(vehicle) then
                    local key = plr.UserId
                    local last = antiState.killed[key]
                    if not last or now - last > 1 then
                        antiState.killed[key] = now
                        antiState.flycarLog = antiState.flycarLog + 1
                        markCheater(plr)
                        if Config.AntiFlycarKillDriver then killCharacter(plr, hum) end
                        if Config.AntiFlycarDeleteCar then pcall(function() vehicle:Destroy() end) end
                        for _, seat in ipairs(vehicle:GetDescendants()) do
                            if seat:IsA("VehicleSeat") or seat:IsA("Seat") then
                                local occ = seat.Occupant
                                if occ and occ.Parent then pcall(function() occ.Health = 0 end) end
                            end
                        end
                    end
                end
            end
        end
    end
end

-- ========== ANTI-AIM DETECTION ==========
local function angleBetween(v1, v2)
    local mag = v1.Magnitude * v2.Magnitude
    if mag < 1e-6 then return 0 end
    local dot = math.clamp(v1:Dot(v2) / mag, -1, 1)
    return math.deg(math.acos(dot))
end
local function createAntiAimESP(hrp)
    local bg = Instance.new("BillboardGui")
    bg.Adornee = hrp
    bg.Size = UDim2.fromOffset(200, 36)
    bg.StudsOffset = Vector3.new(0, 4, 0)
    bg.AlwaysOnTop = true
    bg.Parent = espFolder
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.TextColor3 = Color3.fromRGB(255, 80, 80)
    lbl.TextSize = 14
    lbl.Font = Enum.Font.GothamBold
    lbl.TextStrokeTransparency = 0.5
    lbl.TextStrokeColor3 = Color3.new(0,0,0)
    lbl.Text = ""
    lbl.Parent = bg
    return { bg = bg, lbl = lbl }
end
local function destroyAntiAimESP(state)
    if state and state.espInst then
        pcall(function() state.espInst.bg:Destroy() end)
        state.espInst = nil
    end
end
local function detectAntiAim()
    if not Config.AntiAimDetectEnabled then return end
    local now = os.clock()
    if now - antiAimState.lastScan < Config.AntiAimDetectInterval then return end
    antiAimState.lastScan = now
    local root = getLocalRoot()
    if not root then return end
    local myPos = root.Position
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr == LocalPlayer then continue end
        if Config.AntiAimDetectIgnoreWhitelist and isWhitelisted(plr) then continue end
        local char = plr.Character
        if not char then
            local st = antiAimState.players[plr]
            if st then destroyAntiAimESP(st); antiAimState.players[plr] = nil end
            continue
        end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum or hum.Health <= 0 then
            local st = antiAimState.players[plr]
            if st then destroyAntiAimESP(st); antiAimState.players[plr] = nil end
            continue
        end
        if (hrp.Position - myPos).Magnitude > Config.AntiAimDetectRange then
            local st = antiAimState.players[plr]
            if st then destroyAntiAimESP(st); antiAimState.players[plr] = nil end
            continue
        end
        pcall(function()
            local state = antiAimState.players[plr]
            if not state then
                antiAimState.players[plr] = {
                    lastLook = hrp.CFrame.LookVector, lastHeadLook = nil,
                    lastTime = now, spinAccum = 0, jitterAccum = 0,
                    lastSign = 0, flags = {}, espInst = nil,
                }
                return
            end
            local dt = now - state.lastTime
            if dt < 0.02 then return end
            state.lastTime = now
            local currentLook = hrp.CFrame.LookVector
            local ang = angleBetween(currentLook, state.lastLook)
            local spinSpeed = ang / dt
            if spinSpeed > Config.AntiAimSpinThreshold then
                state.spinAccum = state.spinAccum + ang
                if state.spinAccum > 720 then
                    state.flags.spin = now; state.spinAccum = 0
                end
            else
                state.spinAccum = math.max(state.spinAccum - 15, 0)
            end
            local cross = state.lastLook:Cross(currentLook)
            local sign = cross.Y > 0 and 1 or -1
            if ang > 20 and state.lastSign ~= 0 and sign ~= state.lastSign then
                state.jitterAccum = state.jitterAccum + 1
                if state.jitterAccum >= Config.AntiAimJitterThreshold then
                    state.flags.jitter = now; state.jitterAccum = 0
                end
            elseif ang < 5 then
                state.jitterAccum = math.max(state.jitterAccum - 1, 0)
            end
            state.lastSign = sign
            local head = char:FindFirstChild("Head")
            if head then
                local headLook = head.CFrame.LookVector
                if state.lastHeadLook then
                    if angleBetween(headLook, state.lastHeadLook) / dt > Config.AntiAimHeadSnapThreshold then
                        state.flags.headsnap = now
                    end
                end
                state.lastHeadLook = headLook
            end
            local vel = hrp.AssemblyLinearVelocity
            local planarVel = Vector3.new(vel.X, 0, vel.Z)
            if planarVel.Magnitude > 8 then
                local bodyDir = Vector3.new(currentLook.X, 0, currentLook.Z)
                if bodyDir.Magnitude > 0.1 then
                    if planarVel.Unit:Dot(bodyDir.Unit) < Config.AntiAimDesyncDot then
                        state.flags.desync = now
                    end
                end
            end
            state.lastLook = currentLook
        end)
        local state = antiAimState.players[plr]
        if state then
            local reasons = {}
            for name, t in pairs(state.flags) do
                if now - t < 1.0 then table.insert(reasons, name) end
            end
            if #reasons > 0 then
                markCheater(plr)
                if Config.AntiAimDetectESP then
                    if not state.espInst then state.espInst = createAntiAimESP(hrp) end
                    if state.espInst and state.espInst.lbl then
                        state.espInst.lbl.Text = "CHEATER: " .. table.concat(reasons, ",")
                    end
                else destroyAntiAimESP(state) end
                if Config.AntiAimDetectKill then
                    local key = plr.UserId
                    if now - (antiAimState.killed[key] or 0) > 2 then
                        antiAimState.killed[key] = now
                        antiAimState.log = antiAimState.log + 1
                        killCharacter(plr, hum)
                    end
                end
                if Config.AntiAimDetectNotify then
                    local key = plr.UserId
                    if now - (antiAimState.notified[key] or 0) > 2 then
                        antiAimState.notified[key] = now
                        warn(string.format("[V-Suite ANTIAIM] %s — %s", plr.Name, table.concat(reasons, ",")))
                    end
                end
            else destroyAntiAimESP(state) end
        end
    end
    if now - antiAimState.cleanupAccum > 2 then
        antiAimState.cleanupAccum = now
        for plr, st in pairs(antiAimState.players) do
            if not plr or not plr.Parent then
                destroyAntiAimESP(st)
                antiAimState.players[plr] = nil
                antiAimState.killed[plr] = nil
                antiAimState.notified[plr] = nil
            end
        end
    end
end

-- ========== OMNI MOVE ==========
local function updateOmniMove()
    local hum = getLocalHum()
    if not hum then return end
    if not Config.OmniMoveEnabled then
        if omniState.origAutoRotate ~= nil then
            pcall(function() hum.AutoRotate = omniState.origAutoRotate end)
            omniState.origAutoRotate = nil
        end
        return
    end
    if omniState.origAutoRotate == nil then omniState.origAutoRotate = hum.AutoRotate end
    hum.AutoRotate = false
    local cam = Workspace.CurrentCamera
    if not cam then return end
    local move = Vector3.zero
    if UIS:IsKeyDown(Enum.KeyCode.W) then move += cam.CFrame.LookVector end
    if UIS:IsKeyDown(Enum.KeyCode.S) then move -= cam.CFrame.LookVector end
    if UIS:IsKeyDown(Enum.KeyCode.A) then move -= cam.CFrame.RightVector end
    if UIS:IsKeyDown(Enum.KeyCode.D) then move += cam.CFrame.RightVector end
    move = Vector3.new(move.X, 0, move.Z)
    if move.Magnitude > 0 then
        hum:Move(move.Unit, false)
        pcall(function() hum.WalkSpeed = Config.OmniMoveSpeed end)
    end
end

-- ========== SUPER JUMP ==========
local function updateSuperJump()
    local now = os.clock()
    if Config.SuperJumpEnabled then
        local hum = getLocalHum()
        if hum and UIS:IsKeyDown(Enum.KeyCode.Space) and now - superJumpState.lastPlayer > Config.SuperJumpCooldown then
            local state = hum:GetState()
            if state ~= Enum.HumanoidStateType.Jumping and state ~= Enum.HumanoidStateType.Freefall then
                superJumpState.lastPlayer = now
                pcall(function()
                    hum.JumpPower = Config.SuperJumpPower
                    hum.UseJumpPower = true
                    hum.Jump = true
                end)
            end
        end
    end
    if Config.SuperJumpCarEnabled then
        local hum = getLocalHum()
        if hum and hum.SeatPart and UIS:IsKeyDown(Enum.KeyCode.Space) and now - superJumpState.lastCar > Config.SuperJumpCooldown then
            local vehicle = hum.SeatPart.Parent
            local root = vehicle and (vehicle:FindFirstChild("HumanoidRootPart") or vehicle.PrimaryPart)
            if root then
                superJumpState.lastCar = now
                local bv = Instance.new("BodyVelocity")
                bv.MaxForce = Vector3.new(1e5,1e5,1e5)
                bv.Velocity = Vector3.new(0, Config.SuperJumpCarPower, 0)
                bv.Parent = root
                task.delay(0.3, function() pcall(function() bv:Destroy() end) end)
            end
        end
    end
end

-- ========== CAR BOOST ==========
local function updateCarBoost()
    if not Config.CarBoostEnabled then return end
    if not UIS:IsKeyDown(Config.CarBoostKey) then return end
    local now = os.clock()
    if now - carBoostState.lastBoost < 0.05 then return end
    local hum = getLocalHum()
    if not hum or not hum.SeatPart then return end
    local vehicle = hum.SeatPart.Parent
    local root = vehicle and (vehicle:FindFirstChild("HumanoidRootPart") or vehicle.PrimaryPart)
    if not root then return end
    carBoostState.lastBoost = now
    local cam = Workspace.CurrentCamera
    if not cam then return end
    local bf = Instance.new("BodyForce")
    bf.Force = cam.CFrame.LookVector * Config.CarBoostPower
    bf.Parent = root
    task.delay(0.15, function() pcall(function() bf:Destroy() end) end)
end

-- ========== FREECAM ==========
local function startFreecam()
    if freecamState.active then return end
    local cam = Workspace.CurrentCamera
    if not cam then return end
    freecamState.active = true
    freecamState.cf = cam.CFrame
end
local function stopFreecam()
    if not freecamState.active then return end
    freecamState.active = false
    freecamState.cf = nil
end
local function updateFreecam(dt)
    if not freecamState.active then return end
    local cam = Workspace.CurrentCamera
    if not cam then return end
    local cf = freecamState.cf
    if not cf then cf = cam.CFrame; freecamState.cf = cf end
    local move = Vector3.zero
    if UIS:IsKeyDown(Enum.KeyCode.W) then move += cf.LookVector end
    if UIS:IsKeyDown(Enum.KeyCode.S) then move -= cf.LookVector end
    if UIS:IsKeyDown(Enum.KeyCode.A) then move -= cf.RightVector end
    if UIS:IsKeyDown(Enum.KeyCode.D) then move += cf.RightVector end
    if UIS:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.new(0,1,0) end
    if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then move -= Vector3.new(0,1,0) end
    if move.Magnitude > 0 then cf = cf + move.Unit * Config.FreecamSpeed * dt end
    freecamState.cf = cf
    cam.CFrame = cf
    cam.Focus = CFrame.new(cf.Position + cf.LookVector * 100)
end
local function freecamKill()
    if not Config.FreecamKillEnabled then return end
    if not freecamState.active then return end
    local now = os.clock()
    if now - freecamState.lastKill < 0.15 then return end
    freecamState.lastKill = now
    local cam = Workspace.CurrentCamera
    if not cam then return end
    local rayParams = RaycastParams.new()
    rayParams.FilterType = Enum.RaycastFilterType.Blacklist
    local exclude = {}
    if LocalPlayer.Character then table.insert(exclude, LocalPlayer.Character) end
    if hitboxFolder then table.insert(exclude, hitboxFolder) end
    rayParams.FilterDescendantsInstances = exclude
    local hit = Workspace:Raycast(cam.CFrame.Position, cam.CFrame.LookVector * 2000, rayParams)
    if not hit or not hit.Instance then return end
    local inst = hit.Instance
    local model = inst:FindFirstAncestorOfClass("Model")
    if not model then model = inst.Parent end
    while model and not Players:GetPlayerFromCharacter(model) do
        model = model.Parent
        if not model or model == Workspace then model = nil; break end
    end
    local plr = model and Players:GetPlayerFromCharacter(model)
    if plr and plr ~= LocalPlayer then
        local hum = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            pcall(function()
                hum.Health = 0
                hum:TakeDamage(99999)
            end)
        end
    end
end
UIS.InputChanged:Connect(function(input)
    if not freecamState.active then return end
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        local cf = freecamState.cf
        if not cf then return end
        local yaw = math.rad(-input.Delta.X * 0.15)
        local pitch = math.rad(-input.Delta.Y * 0.15)
        freecamState.cf = cf * CFrame.Angles(0, yaw, 0) * CFrame.Angles(pitch, 0, 0)
    end
end)

-- ========== SHOP ESP ==========
local RARITY_COLORS = {
    common = Color3.fromRGB(180,180,180), uncommon = Color3.fromRGB(100,220,100),
    rare = Color3.fromRGB(80,160,255), epic = Color3.fromRGB(200,100,255),
    legendary = Color3.fromRGB(255,180,50), mythic = Color3.fromRGB(255,80,80),
    exotic = Color3.fromRGB(255,120,200), secret = Color3.fromRGB(255,50,50),
    godly = Color3.fromRGB(255,255,150),
}
local SHOP_ITEM_KEYWORDS = {
    "shop","store","market","display","vendor","weapon","gun","rifle","pistol",
    "sniper","shotgun","armor","crate","case","bundle","pack","kit","item",
    "sword","blade","knife","fist","magic","spell","rune","scroll",
}
local RARITY_KEYWORDS = {"common","uncommon","rare","epic","legendary","mythic","exotic","secret","godly"}
local function detectRarity(name, attrs)
    local lower = name:lower()
    for _, r in ipairs(RARITY_KEYWORDS) do
        if lower:find(r) then return r, RARITY_COLORS[r] end
    end
    if attrs then
        for _, key in ipairs({"Rarity","rarity","Quality","quality","Tier","tier","TierLevel"}) do
            local v = attrs[key]
            if v then
                local r = tostring(v):lower()
                for k, c in pairs(RARITY_COLORS) do
                    if r:find(k) then return k, c end
                end
                return "unknown", Color3.fromRGB(200,200,200)
            end
        end
    end
    return nil, nil
end
local function scanShopItems()
    if not Config.ShopESPEnabled then
        if next(shopState.espRefs) ~= nil then
            for obj, ref in pairs(shopState.espRefs) do
                if ref.bg then pcall(function() ref.bg:Destroy() end) end
            end
            shopState.espRefs = {}
            shopState.lastCount = 0
        end
        return
    end
    local now = os.clock()
    if now - shopState.lastScan < 1 then return end
    shopState.lastScan = now
    local root = getLocalRoot()
    if not root then return end
    local myPos = root.Position
    local found = {}
    for _, d in ipairs(Workspace:GetDescendants()) do
        if d:IsA("BasePart") or d:IsA("Model") then
            local name = d.Name:lower()
            local isShopItem = false
            for _, kw in ipairs(SHOP_ITEM_KEYWORDS) do
                if name:find(kw) then isShopItem = true; break end
            end
            if isShopItem then
                local part = d:IsA("BasePart") and d or d:FindFirstChildWhichIsA("BasePart")
                if part and part.Parent then
                    if (part.Position - myPos).Magnitude <= Config.ShopESPRange then
                        local attrs = {}
                        for _, a in ipairs(d:GetAttributes()) do attrs[a] = d:GetAttribute(a) end
                        local rarity, rarityColor = detectRarity(d.Name, attrs)
                        if not (rarity == nil and Config.ShopESPIgnoreCommon) then
                            table.insert(found, { obj=d, part=part, rarity=rarity, color=rarityColor })
                        end
                    end
                end
            end
        end
    end
    shopState.lastCount = #found
    for obj, ref in pairs(shopState.espRefs) do
        if not obj or not obj.Parent then
            if ref.bg then pcall(function() ref.bg:Destroy() end) end
            shopState.espRefs[obj] = nil
        end
    end
    for _, item in ipairs(found) do
        if not shopState.espRefs[item.obj] then
            local bg = Instance.new("BillboardGui")
            bg.Adornee = item.part
            bg.Size = UDim2.fromOffset(180, 44)
            bg.StudsOffset = Vector3.new(0, 3, 0)
            bg.AlwaysOnTop = true
            bg.Parent = espFolder
            local nameLbl = Instance.new("TextLabel")
            nameLbl.Size = UDim2.new(1, 0, 0, 18)
            nameLbl.BackgroundTransparency = 1; nameLbl.TextColor3 = P.text
            nameLbl.TextSize = 12; nameLbl.Font = Enum.Font.GothamBold
            nameLbl.TextStrokeTransparency = 0.5
            nameLbl.Text = Config.ShopESPShowName and item.obj.Name or ""
            nameLbl.Parent = bg
            local rarityLbl = Instance.new("TextLabel")
            rarityLbl.Size = UDim2.new(1, 0, 0, 18)
            rarityLbl.Position = UDim2.new(0, 0, 0, 18)
            rarityLbl.BackgroundTransparency = 1; rarityLbl.TextColor3 = item.color or P.dim
            rarityLbl.TextSize = 11; rarityLbl.Font = Enum.Font.Gotham
            rarityLbl.TextStrokeTransparency = 0.5
            rarityLbl.Text = Config.ShopESPShowRarity and (item.rarity and ("["..item.rarity:upper().."]") or "") or ""
            rarityLbl.Parent = bg
            shopState.espRefs[item.obj] = { bg=bg, nameLbl=nameLbl, rarityLbl=rarityLbl }
        else
            local ref = shopState.espRefs[item.obj]
            if ref.nameLbl then ref.nameLbl.Text = Config.ShopESPShowName and item.obj.Name or "" end
            if ref.rarityLbl then
                ref.rarityLbl.Text = Config.ShopESPShowRarity and (item.rarity and ("["..item.rarity:upper().."]") or "") or ""
                ref.rarityLbl.TextColor3 = item.color or P.dim
            end
        end
    end
end

-- ========== INVISIBLE / WEAPON SKIN / NAME SPOOF ==========
local function applyInvisible()
    local char = getLocalChar()
    if not char then return end
    for _, d in ipairs(char:GetDescendants()) do
        if d:IsA("BasePart") then
            if invisibleState.origTransp[d] == nil then
                invisibleState.origTransp[d] = d.Transparency
            end
            d.Transparency = Config.InvisibleOpacity
            d.LocalTransparencyModifier = Config.InvisibleOpacity
            if Config.InvisibleHideAccessories then d.CastShadow = false end
        elseif d:IsA("Decal") or d:IsA("Texture") then d.Transparency = 1
        elseif (d:IsA("Accessory") or d:IsA("Hat")) and Config.InvisibleHideAccessories then d:Destroy() end
    end
    if Config.InvisibleHideName then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            if invisibleState.origNameDisplay == nil then
                invisibleState.origNameDisplay = hum.DisplayDistanceType
            end
            hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
            hum.HealthDisplayDistance = 0; hum.NameDisplayDistance = 0
        end
    end
end
local function restoreInvisible()
    for part, orig in pairs(invisibleState.origTransp) do
        if part and part.Parent then
            pcall(function()
                part.Transparency = orig
                part.LocalTransparencyModifier = orig
                part.CastShadow = true
            end)
        end
    end
    invisibleState.origTransp = {}
    local char = getLocalChar()
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.DisplayDistanceType = invisibleState.origNameDisplay or Enum.HumanoidDisplayDistanceType.Viewer
        end
    end
    invisibleState.origNameDisplay = nil
end
local function enableInvisible()
    if invisibleState.active then return end
    invisibleState.active = true
    applyInvisible()
    invisibleState.charConn = LocalPlayer.CharacterAdded:Connect(function(char)
        if not Config.InvisibleEnabled then return end
        task.wait(0.1); applyInvisible()
    end)
end
local function disableInvisible()
    if not invisibleState.active then return end
    invisibleState.active = false
    restoreInvisible()
    if invisibleState.charConn then invisibleState.charConn:Disconnect(); invisibleState.charConn=nil end
end
local function saveOrig(part)
    if weaponSkinState.origData[part] then return end
    weaponSkinState.origData[part] = { Color=part.Color, Material=part.Material }
end
local function applyWeaponSkin()
    if not Config.WeaponSkinEnabled then return end
    local char = getLocalChar()
    if not char then return end
    for _, tool in ipairs(char:GetChildren()) do
        if tool:IsA("Tool") then
            for _, d in ipairs(tool:GetDescendants()) do
                if d:IsA("BasePart") then
                    saveOrig(d)
                    pcall(function()
                        d.Color = Config.WeaponSkinColor
                        d.Material = Enum.Material.Neon
                    end)
                end
            end
        end
    end
end
local function clearWeaponSkin()
    for part, _ in pairs(weaponSkinState.origData) do
        if part and part.Parent then
            local data = weaponSkinState.origData[part]
            pcall(function()
                part.Color = data.Color
                part.Material = data.Material
            end)
        end
    end
    weaponSkinState.origData = {}
end
local function enableWeaponSkinHooks()
    local function attach(char)
        if not char then return end
        if weaponSkinState.childConn then weaponSkinState.childConn:Disconnect() end
        weaponSkinState.childConn = char.ChildAdded:Connect(function(child)
            if child:IsA("Tool") and Config.WeaponSkinEnabled then
                task.wait(0.05); applyWeaponSkin()
            end
        end)
    end
    weaponSkinState.charConn = LocalPlayer.CharacterAdded:Connect(attach)
    attach(getLocalChar())
end
local function disableWeaponSkinHooks()
    if weaponSkinState.charConn then weaponSkinState.charConn:Disconnect(); weaponSkinState.charConn=nil end
    if weaponSkinState.childConn then weaponSkinState.childConn:Disconnect(); weaponSkinState.childConn=nil end
end
local function buildCustomPlayerList()
    if nameSpoofState.customListGui then
        nameSpoofState.customListGui:Destroy()
        nameSpoofState.customListGui = nil
    end
    if not Config.NameSpoofEnabled then return end
    local sg = Instance.new("ScreenGui")
    sg.Name="VSuiteSpoofList"; sg.IgnoreGuiInset=true
    sg.ResetOnSpawn=false; sg.DisplayOrder=8
    sg.Parent=uiParent
    local frame = Instance.new("Frame")
    frame.Size=UDim2.fromOffset(220,260); frame.Position=UDim2.new(0,10,0.3,0)
    frame.BackgroundColor3=Color3.fromRGB(24,24,30); frame.BorderSizePixel=0; frame.Parent=sg
    corner(frame,8); stroke(frame,P.border,1)
    local title = Instance.new("TextLabel")
    title.Text="Player List"; title.TextColor3=P.text
    title.TextSize=13; title.Font=Enum.Font.GothamBold
    title.BackgroundTransparency=1
    title.Size=UDim2.new(1,-20,0,22); title.Position=UDim2.fromOffset(10,6)
    title.TextXAlignment=Enum.TextXAlignment.Left; title.Parent=frame
    local list = Instance.new("ScrollingFrame")
    list.Size=UDim2.new(1,-16,1,-36); list.Position=UDim2.fromOffset(8,28)
    list.BackgroundTransparency=1; list.BorderSizePixel=0
    list.ScrollBarThickness=3; list.ScrollBarImageColor3=P.accent
    list.AutomaticCanvasSize=Enum.AutomaticSize.Y
    list.CanvasSize=UDim2.new(0,0,0,0); list.Parent=frame
    local layout = Instance.new("UIListLayout")
    layout.SortOrder=Enum.SortOrder.LayoutOrder
    layout.Padding=UDim.new(0,3); layout.Parent=list
    local function rebuild()
        for _, c in ipairs(list:GetChildren()) do
            if c:IsA("TextLabel") then c:Destroy() end
        end
        local plrs = {}
        for _, p in ipairs(Players:GetPlayers()) do table.insert(plrs, p) end
        table.sort(plrs, function(a,b) return a.Name < b.Name end)
        for _, plr in ipairs(plrs) do
            local lbl = Instance.new("TextLabel")
            lbl.Size=UDim2.new(1,0,0,22); lbl.BackgroundTransparency=1
            lbl.TextXAlignment=Enum.TextXAlignment.Left
            lbl.TextSize=12; lbl.Font=Enum.Font.Gotham
            if plr == LocalPlayer then
                lbl.Text = "  " .. Config.NameSpoofDisplay; lbl.TextColor3 = P.accent
            else
                lbl.Text = "  " .. plr.Name; lbl.TextColor3 = P.text
            end
            lbl.Parent=list
        end
    end
    rebuild()
    nameSpoofState.customListGui = sg
    nameSpoofState.customListRebuild = rebuild
    task.spawn(function()
        while sg.Parent and Config.NameSpoofEnabled do
            task.wait(1)
            if nameSpoofState.customListRebuild then nameSpoofState.customListRebuild() end
        end
    end)
end
local function installChatSpoof()
    if nameSpoofState.chatConn then return end
    pcall(function()
        nameSpoofState.chatConn = TextChatService.OnIncomingMessage:Connect(function(message)
            if not Config.NameSpoofEnabled then return end
            if message.TextSource and message.TextSource.UserId == LocalPlayer.UserId then
                local props = Instance.new("TextChatMessageProperties")
                props.PrefixText = Config.NameSpoofDisplay
                return props
            end
        end)
    end)
end
local function uninstallChatSpoof()
    if nameSpoofState.chatConn then
        pcall(function() nameSpoofState.chatConn:Disconnect() end)
        nameSpoofState.chatConn = nil
    end
end
local function applyNameSpoof()
    if nameSpoofState.active then return end
    nameSpoofState.active = true
    pcall(function() StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false) end)
    installChatSpoof()
    buildCustomPlayerList()
    pcall(function()
        LocalPlayer:SetAttribute("DisplayName", Config.NameSpoofDisplay)
        LocalPlayer:SetAttribute("SpoofName", Config.NameSpoofDisplay)
    end)
end
local function clearNameSpoof()
    if not nameSpoofState.active then return end
    nameSpoofState.active = false
    pcall(function() StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true) end)
    uninstallChatSpoof()
    if nameSpoofState.customListGui then
        nameSpoofState.customListGui:Destroy(); nameSpoofState.customListGui = nil
    end
    pcall(function()
        LocalPlayer:SetAttribute("DisplayName", nil); LocalPlayer:SetAttribute("SpoofName", nil)
    end)
end

-- ========== FAKE LAG ==========
local function fakeLagActiveNow()
    if not Config.FakeLagEnabled then return false end
    if Config.FakeLagMode == "Toggle" then return fakeLagState.toggled end
    return fakeLagState.holding
end
local function installFakeLag()
    if fakeLagState.hooked then return end
    fakeLagState.hooked = true
    local NET = { FireServer=true, InvokeServer=true, SendReliable=true, SendUnreliable=true, Send=true, Fire=true, Invoke=true }
    pcall(function()
        fakeLagState.origNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
            local method = getnamecallmethod()
            local now = os.clock()
            if NET[method] and fakeLagActiveNow() then
                if now < fakeLagState.burstUntil then return nil end
                local ms = Config.FakeLagMs / 1000
                if now - fakeLagState.lastBurst >= ms then
                    fakeLagState.lastBurst = now
                    fakeLagState.burstUntil = now + ms
                end
            end
            return fakeLagState.origNamecall(self, ...)
        end))
    end)
end
local function uninstallFakeLag()
    if not fakeLagState.hooked then return end
    if fakeLagState.origNamecall then
        pcall(function() hookmetamethod(game, "__namecall", fakeLagState.origNamecall) end)
    end
    fakeLagState.origNamecall = nil
    fakeLagState.hooked = false
end

-- ========== VILLA / BANK / VEHICLE ==========
local function teleportToVilla()
    local now = os.clock()
    if now - villaState.lastTeleport < 0.3 then return end
    villaState.lastTeleport = now
    local pos = Config.VillaSavedPosition
    if not pos then
        local root = getLocalRoot()
        if not root then return end
        Config.VillaSavedPosition = root.Position
        return
    end
    local root = getLocalRoot()
    if not root then return end
    root.Velocity = Vector3.zero
    root.CFrame = CFrame.new(pos + Vector3.new(0, 3, 0)) * (root.CFrame - root.CFrame.Position)
end
local function teleportToBank()
    local now = os.clock()
    if now - bankState.lastTP < 0.5 then return end
    bankState.lastTP = now
    if not Config.BankPosition then return end
    local root = getLocalRoot()
    if not root then return end
    root.Velocity = Vector3.zero
    root.CFrame = CFrame.new(Config.BankPosition) * (root.CFrame - root.CFrame.Position)
end
local function spawnVehicle()
    local now = os.clock()
    if now - vehicleSpawnState.lastSpawn < 1 then return end
    vehicleSpawnState.lastSpawn = now
    if Config.VehicleAssetId == "" then return end
    local id = tonumber(Config.VehicleAssetId)
    if not id then return end
    local ok, model = pcall(function() return game:GetService("InsertService"):LoadAsset(id) end)
    if not ok or not model then return end
    for _, child in ipairs(model:GetDescendants()) do
        if child:IsA("BasePart") then child.Anchored=false; child.CanCollide=true end
    end
    model.Parent = Workspace
    local root = getLocalRoot()
    if root and model:IsA("Model") then
        model:PivotTo(CFrame.new(root.Position + root.CFrame.LookVector * 8 + Vector3.new(0, 3, 0)))
    end
end

-- ========== UI / MOUSE UNLOCK (NO ESC NEEDED) ==========
local function setUiMouseState(enable)
    if not Config.UnlockMouseWhileOpen then return end
    if enable then
        if not uiInputState.mouseUnlocked then
            uiInputState.prevBehavior = UIS.MouseBehavior
            uiInputState.prevIconEnabled = UIS.MouseIconEnabled
            uiInputState.mouseUnlocked = true
        end
        pcall(function()
            UIS.MouseBehavior = Enum.MouseBehavior.Default
            UIS.MouseIconEnabled = true
        end)
    else
        if uiInputState.mouseUnlocked then
            pcall(function()
                if uiInputState.prevBehavior then
                    UIS.MouseBehavior = uiInputState.prevBehavior
                end
                if uiInputState.prevIconEnabled ~= nil then
                    UIS.MouseIconEnabled = uiInputState.prevIconEnabled
                end
            end)
            uiInputState.mouseUnlocked = false
            uiInputState.prevBehavior = nil
            uiInputState.prevIconEnabled = nil
        end
    end
end

local function setWinVisible(vis)
    if not Win then return end
    Win.Visible = vis
    if not vis then hideTT() end
    setUiMouseState(vis)
end

-- ========== KEYBINDS ==========
UIS.InputBegan:Connect(function(input, processed)
    if input.UserInputType == Enum.UserInputType.Keyboard then
        if villaState.bindingMode then
            if villaState.bindingMode == "villa_tp" then Config.VillaTeleportKey = input.KeyCode
            elseif villaState.bindingMode == "villa_save" then Config.VillaSaveKey = input.KeyCode
            elseif villaState.bindingMode == "ui" then Config.UIToggleKey = input.KeyCode
            elseif villaState.bindingMode == "aim" then Config.AimbotKey = input.KeyCode
            elseif villaState.bindingMode == "fakelag" then Config.FakeLagKey = input.KeyCode
            elseif villaState.bindingMode == "bank_tp" then Config.BankTPKey = input.KeyCode
            elseif villaState.bindingMode == "freecam_toggle" then Config.FreecamToggleKey = input.KeyCode
            elseif villaState.bindingMode == "freecam_kill" then Config.FreecamKillKey = input.KeyCode
            elseif villaState.bindingMode == "carboost" then Config.CarBoostKey = input.KeyCode
            end
            villaState.bindingMode = nil
            return
        end
        if input.KeyCode == Config.UIToggleKey and Win then
            setWinVisible(not Win.Visible)
            return
        end
        if processed then return end
        if input.KeyCode == Config.FreecamToggleKey then
            Config.FreecamEnabled = not Config.FreecamEnabled
            if Config.FreecamEnabled then startFreecam() else stopFreecam() end
            return
        end
        if input.KeyCode == Config.FreecamKillKey and freecamState.active then
            freecamKill(); return
        end
        if input.KeyCode == Config.VillaTeleportKey and Config.VillaTeleportEnabled then teleportToVilla()
        elseif input.KeyCode == Config.VillaSaveKey then
            local root = getLocalRoot()
            if root then Config.VillaSavedPosition = root.Position end
        elseif input.KeyCode == Config.AimbotKey then
            if Config.AimbotKeyMode == "Hold" then aimState.holding = true
            elseif Config.AimbotKeyMode == "Toggle" then aimState.toggled = not aimState.toggled end
        elseif input.KeyCode == Config.FakeLagKey then
            if Config.FakeLagMode == "Hold" then fakeLagState.holding = true
            else fakeLagState.toggled = not fakeLagState.toggled end
        elseif input.KeyCode == Config.BankTPKey and Config.BankTPEnabled then teleportToBank()
        elseif input.KeyCode == Config.NitroJumpKey then
            local hum = getLocalHum()
            if hum and hum.SeatPart then
                local vehicle = hum.SeatPart.Parent
                local root = vehicle and (vehicle:FindFirstChild("HumanoidRootPart") or vehicle.PrimaryPart)
                if root then
                    local bv = Instance.new("BodyVelocity")
                    bv.MaxForce = Vector3.new(1e5,1e5,1e5)
                    bv.Velocity = Vector3.new(0, 120, 0)
                    bv.Parent = root
                    task.delay(0.4, function() pcall(function() bv:Destroy() end) end)
                end
            end
        end
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
    if input.KeyCode == Config.AimbotKey and Config.AimbotKeyMode == "Hold" then aimState.holding = false end
    if input.KeyCode == Config.FakeLagKey and Config.FakeLagMode == "Hold" then fakeLagState.holding = false end
end)

-- ========== UI ==========
local screenGui = Instance.new("ScreenGui")
screenGui.Name="VSuite"; screenGui.IgnoreGuiInset=true
screenGui.ResetOnSpawn=false
screenGui.DisplayOrder=4000
screenGui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
screenGui.Parent=uiParent

Win = Instance.new("Frame")
Win.Size=UDim2.fromOffset(600, 440)
Win.Position=UDim2.new(0.5,-300,0.5,-220)
Win.BackgroundColor3=P.bg
Win.BorderSizePixel=0; Win.Parent=screenGui
corner(Win,10); stroke(Win,P.border,1)
Win.Active=true; Win.Draggable=true

local TabBar = Instance.new("Frame")
TabBar.Size=UDim2.new(1,0,0,40)
TabBar.BackgroundTransparency=1; TabBar.Parent=Win

local tabNames = {"Combat", "Aimbot", "Survival", "Anti", "Freecam", "Shop", "Fake Lag", "Weapon Skin", "Name Spoof", "Villa", "Settings"}
for i, name in ipairs(tabNames) do
    local btn = Instance.new("TextButton")
    btn.Text = name
    btn.TextColor3 = (name=="Combat") and P.text or P.dim
    btn.TextSize = 10; btn.Font=Enum.Font.Gotham
    btn.BackgroundTransparency=1
    btn.AutoButtonColor=false
    btn.Size=UDim2.fromOffset(52, 40)
    btn.Position=UDim2.fromOffset(4 + (i-1) * 54, 0)
    btn.Parent=TabBar
    local ul = Instance.new("Frame")
    ul.Size=UDim2.new(0, 22, 0, 2)
    ul.Position=UDim2.new(0.5, -11, 1, -2)
    ul.BackgroundColor3=P.accent; ul.BorderSizePixel=0
    ul.Visible=(name=="Combat"); ul.Parent=btn
    corner(ul,1)
    tabButtons[name] = btn
    tabUnderlines[name] = ul
end

local OptionsPane = Instance.new("Frame")
OptionsPane.Size=UDim2.new(1,-12,1,-84)
OptionsPane.Position=UDim2.new(0,6,0,44)
OptionsPane.BackgroundColor3=P.panel
OptionsPane.BorderSizePixel=0; OptionsPane.Parent=Win
corner(OptionsPane,8); stroke(OptionsPane,P.border,1)

OptionsScroll = Instance.new("ScrollingFrame")
OptionsScroll.Size=UDim2.new(1,-8,1,-8)
OptionsScroll.Position=UDim2.fromOffset(4,4)
OptionsScroll.BackgroundTransparency=1
OptionsScroll.BorderSizePixel=0
OptionsScroll.Active=true
OptionsScroll.ScrollingEnabled=true
OptionsScroll.ElasticBehavior=Enum.ElasticBehavior.WhenScrollable
OptionsScroll.ScrollBarThickness=4
OptionsScroll.ScrollBarImageColor3=P.accent
OptionsScroll.CanvasSize=UDim2.new(0,0,0,0)
OptionsScroll.AutomaticCanvasSize=Enum.AutomaticSize.Y
OptionsScroll.Parent=OptionsPane

local OptionsPad = Instance.new("UIPadding")
OptionsPad.PaddingBottom = UDim.new(0, 12)
OptionsPad.Parent = OptionsScroll

local OptionsLayout = Instance.new("UIListLayout")
OptionsLayout.SortOrder=Enum.SortOrder.LayoutOrder
OptionsLayout.Padding=UDim.new(0,4)
OptionsLayout.Parent=OptionsScroll

StatusLbl = Instance.new("TextLabel")
StatusLbl.Text="V-Suite v6.1"
StatusLbl.TextColor3=P.text; StatusLbl.TextSize=11; StatusLbl.Font=Enum.Font.Gotham
StatusLbl.BackgroundColor3=P.bg
StatusLbl.BorderSizePixel=0
StatusLbl.Size=UDim2.fromOffset(320,26)
StatusLbl.AnchorPoint=Vector2.new(0.5,1)
StatusLbl.Position=UDim2.new(0.5,0,1,-6)
StatusLbl.Parent=Win
corner(StatusLbl,6); stroke(StatusLbl,P.border,1)

-- ========== WIDGETS ==========
local function makeToggle(parent, initial, onChanged)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.fromOffset(64, 24)
    holder.BackgroundTransparency = 1
    holder.Parent = parent
    holder.AnchorPoint = Vector2.new(0, 0.5)
    local gear = Instance.new("TextLabel")
    gear.Text = "⚙"
    gear.TextColor3 = initial and Color3.fromRGB(180,180,195) or P.dim
    gear.TextSize = 18; gear.Font = Enum.Font.GothamBold
    gear.BackgroundTransparency = 1
    gear.Size = UDim2.fromOffset(20, 24)
    gear.TextXAlignment = Enum.TextXAlignment.Center
    gear.TextYAlignment = Enum.TextYAlignment.Center
    gear.Parent = holder
    local pill = Instance.new("Frame")
    pill.Size = UDim2.fromOffset(38, 20)
    pill.Position = UDim2.fromOffset(26, 2)
    pill.BackgroundColor3 = initial and P.accent or P.off
    pill.BorderSizePixel = 0; pill.Parent = holder
    corner(pill, 10)
    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(16, 16)
    knob.BackgroundColor3 = Color3.new(1, 1, 1)
    knob.BorderSizePixel = 0; knob.AnchorPoint = Vector2.new(0, 0.5)
    knob.Position = initial and UDim2.new(1, -18, 0.5, 0) or UDim2.new(0, 2, 0.5, 0)
    knob.Parent = pill; corner(knob, 8)
    local state = initial
    local btn = Instance.new("TextButton")
    btn.BackgroundTransparency = 1
    btn.AutoButtonColor = false
    btn.Size = UDim2.fromScale(1, 1)
    btn.Text = ""; btn.Parent = pill
    btn.MouseButton1Click:Connect(function()
        state = not state
        pill.BackgroundColor3 = state and P.accent or P.off
        gear.TextColor3 = state and Color3.fromRGB(180,180,195) or P.dim
        knob:TweenPosition(state and UDim2.new(1, -18, 0.5, 0) or UDim2.new(0, 2, 0.5, 0), "Out", "Quad", 0.12, true)
        if onChanged then onChanged(state) end
    end)
    return holder
end
local function makeToggleRow(parent, label, initial, onChanged, desc)
    local row = Instance.new("Frame")
    row.Size=UDim2.new(1,0,0,34)
    row.BackgroundTransparency=1; row.Parent=parent
    local lbl = Instance.new("TextLabel")
    lbl.Text=label; lbl.TextColor3=P.text; lbl.TextSize=12; lbl.Font=Enum.Font.Gotham
    lbl.BackgroundTransparency=1
    lbl.Size=UDim2.new(1,-100,1,0); lbl.Position=UDim2.fromOffset(8,0)
    lbl.TextXAlignment=Enum.TextXAlignment.Left; lbl.Parent=row
    local pill = makeToggle(row, initial, onChanged)
    pill.Position=UDim2.new(1,-72,0.5,0)
    attachTT(row, desc)
    return row
end
local function makeSlider(parent, label, min, max, default, increment, onChanged, desc, unit, fmt)
    local row = Instance.new("Frame")
    row.Size=UDim2.new(1,0,0,44)
    row.BackgroundTransparency=1; row.Parent=parent
    local lbl = Instance.new("TextLabel")
    lbl.Text=label; lbl.TextColor3=P.text; lbl.TextSize=12; lbl.Font=Enum.Font.Gotham
    lbl.BackgroundTransparency=1
    lbl.Size=UDim2.new(1,-80,0,18); lbl.Position=UDim2.fromOffset(8,0)
    lbl.TextXAlignment=Enum.TextXAlignment.Left; lbl.Parent=row
    local valLbl = Instance.new("TextLabel")
    valLbl.Text = fmt and fmt(default) or (tostring(default)..(unit or ""))
    valLbl.TextColor3=P.dim; valLbl.TextSize=12; valLbl.Font=Enum.Font.Gotham
    valLbl.BackgroundTransparency=1
    valLbl.Size=UDim2.fromOffset(80,18)
    valLbl.Position=UDim2.new(1,-86,0,0)
    valLbl.TextXAlignment=Enum.TextXAlignment.Right; valLbl.Parent=row
    local track = Instance.new("Frame")
    track.Size=UDim2.new(1,-16,0,4)
    track.Position=UDim2.fromOffset(8,26)
    track.BackgroundColor3=P.row; track.BorderSizePixel=0
    track.Parent=row; corner(track,2)
    local fill = Instance.new("Frame")
    local pct = (default-min)/(max-min)
    fill.Size=UDim2.new(pct,0,1,0)
    fill.BackgroundColor3=P.accent; fill.BorderSizePixel=0
    fill.Parent=track; corner(fill,2)
    local knob = Instance.new("Frame")
    knob.Size=UDim2.fromOffset(12,12); knob.AnchorPoint=Vector2.new(0.5,0.5)
    knob.Position=UDim2.new(pct,0,0.5,0)
    knob.BackgroundColor3=Color3.new(1,1,1); knob.BorderSizePixel=0
    knob.Parent=track; corner(knob,6)
    local dragging = false
    local btn = Instance.new("TextButton")
    btn.BackgroundTransparency=1
    btn.AutoButtonColor=false
    btn.Size=UDim2.new(1,0,0,22); btn.Position=UDim2.fromOffset(0,-9); btn.Text=""
    btn.Parent=track
    local function updateFromX(x)
        local rel = math.clamp((x - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1)
        local val = min + (max-min)*rel
        val = math.floor(val/increment + 0.5) * increment
        val = math.clamp(val, min, max)
        local norm = (val - min) / math.max(1e-6, (max - min))
        valLbl.Text = fmt and fmt(val) or (tostring(math.floor(val * 100) / 100)..(unit or ""))
        fill.Size = UDim2.new(norm,0,1,0)
        knob.Position = UDim2.new(norm,0,0.5,0)
        if onChanged then onChanged(val) end
    end
    btn.MouseButton1Down:Connect(function()
        dragging = true
        uiInputState.draggingSlider = true
        OptionsScroll.ScrollingEnabled = false
        local mp = UIS:GetMouseLocation()
        updateFromX(mp.X)
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 and dragging then
            dragging = false
            uiInputState.draggingSlider = false
            OptionsScroll.ScrollingEnabled = true
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            updateFromX(input.Position.X)
        end
    end)
    attachTT(row, desc)
    return row
end
local function makeSectionHeader(parent, title, desc)
    local header = Instance.new("Frame")
    header.Size=UDim2.new(1,0,0,24)
    header.BackgroundTransparency=1; header.Parent=parent
    local lbl = Instance.new("TextLabel")
    lbl.Text=title; lbl.TextColor3=P.dim; lbl.TextSize=11; lbl.Font=Enum.Font.GothamBold
    lbl.BackgroundTransparency=1
    lbl.Size=UDim2.new(1,-30,1,0); lbl.Position=UDim2.fromOffset(8,0)
    lbl.TextXAlignment=Enum.TextXAlignment.Left; lbl.Parent=header
    attachTT(header, desc)
    return header
end
local function makeButtonRow(parent, label, onClick, desc)
    local row = Instance.new("Frame")
    row.Size=UDim2.new(1,0,0,32)
    row.BackgroundTransparency=1; row.Parent=parent
    local btn = Instance.new("TextButton")
    btn.Size=UDim2.new(1,-16,0,26)
    btn.Position=UDim2.fromOffset(8,3)
    btn.BackgroundColor3=P.row; btn.BorderSizePixel=0
    btn.AutoButtonColor=false
    btn.Text=label; btn.TextColor3=P.text; btn.TextSize=12; btn.Font=Enum.Font.Gotham
    btn.Parent=row
    corner(btn,6)
    btn.MouseButton1Click:Connect(function() if onClick then onClick() end end)
    attachTT(row, desc)
    return row, btn
end
local function makeTextInput(parent, label, initial, placeholder, onChanged, desc)
    local row = Instance.new("Frame")
    row.Size=UDim2.new(1,0,0,54)
    row.BackgroundTransparency=1; row.Parent=parent
    local lbl = Instance.new("TextLabel")
    lbl.Text=label; lbl.TextColor3=P.text; lbl.TextSize=12; lbl.Font=Enum.Font.Gotham
    lbl.BackgroundTransparency=1
    lbl.Size=UDim2.new(1,-16,0,18); lbl.Position=UDim2.fromOffset(8,0)
    lbl.TextXAlignment=Enum.TextXAlignment.Left; lbl.Parent=row
    local box = Instance.new("TextBox")
    box.Size=UDim2.new(1,-16,0,26); box.Position=UDim2.fromOffset(8,22)
    box.BackgroundColor3=P.bg; box.BorderSizePixel=0
    box.Text=initial or ""; box.PlaceholderText=placeholder or ""
    box.PlaceholderColor3=P.dim
    box.TextColor3=P.text; box.TextSize=12; box.Font=Enum.Font.Gotham
    box.ClearTextOnFocus=false; box.Parent=row
    corner(box,6); stroke(box,P.border,1)
    box.FocusLost:Connect(function() if onChanged then onChanged(box.Text) end end)
    attachTT(row, desc)
    return row, box
end
local function makeKeybindRow(parent, label, key, bindingId, desc)
    local row = Instance.new("Frame")
    row.Size=UDim2.new(1,0,0,32)
    row.BackgroundTransparency=1; row.Parent=parent
    local lbl = Instance.new("TextLabel")
    lbl.Text=label..": "..key.Name
    lbl.TextColor3=P.text; lbl.TextSize=12; lbl.Font=Enum.Font.Gotham
    lbl.BackgroundTransparency=1
    lbl.Size=UDim2.new(1,-90,1,0); lbl.Position=UDim2.fromOffset(8,0)
    lbl.TextXAlignment=Enum.TextXAlignment.Left; lbl.Parent=row
    local btn = Instance.new("TextButton")
    btn.Size=UDim2.fromOffset(70,22)
    btn.Position=UDim2.new(1,-74,0.5,-11)
    btn.BackgroundColor3=P.accent; btn.BorderSizePixel=0
    btn.AutoButtonColor=false
    btn.Text="Rebind"; btn.TextColor3=P.text; btn.TextSize=11; btn.Font=Enum.Font.Gotham
    btn.Parent=row; corner(btn,6)
    btn.MouseButton1Click:Connect(function()
        villaState.bindingMode = bindingId
        btn.Text="..."
    end)
    attachTT(row, desc)
    return row
end
local function makeColorPicker(parent, initial, onChanged, desc)
    local row = Instance.new("Frame")
    row.Size=UDim2.new(1,0,0,80)
    row.BackgroundTransparency=1; row.Parent=parent
    local lbl = Instance.new("TextLabel")
    lbl.Text="Color"; lbl.TextColor3=P.text; lbl.TextSize=12; lbl.Font=Enum.Font.Gotham
    lbl.BackgroundTransparency=1
    lbl.Size=UDim2.new(1,-16,0,18); lbl.Position=UDim2.fromOffset(8,0)
    lbl.TextXAlignment=Enum.TextXAlignment.Left; lbl.Parent=row
    local PRESETS = {
        Color3.fromRGB(139,127,245), Color3.fromRGB(240,200,80),
        Color3.fromRGB(240,90,90), Color3.fromRGB(120,240,180),
        Color3.fromRGB(0,240,255), Color3.fromRGB(255,90,180),
        Color3.fromRGB(255,130,40), Color3.fromRGB(220,220,230),
    }
    local selected = initial
    local swatchSize = 32; local gap = 6; local startX = 8; local startY = 24
    local swatchFrames = {}
    for i, col in ipairs(PRESETS) do
        local swatch = Instance.new("Frame")
        swatch.Size = UDim2.fromOffset(swatchSize, swatchSize)
        swatch.Position = UDim2.fromOffset(startX + ((i-1) % 8) * (swatchSize + gap), startY)
        swatch.BackgroundColor3 = col; swatch.BorderSizePixel = 0
        swatch.Parent = row; corner(swatch, 6)
        local selStroke = Instance.new("UIStroke")
        selStroke.Color = Color3.new(1,1,1); selStroke.Thickness = 2
        selStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        selStroke.Enabled = (col == selected); selStroke.Parent = swatch
        swatchFrames[i] = { stroke=selStroke, color=col }
        local btn = Instance.new("TextButton")
        btn.BackgroundTransparency = 1; btn.AutoButtonColor = false; btn.Size = UDim2.fromScale(1,1)
        btn.Text = ""; btn.Parent = swatch
        btn.MouseButton1Click:Connect(function()
            selected = col
            for _, sf in ipairs(swatchFrames) do sf.stroke.Enabled = (sf.color == selected) end
            if onChanged then onChanged(col) end
        end)
    end
    attachTT(row, desc)
    return row
end
local function makeDropdown(parent, label, options, initial, onChanged, desc)
    local row = Instance.new("Frame")
    row.Size=UDim2.new(1,0,0,32)
    row.BackgroundTransparency=1; row.Parent=parent
    local lbl = Instance.new("TextLabel")
    lbl.Text=label; lbl.TextColor3=P.text; lbl.TextSize=12; lbl.Font=Enum.Font.Gotham
    lbl.BackgroundTransparency=1
    lbl.Size=UDim2.new(0.4,0,1,0); lbl.Position=UDim2.fromOffset(8,0)
    lbl.TextXAlignment=Enum.TextXAlignment.Left; lbl.Parent=row
    local idx = 1
    for i, opt in ipairs(options) do if opt == initial then idx = i; break end end
    local btn = Instance.new("TextButton")
    btn.Size=UDim2.new(0.6,-12,0,24)
    btn.Position=UDim2.new(0.4,0,0.5,-12)
    btn.BackgroundColor3=P.bg; btn.BorderSizePixel=0
    btn.AutoButtonColor=false
    btn.Text=options[idx]; btn.TextColor3=P.text; btn.TextSize=12; btn.Font=Enum.Font.Gotham
    btn.Parent=row
    corner(btn,6); stroke(btn,P.border,1)
    btn.MouseButton1Click:Connect(function()
        idx = idx % #options + 1
        btn.Text = options[idx]
        if onChanged then onChanged(options[idx]) end
    end)
    attachTT(row, desc)
    return row
end

-- ========== TABS ==========
local function clearScroll()
    for _, c in ipairs(OptionsScroll:GetChildren()) do
        if not c:IsA("UIListLayout") and not c:IsA("UIPadding") then c:Destroy() end
    end
end

local function buildCombatTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Wallbang", "Un seul toggle pour tout activer.")
    makeToggleRow(OptionsScroll, "Wallbang", Config.Wallbang, function(v)
        Config.Wallbang = v; Config.WallbangAllWalls = v; Config.WallbangAllCars = v
        Config.WallbangDowned = v; Config.HitPlayersInCars = v
        task.defer(function() if tabState.current == "Combat" then buildCombatTab() end end)
    end, "Master toggle.")
    makeSectionHeader(OptionsScroll, "Wallbang Overrides", "Contrôle fin.")
    makeToggleRow(OptionsScroll, "All Walls", Config.WallbangAllWalls, function(v) Config.WallbangAllWalls=v end, "Neutralise murs.")
    makeToggleRow(OptionsScroll, "All Cars", Config.WallbangAllCars, function(v) Config.WallbangAllCars=v end, "Traverse véhicules.")
    makeToggleRow(OptionsScroll, "Downed Targets", Config.WallbangDowned, function(v) Config.WallbangDowned=v end, "Joueurs à terre.")
    makeToggleRow(OptionsScroll, "Hit Players In Cars", Config.HitPlayersInCars, function(v) Config.HitPlayersInCars=v end, "Joueurs en véhicule.")

    -- ========== HITBOX BOX (SIMPLIFIÉ) ==========
    makeSectionHeader(OptionsScroll, "Hitbox Box", "Carré rouge autour des joueurs. Tant que t'es dedans → dégâts.")
    makeToggleRow(OptionsScroll, "Enable Hitbox Box", Config.HitboxBoxEnabled, function(v) Config.HitboxBoxEnabled=v end,
        "Active le carré rouge de dégâts.")
    makeSlider(OptionsScroll, "Box Size", 5, 30, Config.HitboxBoxSize, 1, function(v) Config.HitboxBoxSize=v end,
        "Taille du carré rouge en studs. Plus grand = plus facile à toucher.", "s")

    makeSectionHeader(OptionsScroll, "Cheater Priority", "Priorise les cheaters.")
    makeToggleRow(OptionsScroll, "Prioritize Cheaters", Config.PrioritizeCheaters, function(v) Config.PrioritizeCheaters=v end, "Cible les cheaters en priorité.")

    makeSectionHeader(OptionsScroll, "Super Jump", "Saut renforcé.")
    makeToggleRow(OptionsScroll, "Super Jump Player", Config.SuperJumpEnabled, function(v) Config.SuperJumpEnabled=v end, "Espace = saut boosté.")
    makeSlider(OptionsScroll, "Player Jump Power", 100, 800, Config.SuperJumpPower, 20, function(v) Config.SuperJumpPower=v end, "Puissance saut joueur.")
    makeToggleRow(OptionsScroll, "Super Jump Car", Config.SuperJumpCarEnabled, function(v) Config.SuperJumpCarEnabled=v end, "Espace = saut voiture.")
    makeSlider(OptionsScroll, "Car Jump Power", 50, 500, Config.SuperJumpCarPower, 10, function(v) Config.SuperJumpCarPower=v end, "Puissance saut voiture.")

    makeSectionHeader(OptionsScroll, "Car Boost", "Boost véhicule.")
    makeToggleRow(OptionsScroll, "Enable Car Boost", Config.CarBoostEnabled, function(v) Config.CarBoostEnabled=v end, "Maintenir touche.")
    makeSlider(OptionsScroll, "Boost Power", 5000, 50000, Config.CarBoostPower, 1000, function(v) Config.CarBoostPower=v end, "Force.")
    makeKeybindRow(OptionsScroll, "Boost Key", Config.CarBoostKey, "carboost", "Touche boost.")

    makeSectionHeader(OptionsScroll, "Silent Aim", "Redirige tirs.")
    makeToggleRow(OptionsScroll, "Silent Aim", Config.SilentAim, function(v) Config.SilentAim=v end, "Active.")
    makeSlider(OptionsScroll, "Silent FOV", 10, 300, Config.SilentAimFOV, 5, function(v) Config.SilentAimFOV=v end, "FOV.")
    makeSlider(OptionsScroll, "Silent Distance", 100, 1500, Config.SilentAimDistance, 50, function(v) Config.SilentAimDistance=v end, "Distance.")

    makeSectionHeader(OptionsScroll, "Ragebot", "Auto fire.")
    makeToggleRow(OptionsScroll, "Ragebot", Config.Ragebot, function(v) Config.Ragebot=v end, "Active.")
    makeToggleRow(OptionsScroll, "Auto Fire", Config.RagebotAutoFire, function(v) Config.RagebotAutoFire=v end, "Auto.")

    makeSectionHeader(OptionsScroll, "Combat Misc", "Annexes.")
    makeToggleRow(OptionsScroll, "No Reload", Config.NoReload, function(v) Config.NoReload=v end, "Chargeur infini.")
    makeToggleRow(OptionsScroll, "No Spread", Config.NoSpread, function(v) Config.NoSpread=v end, "Pas de dispersion.")
    makeToggleRow(OptionsScroll, "No Recoil", Config.NoRecoil, function(v) Config.NoRecoil=v end, "Pas de recul.")
    makeToggleRow(OptionsScroll, "Rapid Fire", Config.RapidFire, function(v) Config.RapidFire=v end, "Cadence rapide.")
    makeToggleRow(OptionsScroll, "Full Auto", Config.FullAuto, function(v) Config.FullAuto=v end, "Auto.")
    makeToggleRow(OptionsScroll, "Bullet Tracers", Config.BulletTracers, function(v) Config.BulletTracers=v end, "Tracers.")
    makeToggleRow(OptionsScroll, "Hitmarkers", Config.Hitmarkers, function(v) Config.Hitmarkers=v end, "Hitmarkers.")
    makeToggleRow(OptionsScroll, "Auto Trigger", Config.AutoTrigger, function(v) Config.AutoTrigger=v end, "Trigger auto.")
end

local function buildAimbotTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Aimbot", "Réglages.")
    makeToggleRow(OptionsScroll, "Aimbot", Config.AimbotEnabled, function(v) Config.AimbotEnabled=v end, "Active.")
    makeToggleRow(OptionsScroll, "Hold Key", Config.AimbotKeyMode=="Hold", function(v)
        Config.AimbotKeyMode = v and "Hold" or "Toggle"
    end, "Hold/Toggle.")
    makeKeybindRow(OptionsScroll, "Aimbot Key", Config.AimbotKey, "aim", "Touche.")
    makeSlider(OptionsScroll, "FOV", 10, 300, Config.AimbotFOV, 5, function(v) Config.AimbotFOV=v end, "Rayon.")
    makeSlider(OptionsScroll, "Max Distance", 100, 1500, Config.AimbotMaxDistance, 50, function(v) Config.AimbotMaxDistance=v end, "Distance.")
    makeSlider(OptionsScroll, "Smooth", 0, 100, Config.AimbotSmooth, 1, function(v) Config.AimbotSmooth=v end, "Lissage.")
    makeSlider(OptionsScroll, "Hit Chance", 0, 100, Config.AimbotHitChance, 5, function(v) Config.AimbotHitChance=v end, "Chance.")
    makeToggleRow(OptionsScroll, "Humanize", Config.AimbotHumanize, function(v) Config.AimbotHumanize=v end, "Aléatoire.")
    makeToggleRow(OptionsScroll, "Prediction", Config.AimbotPrediction, function(v) Config.AimbotPrediction=v end, "Anticipe.")
    makeToggleRow(OptionsScroll, "Circle FOV", Config.AimbotCircleFOV, function(v) Config.AimbotCircleFOV=v end, "Cercle.")
end

local function buildSurvivalTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Survival", "Survie.")
    makeToggleRow(OptionsScroll, "God Mode", Config.GodMode, function(v)
        Config.GodMode = v
        if v and not godConn then
            godConn = RunService.Heartbeat:Connect(function()
                if not Config.GodMode then return end
                local hum = getLocalHum()
                if hum then hum.MaxHealth = 1000000; hum.Health = 1000000 end
            end)
        elseif not v and godConn then
            godConn:Disconnect(); godConn = nil
            local hum = getLocalHum()
            if hum and hum.Health > 100 then hum.MaxHealth=100; hum.Health=100 end
        end
    end, "HP infini.")
    makeToggleRow(OptionsScroll, "Noclip", Config.Noclip, function(v)
        Config.Noclip = v
        if v and not noclipConn then
            noclipConn = RunService.Stepped:Connect(function()
                if not Config.Noclip then return end
                local c = getLocalChar()
                if not c then return end
                for _, p in ipairs(c:GetDescendants()) do
                    if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end
                end
            end)
        elseif not v and noclipConn then
            noclipConn:Disconnect(); noclipConn = nil
        end
    end, "Traverse murs.")
    makeToggleRow(OptionsScroll, "Invisible", Config.InvisibleEnabled, function(v)
        Config.InvisibleEnabled = v
        if v then enableInvisible() else disableInvisible() end
    end, "Invisible.")

    makeSectionHeader(OptionsScroll, "Omni Movement", "Strafe libre.")
    makeToggleRow(OptionsScroll, "Enable Omni Move", Config.OmniMoveEnabled, function(v) Config.OmniMoveEnabled=v end, "WASD strafe.")
    makeSlider(OptionsScroll, "Omni Speed", 16, 200, Config.OmniMoveSpeed, 4, function(v) Config.OmniMoveSpeed=v end, "Vitesse.")

    makeSectionHeader(OptionsScroll, "Movement", "Vitesse/saut.")
    makeToggleRow(OptionsScroll, "Speed Boost", Config.SpeedBoostEnabled, function(v) Config.SpeedBoostEnabled=v end, "Force vitesse.")
    makeSlider(OptionsScroll, "Walk Speed", 16, 300, Config.WalkSpeed, 4, function(v) Config.WalkSpeed=v end, "Vitesse.")
    makeToggleRow(OptionsScroll, "Jump Boost", Config.JumpBoostEnabled, function(v) Config.JumpBoostEnabled=v end, "Force saut.")
    makeSlider(OptionsScroll, "Jump Power", 50, 500, Config.JumpPower, 10, function(v) Config.JumpPower=v end, "Puissance.")
    makeToggleRow(OptionsScroll, "No Ragdoll", Config.NoRagdoll, function(v) Config.NoRagdoll=v end, "No ragdoll.")

    makeSectionHeader(OptionsScroll, "Freeze Aura", "Gèle joueurs.")
    makeToggleRow(OptionsScroll, "Freeze Aura", Config.FreezeAuraEnabled, function(v) Config.FreezeAuraEnabled=v end, "Active.")
    makeSlider(OptionsScroll, "Freeze Radius", 5, 100, Config.FreezeAuraRadius, 5, function(v) Config.FreezeAuraRadius=v end, "Rayon.")
end

local function buildAntiTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Anti-Aim Detection", "Détecte anti-aim.")
    makeToggleRow(OptionsScroll, "Enable Anti-Aim Detect", Config.AntiAimDetectEnabled, function(v) Config.AntiAimDetectEnabled=v end, "Active.")
    makeToggleRow(OptionsScroll, "ESP Marker", Config.AntiAimDetectESP, function(v) Config.AntiAimDetectESP=v end, "Tag.")
    makeToggleRow(OptionsScroll, "Notify", Config.AntiAimDetectNotify, function(v) Config.AntiAimDetectNotify=v end, "Log.")
    makeToggleRow(OptionsScroll, "Kill on Detect", Config.AntiAimDetectKill, function(v) Config.AntiAimDetectKill=v end, "Tue.")
    makeToggleRow(OptionsScroll, "Ignore Whitelist", Config.AntiAimDetectIgnoreWhitelist, function(v) Config.AntiAimDetectIgnoreWhitelist=v end, "Ignore whitelist.")
    makeSlider(OptionsScroll, "Scan Range", 50, 2000, Config.AntiAimDetectRange, 50, function(v) Config.AntiAimDetectRange=v end, "Distance.")
    makeSlider(OptionsScroll, "Scan Interval", 0.05, 1.0, Config.AntiAimDetectInterval, 0.05, function(v) Config.AntiAimDetectInterval=v end, "Intervalle.", "s")
    makeSlider(OptionsScroll, "Spin Threshold", 120, 1440, Config.AntiAimSpinThreshold, 30, function(v) Config.AntiAimSpinThreshold=v end, "Seuil SPIN.", "°/s")
    makeSlider(OptionsScroll, "Head Snap", 240, 2880, Config.AntiAimHeadSnapThreshold, 60, function(v) Config.AntiAimHeadSnapThreshold=v end, "Seuil HEADSNAP.", "°/s")
    makeSlider(OptionsScroll, "Jitter Threshold", 2, 10, Config.AntiAimJitterThreshold, 1, function(v) Config.AntiAimJitterThreshold=v end, "Flips.")
    makeSlider(OptionsScroll, "Desync Dot", -1.0, 0.0, Config.AntiAimDesyncDot, 0.1, function(v) Config.AntiAimDesyncDot=v end, "Dot.")

    makeSectionHeader(OptionsScroll, "Anti-Flycar Kill", "Tue les flycars.")
    makeToggleRow(OptionsScroll, "Enable Anti-Flycar", Config.AntiFlycarEnabled, function(v) Config.AntiFlycarEnabled=v end, "Active.")
    makeToggleRow(OptionsScroll, "Kill Driver", Config.AntiFlycarKillDriver, function(v) Config.AntiFlycarKillDriver=v end, "Tue conducteur.")
    makeToggleRow(OptionsScroll, "Delete Vehicle", Config.AntiFlycarDeleteCar, function(v) Config.AntiFlycarDeleteCar=v end, "Détruit véhicule.")
    makeSlider(OptionsScroll, "Detection Range", 100, 5000, Config.AntiFlycarRange, 100, function(v) Config.AntiFlycarRange=v end, "Distance.")
    makeToggleRow(OptionsScroll, "Notify", Config.AntiFlycarNotify, function(v) Config.AntiFlycarNotify=v end, "Log.")
    makeToggleRow(OptionsScroll, "Ignore Whitelist", Config.AntiFlycarIgnoreWhitelist, function(v) Config.AntiFlycarIgnoreWhitelist=v end, "Ignore whitelist.")

    makeSectionHeader(OptionsScroll, "Anti-Joueur", "Protections.")
    makeToggleRow(OptionsScroll, "Anti-AFK", Config.AntiAFK, function(v) Config.AntiAFK=v end, "AFK.")
    makeToggleRow(OptionsScroll, "Anti-Kick", Config.AntiKick, function(v) Config.AntiKick=v end, "Kick.")
    makeToggleRow(OptionsScroll, "Anti-Arrest", Config.AntiArrest, function(v) Config.AntiArrest=v end, "Arrest.")
    makeToggleRow(OptionsScroll, "Anti-Knock", Config.AntiKnock, function(v) Config.AntiKnock=v end, "Knock.")
    makeToggleRow(OptionsScroll, "Anti-Slow", Config.AntiSlow, function(v) Config.AntiSlow=v end, "Slow.")
    makeToggleRow(OptionsScroll, "Anti-Ragdoll", Config.AntiRagdoll, function(v) Config.AntiRagdoll=v end, "Ragdoll.")

    makeSectionHeader(OptionsScroll, "Anti-Exploit", "Défense.")
    makeToggleRow(OptionsScroll, "Anti-God", Config.AntiGod, function(v) Config.AntiGod=v end, "Force HP=100.")
    makeToggleRow(OptionsScroll, "Anti-Speed", Config.AntiSpeed, function(v) Config.AntiSpeed=v end, "Détecte speed.")
    makeSlider(OptionsScroll, "Anti-Speed Max", 20, 300, Config.AntiSpeedMax, 4, function(v) Config.AntiSpeedMax=v end, "Vitesse max.")
    makeToggleRow(OptionsScroll, "Anti-FlyChar", Config.AntiFlyChar, function(v) Config.AntiFlyChar=v end, "Détecte fly.")
    makeSlider(OptionsScroll, "Anti-Fly-Char Y", 5, 200, Config.AntiFlyCharY, 5, function(v) Config.AntiFlyCharY=v end, "Y-vel.")

    makeSectionHeader(OptionsScroll, "Info", "Actions.")
    makeButtonRow(OptionsScroll, "Scan Anti-Aim Now", function()
        if not Config.AntiAimDetectEnabled then Config.AntiAimDetectEnabled = true end
        antiAimState.lastScan = 0; detectAntiAim()
    end, "Scan.")
    makeButtonRow(OptionsScroll, "Scan Flycars Now", function()
        if not Config.AntiFlycarEnabled then Config.AntiFlycarEnabled = true end
        antiState.lastScan = 0; checkAntiFlycar()
    end, "Scan.")
end

local function buildFreecamTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Freecam", "Caméra libre + kill.")
    makeToggleRow(OptionsScroll, "Enable Freecam", Config.FreecamEnabled, function(v)
        Config.FreecamEnabled = v
        if v then startFreecam() else stopFreecam() end
    end, "Active.")
    makeKeybindRow(OptionsScroll, "Toggle Key", Config.FreecamToggleKey, "freecam_toggle", "Toggle.")
    makeSlider(OptionsScroll, "Camera Speed", 10, 500, Config.FreecamSpeed, 10, function(v) Config.FreecamSpeed=v end, "Vitesse.")
    makeToggleRow(OptionsScroll, "Kill Enabled", Config.FreecamKillEnabled, function(v) Config.FreecamKillEnabled=v end, "Autorise kill.")
    makeKeybindRow(OptionsScroll, "Kill Key", Config.FreecamKillKey, "freecam_kill", "Kill.")
    makeSectionHeader(OptionsScroll, "Contrôles", "Actions.")
    makeButtonRow(OptionsScroll, "Start Freecam", function() startFreecam() end, "Démarre.")
    makeButtonRow(OptionsScroll, "Stop Freecam", function() stopFreecam() end, "Arrête.")
end

local function buildShopTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Shop ESP", "Objets magasin + rareté.")
    makeToggleRow(OptionsScroll, "Enable Shop ESP", Config.ShopESPEnabled, function(v) Config.ShopESPEnabled=v end, "Active.")
    makeToggleRow(OptionsScroll, "Show Rarity", Config.ShopESPShowRarity, function(v) Config.ShopESPShowRarity=v end, "Rareté.")
    makeToggleRow(OptionsScroll, "Show Name", Config.ShopESPShowName, function(v) Config.ShopESPShowName=v end, "Nom.")
    makeToggleRow(OptionsScroll, "Ignore Common", Config.ShopESPIgnoreCommon, function(v) Config.ShopESPIgnoreCommon=v end, "Cache common.")
    makeSlider(OptionsScroll, "Scan Range", 50, 2000, Config.ShopESPRange, 50, function(v) Config.ShopESPRange=v end, "Distance.")
    makeSectionHeader(OptionsScroll, "Détails", "Info.")
    makeButtonRow(OptionsScroll, "Scan Now", function()
        if not Config.ShopESPEnabled then Config.ShopESPEnabled = true end
        shopState.lastScan = 0; scanShopItems()
    end, "Force scan.")
end

local function buildFakeLagTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Fake Lag", "Simule lag.")
    makeToggleRow(OptionsScroll, "Enable Fake Lag", Config.FakeLagEnabled, function(v)
        Config.FakeLagEnabled = v
        if v then installFakeLag() else uninstallFakeLag() end
    end, "Active.")
    makeSlider(OptionsScroll, "Delay (ms)", 50, 2000, Config.FakeLagMs, 50, function(v) Config.FakeLagMs = v end, "Délai.", "ms")
    makeKeybindRow(OptionsScroll, "Fake Lag Key", Config.FakeLagKey, "fakelag", "Hold.")
end

local function buildWeaponSkinTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Weapon Skin", "Couleur des armes.")
    makeToggleRow(OptionsScroll, "Enable Weapon Skin", Config.WeaponSkinEnabled, function(v)
        Config.WeaponSkinEnabled = v
        if v then enableWeaponSkinHooks(); applyWeaponSkin()
        else clearWeaponSkin(); disableWeaponSkinHooks() end
    end, "Active.")
    makeColorPicker(OptionsScroll, Config.WeaponSkinColor, function(col)
        Config.WeaponSkinColor = col
        if Config.WeaponSkinEnabled then clearWeaponSkin(); applyWeaponSkin() end
    end, "Couleur.")
end

local function buildNameSpoofTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Name Spoof", "Cache ton nom.")
    makeTextInput(OptionsScroll, "Spoofed Name", Config.NameSpoofDisplay, "Guest_1337", function(v)
        Config.NameSpoofDisplay = v
    end, "Faux nom.")
    makeButtonRow(OptionsScroll, "Enable Name Spoof", function()
        Config.NameSpoofEnabled = true; clearNameSpoof(); applyNameSpoof()
    end, "Active.")
    makeButtonRow(OptionsScroll, "Disable Name Spoof", function()
        Config.NameSpoofEnabled = false; clearNameSpoof()
    end, "Désactive.")
    makeButtonRow(OptionsScroll, "Reapply", function()
        if Config.NameSpoofEnabled then clearNameSpoof(); applyNameSpoof() end
    end, "Réapplique.")
end

local function buildVillaTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Villa TP", "TP villa.")
    makeToggleRow(OptionsScroll, "Villa TP Enabled", Config.VillaTeleportEnabled, function(v) Config.VillaTeleportEnabled = v end, "Active.")
    makeKeybindRow(OptionsScroll, "Villa TP Key", Config.VillaTeleportKey, "villa_tp", "TP.")
    makeKeybindRow(OptionsScroll, "Save Villa Key", Config.VillaSaveKey, "villa_save", "Save.")
    makeButtonRow(OptionsScroll, "Save Villa Now", function()
        local root = getLocalRoot()
        if root then Config.VillaSavedPosition = root.Position end
    end, "Sauvegarde.")
    makeButtonRow(OptionsScroll, "TP Now", function() teleportToVilla() end, "TP.")

    makeSectionHeader(OptionsScroll, "Bank TP", "TP banque.")
    makeToggleRow(OptionsScroll, "Bank TP Enabled", Config.BankTPEnabled, function(v) Config.BankTPEnabled=v end, "Active.")
    makeKeybindRow(OptionsScroll, "Bank TP Key", Config.BankTPKey, "bank_tp", "TP.")
    makeButtonRow(OptionsScroll, "TP to Bank", function() teleportToBank() end, "TP.")

    makeSectionHeader(OptionsScroll, "Vehicle", "Véhicule.")
    makeToggleRow(OptionsScroll, "Enable Vehicle Spawn", Config.VehicleSpawnEnabled, function(v)
        Config.VehicleSpawnEnabled = v
        if v then spawnVehicle() end
    end, "Active spawn.")
    makeTextInput(OptionsScroll, "Vehicle Asset ID", Config.VehicleAssetId, "123456789", function(v) Config.VehicleAssetId = v end, "ID.")
    makeButtonRow(OptionsScroll, "Spawn Vehicle Now", function() spawnVehicle() end, "Spawn.")
    makeToggleRow(OptionsScroll, "Vehicle Fly", Config.VehicleFly, function(v) Config.VehicleFly=v end, "Vol.")
    makeSlider(OptionsScroll, "Fly Speed", 20, 500, Config.VehicleFlySpeed, 10, function(v) Config.VehicleFlySpeed=v end, "Vitesse.")
    makeToggleRow(OptionsScroll, "Vehicle Jump", Config.VehicleJump, function(v) Config.VehicleJump=v end, "Saut.")
    makeToggleRow(OptionsScroll, "Vehicle Shoot", Config.VehicleShoot, function(v) Config.VehicleShoot=v end, "Tir.")
end

local function buildSettingsTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Stretched Resolution", "Déforme l'aspect ratio.")
    makeToggleRow(OptionsScroll, "Enable Stretch", Config.StretchEnabled, function(v)
        Config.StretchEnabled = v
        stretchState.lastApply = 0; applyStretch()
    end, "Active le stretch.")
    makeSlider(OptionsScroll, "Stretch Ratio", 0.5, 2.0, Config.StretchRatio, 0.05, function(v)
        Config.StretchRatio = v; stretchState.lastApply = 0
    end, "0.5x = large, 1.0 = normal, 1.33 = 4:3 étiré, 2.0 = très étiré horizontalement.", "x",
    function(v) return string.format("%.2fx", v) end)
    makeDropdown(OptionsScroll, "Mode", {"Stretch","Bars"}, Config.StretchMode, function(v)
        Config.StretchMode = v; stretchState.lastApply = 0
    end, "Stretch = étire. Bars = barres noires.")
    makeSlider(OptionsScroll, "Stretch FOV", 40, 140, Config.StretchFOV, 2, function(v) Config.StretchFOV = v end, "FOV cible.")
    makeToggleRow(OptionsScroll, "Use Stretch FOV", Config.StretchUseFOV, function(v) Config.StretchUseFOV = v end, "Si OFF, garde FOV actuel.")
    makeToggleRow(OptionsScroll, "Lock FOV", Config.StretchLockFOV, function(v) Config.StretchLockFOV = v end, "Verrouille FOV.")

    makeSectionHeader(OptionsScroll, "UI", "Réglages interface.")
    makeToggleRow(OptionsScroll, "Unlock Mouse While Open", Config.UnlockMouseWhileOpen, function(v)
        Config.UnlockMouseWhileOpen = v
        setUiMouseState(v and Win and Win.Visible)
    end, "Libère le curseur sans ESC.")
    makeKeybindRow(OptionsScroll, "UI Toggle Key", Config.UIToggleKey, "ui", "Toggle menu.")
    makeToggleRow(OptionsScroll, "Tooltips", Config.TooltipsEnabled, function(v) Config.TooltipsEnabled=v end, "Infobulles ?.")
    makeSlider(OptionsScroll, "Preview Spin Speed", 0, 200, Config.PreviewSpinSpeed, 5, function(v) Config.PreviewSpinSpeed=v end, "Vitesse spin.")
end

local function switchTab(name)
    tabState.current = name
    for n, btn in pairs(tabButtons) do
        btn.TextColor3 = (n == name) and P.text or P.dim
    end
    for n, ul in pairs(tabUnderlines) do
        ul.Visible = (n == name)
    end
    if name == "Combat" then buildCombatTab()
    elseif name == "Aimbot" then buildAimbotTab()
    elseif name == "Survival" then buildSurvivalTab()
    elseif name == "Anti" then buildAntiTab()
    elseif name == "Freecam" then buildFreecamTab()
    elseif name == "Shop" then buildShopTab()
    elseif name == "Fake Lag" then buildFakeLagTab()
    elseif name == "Weapon Skin" then buildWeaponSkinTab()
    elseif name == "Name Spoof" then buildNameSpoofTab()
    elseif name == "Villa" then buildVillaTab()
    elseif name == "Settings" then buildSettingsTab()
    end
    OptionsScroll.CanvasPosition = Vector2.zero
end

for name, btn in pairs(tabButtons) do
    btn.MouseButton1Click:Connect(function() switchTab(name) end)
end

-- ========== HOOK ==========
local function isVehiclePart(part)
    if not part then return false end
    local parent = part.Parent
    local name = (part.Name .. " " .. (parent and parent.Name or "")):lower()
    if name:find("car") or name:find("vehicle") or name:find("truck")
        or name:find("bike") or name:find("heli") or name:find("boat")
        or name:find("tire") or name:find("wheel") then return true end
    if parent and (parent:FindFirstChildWhichIsA("VehicleSeat") or parent:FindFirstChild("Engine")) then return true end
    return false
end
local function isDowned(char)
    if not char then return false end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return false end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return false end
    local head = char:FindFirstChild("Head")
    if head and head.Position.Y < hrp.Position.Y - 0.4 then return true end
    local state = hum:GetState()
    if state == Enum.HumanoidStateType.Physics or state == Enum.HumanoidStateType.FallingDown then return true end
    return false
end
local hookState = { active=false, origNamecall=nil }
local function enableHook()
    if hookState.active then return end
    hookState.active = true
    pcall(function()
        hookState.origNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
            local method = getnamecallmethod()
            local args = {...}
            if Config.AntiKick and (method == "Kick" or method == "kick" or method == "KickPlayer") then
                if (typeof(self) == "Instance" and self == LocalPlayer)
                    or (typeof(args[1]) == "Instance" and args[1] == LocalPlayer) then
                    return nil
                end
            end
            local isFire = method == "Raycast" or method == "Fire" or method == "Hit"
                or method == "Shoot" or method == "FireWeapon" or method == "FireServer" or method == "Attack"
            if isFire then
                if Config.WallbangAllWalls then
                    for i = 1, #args do
                        if typeof(args[i]) == "RaycastParams" then
                            pcall(function()
                                args[i].FilterDescendantsInstances = { LocalPlayer.Character, hitboxFolder }
                                args[i].FilterType = Enum.RaycastFilterType.Blacklist
                                args[i].IgnoreWater = true
                                args[i].RespectCanCollide = false
                            end)
                        end
                    end
                end
                if Config.WallbangAllCars or Config.ShootThroughVehicles then
                    for i = 1, #args do
                        if typeof(args[i]) == "RaycastParams" then
                            pcall(function()
                                local nf = {}
                                for _, inst in ipairs(args[i].FilterDescendantsInstances) do
                                    if not isVehiclePart(inst) then table.insert(nf, inst) end
                                end
                                table.insert(nf, hitboxFolder)
                                args[i].FilterDescendantsInstances = nf
                            end)
                        end
                    end
                end
                local target, targetPart = nil, nil
                if Config.SilentAim or (Config.AimbotEnabled and Config.AimbotMode=="Silent") then
                    local cam = Workspace.CurrentCamera
                    local root = getLocalRoot()
                    if cam and root then
                        local best, bd = nil, math.huge
                        for _, plr in ipairs(Players:GetPlayers()) do
                            if not isEnemy(plr) then continue end
                            local char = plr.Character
                            if not char then continue end
                            local hrp = char:FindFirstChild("HumanoidRootPart")
                            local hum = char:FindFirstChildOfClass("Humanoid")
                            if not hrp or not hum then continue end
                            if hum.Health <= 0 and not Config.WallbangDowned then continue end
                            if isDowned(char) and not Config.WallbangDowned then continue end
                            if hum.SeatPart and not Config.HitPlayersInCars then continue end
                            local d = (hrp.Position - root.Position).Magnitude
                            if d > Config.SilentAimDistance then continue end
                            local score = d
                            if Config.PrioritizeCheaters and isCheater(plr) then
                                score = score - Config.CheaterPriorityBonus
                            end
                            if score < bd then bd = score; best = plr end
                        end
                        if best then
                            target = best
                            targetPart = best.Character:FindFirstChild("Head") or best.Character:FindFirstChild("HumanoidRootPart")
                            if isDowned(best.Character) then
                                targetPart = best.Character:FindFirstChild("Head") or best.Character:FindFirstChild("UpperTorso")
                            end
                        end
                    end
                end
                if target and targetPart then
                    local aimPos = targetPart.Position
                    if Config.AimbotPrediction then
                        local hrp = target.Character:FindFirstChild("HumanoidRootPart")
                        if hrp then aimPos = aimPos + hrp.AssemblyLinearVelocity * 0.05 end
                    end
                    for i = 1, #args do
                        if typeof(args[i]) == "Instance" and args[i]:IsA("BasePart") then
                            args[i] = targetPart; break
                        elseif typeof(args[i]) == "Vector3" then
                            args[i] = aimPos; break
                        end
                    end
                end
                return hookState.origNamecall(self, unpack(args))
            end
            return hookState.origNamecall(self, ...)
        end))
    end)
end

-- ========== ANTI LOOP ==========
local function runAntiLoop()
    local now = os.clock()
    local root = getLocalRoot()
    local hum = getLocalHum()
    if Config.AntiAFK and now - antiState.lastAFK >= 25 then
        antiState.lastAFK = now
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new(0, 0))
        end)
    end
    if Config.AntiSlow and hum then
        local targetSpeed = Config.SpeedBoostEnabled and Config.WalkSpeed or 16
        if hum.WalkSpeed > 0 and hum.WalkSpeed < targetSpeed then
            pcall(function() hum.WalkSpeed = targetSpeed end)
        end
    end
    if Config.AntiKnock and root then
        local v = root.AssemblyLinearVelocity
        local mag = math.sqrt(v.X*v.X + v.Z*v.Z)
        if mag > 80 then
            pcall(function()
                root.AssemblyLinearVelocity = Vector3.new(v.X/mag*40, v.Y, v.Z/mag*40)
            end)
        end
    end
    if Config.AntiRagdoll and hum then
        pcall(function()
            hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
            hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
            if hum.PlatformStand then hum.PlatformStand = false end
        end)
    end
    if Config.AntiArrest and hum then
        if hum:GetState() == Enum.HumanoidStateType.PlatformStanding then
            pcall(function()
                hum.PlatformStand = false
                hum:ChangeState(Enum.HumanoidStateType.Running)
            end)
        end
    end
    if Config.AntiFlycarEnabled then checkAntiFlycar() end
    if Config.AntiAimDetectEnabled then detectAntiAim() end
    if Config.HitboxBoxEnabled then updateHitboxBox() end
    if Config.OmniMoveEnabled then updateOmniMove() end
    if Config.SuperJumpEnabled or Config.SuperJumpCarEnabled then updateSuperJump() end
    if Config.CarBoostEnabled then updateCarBoost() end
    if Config.ShopESPEnabled then scanShopItems() end
end

-- ========== MAIN LOOP ==========
RunService.Heartbeat:Connect(function(dt)
    if Win and Win.Visible and Config.UnlockMouseWhileOpen and not uiInputState.draggingSlider then
        pcall(function()
            if UIS.MouseBehavior ~= Enum.MouseBehavior.Default then
                UIS.MouseBehavior = Enum.MouseBehavior.Default
            end
            if not UIS.MouseIconEnabled then
                UIS.MouseIconEnabled = true
            end
        end)
    end

    if Config.FreecamEnabled and not freecamState.active then startFreecam() end
    if not Config.FreecamEnabled and freecamState.active then stopFreecam() end
    updateFreecam(dt)

    if Config.StretchEnabled then
        local now = os.clock()
        if now - stretchState.lastApply > 0.1 then applyStretch() end
        if Config.StretchUseFOV then
            local cam = Workspace.CurrentCamera
            if cam then
                local targetFOV = Config.StretchLockFOV and Config.StretchFOV
                    or (Config.StretchFOV * (1 / math.clamp(Config.StretchRatio, 0.5, 2.0)))
                targetFOV = math.clamp(targetFOV, 20, 140)
                if math.abs(cam.FieldOfView - targetFOV) > 0.5 then
                    cam.FieldOfView = targetFOV
                end
            end
        end
    elseif stretchState.active then
        applyStretch()
    end

    if Config.SpeedBoostEnabled or Config.JumpBoostEnabled or Config.NoRagdoll then
        local hum = getLocalHum()
        if hum then
            if Config.SpeedBoostEnabled then hum.WalkSpeed = Config.WalkSpeed end
            if Config.JumpBoostEnabled then hum.JumpPower = Config.JumpPower; hum.UseJumpPower = true end
            if Config.NoRagdoll then
                pcall(function()
                    hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
                    hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                end)
            end
        end
    end
    if Config.FreezeAuraEnabled then
        local root = getLocalRoot()
        if root then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr == LocalPlayer or isWhitelisted(plr) then continue end
                local char = plr.Character
                if not char then continue end
                local hrp = char:FindFirstChild("HumanoidRootPart")
                local hum = char:FindFirstChildOfClass("Humanoid")
                if not hrp or not hum or hum.Health <= 0 then continue end
                if (hrp.Position - root.Position).Magnitude <= Config.FreezeAuraRadius then
                    if not freezeState.frozen[plr] then
                        freezeState.frozen[plr] = { hrp=hrp, hum=hum,
                            origWalk=hum.WalkSpeed, origJump=hum.JumpPower, origPlatform=hum.PlatformStand }
                    end
                    pcall(function()
                        hrp.Anchored = true
                        hum.WalkSpeed = 0
                        hum.PlatformStand = true
                    end)
                end
            end
            for plr, rec in pairs(freezeState.frozen) do
                local char = plr.Character
                if not char then freezeState.frozen[plr] = nil
                else
                    local hrp = char:FindFirstChild("HumanoidRootPart")
                    if hrp and (hrp.Position - root.Position).Magnitude > Config.FreezeAuraRadius then
                        pcall(function()
                            hrp.Anchored = false
                            if rec.hum then
                                rec.hum.WalkSpeed = rec.origWalk
                                rec.hum.JumpPower = rec.origJump
                                rec.hum.PlatformStand = rec.origPlatform
                            end
                        end)
                        freezeState.frozen[plr] = nil
                    end
                end
            end
        end
    end
    if Config.VehicleFly then
        local hum = getLocalHum()
        if hum and hum.SeatPart then
            local vehicle = hum.SeatPart.Parent
            local root = vehicle and (vehicle:FindFirstChild("HumanoidRootPart") or vehicle.PrimaryPart)
            if root then
                if not root:FindFirstChild("VSuiteBV") then
                    local bv = Instance.new("BodyVelocity")
                    bv.Name = "VSuiteBV"
                    bv.MaxForce = Vector3.new(1e5,1e5,1e5)
                    bv.Velocity = Vector3.zero
                    bv.Parent = root
                end
                local bv = root:FindFirstChild("VSuiteBV")
                if bv then
                    local cam = Workspace.CurrentCamera
                    if cam then
                        local move = Vector3.zero
                        if UIS:IsKeyDown(Enum.KeyCode.W) then move += cam.CFrame.LookVector end
                        if UIS:IsKeyDown(Enum.KeyCode.S) then move -= cam.CFrame.LookVector end
                        if UIS:IsKeyDown(Enum.KeyCode.A) then move -= cam.CFrame.RightVector end
                        if UIS:IsKeyDown(Enum.KeyCode.D) then move += cam.CFrame.RightVector end
                        if UIS:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.new(0,1,0) end
                        if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then move -= Vector3.new(0,1,0) end
                        bv.Velocity = (move.Magnitude > 0) and (move.Unit * Config.VehicleFlySpeed) or Vector3.zero
                    end
                end
            end
        end
    end
    if Config.WeaponSkinEnabled then
        local now = os.clock()
        if now - weaponSkinState.lastApply > 0.5 then
            weaponSkinState.lastApply = now
            applyWeaponSkin()
        end
    end
    runAntiLoop()
    local s = "V-Suite v6.1"
    if Config.AimbotEnabled then s = s.." | AIM" end
    if Config.SilentAim then s = s.." | SILENT" end
    if Config.Ragebot then s = s.." | RAGE" end
    if Config.FakeLagEnabled then s = s.." | FL" end
    if Config.WeaponSkinEnabled then s = s.." | SKIN" end
    if Config.NameSpoofEnabled then s = s.." | SPOOF" end
    if Config.InvisibleEnabled then s = s.." | INVIS" end
    if Config.VillaTeleportEnabled then s = s.." | VILLA" end
    if Config.AntiFlycarEnabled then s = s.." | ANTIFLY:"..tostring(antiState.flycarLog) end
    if Config.AntiAimDetectEnabled then s = s.." | AA:"..tostring(antiAimState.log) end
    if Config.HitboxBoxEnabled then s = s.." | BOX:"..tostring(hitboxState.damageLog) end
    if Config.PrioritizeCheaters then s = s.." | CH:"..tostring(cheaterState.log) end
    if Config.OmniMoveEnabled then s = s.." | OMNI" end
    if Config.FreecamEnabled then s = s.." | FC" end
    if Config.ShopESPEnabled then s = s.." | SHOP:"..tostring(shopState.lastCount) end
    if Config.StretchEnabled then s = s.." | STR:"..string.format("%.2fx", Config.StretchRatio) end
    if Config.Wallbang then s = s.." | WB" end
    StatusLbl.Text = s
end)

-- ========== INIT ==========
task.wait(0.1)
switchTab("Combat")
setWinVisible(true)
enableHook()

warn("[V-Suite v6.1] Loaded — UI interactive without ESC.")
