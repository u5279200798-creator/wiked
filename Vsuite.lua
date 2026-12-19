-- ROB-RUSH // V-Suite v6.1 (refonte complète)
-- Hitbox Box simplifié : Enable + Size uniquement

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local UIS = game:GetService("UserInputService")
local StarterGui = game:GetService("StarterGui")
local TextChatService = game:GetService("TextChatService")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = Players.LocalPlayer

local P = {
    bg = Color3.fromRGB(20, 20, 24),
    panel = Color3.fromRGB(26, 26, 32),
    row = Color3.fromRGB(30, 30, 38),
    border = Color3.fromRGB(46, 46, 56),
    accent = Color3.fromRGB(139, 127, 245),
    text = Color3.fromRGB(228, 228, 235),
    dim = Color3.fromRGB(130, 130, 145),
    off = Color3.fromRGB(45, 45, 55),
}

local function corner(o, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r or 8)
    c.Parent = o
    return c
end

local function stroke(o, c, t)
    local s = Instance.new("UIStroke")
    s.Color = c or P.border
    s.Thickness = t or 1
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    s.Parent = o
    return s
end

local function getPlayerGui()
    return LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui")
end

local function getLocalChar() return LocalPlayer.Character end
local function getLocalRoot()
    local c = getLocalChar()
    return c and c:FindFirstChild("HumanoidRootPart") or nil
end
local function getLocalHum()
    local c = getLocalChar()
    return c and c:FindFirstChildOfClass("Humanoid") or nil
end

-- ========== CONFIG ==========
local Config = {
    PreviewAutoSpin = true, PreviewSpinSpeed = 45,
    Wallbang = false, WallbangAllWalls = false, WallbangAllCars = false,
    WallbangDowned = false, WallbangForceTarget = false,
    SilentAim = false, SilentAimDistance = 500, SilentAimFOV = 80,
    SilentAimTeamCheck = true, Ragebot = false, RagebotFOV = 60,
    RagebotRange = 300, RagebotAutoFire = true,
    RapidFire = false, RapidFireInterval = 0.02, NoReload = false,
    NoSpread = false, NoRecoil = false, FullAuto = false,
    InstantEquip = false, InstantHit = false, ShootThroughVehicles = false,
    HitPlayersInCars = false, FasterReload = false, FasterReloadMult = 8,
    NoEquipDelay = false, BulletTracers = false, Hitmarkers = false,
    AutoTrigger = false, TriggerbotFOV = 40, DamageMultiplier = 1,
    HeadDownKill = false,
    AimbotEnabled = false, AimbotMode = "Silent", AimbotKey = Enum.KeyCode.E,
    AimbotKeyMode = "Hold", AimbotFOV = 100, AimbotMaxDistance = 500,
    AimbotPriority = "Crosshair", AimbotBone = "Head", AimbotSmooth = 0,
    AimbotHitChance = 100, AimbotHumanize = false, AimbotPrediction = false,
    AimbotPredictionValue = 0.15, AimbotCircleFOV = true,
    GodMode = false, Noclip = false, NoclipSpeed = 60,
    SpeedBoostEnabled = false, WalkSpeed = 16, JumpBoostEnabled = false,
    JumpPower = 50, Spinbot = false, SpinbotSpeed = 20, NoRagdoll = false,
    InvisibleEnabled = false, InvisibleHideAccessories = true,
    InvisibleBlockOtherESP = true, InvisibleHideName = true, InvisibleOpacity = 1,
    FreezeAuraEnabled = false, FreezeAuraRadius = 25,
    VehicleFly = false, VehicleFlySpeed = 150, VehicleJump = false,
    VehicleJumpPower = 90, VehicleShoot = false, RainbowCar = false,
    VehicleSpawnEnabled = false, VehicleAssetId = "",
    InstantEnterExit = false, NitroJumpKey = Enum.KeyCode.N,
    VillaTeleportEnabled = false, VillaTeleportKey = Enum.KeyCode.H,
    VillaSaveKey = Enum.KeyCode.J, VillaSavedPosition = nil,
    BankTPEnabled = false, BankTPKey = Enum.KeyCode.B, BankPosition = nil,
    FakeLagEnabled = false, FakeLagMs = 350, FakeLagKey = Enum.KeyCode.L,
    FakeLagMode = "Hold",
    WeaponSkinEnabled = false, WeaponSkinColor = Color3.fromRGB(139, 127, 245),
    NameSpoofEnabled = false, NameSpoofDisplay = "Guest_1337",
    UIToggleKey = Enum.KeyCode.Insert, TooltipsEnabled = true,

    AntiFlycarEnabled = false, AntiFlycarKillDriver = true,
    AntiFlycarDeleteCar = false, AntiFlycarRange = 2000,
    AntiFlycarNotify = true, AntiFlycarIgnoreWhitelist = false,
    AntiAFK = true, AntiKick = true, AntiArrest = true, AntiKnock = true,
    AntiSlow = true, AntiRagdoll = true, AntiGod = false,
    AntiSpeed = false, AntiSpeedMax = 32,
    AntiFlyChar = false, AntiFlyCharY = 10,

    AntiAimDetectEnabled = false, AntiAimDetectRange = 500,
    AntiAimDetectInterval = 0.25, AntiAimSpinThreshold = 360,
    AntiAimHeadSnapThreshold = 720, AntiAimJitterThreshold = 4,
    AntiAimDesyncDot = -0.5, AntiAimDetectESP = true,
    AntiAimDetectNotify = true, AntiAimDetectKill = false,
    AntiAimDetectIgnoreWhitelist = false,

    HitboxBoxEnabled = false,
    HitboxBoxSize = 10,

    PrioritizeCheaters = false, CheaterPriorityBonus = 200,
    OmniMoveEnabled = false, OmniMoveSpeed = 16,
    SuperJumpEnabled = false, SuperJumpPower = 200,
    SuperJumpCarEnabled = false, SuperJumpCarPower = 150,
    SuperJumpCooldown = 0.5,
    FreecamEnabled = false, FreecamSpeed = 60,
    FreecamKillEnabled = true, FreecamKillKey = Enum.KeyCode.X,
    FreecamToggleKey = Enum.KeyCode.F,
    CarBoostEnabled = false, CarBoostPower = 15000,
    CarBoostKey = Enum.KeyCode.Q,
    ShopESPEnabled = false, ShopESPRange = 500,
    ShopESPShowRarity = true, ShopESPShowName = true,
    ShopESPShowValue = false, ShopESPNotify = false,
    ShopESPIgnoreCommon = false,
    StretchEnabled = false, StretchRatio = 1.33, StretchMode = "Stretch",
    StretchFOV = 100, StretchUseFOV = true, StretchLockFOV = true,
}

local HITBOX_DAMAGE = 10
local HITBOX_INTERVAL = 0.1
local HITBOX_RANGE = 500
local HITBOX_TRANSPARENCY = 0.6
local HITBOX_ONLY_INSIDE = true
local HITBOX_FOLLOW = true
local HITBOX_IGNORE_WHITELIST = true

-- ========== STATE ==========
local espFolder = Instance.new("Folder"); espFolder.Name = "VSuiteESP"; espFolder.Parent = Workspace
local hitboxFolder = Instance.new("Folder"); hitboxFolder.Name = "VSuiteHitbox"; hitboxFolder.Parent = Workspace
local Win, OptionsScroll, StatusLbl
local tabButtons, tabUnderlines, tabConns = {}, {}, {}
local tabState = { current = "Combat" }
local aimState = { holding = false, toggled = false }
local godConn, noclipConn
local freezeState = { frozen = {} }
local whitelist, whitelistNames = {}, {}
local weaponSkinState = { origData = {}, charConn = nil, childConn = nil, lastApply = 0 }
local nameSpoofState = { active = false, chatConn = nil, customListGui = nil, customListRebuild = nil, loopTask = nil }
local invisibleState = { origTransp = {}, origNameDisplay = nil, charConn = nil, active = false }
local fakeLagState = { holding = false, toggled = false, burstUntil = 0, lastBurst = 0 }
local villaState = { bindingMode = nil, lastTeleport = 0 }
local bankState = { lastTP = 0 }
local vehicleSpawnState = { lastSpawn = 0 }
local antiState = { lastAFK = 0, lastScan = 0, killed = {}, flycarLog = 0 }
local antiAimState = { lastScan = 0, players = {}, killed = {}, notified = {}, log = 0, cleanupAccum = 0 }
local cheaterState = { detected = {}, log = 0 }
local omniState = { origAutoRotate = nil }
local superJumpState = { lastPlayer = 0, lastCar = 0 }
local freecamState = { active = false, cf = nil, lastKill = 0 }
local carBoostState = { lastBoost = 0 }
local shopState = { lastScan = 0, espRefs = {}, lastCount = 0 }
local stretchState = { active = false, origFOV = nil, gui = nil, leftBar = nil, rightBar = nil, lastApply = 0 }
local hitboxState = { boxes = {}, damageLog = 0, lastCleanup = 0 }
local uiNavState = {
    selectedIndex = 1,
    prevMouseBehavior = nil,
    prevMouseIconEnabled = nil,
    modalGuard = nil,
    rows = {},
}

local function clearTabConns()
    for _, conn in ipairs(tabConns) do
        if conn.Connected then conn:Disconnect() end
    end
    table.clear(tabConns)
end

-- ========== TOOLTIP ==========
local ttGui, ttFrame, ttLabel
local function hideTT() if ttFrame then ttFrame.Visible = false end end

local function ensureTT()
    if ttGui and ttGui.Parent then return end
    ttGui = Instance.new("ScreenGui")
    ttGui.Name = "VSuiteTT"; ttGui.IgnoreGuiInset = true
    ttGui.ResetOnSpawn = false; ttGui.DisplayOrder = 20
    ttGui.Parent = getPlayerGui()
    ttFrame = Instance.new("Frame")
    ttFrame.Size = UDim2.fromOffset(240, 50)
    ttFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    ttFrame.BorderSizePixel = 0; ttFrame.Visible = false; ttFrame.ZIndex = 100
    ttFrame.Parent = ttGui
    corner(ttFrame, 6); stroke(ttFrame, P.accent, 1)
    ttLabel = Instance.new("TextLabel")
    ttLabel.Size = UDim2.new(1, -16, 1, -12); ttLabel.Position = UDim2.fromOffset(8, 6)
    ttLabel.BackgroundTransparency = 1; ttLabel.TextColor3 = P.text
    ttLabel.TextSize = 11; ttLabel.Font = Enum.Font.Gotham
    ttLabel.TextWrapped = true; ttLabel.TextXAlignment = Enum.TextXAlignment.Left
    ttLabel.TextYAlignment = Enum.TextYAlignment.Top; ttLabel.Text = ""
    ttLabel.Parent = ttFrame
end

local function showTT(text)
    if not Config.TooltipsEnabled then return end
    ensureTT()
    ttLabel.Text = text
    local lines = math.max(1, math.ceil(#text / 32))
    ttFrame.Size = UDim2.fromOffset(240, 14 + lines * 14)
    local mp = UIS:GetMouseLocation()
    local x = mp.X + 14
    local y = mp.Y + 14
    if x + 240 > ttGui.AbsoluteSize.X then x = mp.X - 254 end
    if y + ttFrame.Size.Y.Offset > ttGui.AbsoluteSize.Y then y = mp.Y - ttFrame.Size.Y.Offset - 10 end
    ttFrame.Position = UDim2.fromOffset(math.max(0, x), math.max(0, y))
    ttFrame.Visible = true
end

local function attachTT(row, desc)
    if not desc then return end
    local q = Instance.new("TextLabel")
    q.Text = "?"; q.TextColor3 = P.dim; q.TextSize = 11; q.Font = Enum.Font.GothamBold
    q.BackgroundColor3 = Color3.fromRGB(40, 40, 50); q.BorderSizePixel = 0
    q.Size = UDim2.fromOffset(14, 14); q.Position = UDim2.new(1, -20, 0, 4)
    q.TextXAlignment = Enum.TextXAlignment.Center; q.TextYAlignment = Enum.TextYAlignment.Center
    q.ZIndex = 5; q.Parent = row; corner(q, 7)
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
    if plr == LocalPlayer or isWhitelisted(plr) then return false end
    if Config.SilentAimTeamCheck and plr.Team and LocalPlayer.Team and plr.Team == LocalPlayer.Team then return false end
    return true
end

local function isCheater(plr)
    if not plr then return false end
    local t = cheaterState.detected[plr.UserId]
    return t ~= nil and (os.clock() - t) < 30
end

local function markCheater(plr)
    if not plr then return end
    if not cheaterState.detected[plr.UserId] then cheaterState.log += 1 end
    cheaterState.detected[plr.UserId] = os.clock()
end

-- ========== HITBOX BOX ==========
local function destroyHitboxBox(plr)
    local box = hitboxState.boxes[plr]
    if box and box.part then pcall(function() box.part:Destroy() end) end
    hitboxState.boxes[plr] = nil
end

local function clearAllHitboxBoxes()
    for plr in pairs(hitboxState.boxes) do destroyHitboxBox(plr) end
end

local function createHitboxBox(plr, hrp)
    local part = Instance.new("Part")
    part.Name = "VSuiteHitbox_" .. plr.Name
    part.Size = Vector3.one * Config.HitboxBoxSize
    part.Anchored = true; part.CanCollide = false; part.CanTouch = false; part.CanQuery = false
    part.Material = Enum.Material.Neon; part.Color = Color3.fromRGB(255, 40, 40)
    part.Transparency = HITBOX_TRANSPARENCY; part.CastShadow = false
    part.Parent = hitboxFolder; part.CFrame = CFrame.new(hrp.Position)
    return part
end

local function isPointInBox(point, boxCFrame, boxSize)
    local localPt = boxCFrame:PointToObjectSpace(point)
    local half = boxSize * 0.5
    return math.abs(localPt.X) <= half.X and math.abs(localPt.Y) <= half.Y and math.abs(localPt.Z) <= half.Z
end

local function damageTarget(hum, box)
    if not hum or hum.Health <= 0 then return end
    local now = os.clock()
    if (now - box.lastDamage) < HITBOX_INTERVAL then return end
    box.lastDamage = now
    pcall(function()
        hum:TakeDamage(HITBOX_DAMAGE)
        if hum.Health > 0 then hum.Health = math.max(0, hum.Health - HITBOX_DAMAGE) end
    end)
    hitboxState.damageLog += 1
end

local function updateHitboxBox()
    if not Config.HitboxBoxEnabled then clearAllHitboxBoxes(); return end
    local localRoot = getLocalRoot()
    if not localRoot then clearAllHitboxBoxes(); return end
    local myPos, now = localRoot.Position, os.clock()
    local targetSize = Vector3.one * Config.HitboxBoxSize

    if (now - hitboxState.lastCleanup) > 2 then
        hitboxState.lastCleanup = now
        for plr in pairs(hitboxState.boxes) do
            if not plr.Parent then destroyHitboxBox(plr) end
        end
    end

    for _, plr in ipairs(Players:GetPlayers()) do
        if plr == LocalPlayer or (HITBOX_IGNORE_WHITELIST and isWhitelisted(plr)) then
            destroyHitboxBox(plr); continue
        end
        local char = plr.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum or hum.Health <= 0 or (hrp.Position - myPos).Magnitude > HITBOX_RANGE then
            destroyHitboxBox(plr); continue
        end
        local box = hitboxState.boxes[plr]
        if not box or not box.part or not box.part.Parent then
            box = { part = createHitboxBox(plr, hrp), lastDamage = 0 }
            hitboxState.boxes[plr] = box
        else
            box.part.Size = targetSize; box.part.Transparency = HITBOX_TRANSPARENCY
        end
        if HITBOX_FOLLOW then box.part.CFrame = CFrame.new(hrp.Position) end
        local inside = isPointInBox(myPos, box.part.CFrame, box.part.Size)
        if not HITBOX_ONLY_INSIDE or inside then damageTarget(hum, box) end
    end
end

-- ========== STRETCHED RESOLUTION ==========
local function ensureStretchGui()
    if stretchState.gui and stretchState.gui.Parent then return end
    local sg = Instance.new("ScreenGui")
    sg.Name = "VSuiteStretch"; sg.IgnoreGuiInset = true
    sg.ResetOnSpawn = false; sg.DisplayOrder = 9
    sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    sg.Parent = getPlayerGui()
    local function makeBar()
        local f = Instance.new("Frame")
        f.BackgroundColor3 = Color3.new(0, 0, 0); f.BorderSizePixel = 0
        f.Visible = false; f.ZIndex = 50; f.Parent = sg
        return f
    end
    stretchState.leftBar = makeBar(); stretchState.rightBar = makeBar(); stretchState.gui = sg
end

local function applyStretch()
    local cam = Workspace.CurrentCamera
    if not cam then return end
    if not Config.StretchEnabled then
        if stretchState.active then
            if stretchState.origFOV then pcall(function() cam.FieldOfView = stretchState.origFOV end) end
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
        local ratio = math.clamp(Config.StretchRatio, 0.5, 2.0)
        local targetFOV = Config.StretchLockFOV and Config.StretchFOV or (Config.StretchFOV / ratio)
        cam.FieldOfView = math.clamp(targetFOV, 20, 140)
    end
    ensureStretchGui()
    local vs = cam.ViewportSize
    if Config.StretchMode == "Bars" then
        local ratio = math.clamp(Config.StretchRatio, 0.5, 2.0)
        local barW = math.max(0, (vs.X - (vs.Y * ratio)) * 0.5)
        local show = barW > 0
        stretchState.leftBar.Visible = show; stretchState.rightBar.Visible = show
        if show then
            stretchState.leftBar.Size = UDim2.fromOffset(barW, vs.Y); stretchState.leftBar.Position = UDim2.fromOffset(0, 0)
            stretchState.rightBar.Size = UDim2.fromOffset(barW, vs.Y); stretchState.rightBar.Position = UDim2.new(1, -barW, 0, 0)
        end
    else
        stretchState.leftBar.Visible = false; stretchState.rightBar.Visible = false
    end
    stretchState.lastApply = os.clock()
end

-- ========== ANTI-FLYCAR & ANTI-AIM ==========
local FLYCAR_MARKERS = {
    "BodyVelocity", "BodyGyro", "BodyPosition", "BodyForce", "BodyThrust", "BodyAngularVelocity",
    "VectorForce", "LineForce", "Torque", "AlignPosition", "AlignOrientation",
    "AngularVelocity", "LinearVelocity", "RocketPropulsion",
}

local function vehicleHasFlyMarker(vehicle)
    if not vehicle then return false end
    for _, m in ipairs(FLYCAR_MARKERS) do
        local found = vehicle:FindFirstChildWhichIsA(m, true)
        if found then
            if found:IsA("BodyVelocity") or found:IsA("BodyGyro") then
                local mf = found.MaxForce
                if mf and (mf.X > 1e4 or mf.Y > 1e4 or mf.Z > 1e4) then return true end
            else
                return true
            end
        end
    end
    return false
end

local function vehicleIsFlying(vehicle)
    local root = vehicle and (vehicle:FindFirstChild("HumanoidRootPart", true) or vehicle.PrimaryPart)
    if not root then return false end
    local v = root.AssemblyLinearVelocity
    local absY = math.abs(v.Y)
    local absXZ = math.sqrt(v.X * v.X + v.Z * v.Z)
    return (absY > 30 and absXZ > 20) or absY > 80
end

local function getVehicleOfPlayer(plr)
    local hum = plr and plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
    if not hum or not hum.SeatPart then return nil, nil end
    local vehicle = hum.SeatPart.Parent
    if vehicle and not vehicle:IsA("Model") and vehicle.Parent and vehicle.Parent:IsA("Model") then
        vehicle = vehicle.Parent
    end
    return vehicle, hum
end

local function killCharacter(hum)
    if not hum then return end
    pcall(function() hum:TakeDamage(99999); hum.Health = 0 end)
end

local function checkAntiFlycar()
    if not Config.AntiFlycarEnabled then return end
    local root = getLocalRoot()
    local now = os.clock()
    if not root or (now - antiState.lastScan) < 0.4 then return end
    antiState.lastScan = now
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr == LocalPlayer or (Config.AntiFlycarIgnoreWhitelist and isWhitelisted(plr)) then continue end
        local vehicle, hum = getVehicleOfPlayer(plr)
        if not vehicle or not hum then continue end
        local vr = vehicle:FindFirstChild("HumanoidRootPart", true) or vehicle.PrimaryPart
        local dist = vr and (vr.Position - root.Position).Magnitude or 0
        if dist <= Config.AntiFlycarRange and (vehicleHasFlyMarker(vehicle) or vehicle:FindFirstChild("VSuiteBV", true) or vehicleIsFlying(vehicle)) then
            local key = plr.UserId
            if not antiState.killed[key] or (now - antiState.killed[key]) > 1 then
                antiState.killed[key] = now; antiState.flycarLog += 1; markCheater(plr)
                if Config.AntiFlycarKillDriver then killCharacter(hum) end
                if Config.AntiFlycarDeleteCar then pcall(function() vehicle:Destroy() end) end
            end
        end
    end
end

local function angleBetween(v1, v2)
    local mag = v1.Magnitude * v2.Magnitude
    if mag < 1e-6 then return 0 end
    return math.deg(math.acos(math.clamp(v1:Dot(v2) / mag, -1, 1)))
end

local function createAntiAimESP(hrp)
    local bg = Instance.new("BillboardGui")
    bg.Adornee = hrp; bg.Size = UDim2.fromOffset(200, 36); bg.StudsOffset = Vector3.new(0, 4, 0)
    bg.AlwaysOnTop = true; bg.Parent = espFolder
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.fromScale(1, 1); lbl.BackgroundTransparency = 1; lbl.TextColor3 = Color3.fromRGB(255, 80, 80)
    lbl.TextSize = 14; lbl.Font = Enum.Font.GothamBold; lbl.TextStrokeTransparency = 0.5; lbl.Parent = bg
    return { bg = bg, lbl = lbl }
end

local function destroyAntiAimESP(state)
    if state and state.espInst then pcall(function() state.espInst.bg:Destroy() end); state.espInst = nil end
end

local function detectAntiAim()
    if not Config.AntiAimDetectEnabled then return end
    local now = os.clock()
    if (now - antiAimState.lastScan) < Config.AntiAimDetectInterval then return end
    antiAimState.lastScan = now
    local root = getLocalRoot()
    if not root then return end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr == LocalPlayer or (Config.AntiAimDetectIgnoreWhitelist and isWhitelisted(plr)) then continue end
        local char = plr.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum or hum.Health <= 0 or (hrp.Position - root.Position).Magnitude > Config.AntiAimDetectRange then
            local st = antiAimState.players[plr]
            if st then destroyAntiAimESP(st); antiAimState.players[plr] = nil end
            continue
        end
        pcall(function()
            local state = antiAimState.players[plr]
            if not state then
                antiAimState.players[plr] = { lastLook = hrp.CFrame.LookVector, lastTime = now, spinAccum = 0, jitterAccum = 0, lastSign = 0, flags = {} }
                return
            end
            local dt = now - state.lastTime
            if dt < 0.02 then return end
            state.lastTime = now
            local currentLook = hrp.CFrame.LookVector
            local ang = angleBetween(currentLook, state.lastLook)
            if (ang / dt) > Config.AntiAimSpinThreshold then
                state.spinAccum += ang
                if state.spinAccum > 720 then state.flags.spin = now; state.spinAccum = 0 end
            else
                state.spinAccum = math.max(state.spinAccum - 15, 0)
            end
            local sign = state.lastLook:Cross(currentLook).Y > 0 and 1 or -1
            if ang > 20 and state.lastSign ~= 0 and sign ~= state.lastSign then
                state.jitterAccum += 1
                if state.jitterAccum >= Config.AntiAimJitterThreshold then state.flags.jitter = now; state.jitterAccum = 0 end
            elseif ang < 5 then
                state.jitterAccum = math.max(state.jitterAccum - 1, 0)
            end
            state.lastSign = sign
            state.lastLook = currentLook
        end)
        local state = antiAimState.players[plr]
        if state then
            local reasons = {}
            for name, t in pairs(state.flags) do if (now - t) < 1.0 then table.insert(reasons, name) end end
            if #reasons > 0 then
                markCheater(plr)
                if Config.AntiAimDetectESP then
                    state.espInst = state.espInst or createAntiAimESP(hrp)
                    state.espInst.lbl.Text = "CHEATER: " .. table.concat(reasons, ",")
                else
                    destroyAntiAimESP(state)
                end
                if Config.AntiAimDetectKill and (now - (antiAimState.killed[plr.UserId] or 0)) > 2 then
                    antiAimState.killed[plr.UserId] = now; antiAimState.log += 1; killCharacter(hum)
                end
                if Config.AntiAimDetectNotify and (now - (antiAimState.notified[plr.UserId] or 0)) > 2 then
                    antiAimState.notified[plr.UserId] = now
                    warn(string.format("[V-Suite ANTIAIM] %s — %s", plr.Name, table.concat(reasons, ",")))
                end
            else
                destroyAntiAimESP(state)
            end
        end
    end
end

-- ========== MOVEMENT / FREECAM / SHOP / SPOOF / SKIN ==========
local function updateOmniMove()
    local hum = getLocalHum()
    if not hum then return end
    if not Config.OmniMoveEnabled then
        if omniState.origAutoRotate ~= nil then pcall(function() hum.AutoRotate = omniState.origAutoRotate end); omniState.origAutoRotate = nil end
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
    if move.Magnitude > 0 then hum:Move(move.Unit, false); pcall(function() hum.WalkSpeed = Config.OmniMoveSpeed end) end
end

local function updateSuperJump()
    local now = os.clock()
    local hum = getLocalHum()
    if not hum or not UIS:IsKeyDown(Enum.KeyCode.Space) then return end
    if Config.SuperJumpEnabled and (now - superJumpState.lastPlayer) > Config.SuperJumpCooldown then
        local st = hum:GetState()
        if st ~= Enum.HumanoidStateType.Jumping and st ~= Enum.HumanoidStateType.Freefall then
            superJumpState.lastPlayer = now
            pcall(function() hum.UseJumpPower = true; hum.JumpPower = Config.SuperJumpPower; hum.Jump = true end)
        end
    end
end

local function updateCarBoost()
    if not Config.CarBoostEnabled or not UIS:IsKeyDown(Config.CarBoostKey) then return end
    local now = os.clock()
    if (now - carBoostState.lastBoost) < 0.05 then return end
    local hum = getLocalHum()
    local vehicle = hum and hum.SeatPart and hum.SeatPart.Parent
    local root = vehicle and (vehicle:FindFirstChild("HumanoidRootPart") or vehicle.PrimaryPart)
    local cam = Workspace.CurrentCamera
    if not root or not cam then return end
    carBoostState.lastBoost = now
    local bf = Instance.new("BodyForce"); bf.Force = cam.CFrame.LookVector * Config.CarBoostPower; bf.Parent = root
    task.delay(0.15, function() pcall(function() bf:Destroy() end) end)
end

local function startFreecam()
    local cam = Workspace.CurrentCamera
    if freecamState.active or not cam then return end
    freecamState.active = true; freecamState.cf = cam.CFrame
end

local function stopFreecam() freecamState.active = false; freecamState.cf = nil end

local function updateFreecam(dt)
    if not freecamState.active then return end
    local cam = Workspace.CurrentCamera
    if not cam then return end
    local cf = freecamState.cf or cam.CFrame
    local move = Vector3.zero
    if UIS:IsKeyDown(Enum.KeyCode.W) then move += cf.LookVector end
    if UIS:IsKeyDown(Enum.KeyCode.S) then move -= cf.LookVector end
    if UIS:IsKeyDown(Enum.KeyCode.A) then move -= cf.RightVector end
    if UIS:IsKeyDown(Enum.KeyCode.D) then move += cf.RightVector end
    if UIS:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.yAxis end
    if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then move -= Vector3.yAxis end
    if move.Magnitude > 0 then cf += move.Unit * Config.FreecamSpeed * dt end
    freecamState.cf = cf; cam.CFrame = cf; cam.Focus = CFrame.new(cf.Position + cf.LookVector * 100)
end

local function freecamKill()
    if not Config.FreecamKillEnabled or not freecamState.active then return end
    local cam = Workspace.CurrentCamera
    if not cam then return end
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = { hitboxFolder, LocalPlayer.Character }
    local hit = Workspace:Raycast(cam.CFrame.Position, cam.CFrame.LookVector * 2000, params)
    if not hit or not hit.Instance then return end
    local model = hit.Instance:FindFirstAncestorOfClass("Model")
    while model and not Players:GetPlayerFromCharacter(model) do
        model = model.Parent and model.Parent:FindFirstAncestorOfClass("Model") or nil
    end
    local plr = model and Players:GetPlayerFromCharacter(model)
    if plr and plr ~= LocalPlayer then killCharacter(plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")) end
end

local function scanShopItems()
    if not Config.ShopESPEnabled then
        for _, ref in pairs(shopState.espRefs) do if ref.bg then pcall(function() ref.bg:Destroy() end) end end
        table.clear(shopState.espRefs); shopState.lastCount = 0; return
    end
    local now = os.clock()
    if (now - shopState.lastScan) < 1 then return end
    shopState.lastScan = now
    local root = getLocalRoot()
    if not root then return end
    local roots = {}
    for _, name in ipairs({ "Shops", "Shop", "Vendors", "Items", "Drops" }) do
        local folder = Workspace:FindFirstChild(name)
        if folder then table.insert(roots, folder) end
    end
    if #roots == 0 then table.insert(roots, Workspace) end
    local count = 0
    for _, container in ipairs(roots) do
        for _, d in ipairs(container:GetDescendants()) do
            if d:IsA("BasePart") or d:IsA("Model") then
                local part = d:IsA("BasePart") and d or d:FindFirstChildWhichIsA("BasePart")
                if part and (part.Position - root.Position).Magnitude <= Config.ShopESPRange then
                    local lower = d.Name:lower()
                    if lower:find("shop", 1, true) or lower:find("vendor", 1, true) or lower:find("weapon", 1, true) or lower:find("crate", 1, true) then
                        count += 1
                    end
                end
            end
        end
    end
    shopState.lastCount = count
end

local function applyWeaponSkin()
    if not Config.WeaponSkinEnabled then return end
    local char = getLocalChar()
    if not char then return end
    for _, tool in ipairs(char:GetChildren()) do
        if tool:IsA("Tool") then
            for _, d in ipairs(tool:GetDescendants()) do
                if d:IsA("BasePart") then
                    if not weaponSkinState.origData[d] then weaponSkinState.origData[d] = { Color = d.Color, Material = d.Material } end
                    pcall(function() d.Color = Config.WeaponSkinColor; d.Material = Enum.Material.Neon end)
                end
            end
        end
    end
end

local function clearWeaponSkin()
    for part, data in pairs(weaponSkinState.origData) do
        if part.Parent then pcall(function() part.Color = data.Color; part.Material = data.Material end) end
    end
    table.clear(weaponSkinState.origData)
end

local function buildCustomPlayerList()
    if nameSpoofState.customListGui then nameSpoofState.customListGui:Destroy(); nameSpoofState.customListGui = nil end
    if nameSpoofState.loopTask then task.cancel(nameSpoofState.loopTask); nameSpoofState.loopTask = nil end
    if not Config.NameSpoofEnabled then return end
    local sg = Instance.new("ScreenGui"); sg.Name = "VSuiteSpoofList"; sg.IgnoreGuiInset = true; sg.ResetOnSpawn = false; sg.DisplayOrder = 8; sg.Parent = getPlayerGui()
    local frame = Instance.new("Frame"); frame.Size = UDim2.fromOffset(220, 260); frame.Position = UDim2.new(0, 10, 0.3, 0); frame.BackgroundColor3 = Color3.fromRGB(24, 24, 30); frame.Parent = sg; corner(frame, 8); stroke(frame, P.border, 1)
    local list = Instance.new("ScrollingFrame"); list.Size = UDim2.new(1, -16, 1, -16); list.Position = UDim2.fromOffset(8, 8); list.BackgroundTransparency = 1; list.AutomaticCanvasSize = Enum.AutomaticSize.Y; list.Parent = frame
    local layout = Instance.new("UIListLayout"); layout.Padding = UDim.new(0, 3); layout.Parent = list
    local function rebuild()
        for _, c in ipairs(list:GetChildren()) do if c:IsA("TextLabel") then c:Destroy() end end
        local plrs = Players:GetPlayers()
        table.sort(plrs, function(a, b) return a.Name < b.Name end)
        for _, plr in ipairs(plrs) do
            local lbl = Instance.new("TextLabel"); lbl.Size = UDim2.new(1, 0, 0, 22); lbl.BackgroundTransparency = 1; lbl.TextXAlignment = Enum.TextXAlignment.Left; lbl.TextSize = 12; lbl.Font = Enum.Font.Gotham
            lbl.Text = "  " .. (plr == LocalPlayer and Config.NameSpoofDisplay or plr.Name)
            lbl.TextColor3 = plr == LocalPlayer and P.accent or P.text; lbl.Parent = list
        end
    end
    rebuild(); nameSpoofState.customListGui = sg; nameSpoofState.customListRebuild = rebuild
    nameSpoofState.loopTask = task.spawn(function()
        while sg.Parent and Config.NameSpoofEnabled do task.wait(1); rebuild() end
    end)
end

local function applyNameSpoof()
    if nameSpoofState.active then return end
    nameSpoofState.active = true
    pcall(function() StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false) end)
    if not nameSpoofState.chatConn then
        pcall(function()
            nameSpoofState.chatConn = TextChatService.OnIncomingMessage:Connect(function(message)
                if Config.NameSpoofEnabled and message.TextSource and message.TextSource.UserId == LocalPlayer.UserId then
                    message.PrefixText = Config.NameSpoofDisplay
                end
            end)
        end)
    end
    buildCustomPlayerList()
end

local function clearNameSpoof()
    nameSpoofState.active = false
    if nameSpoofState.loopTask then task.cancel(nameSpoofState.loopTask); nameSpoofState.loopTask = nil end
    if nameSpoofState.chatConn then nameSpoofState.chatConn:Disconnect(); nameSpoofState.chatConn = nil end
    if nameSpoofState.customListGui then nameSpoofState.customListGui:Destroy(); nameSpoofState.customListGui = nil end
    pcall(function() StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true) end)
end

-- ========== UI + NAVIGATION INSERT ==========
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "VSuite"; screenGui.IgnoreGuiInset = true
screenGui.ResetOnSpawn = false; screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = getPlayerGui()

Win = Instance.new("Frame")
Win.Size = UDim2.fromOffset(600, 440); Win.Position = UDim2.new(0.5, -300, 0.5, -220)
Win.BackgroundColor3 = P.bg; Win.BorderSizePixel = 0; Win.Parent = screenGui
corner(Win, 10); stroke(Win, P.border, 1); Win.Active = true; Win.Draggable = true

local modalGuard = Instance.new("TextButton")
modalGuard.Name = "VSuiteModalGuard"; modalGuard.Size = UDim2.fromOffset(0, 0); modalGuard.BackgroundTransparency = 1
modalGuard.Text = ""; modalGuard.Modal = true; modalGuard.Visible = false; modalGuard.Parent = Win
uiNavState.modalGuard = modalGuard

local TabBar = Instance.new("Frame"); TabBar.Size = UDim2.new(1, 0, 0, 40); TabBar.BackgroundTransparency = 1; TabBar.Parent = Win
local tabNames = { "Combat", "Aimbot", "Survival", "Anti", "Freecam", "Shop", "Fake Lag", "Weapon Skin", "Name Spoof", "Villa", "Settings" }
for i, name in ipairs(tabNames) do
    local btn = Instance.new("TextButton")
    btn.Text = name; btn.TextColor3 = name == "Combat" and P.text or P.dim; btn.TextSize = 10; btn.Font = Enum.Font.Gotham
    btn.BackgroundTransparency = 1; btn.Size = UDim2.fromOffset(52, 40); btn.Position = UDim2.fromOffset(4 + (i - 1) * 54, 0); btn.Parent = TabBar
    local ul = Instance.new("Frame"); ul.Size = UDim2.fromOffset(22, 2); ul.Position = UDim2.new(0.5, -11, 1, -2); ul.BackgroundColor3 = P.accent; ul.BorderSizePixel = 0; ul.Visible = name == "Combat"; ul.Parent = btn; corner(ul, 1)
    tabButtons[name] = btn; tabUnderlines[name] = ul
end

local OptionsPane = Instance.new("Frame")
OptionsPane.Size = UDim2.new(1, -12, 1, -86); OptionsPane.Position = UDim2.fromOffset(6, 44)
OptionsPane.BackgroundColor3 = P.panel; OptionsPane.BorderSizePixel = 0; OptionsPane.Parent = Win
corner(OptionsPane, 8); stroke(OptionsPane, P.border, 1)

OptionsScroll = Instance.new("ScrollingFrame")
OptionsScroll.Size = UDim2.new(1, -8, 1, -8); OptionsScroll.Position = UDim2.fromOffset(4, 4)
OptionsScroll.BackgroundTransparency = 1; OptionsScroll.BorderSizePixel = 0
OptionsScroll.ScrollBarThickness = 4; OptionsScroll.ScrollBarImageColor3 = P.accent
OptionsScroll.CanvasSize = UDim2.fromOffset(0, 0); OptionsScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
OptionsScroll.ScrollingEnabled = true; OptionsScroll.Active = true; OptionsScroll.Parent = OptionsPane

local OptionsLayout = Instance.new("UIListLayout"); OptionsLayout.SortOrder = Enum.SortOrder.LayoutOrder; OptionsLayout.Padding = UDim.new(0, 4); OptionsLayout.Parent = OptionsScroll

StatusLbl = Instance.new("TextLabel")
StatusLbl.Text = "V-Suite v6.1"; StatusLbl.TextColor3 = P.text; StatusLbl.TextSize = 11; StatusLbl.Font = Enum.Font.Gotham
StatusLbl.BackgroundColor3 = P.bg; StatusLbl.BorderSizePixel = 0; StatusLbl.Size = UDim2.fromOffset(588, 26)
StatusLbl.AnchorPoint = Vector2.new(0.5, 1); StatusLbl.Position = UDim2.new(0.5, 0, 1, -6); StatusLbl.Parent = Win
corner(StatusLbl, 6); stroke(StatusLbl, P.border, 1)

local function setMenuOpen(open)
    Win.Visible = open; Win.Active = open; modalGuard.Visible = open
    OptionsScroll.Active = open; OptionsScroll.ScrollingEnabled = open
    if open then
        if uiNavState.prevMouseBehavior == nil then uiNavState.prevMouseBehavior = UIS.MouseBehavior end
        if uiNavState.prevMouseIconEnabled == nil then uiNavState.prevMouseIconEnabled = UIS.MouseIconEnabled end
        pcall(function() UIS.MouseBehavior = Enum.MouseBehavior.Default; UIS.MouseIconEnabled = true end)
    else
        pcall(function()
            if uiNavState.prevMouseBehavior ~= nil then UIS.MouseBehavior = uiNavState.prevMouseBehavior end
            if uiNavState.prevMouseIconEnabled ~= nil then UIS.MouseIconEnabled = uiNavState.prevMouseIconEnabled end
        end)
        uiNavState.prevMouseBehavior = nil; uiNavState.prevMouseIconEnabled = nil; hideTT()
    end
end

local function rebuildNavRows()
    table.clear(uiNavState.rows)
    for _, child in ipairs(OptionsScroll:GetChildren()) do
        if child:IsA("Frame") and child.Size.Y.Offset >= 30 then
            local btn = child:FindFirstChildWhichIsA("TextButton", true)
            if btn and btn.Parent and btn.Parent.Name ~= "VSuiteModalGuard" then
                table.insert(uiNavState.rows, { row = child, button = btn })
            end
        end
    end
    if #uiNavState.rows > 0 then
        uiNavState.selectedIndex = math.clamp(uiNavState.selectedIndex, 1, #uiNavState.rows)
    else
        uiNavState.selectedIndex = 1
    end
end

local function stepNavSelection(delta)
    if #uiNavState.rows == 0 then rebuildNavRows() end
    if #uiNavState.rows == 0 then return end
    uiNavState.selectedIndex = ((uiNavState.selectedIndex - 1 + delta) % #uiNavState.rows) + 1
    local entry = uiNavState.rows[uiNavState.selectedIndex]
    for i, item in ipairs(uiNavState.rows) do
        local hl = item.row:FindFirstChild("NavHighlight")
        if i == uiNavState.selectedIndex then
            if not hl then
                hl = Instance.new("Frame"); hl.Name = "NavHighlight"; hl.Size = UDim2.new(1, -4, 1, 0); hl.Position = UDim2.fromOffset(2, 0)
                hl.BackgroundColor3 = P.accent; hl.BackgroundTransparency = 0.85; hl.BorderSizePixel = 0; hl.ZIndex = 0; hl.Parent = item.row; corner(hl, 6)
            end
        elseif hl then
            hl:Destroy()
        end
    end
    local rowY = entry.row.AbsolutePosition.Y - OptionsScroll.AbsolutePosition.Y + OptionsScroll.CanvasPosition.Y
    local viewH = OptionsScroll.AbsoluteSize.Y
    local rowH = entry.row.AbsoluteSize.Y
    local curY = OptionsScroll.CanvasPosition.Y
    if rowY < curY then
        OptionsScroll.CanvasPosition = Vector2.new(0, math.max(0, rowY - 8))
    elseif (rowY + rowH) > (curY + viewH) then
        OptionsScroll.CanvasPosition = Vector2.new(0, math.max(0, (rowY + rowH) - viewH + 8))
    end
end

local function activateSelectedRow()
    if #uiNavState.rows == 0 then rebuildNavRows() end
    local entry = uiNavState.rows[uiNavState.selectedIndex]
    if not entry or not entry.button or not getconnections then return end
    for _, conn in ipairs(getconnections(entry.button.MouseButton1Click)) do
        if conn.Function then task.spawn(conn.Function) end
    end
end

RunService:BindToRenderStep("VSuiteMenuCursor", Enum.RenderPriority.Input.Value + 1, function()
    if Win.Visible then
        pcall(function() UIS.MouseBehavior = Enum.MouseBehavior.Default; UIS.MouseIconEnabled = true end)
    end
end)

local function makeToggle(parent, initial, onChanged)
    local holder = Instance.new("Frame"); holder.Size = UDim2.fromOffset(64, 24); holder.BackgroundTransparency = 1; holder.AnchorPoint = Vector2.new(0, 0.5); holder.Parent = parent
    local gear = Instance.new("TextLabel"); gear.Text = "⚙"; gear.TextColor3 = initial and Color3.fromRGB(180, 180, 195) or P.dim; gear.TextSize = 18; gear.Font = Enum.Font.GothamBold; gear.BackgroundTransparency = 1; gear.Size = UDim2.fromOffset(20, 24); gear.Parent = holder
    local pill = Instance.new("Frame"); pill.Size = UDim2.fromOffset(38, 20); pill.Position = UDim2.fromOffset(26, 2); pill.BackgroundColor3 = initial and P.accent or P.off; pill.BorderSizePixel = 0; pill.Parent = holder; corner(pill, 10)
    local knob = Instance.new("Frame"); knob.Size = UDim2.fromOffset(16, 16); knob.AnchorPoint = Vector2.new(0, 0.5); knob.Position = initial and UDim2.new(1, -18, 0.5, 0) or UDim2.fromOffset(2, 10); knob.BackgroundColor3 = Color3.new(1, 1, 1); knob.BorderSizePixel = 0; knob.Parent = pill; corner(knob, 8)
    local state = initial
    local btn = Instance.new("TextButton"); btn.BackgroundTransparency = 1; btn.Size = UDim2.fromScale(1, 1); btn.Text = ""; btn.Parent = pill
    btn.MouseButton1Click:Connect(function()
        state = not state
        pill.BackgroundColor3 = state and P.accent or P.off; gear.TextColor3 = state and Color3.fromRGB(180, 180, 195) or P.dim
        knob:TweenPosition(state and UDim2.new(1, -18, 0.5, 0) or UDim2.fromOffset(2, 10), "Out", "Quad", 0.12, true)
        if onChanged then onChanged(state) end
    end)
    return holder
end

local function makeToggleRow(parent, label, initial, onChanged, desc)
    local row = Instance.new("Frame"); row.Size = UDim2.new(1, 0, 0, 34); row.BackgroundTransparency = 1; row.Parent = parent
    local lbl = Instance.new("TextLabel"); lbl.Text = label; lbl.TextColor3 = P.text; lbl.TextSize = 12; lbl.Font = Enum.Font.Gotham; lbl.BackgroundTransparency = 1; lbl.Size = UDim2.new(1, -100, 1, 0); lbl.Position = UDim2.fromOffset(8, 0); lbl.TextXAlignment = Enum.TextXAlignment.Left; lbl.Parent = row
    local pill = makeToggle(row, initial, onChanged); pill.Position = UDim2.new(1, -72, 0.5, 0)
    attachTT(row, desc); return row
end

local function makeSlider(parent, label, min, max, default, increment, onChanged, desc, unit, fmt)
    local row = Instance.new("Frame"); row.Size = UDim2.new(1, 0, 0, 44); row.BackgroundTransparency = 1; row.Parent = parent
    local lbl = Instance.new("TextLabel"); lbl.Text = label; lbl.TextColor3 = P.text; lbl.TextSize = 12; lbl.Font = Enum.Font.Gotham; lbl.BackgroundTransparency = 1; lbl.Size = UDim2.new(1, -80, 0, 18); lbl.Position = UDim2.fromOffset(8, 0); lbl.TextXAlignment = Enum.TextXAlignment.Left; lbl.Parent = row
    local valLbl = Instance.new("TextLabel"); valLbl.Text = fmt and fmt(default) or (tostring(default) .. (unit or "")); valLbl.TextColor3 = P.dim; valLbl.TextSize = 12; valLbl.Font = Enum.Font.Gotham; valLbl.BackgroundTransparency = 1; valLbl.Size = UDim2.fromOffset(80, 18); valLbl.Position = UDim2.new(1, -86, 0, 0); valLbl.TextXAlignment = Enum.TextXAlignment.Right; lbl.Parent = row; valLbl.Parent = row
    local track = Instance.new("Frame"); track.Size = UDim2.new(1, -16, 0, 4); track.Position = UDim2.fromOffset(8, 26); track.BackgroundColor3 = P.row; track.BorderSizePixel = 0; track.Parent = row; corner(track, 2)
    local pct = math.clamp((default - min) / (max - min), 0, 1)
    local fill = Instance.new("Frame"); fill.Size = UDim2.new(pct, 0, 1, 0); fill.BackgroundColor3 = P.accent; fill.BorderSizePixel = 0; fill.Parent = track; corner(fill, 2)
    local knob = Instance.new("Frame"); knob.Size = UDim2.fromOffset(12, 12); knob.AnchorPoint = Vector2.new(0.5, 0.5); knob.Position = UDim2.new(pct, 0, 0.5, 0); knob.BackgroundColor3 = Color3.new(1, 1, 1); knob.BorderSizePixel = 0; knob.Parent = track; corner(knob, 6)
    local btn = Instance.new("TextButton"); btn.BackgroundTransparency = 1; btn.Size = UDim2.fromScale(1, 1); btn.Text = ""; btn.Parent = track
    local dragging = false
    local function updateFromCursor()
        local x = UIS:GetMouseLocation().X
        local rel = math.clamp((x - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1)
        local val = math.clamp(math.floor((min + (max - min) * rel) / increment + 0.5) * increment, min, max)
        valLbl.Text = fmt and fmt(val) or (tostring(math.floor(val * 100) / 100) .. (unit or ""))
        fill.Size = UDim2.new(rel, 0, 1, 0); knob.Position = UDim2.new(rel, 0, 0.5, 0)
        if onChanged then onChanged(val) end
    end
    btn.MouseButton1Down:Connect(function() dragging = true; updateFromCursor() end)
    table.insert(tabConns, UIS.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end end))
    table.insert(tabConns, UIS.InputChanged:Connect(function(input) if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then updateFromCursor() end end))
    attachTT(row, desc); return row
end

local function makeSectionHeader(parent, title, desc)
    local header = Instance.new("Frame"); header.Size = UDim2.new(1, 0, 0, 24); header.BackgroundTransparency = 1; header.Parent = parent
    local lbl = Instance.new("TextLabel"); lbl.Text = title; lbl.TextColor3 = P.dim; lbl.TextSize = 11; lbl.Font = Enum.Font.GothamBold; lbl.BackgroundTransparency = 1; lbl.Size = UDim2.new(1, -30, 1, 0); lbl.Position = UDim2.fromOffset(8, 0); lbl.TextXAlignment = Enum.TextXAlignment.Left; lbl.Parent = header
    attachTT(header, desc); return header
end

local function clearScroll()
    clearTabConns()
    for _, c in ipairs(OptionsScroll:GetChildren()) do if not c:IsA("UIListLayout") then c:Destroy() end end
end

local function buildCombatTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Wallbang", "Un seul toggle pour tout activer.")
    makeToggleRow(OptionsScroll, "Wallbang", Config.Wallbang, function(v)
        Config.Wallbang = v; Config.WallbangAllWalls = v; Config.WallbangAllCars = v; Config.WallbangDowned = v; Config.HitPlayersInCars = v
    end, "Master toggle.")
    makeToggleRow(OptionsScroll, "All Walls", Config.WallbangAllWalls, function(v) Config.WallbangAllWalls = v end, "Neutralise murs.")
    makeToggleRow(OptionsScroll, "All Cars", Config.WallbangAllCars, function(v) Config.WallbangAllCars = v end, "Traverse véhicules.")
    makeToggleRow(OptionsScroll, "Downed Targets", Config.WallbangDowned, function(v) Config.WallbangDowned = v end, "Joueurs à terre.")
    makeToggleRow(OptionsScroll, "Hit Players In Cars", Config.HitPlayersInCars, function(v) Config.HitPlayersInCars = v end, "Joueurs en véhicule.")
    makeSectionHeader(OptionsScroll, "Hitbox Box", "Carré rouge autour des joueurs.")
    makeToggleRow(OptionsScroll, "Enable Hitbox Box", Config.HitboxBoxEnabled, function(v) Config.HitboxBoxEnabled = v; if not v then clearAllHitboxBoxes() end end, "Active le carré rouge.")
    makeSlider(OptionsScroll, "Box Size", 5, 30, Config.HitboxBoxSize, 1, function(v) Config.HitboxBoxSize = v end, "Taille en studs.", "s")
    makeToggleRow(OptionsScroll, "Prioritize Cheaters", Config.PrioritizeCheaters, function(v) Config.PrioritizeCheaters = v end, "Priorise les cheaters.")
    makeToggleRow(OptionsScroll, "Super Jump Player", Config.SuperJumpEnabled, function(v) Config.SuperJumpEnabled = v end, "Espace = saut boosté.")
    makeToggleRow(OptionsScroll, "Enable Car Boost", Config.CarBoostEnabled, function(v) Config.CarBoostEnabled = v end, "Boost véhicule.")
    makeToggleRow(OptionsScroll, "Silent Aim", Config.SilentAim, function(v) Config.SilentAim = v end, "Redirige tirs.")
    makeToggleRow(OptionsScroll, "Ragebot", Config.Ragebot, function(v) Config.Ragebot = v end, "Auto fire.")
    rebuildNavRows()
end

local function buildSurvivalTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Survival", "Survie.")
    makeToggleRow(OptionsScroll, "God Mode", Config.GodMode, function(v)
        Config.GodMode = v
        if v and not godConn then
            godConn = RunService.Heartbeat:Connect(function()
                local hum = getLocalHum()
                if Config.GodMode and hum then hum.MaxHealth = 1e6; hum.Health = 1e6 end
            end)
        elseif not v and godConn then
            godConn:Disconnect(); godConn = nil
        end
    end, "HP infini.")
    makeToggleRow(OptionsScroll, "Noclip", Config.Noclip, function(v)
        Config.Noclip = v
        if v and not noclipConn then
            noclipConn = RunService.Stepped:Connect(function()
                local c = getLocalChar()
                if Config.Noclip and c then
                    for _, p in ipairs(c:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = false end end
                end
            end)
        elseif not v and noclipConn then
            noclipConn:Disconnect(); noclipConn = nil
        end
    end, "Traverse murs.")
    makeToggleRow(OptionsScroll, "Omni Move", Config.OmniMoveEnabled, function(v) Config.OmniMoveEnabled = v end, "Strafe libre.")
    makeToggleRow(OptionsScroll, "Speed Boost", Config.SpeedBoostEnabled, function(v) Config.SpeedBoostEnabled = v end, "Force vitesse.")
    makeSlider(OptionsScroll, "Walk Speed", 16, 300, Config.WalkSpeed, 4, function(v) Config.WalkSpeed = v end, "Vitesse.")
    rebuildNavRows()
end

local function buildAntiTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Anti", "Détection et protections.")
    makeToggleRow(OptionsScroll, "Enable Anti-Aim Detect", Config.AntiAimDetectEnabled, function(v) Config.AntiAimDetectEnabled = v end, "Détecte anti-aim.")
    makeToggleRow(OptionsScroll, "Enable Anti-Flycar", Config.AntiFlycarEnabled, function(v) Config.AntiFlycarEnabled = v end, "Tue les flycars.")
    makeToggleRow(OptionsScroll, "Anti-AFK", Config.AntiAFK, function(v) Config.AntiAFK = v end, "AFK.")
    makeToggleRow(OptionsScroll, "Anti-Kick", Config.AntiKick, function(v) Config.AntiKick = v end, "Kick.")
    rebuildNavRows()
end

local function buildFreecamTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Freecam", "Caméra libre.")
    makeToggleRow(OptionsScroll, "Enable Freecam", Config.FreecamEnabled, function(v) Config.FreecamEnabled = v; if v then startFreecam() else stopFreecam() end end, "Active.")
    makeSlider(OptionsScroll, "Camera Speed", 10, 500, Config.FreecamSpeed, 10, function(v) Config.FreecamSpeed = v end, "Vitesse.")
    rebuildNavRows()
end

local function buildShopTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Shop ESP", "Objets magasin.")
    makeToggleRow(OptionsScroll, "Enable Shop ESP", Config.ShopESPEnabled, function(v) Config.ShopESPEnabled = v end, "Active.")
    makeSlider(OptionsScroll, "Scan Range", 50, 2000, Config.ShopESPRange, 50, function(v) Config.ShopESPRange = v end, "Distance.")
    rebuildNavRows()
end

local function buildFakeLagTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Fake Lag", "Simule lag.")
    makeToggleRow(OptionsScroll, "Enable Fake Lag", Config.FakeLagEnabled, function(v) Config.FakeLagEnabled = v end, "Active.")
    makeSlider(OptionsScroll, "Delay (ms)", 50, 2000, Config.FakeLagMs, 50, function(v) Config.FakeLagMs = v end, "Délai.", "ms")
    rebuildNavRows()
end

local function buildWeaponSkinTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Weapon Skin", "Couleur des armes.")
    makeToggleRow(OptionsScroll, "Enable Weapon Skin", Config.WeaponSkinEnabled, function(v)
        Config.WeaponSkinEnabled = v
        if v then applyWeaponSkin() else clearWeaponSkin() end
    end, "Active.")
    rebuildNavRows()
end

local function buildNameSpoofTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Name Spoof", "Cache ton nom.")
    makeToggleRow(OptionsScroll, "Enable Name Spoof", Config.NameSpoofEnabled, function(v)
        Config.NameSpoofEnabled = v
        if v then applyNameSpoof() else clearNameSpoof() end
    end, "Active.")
    rebuildNavRows()
end

local function buildSettingsTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Settings", "Affichage.")
    makeToggleRow(OptionsScroll, "Enable Stretch", Config.StretchEnabled, function(v) Config.StretchEnabled = v; stretchState.lastApply = 0; applyStretch() end, "Stretch.")
    makeToggleRow(OptionsScroll, "Tooltips", Config.TooltipsEnabled, function(v) Config.TooltipsEnabled = v end, "Infobulles.")
    rebuildNavRows()
end

local function switchTab(name)
    tabState.current = name
    for n, btn in pairs(tabButtons) do btn.TextColor3 = n == name and P.text or P.dim end
    for n, ul in pairs(tabUnderlines) do ul.Visible = n == name end
    if name == "Survival" then buildSurvivalTab()
    elseif name == "Anti" then buildAntiTab()
    elseif name == "Freecam" then buildFreecamTab()
    elseif name == "Shop" then buildShopTab()
    elseif name == "Fake Lag" then buildFakeLagTab()
    elseif name == "Weapon Skin" then buildWeaponSkinTab()
    elseif name == "Name Spoof" then buildNameSpoofTab()
    elseif name == "Settings" then buildSettingsTab()
    else buildCombatTab() end
end

for name, btn in pairs(tabButtons) do btn.MouseButton1Click:Connect(function() switchTab(name) end) end

-- ========== HOOK UNIQUE ==========
local hookActive = false
local function enableHook()
    if hookActive or not (hookmetamethod and newcclosure and getnamecallmethod) then return end
    hookActive = true
    local orig
    pcall(function()
        orig = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
            local method = getnamecallmethod()
            local args = { ... }
            if Config.AntiKick and (method == "Kick" or method == "kick" or method == "KickPlayer") then
                if self == LocalPlayer or args[1] == LocalPlayer then return nil end
            end
            if Config.FakeLagEnabled and (method == "FireServer" or method == "InvokeServer") then
                local active = Config.FakeLagMode == "Toggle" and fakeLagState.toggled or fakeLagState.holding
                if active then
                    local now = os.clock()
                    if now < fakeLagState.burstUntil then return nil end
                    local sec = Config.FakeLagMs / 1000
                    if (now - fakeLagState.lastBurst) >= sec then
                        fakeLagState.lastBurst = now; fakeLagState.burstUntil = now + sec
                    end
                end
            end
            return orig(self, ...)
        end))
    end)
end

-- ========== INPUTS ==========
UIS.InputBegan:Connect(function(input, processed)
    if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
    if input.KeyCode == Config.UIToggleKey then
        local open = not Win.Visible
        setMenuOpen(open)
        if open then task.defer(function() rebuildNavRows(); stepNavSelection(0) end) end
        return
    end
    if Win.Visible then
        if input.KeyCode == Enum.KeyCode.Down then stepNavSelection(1); return end
        if input.KeyCode == Enum.KeyCode.Up then stepNavSelection(-1); return end
        if input.KeyCode == Enum.KeyCode.Return or input.KeyCode == Enum.KeyCode.KeypadEnter then activateSelectedRow(); return end
    end
    if processed then return end
    if input.KeyCode == Config.FreecamToggleKey then
        Config.FreecamEnabled = not Config.FreecamEnabled
        if Config.FreecamEnabled then startFreecam() else stopFreecam() end
    elseif input.KeyCode == Config.FreecamKillKey and freecamState.active then
        freecamKill()
    elseif input.KeyCode == Config.FakeLagKey then
        if Config.FakeLagMode == "Hold" then fakeLagState.holding = true else fakeLagState.toggled = not fakeLagState.toggled end
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == Config.FakeLagKey and Config.FakeLagMode == "Hold" then
        fakeLagState.holding = false
    end
end)

UIS.InputChanged:Connect(function(input)
    if not freecamState.active or input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
    local cf = freecamState.cf
    if not cf then return end
    freecamState.cf = cf * CFrame.Angles(0, math.rad(-input.Delta.X * 0.15), 0) * CFrame.Angles(math.rad(-input.Delta.Y * 0.15), 0, 0)
end)

-- ========== MAIN LOOP ==========
RunService.Heartbeat:Connect(function(dt)
    updateFreecam(dt)
    updateHitboxBox()
    checkAntiFlycar()
    detectAntiAim()
    updateOmniMove()
    updateSuperJump()
    updateCarBoost()
    scanShopItems()
    if Config.StretchEnabled and (os.clock() - stretchState.lastApply) > 0.1 then applyStretch() end
    if Config.SpeedBoostEnabled then
        local hum = getLocalHum()
        if hum then hum.WalkSpeed = Config.WalkSpeed end
    end
    local now = os.clock()
    if Config.AntiAFK and (now - antiState.lastAFK) >= 25 then
        antiState.lastAFK = now
        pcall(function() VirtualUser:CaptureController(); VirtualUser:ClickButton2(Vector2.zero) end)
    end
    StatusLbl.Text = string.format("V-Suite v6.1 | BOX:%d | SHOP:%d | %s", hitboxState.damageLog, shopState.lastCount, tabState.current)
end)

task.wait(0.1)
setMenuOpen(true)
switchTab("Combat")
enableHook()
warn("[V-Suite v6.1] Loaded.")
