-- ROB-RUSH // V-Suite v5.6
-- Onglet Anti : Anti-Flycar Kill + Anti-AFK + Anti-Kick + Anti-Arrest + Anti-Knock + Anti-Slow + Anti-Ragdoll + Anti-God + Anti-Speed

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local StarterGui = game:GetService("StarterGui")
local TextChatService = game:GetService("TextChatService")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = Players.LocalPlayer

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

    -- ========== ANTI (new tab) ==========
    AntiFlycarEnabled=false,
    AntiFlycarKillDriver=true,
    AntiFlycarDeleteCar=false,
    AntiFlycarRange=2000,
    AntiFlycarNotify=true,
    AntiFlycarIgnoreWhitelist=false,
    AntiAFK=true,
    AntiKick=true,
    AntiArrest=true,
    AntiKnock=true,
    AntiSlow=true,
    AntiRagdoll=true,
    AntiGod=false,
    AntiSpeed=false,
    AntiSpeedMax=32,
    AntiFlyChar=false,
    AntiFlyCharY=10,
}

-- ========== STATE ==========
local espFolder = Instance.new("Folder"); espFolder.Name="VSuiteESP"; espFolder.Parent=Workspace
local Win, OptionsScroll, StatusLbl
local tabButtons, tabUnderlines = {}, {}
local aimState = { holding=false, toggled=false }
local godConn, noclipConn
local freezeState = { frozen={} }
local whitelist, whitelistNames = {}, {}
local weaponSkinState = { origData={}, charConn=nil, childConn=nil, lastApply=0 }
local nameSpoofState = { active=false, chatConn=nil, customListGui=nil, customListRebuild=nil }
local invisibleState = { origTransp={}, origNameDisplay=nil, charConn=nil, childConn=nil, active=false }
local fakeLagState = { hooked=false, origNamecall=nil, holding=false, toggled=false, burstUntil=0, lastBurst=0, queue={} }
local villaState = { bindingMode=nil, lastTeleport=0 }
local bankState = { lastTP=0 }
local vehicleSpawnState = { lastSpawn=0 }
local antiState = {
    lastAFK = 0,
    lastScan = 0,
    killed = {},
    flycarLog = 0,
    lastSpeedKick = 0,
}

-- ========== TOOLTIP ==========
local ttGui, ttFrame, ttLabel
local function ensureTT()
    if ttGui and ttGui.Parent then return end
    ttGui = Instance.new("ScreenGui")
    ttGui.Name="VSuiteTT"; ttGui.IgnoreGuiInset=true
    ttGui.ResetOnSpawn=false; ttGui.DisplayOrder=20
    ttGui.Parent=LocalPlayer:WaitForChild("PlayerGui")
    ttFrame = Instance.new("Frame")
    ttFrame.Size=UDim2.fromOffset(240,50)
    ttFrame.BackgroundColor3=Color3.fromRGB(30,30,40)
    ttFrame.BorderSizePixel=0; ttFrame.Visible=false; ttFrame.ZIndex=100
    ttFrame.Parent=ttGui
    corner(ttFrame,6); stroke(ttFrame,P.accent,1)
    ttLabel = Instance.new("TextLabel")
    ttLabel.Size=UDim2.new(1,-16,1,-12); ttLabel.Position=UDim2.fromOffset(8,6)
    ttLabel.BackgroundTransparency=1; ttLabel.TextColor3=P.text
    ttLabel.TextSize=11; ttLabel.Font=Enum.Font.Gotham
    ttLabel.TextWrapped=true; ttLabel.TextXAlignment=Enum.TextXAlignment.Left
    ttLabel.TextYAlignment=Enum.TextYAlignment.Top; ttLabel.Text=""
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
local function hideTT() if ttFrame then ttFrame.Visible=false end end
local function attachTT(row, desc)
    if not desc then return end
    local q = Instance.new("TextLabel")
    q.Text="?"; q.TextColor3=P.dim; q.TextSize=11; q.Font=Enum.Font.GothamBold
    q.BackgroundColor3=Color3.fromRGB(40,40,50); q.BorderSizePixel=0
    q.Size=UDim2.fromOffset(14,14); q.Position=UDim2.new(1,-20,0,4)
    q.TextXAlignment=Enum.TextXAlignment.Center
    q.TextYAlignment=Enum.TextYAlignment.Center
    q.ZIndex=5; q.Parent=row; corner(q,7)
    q.MouseEnter:Connect(function() showTT(desc) end)
    q.MouseLeave:Connect(hideTT)
end

-- ========== WHITELIST / ROLE ==========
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

-- ========== ANTI-FLYCAR DETECTION (NEW) ==========
local FLYCAR_MARKERS = {
    "BodyVelocity","BodyGyro","BodyPosition","BodyForce","BodyThrust","BodyAngularVelocity",
    "VectorForce","LineForce","Torque","AlignPosition","AlignOrientation",
    "AngularVelocity","LinearVelocity","RocketPropulsion",
}

local function vehicleHasFlyMarker(vehicle)
    if not vehicle then return false, nil end
    for _, m in ipairs(FLYCAR_MARKERS) do
        local found = vehicle:FindFirstChildWhichIsA(m, true)
        if found then
            -- ignore les markers "sains" des jeux : BodyVelocity avec MaxForce énorme > 1e4 = cheat
            if found:IsA("BodyVelocity") or found:IsA("BodyGyro") then
                local mf = found.MaxForce
                if mf and (mf.X > 1e4 or mf.Y > 1e4 or mf.Z > 1e4) then
                    return true, found
                end
            else
                return true, found
            end
        end
    end
    return false, nil
end

local function vehicleHasVSuiteMarker(vehicle)
    if not vehicle then return false end
    if vehicle:FindFirstChild("VSuiteBV", true) then return true end
    return false
end

local function vehicleIsFlying(vehicle)
    if not vehicle then return false end
    local root = vehicle:FindFirstChild("HumanoidRootPart", true) or vehicle.PrimaryPart
    if not root then
        for _, d in ipairs(vehicle:GetDescendants()) do
            if d:IsA("BasePart") then root = d; break end
        end
    end
    if not root then return false end
    local v = root.AssemblyLinearVelocity
    local absY = math.abs(v.Y)
    local absXZ = math.sqrt(v.X*v.X + v.Z*v.Z)
    -- vol = Y élevé + XZ élevé simultanément, ou Y très haut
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
    -- remonte au Model si c'est un dossier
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

local function notifyFlycar(plr, vehicle, reason)
    if not Config.AntiFlycarNotify then return end
    local nm = plr and plr.Name or "?"
    local vn = vehicle and vehicle.Name or "?"
    warn(string.format("[V-Suite ANTI] Flycar detected: %s in %s (%s) — killed.", nm, vn, reason or "cheat"))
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
            local dist = 0
            local vr = vehicle:FindFirstChild("HumanoidRootPart", true) or vehicle.PrimaryPart
            if vr then dist = (vr.Position - root.Position).Magnitude end
            if dist <= Config.AntiFlycarRange then
                local hasMarker, markerInst = vehicleHasFlyMarker(vehicle)
                local isVSuite = vehicleHasVSuiteMarker(vehicle)
                local isFlying = vehicleIsFlying(vehicle)
                local detected = hasMarker or isVSuite or isFlying

                if detected then
                    local reason = isVSuite and "vsuite" or (isFlying and "flying" or "marker")
                    local key = plr.UserId
                    local last = antiState.killed[key]
                    if not last or now - last > 1 then
                        antiState.killed[key] = now
                        antiState.flycarLog = antiState.flycarLog + 1
                        notifyFlycar(plr, vehicle, reason)
                        if Config.AntiFlycarKillDriver then
                            killCharacter(plr, hum)
                        end
                        if Config.AntiFlycarDeleteCar then
                            pcall(function()
                                vehicle:Destroy()
                            end)
                        end
                        -- tue aussi tous les autres passagers
                        for _, seat in ipairs(vehicle:GetDescendants()) do
                            if seat:IsA("VehicleSeat") or seat:IsA("Seat") then
                                local occupant = seat.Occupant
                                if occupant and occupant.Parent then
                                    pcall(function() occupant.Health = 0 end)
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end

-- ========== INVISIBLE ==========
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
        elseif d:IsA("Decal") or d:IsA("Texture") then
            d.Transparency = 1
        elseif (d:IsA("Accessory") or d:IsA("Hat")) and Config.InvisibleHideAccessories then
            d:Destroy()
        end
    end
    if Config.InvisibleHideName then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            if invisibleState.origNameDisplay == nil then
                invisibleState.origNameDisplay = hum.DisplayDistanceType
            end
            hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
            hum.HealthDisplayDistance = 0
            hum.NameDisplayDistance = 0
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
    if invisibleState.childConn then invisibleState.childConn:Disconnect() end
    local char = getLocalChar()
    if char then
        invisibleState.childConn = char.ChildAdded:Connect(function()
            if Config.InvisibleEnabled then task.wait(0.05); applyInvisible() end
        end)
    end
end
local function disableInvisible()
    if not invisibleState.active then return end
    invisibleState.active = false
    restoreInvisible()
    if invisibleState.charConn then invisibleState.charConn:Disconnect(); invisibleState.charConn=nil end
    if invisibleState.childConn then invisibleState.childConn:Disconnect(); invisibleState.childConn=nil end
end

-- ========== WEAPON SKIN ==========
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

-- ========== NAME SPOOF ==========
local function buildCustomPlayerList()
    if nameSpoofState.customListGui then
        nameSpoofState.customListGui:Destroy()
        nameSpoofState.customListGui = nil
    end
    if not Config.NameSpoofEnabled then return end
    local sg = Instance.new("ScreenGui")
    sg.Name="VSuiteSpoofList"; sg.IgnoreGuiInset=true
    sg.ResetOnSpawn=false; sg.DisplayOrder=8
    sg.Parent=LocalPlayer:WaitForChild("PlayerGui")
    local frame = Instance.new("Frame")
    frame.Size=UDim2.fromOffset(220,260)
    frame.Position=UDim2.new(0,10,0.3,0)
    frame.BackgroundColor3=Color3.fromRGB(24,24,30)
    frame.BorderSizePixel=0; frame.Parent=sg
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
                lbl.Text = "  " .. Config.NameSpoofDisplay
                lbl.TextColor3 = P.accent
            else
                lbl.Text = "  " .. plr.Name
                lbl.TextColor3 = P.text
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
        nameSpoofState.customListGui:Destroy()
        nameSpoofState.customListGui = nil
    end
    pcall(function()
        LocalPlayer:SetAttribute("DisplayName", nil)
        LocalPlayer:SetAttribute("SpoofName", nil)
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
        warn("[V-Suite] Villa auto-saved.")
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
    if not Config.BankPosition then warn("[V-Suite] No bank pos."); return end
    local root = getLocalRoot()
    if not root then return end
    root.Velocity = Vector3.zero
    root.CFrame = CFrame.new(Config.BankPosition) * (root.CFrame - root.CFrame.Position)
end
local function spawnVehicle()
    local now = os.clock()
    if now - vehicleSpawnState.lastSpawn < 1 then return end
    vehicleSpawnState.lastSpawn = now
    if Config.VehicleAssetId == "" then warn("[V-Suite] Set vehicle asset ID."); return end
    local id = tonumber(Config.VehicleAssetId)
    if not id then warn("[V-Suite] Invalid ID."); return end
    local ok, model = pcall(function() return game:GetService("InsertService"):LoadAsset(id) end)
    if not ok or not model then warn("[V-Suite] Could not load vehicle."); return end
    for _, child in ipairs(model:GetDescendants()) do
        if child:IsA("BasePart") then child.Anchored=false; child.CanCollide=true end
    end
    model.Parent = Workspace
    local root = getLocalRoot()
    if root and model:IsA("Model") then
        model:PivotTo(CFrame.new(root.Position + root.CFrame.LookVector * 8 + Vector3.new(0, 3, 0)))
    end
    warn("[V-Suite] Vehicle spawned.")
end

-- ========== KEYBINDS ==========
UIS.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.UserInputType ~= Enum.UserInputType.Keyboard then return end

    if input.KeyCode == Config.UIToggleKey and Win then Win.Visible = not Win.Visible; return end

    if villaState.bindingMode then
        if villaState.bindingMode == "villa_tp" then Config.VillaTeleportKey = input.KeyCode
        elseif villaState.bindingMode == "villa_save" then Config.VillaSaveKey = input.KeyCode
        elseif villaState.bindingMode == "ui" then Config.UIToggleKey = input.KeyCode
        elseif villaState.bindingMode == "aim" then Config.AimbotKey = input.KeyCode
        elseif villaState.bindingMode == "fakelag" then Config.FakeLagKey = input.KeyCode
        elseif villaState.bindingMode == "bank_tp" then Config.BankTPKey = input.KeyCode
        end
        villaState.bindingMode = nil
        return
    end

    if input.KeyCode == Config.VillaTeleportKey and Config.VillaTeleportEnabled then
        teleportToVilla()
    elseif input.KeyCode == Config.VillaSaveKey then
        local root = getLocalRoot()
        if root then Config.VillaSavedPosition = root.Position; warn("[V-Suite] Villa saved.") end
    elseif input.KeyCode == Config.AimbotKey then
        if Config.AimbotKeyMode == "Hold" then aimState.holding = true
        elseif Config.AimbotKeyMode == "Toggle" then aimState.toggled = not aimState.toggled end
    elseif input.KeyCode == Config.FakeLagKey then
        if Config.FakeLagMode == "Hold" then fakeLagState.holding = true
        else fakeLagState.toggled = not fakeLagState.toggled end
    elseif input.KeyCode == Config.BankTPKey and Config.BankTPEnabled then
        teleportToBank()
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
screenGui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
screenGui.Parent=LocalPlayer:WaitForChild("PlayerGui")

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

local tabNames = {"Combat", "Aimbot", "Survival", "Anti", "Fake Lag", "Weapon Skin", "Name Spoof", "Villa", "Settings"}
for i, name in ipairs(tabNames) do
    local btn = Instance.new("TextButton")
    btn.Text = name
    btn.TextColor3 = (name=="Combat") and P.text or P.dim
    btn.TextSize = 11; btn.Font=Enum.Font.Gotham
    btn.BackgroundTransparency=1
    btn.Size=UDim2.fromOffset(64, 40)
    btn.Position=UDim2.fromOffset(4 + (i-1) * 66, 0)
    btn.Parent=TabBar
    local ul = Instance.new("Frame")
    ul.Size=UDim2.new(0, 26, 0, 2)
    ul.Position=UDim2.new(0.5, -13, 1, -2)
    ul.BackgroundColor3=P.accent; ul.BorderSizePixel=0
    ul.Visible=(name=="Combat"); ul.Parent=btn
    corner(ul,1)
    tabButtons[name] = btn
    tabUnderlines[name] = ul
end

local OptionsPane = Instance.new("Frame")
OptionsPane.Size=UDim2.new(1,-12,1,-48)
OptionsPane.Position=UDim2.new(0,6,0,44)
OptionsPane.BackgroundColor3=P.panel
OptionsPane.BorderSizePixel=0; OptionsPane.Parent=Win
corner(OptionsPane,8); stroke(OptionsPane,P.border,1)

OptionsScroll = Instance.new("ScrollingFrame")
OptionsScroll.Size=UDim2.new(1,-8,1,-8)
OptionsScroll.Position=UDim2.fromOffset(4,4)
OptionsScroll.BackgroundTransparency=1
OptionsScroll.BorderSizePixel=0
OptionsScroll.ScrollBarThickness=3
OptionsScroll.ScrollBarImageColor3=P.accent
OptionsScroll.CanvasSize=UDim2.new(0,0,0,0)
OptionsScroll.AutomaticCanvasSize=Enum.AutomaticSize.Y
OptionsScroll.Parent=OptionsPane

local OptionsLayout = Instance.new("UIListLayout")
OptionsLayout.SortOrder=Enum.SortOrder.LayoutOrder
OptionsLayout.Padding=UDim.new(0,4)
OptionsLayout.Parent=OptionsScroll

StatusLbl = Instance.new("TextLabel")
StatusLbl.Text="V-Suite v5.6"
StatusLbl.TextColor3=P.text; StatusLbl.TextSize=11; StatusLbl.Font=Enum.Font.Gotham
StatusLbl.BackgroundColor3=P.bg
StatusLbl.BorderSizePixel=0
StatusLbl.Size=UDim2.fromOffset(320,26)
StatusLbl.AnchorPoint=Vector2.new(0.5,1)
StatusLbl.Position=UDim2.new(0.5,0,1,-6)
StatusLbl.Parent=Win
corner(StatusLbl,6); stroke(StatusLbl,P.border,1)

-- ========== TOGGLE WIDGET (gear + pill) ==========
local function makeToggle(parent, initial, onChanged)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.fromOffset(64, 24)
    holder.BackgroundTransparency = 1
    holder.Parent = parent
    holder.AnchorPoint = Vector2.new(0, 0.5)

    local gear = Instance.new("TextLabel")
    gear.Text = "⚙"
    gear.TextColor3 = initial and Color3.fromRGB(180,180,195) or P.dim
    gear.TextSize = 18
    gear.Font = Enum.Font.GothamBold
    gear.BackgroundTransparency = 1
    gear.Size = UDim2.fromOffset(20, 24)
    gear.Position = UDim2.fromOffset(0, 0)
    gear.TextXAlignment = Enum.TextXAlignment.Center
    gear.TextYAlignment = Enum.TextYAlignment.Center
    gear.Parent = holder

    local pill = Instance.new("Frame")
    pill.Size = UDim2.fromOffset(38, 20)
    pill.Position = UDim2.fromOffset(26, 2)
    pill.BackgroundColor3 = initial and P.accent or P.off
    pill.BorderSizePixel = 0
    pill.Parent = holder
    corner(pill, 10)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(16, 16)
    knob.BackgroundColor3 = Color3.new(1, 1, 1)
    knob.BorderSizePixel = 0
    knob.AnchorPoint = Vector2.new(0, 0.5)
    knob.Position = initial and UDim2.new(1, -18, 0.5, 0) or UDim2.new(0, 2, 0.5, 0)
    knob.Parent = pill
    corner(knob, 8)

    local state = initial
    local btn = Instance.new("TextButton")
    btn.BackgroundTransparency = 1
    btn.Size = UDim2.fromScale(1, 1)
    btn.Text = ""
    btn.Parent = pill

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

local function makeSlider(parent, label, min, max, default, increment, onChanged, desc, unit)
    local row = Instance.new("Frame")
    row.Size=UDim2.new(1,0,0,44)
    row.BackgroundTransparency=1; row.Parent=parent
    local lbl = Instance.new("TextLabel")
    lbl.Text=label; lbl.TextColor3=P.text; lbl.TextSize=12; lbl.Font=Enum.Font.Gotham
    lbl.BackgroundTransparency=1
    lbl.Size=UDim2.new(1,-80,0,18); lbl.Position=UDim2.fromOffset(8,0)
    lbl.TextXAlignment=Enum.TextXAlignment.Left; lbl.Parent=row
    local valLbl = Instance.new("TextLabel")
    valLbl.Text=tostring(default)..(unit or "")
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
    knob.Size=UDim2.fromOffset(12,12)
    knob.AnchorPoint=Vector2.new(0.5,0.5)
    knob.Position=UDim2.new(pct,0,0.5,0)
    knob.BackgroundColor3=Color3.new(1,1,1)
    knob.BorderSizePixel=0; knob.Parent=track
    corner(knob,6)
    local dragging = false
    local btn = Instance.new("TextButton")
    btn.BackgroundTransparency=1
    btn.Size=UDim2.fromScale(1,1); btn.Text=""
    btn.Parent=track
    local function updateFromX(x)
        local rel = math.clamp((x - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
        local val = min + (max-min)*rel
        val = math.floor(val/increment + 0.5) * increment
        val = math.clamp(val, min, max)
        valLbl.Text = tostring(math.floor(val))..(unit or "")
        fill.Size = UDim2.new(rel,0,1,0)
        knob.Position = UDim2.new(rel,0,0.5,0)
        if onChanged then onChanged(val) end
    end
    btn.MouseButton1Down:Connect(function() dragging = true end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then updateFromX(input.Position.X) end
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
    btn.BackgroundColor3=P.row
    btn.BorderSizePixel=0
    btn.Text=label
    btn.TextColor3=P.text; btn.TextSize=12; btn.Font=Enum.Font.Gotham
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
    box.BackgroundColor3=P.bg
    box.BorderSizePixel=0
    box.Text=initial or ""
    box.PlaceholderText=placeholder or ""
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
    btn.BackgroundColor3=P.accent
    btn.BorderSizePixel=0
    btn.Text="Rebind"
    btn.TextColor3=P.text; btn.TextSize=11; btn.Font=Enum.Font.Gotham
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
    local swatchSize = 32
    local gap = 6
    local startX = 8
    local startY = 24
    local swatchFrames = {}
    for i, col in ipairs(PRESETS) do
        local swatch = Instance.new("Frame")
        swatch.Size = UDim2.fromOffset(swatchSize, swatchSize)
        swatch.Position = UDim2.fromOffset(startX + ((i-1) % 8) * (swatchSize + gap), startY)
        swatch.BackgroundColor3 = col
        swatch.BorderSizePixel = 0
        swatch.Parent = row
        corner(swatch, 6)
        local selStroke = Instance.new("UIStroke")
        selStroke.Color = Color3.new(1,1,1)
        selStroke.Thickness = 2
        selStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        selStroke.Enabled = (col == selected)
        selStroke.Parent = swatch
        swatchFrames[i] = { stroke=selStroke, color=col }
        local btn = Instance.new("TextButton")
        btn.BackgroundTransparency = 1
        btn.Size = UDim2.fromScale(1,1)
        btn.Text = ""
        btn.Parent = swatch
        btn.MouseButton1Click:Connect(function()
            selected = col
            for _, sf in ipairs(swatchFrames) do
                sf.stroke.Enabled = (sf.color == selected)
            end
            if onChanged then onChanged(col) end
        end)
    end
    attachTT(row, desc)
    return row
end

-- ========== TABS ==========
local function clearScroll()
    for _, c in ipairs(OptionsScroll:GetChildren()) do
        if not c:IsA("UIListLayout") then c:Destroy() end
    end
end

local function buildCombatTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Wallbang V2", "Tire à travers murs, voitures et corps au sol.")
    makeToggleRow(OptionsScroll, "Wallbang", Config.Wallbang, function(v) Config.Wallbang=v end, "Mode wallbang de base.")
    makeToggleRow(OptionsScroll, "All Walls", Config.WallbangAllWalls, function(v) Config.WallbangAllWalls=v end, "Neutralise tous les murs.")
    makeToggleRow(OptionsScroll, "All Cars", Config.WallbangAllCars, function(v) Config.WallbangAllCars=v end, "Les balles traversent les véhicules.")
    makeToggleRow(OptionsScroll, "Downed Targets", Config.WallbangDowned, function(v) Config.WallbangDowned=v end, "Cible les joueurs à terre.")
    makeToggleRow(OptionsScroll, "Hit Players In Cars", Config.HitPlayersInCars, function(v) Config.HitPlayersInCars=v end, "Cible aussi les joueurs en véhicule.")

    makeSectionHeader(OptionsScroll, "Silent Aim", "Tire sur la cible sans bouger la caméra.")
    makeToggleRow(OptionsScroll, "Silent Aim", Config.SilentAim, function(v) Config.SilentAim=v end, "Redirige les tirs vers la cible.")
    makeSlider(OptionsScroll, "Silent FOV", 10, 300, Config.SilentAimFOV, 5, function(v) Config.SilentAimFOV=v end, "FOV du silent aim.")
    makeSlider(OptionsScroll, "Silent Distance", 100, 1500, Config.SilentAimDistance, 50, function(v) Config.SilentAimDistance=v end, "Distance max.")

    makeSectionHeader(OptionsScroll, "Ragebot", "Tire automatiquement dans le FOV.")
    makeToggleRow(OptionsScroll, "Ragebot", Config.Ragebot, function(v) Config.Ragebot=v end, "Active le ragebot.")
    makeToggleRow(OptionsScroll, "Auto Fire", Config.RagebotAutoFire, function(v) Config.RagebotAutoFire=v end, "Le ragebot tire tout seul.")

    makeSectionHeader(OptionsScroll, "Combat Misc", "Réglages annexes.")
    makeToggleRow(OptionsScroll, "No Reload", Config.NoReload, function(v) Config.NoReload=v end, "Chargeur infini.")
    makeToggleRow(OptionsScroll, "No Spread", Config.NoSpread, function(v) Config.NoSpread=v end, "Supprime la dispersion.")
    makeToggleRow(OptionsScroll, "No Recoil", Config.NoRecoil, function(v) Config.NoRecoil=v end, "Supprime le recul.")
    makeToggleRow(OptionsScroll, "Rapid Fire", Config.RapidFire, function(v) Config.RapidFire=v end, "Tire aussi vite que possible.")
    makeToggleRow(OptionsScroll, "Full Auto", Config.FullAuto, function(v) Config.FullAuto=v end, "Force toutes les armes en auto.")
    makeToggleRow(OptionsScroll, "Bullet Tracers", Config.BulletTracers, function(v) Config.BulletTracers=v end, "Ligne visuelle entre toi et la cible.")
    makeToggleRow(OptionsScroll, "Hitmarkers", Config.Hitmarkers, function(v) Config.Hitmarkers=v end, "Croix rouge au centre quand tu touches.")
    makeToggleRow(OptionsScroll, "Auto Trigger", Config.AutoTrigger, function(v) Config.AutoTrigger=v end, "Clique auto quand une cible est dans le FOV.")
end

local function buildAimbotTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Aimbot", "Réglages généraux de l'aimbot.")
    makeToggleRow(OptionsScroll, "Aimbot", Config.AimbotEnabled, function(v) Config.AimbotEnabled=v end, "Active l'aimbot.")
    makeToggleRow(OptionsScroll, "Hold Key", Config.AimbotKeyMode=="Hold", function(v)
        Config.AimbotKeyMode = v and "Hold" or "Toggle"
    end, "Hold = maintenir la touche. Sinon Toggle.")
    makeKeybindRow(OptionsScroll, "Aimbot Key", Config.AimbotKey, "aim", "Touche qui active l'aimbot.")
    makeSlider(OptionsScroll, "FOV", 10, 300, Config.AimbotFOV, 5, function(v) Config.AimbotFOV=v end, "Rayon de recherche.")
    makeSlider(OptionsScroll, "Max Distance", 100, 1500, Config.AimbotMaxDistance, 50, function(v) Config.AimbotMaxDistance=v end, "Distance max.")
    makeSlider(OptionsScroll, "Smooth", 0, 100, Config.AimbotSmooth, 1, function(v) Config.AimbotSmooth=v end, "Lissage de la visée.")
    makeSlider(OptionsScroll, "Hit Chance", 0, 100, Config.AimbotHitChance, 5, function(v) Config.AimbotHitChance=v end, "Probabilité de hit par tir.")
    makeToggleRow(OptionsScroll, "Humanize", Config.AimbotHumanize, function(v) Config.AimbotHumanize=v end, "Décalage aléatoire.")
    makeToggleRow(OptionsScroll, "Prediction", Config.AimbotPrediction, function(v) Config.AimbotPrediction=v end, "Anticipe le mouvement.")
    makeToggleRow(OptionsScroll, "Circle FOV", Config.AimbotCircleFOV, function(v) Config.AimbotCircleFOV=v end, "Cercle visuel autour du curseur.")
end

local function buildSurvivalTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Survival", "Modes de survie.")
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
    end, "Force tes HP à 1 000 000.")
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
    end, "Traverse les murs et le sol.")
    makeToggleRow(OptionsScroll, "Invisible", Config.InvisibleEnabled, function(v)
        Config.InvisibleEnabled = v
        if v then enableInvisible() else disableInvisible() end
    end, "Tout devient invisible.")

    makeSectionHeader(OptionsScroll, "Movement", "Vitesse, saut, comportement.")
    makeToggleRow(OptionsScroll, "Speed Boost", Config.SpeedBoostEnabled, function(v) Config.SpeedBoostEnabled=v end, "Force la vitesse de marche.")
    makeSlider(OptionsScroll, "Walk Speed", 16, 300, Config.WalkSpeed, 4, function(v) Config.WalkSpeed=v end, "Vitesse de marche.")
    makeToggleRow(OptionsScroll, "Jump Boost", Config.JumpBoostEnabled, function(v) Config.JumpBoostEnabled=v end, "Force la puissance de saut.")
    makeSlider(OptionsScroll, "Jump Power", 50, 500, Config.JumpPower, 10, function(v) Config.JumpPower=v end, "Puissance de saut.")
    makeToggleRow(OptionsScroll, "No Ragdoll", Config.NoRagdoll, function(v) Config.NoRagdoll=v end, "Désactive le ragdoll.")

    makeSectionHeader(OptionsScroll, "Freeze Aura", "Gèle les joueurs autour de toi.")
    makeToggleRow(OptionsScroll, "Freeze Aura", Config.FreezeAuraEnabled, function(v) Config.FreezeAuraEnabled=v end, "Gèle les joueurs dans le rayon.")
    makeSlider(OptionsScroll, "Freeze Radius", 5, 100, Config.FreezeAuraRadius, 5, function(v) Config.FreezeAuraRadius=v end, "Rayon de l'aura.")
end

-- ========== ANTI TAB (NEW) ==========
local function buildAntiTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Anti-Flycar Kill", "Tue quiconque conduit un véhicule modifié pour voler.")
    makeToggleRow(OptionsScroll, "Enable Anti-Flycar", Config.AntiFlycarEnabled, function(v) Config.AntiFlycarEnabled=v end,
        "Détecte les véhicules qui volent (BodyVelocity/BodyGyro/VectorForce/AlignPosition, marqueur VSuite, Y-vel élevée) et agit.")
    makeToggleRow(OptionsScroll, "Kill Driver", Config.AntiFlycarKillDriver, function(v) Config.AntiFlycarKillDriver=v end,
        "Tue le conducteur du véhicule détecté (Health=0).")
    makeToggleRow(OptionsScroll, "Delete Vehicle", Config.AntiFlycarDeleteCar, function(v) Config.AntiFlycarDeleteCar=v end,
        "Détruit le véhicule détecté après avoir tué le conducteur.")
    makeSlider(OptionsScroll, "Detection Range", 100, 5000, Config.AntiFlycarRange, 100, function(v) Config.AntiFlycarRange=v end,
        "Distance max pour détecter un flycar (studs).")
    makeToggleRow(OptionsScroll, "Notify", Config.AntiFlycarNotify, function(v) Config.AntiFlycarNotify=v end,
        "Affiche un message dans la console quand un flycar est neutralisé.")
    makeToggleRow(OptionsScroll, "Ignore Whitelist", Config.AntiFlycarIgnoreWhitelist, function(v) Config.AntiFlycarIgnoreWhitelist=v end,
        "Si activé, ignore la whitelist (kill même les whitelistés).")

    makeSectionHeader(OptionsScroll, "Anti-Joueur", "Protections personnelles automatiques.")
    makeToggleRow(OptionsScroll, "Anti-AFK", Config.AntiAFK, function(v) Config.AntiAFK=v end,
        "Envoie un clic virtuel toutes les 25s pour ne pas être AFK-kick.")
    makeToggleRow(OptionsScroll, "Anti-Kick", Config.AntiKick, function(v) Config.AntiKick=v end,
        "Hook les appels de kick côté client (bloque les kicks locaux).")
    makeToggleRow(OptionsScroll, "Anti-Arrest", Config.AntiArrest, function(v) Config.AntiArrest=v end,
        "Empêche le serveur de te mettre en état 'arrested' (bloque le ragdoll forcé).")
    makeToggleRow(OptionsScroll, "Anti-Knock", Config.AntiKnock, function(v) Config.AntiKnock=v end,
        "Réduit les knockbacks (velocity XZ clamp).")
    makeToggleRow(OptionsScroll, "Anti-Slow", Config.AntiSlow, function(v) Config.AntiSlow=v end,
        "Force WalkSpeed minimum si le serveur tente de te ralentir.")
    makeToggleRow(OptionsScroll, "Anti-Ragdoll", Config.AntiRagdoll, function(v) Config.AntiRagdoll=v end,
        "Désactive les états Ragdoll et FallingDown du Humanoid.")

    makeSectionHeader(OptionsScroll, "Anti-Exploit", "Défense basique contre les autres joueurs.")
    makeToggleRow(OptionsScroll, "Anti-God", Config.AntiGod, function(v) Config.AntiGod=v end,
        "Si un joueur a 1 000 000+ HP, force ses dégâts de contact à 0.")
    makeToggleRow(OptionsScroll, "Anti-Speed", Config.AntiSpeed, function(v) Config.AntiSpeed=v end,
        "Détecte les joueurs qui bougent plus vite que Anti-Speed-Max et log.")
    makeSlider(OptionsScroll, "Anti-Speed Max", 20, 300, Config.AntiSpeedMax, 4, function(v) Config.AntiSpeedMax=v end,
        "Vitesse max tolérée (studs/s) avant d'être considéré comme cheat.")
    makeToggleRow(OptionsScroll, "Anti-FlyChar", Config.AntiFlyChar, function(v) Config.AntiFlyChar=v end,
        "Détecte les joueurs qui volent à pied (Y-vel > Anti-Fly-Char-Y) et log.")
    makeSlider(OptionsScroll, "Anti-Fly-Char Y", 5, 200, Config.AntiFlyCharY, 5, function(v) Config.AntiFlyCharY=v end,
        "Vitesse verticale (studs/s) considérée comme vol.")

    makeSectionHeader(OptionsScroll, "Info", "Compteurs et actions manuelles.")
    makeButtonRow(OptionsScroll, "Scan Flycars Now", function()
        if not Config.AntiFlycarEnabled then Config.AntiFlycarEnabled = true end
        antiState.lastScan = 0
        checkAntiFlycar()
        warn("[V-Suite ANTI] Manual scan done. Total kills: " .. tostring(antiState.flycarLog))
    end, "Force un scan immédiat de tous les flycars.")
end

local function buildFakeLagTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Fake Lag", "Une seule option : activer + ms.")
    makeToggleRow(OptionsScroll, "Enable Fake Lag", Config.FakeLagEnabled, function(v)
        Config.FakeLagEnabled = v
        if v then installFakeLag() else uninstallFakeLag() end
    end, "Active le fake lag.")
    makeSlider(OptionsScroll, "Delay (ms)", 50, 2000, Config.FakeLagMs, 50, function(v) Config.FakeLagMs = v end, "Délai en millisecondes.", "ms")
    makeKeybindRow(OptionsScroll, "Fake Lag Key", Config.FakeLagKey, "fakelag", "Touche pour activer (Hold).")
end

local function buildWeaponSkinTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Weapon Skin", "Active le skin, choisis une couleur.")
    makeToggleRow(OptionsScroll, "Enable Weapon Skin", Config.WeaponSkinEnabled, function(v)
        Config.WeaponSkinEnabled = v
        if v then
            enableWeaponSkinHooks()
            applyWeaponSkin()
        else
            clearWeaponSkin()
            disableWeaponSkinHooks()
        end
    end, "Applique la couleur à toutes tes armes.")
    makeColorPicker(OptionsScroll, Config.WeaponSkinColor, function(col)
        Config.WeaponSkinColor = col
        if Config.WeaponSkinEnabled then
            clearWeaponSkin(); applyWeaponSkin()
        end
    end, "Choisis la couleur du skin.")
end

local function buildNameSpoofTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Name Spoof", "Entre le nom, clique Enable.")
    local _, nameBox = makeTextInput(OptionsScroll, "Spoofed Name", Config.NameSpoofDisplay, "Guest_1337", function(v)
        Config.NameSpoofDisplay = v
    end, "Le faux nom qui remplace le tien.")
    makeButtonRow(OptionsScroll, "Enable Name Spoof", function()
        Config.NameSpoofEnabled = true
        clearNameSpoof(); applyNameSpoof()
        warn("[V-Suite] Name Spoof ENABLED — " .. Config.NameSpoofDisplay)
    end, "Active le spoof.")
    makeButtonRow(OptionsScroll, "Disable Name Spoof", function()
        Config.NameSpoofEnabled = false
        clearNameSpoof()
        warn("[V-Suite] Name Spoof DISABLED")
    end, "Désactive le spoof.")
    makeButtonRow(OptionsScroll, "Reapply", function()
        if Config.NameSpoofEnabled then clearNameSpoof(); applyNameSpoof() end
    end, "Réapplique si le jeu reset.")
end

local function buildVillaTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "Villa TP", "Téléportation vers ta villa.")
    makeToggleRow(OptionsScroll, "Villa TP Enabled", Config.VillaTeleportEnabled, function(v) Config.VillaTeleportEnabled = v end, "Active le TP villa.")
    makeKeybindRow(OptionsScroll, "Villa TP Key", Config.VillaTeleportKey, "villa_tp", "Touche TP villa.")
    makeKeybindRow(OptionsScroll, "Save Villa Key", Config.VillaSaveKey, "villa_save", "Touche save villa.")
    makeButtonRow(OptionsScroll, "Save Villa Now", function()
        local root = getLocalRoot()
        if root then Config.VillaSavedPosition = root.Position; warn("[V-Suite] Villa saved.") end
    end, "Sauvegarde ta position actuelle.")
    makeButtonRow(OptionsScroll, "TP Now", function() teleportToVilla() end, "Téléporte à la villa.")

    makeSectionHeader(OptionsScroll, "Bank TP", "Téléportation vers la banque.")
    makeToggleRow(OptionsScroll, "Bank TP Enabled", Config.BankTPEnabled, function(v) Config.BankTPEnabled=v end, "Active le TP banque.")
    makeKeybindRow(OptionsScroll, "Bank TP Key", Config.BankTPKey, "bank_tp", "Touche TP banque.")
    makeButtonRow(OptionsScroll, "TP to Bank", function() teleportToBank() end, "Téléporte à la banque.")

    makeSectionHeader(OptionsScroll, "Vehicle", "Spawn de véhicule personnalisé.")
    makeToggleRow(OptionsScroll, "Enable Vehicle Spawn", Config.VehicleSpawnEnabled, function(v)
        Config.VehicleSpawnEnabled = v
        if v then spawnVehicle() end
    end, "Active le spawn de véhicule.")
    local _, assetBox = makeTextInput(OptionsScroll, "Vehicle Asset ID", Config.VehicleAssetId, "123456789", function(v)
        Config.VehicleAssetId = v
    end, "ID de l'asset Roblox.")
    makeButtonRow(OptionsScroll, "Spawn Vehicle Now", function() spawnVehicle() end, "Spawn immédiat.")
    makeToggleRow(OptionsScroll, "Vehicle Fly", Config.VehicleFly, function(v) Config.VehicleFly=v end, "Fait voler le véhicule.")
    makeSlider(OptionsScroll, "Fly Speed", 20, 500, Config.VehicleFlySpeed, 10, function(v) Config.VehicleFlySpeed=v end, "Vitesse de vol.")
    makeToggleRow(OptionsScroll, "Vehicle Jump", Config.VehicleJump, function(v) Config.VehicleJump=v end, "Espace = saut.")
    makeToggleRow(OptionsScroll, "Vehicle Shoot", Config.VehicleShoot, function(v) Config.VehicleShoot=v end, "Tir depuis un véhicule.")
end

local function buildSettingsTab()
    clearScroll()
    makeSectionHeader(OptionsScroll, "UI", "Réglages interface.")
    makeKeybindRow(OptionsScroll, "UI Toggle Key", Config.UIToggleKey, "ui", "Touche pour ouvrir/fermer.")
    makeToggleRow(OptionsScroll, "Tooltips", Config.TooltipsEnabled, function(v) Config.TooltipsEnabled=v end, "Active/désactive les infobulles ?.")
    makeSlider(OptionsScroll, "Preview Spin Speed", 0, 200, Config.PreviewSpinSpeed, 5, function(v) Config.PreviewSpinSpeed=v end, "Vitesse de rotation de l'aperçu.")
end

local function switchTab(name)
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
    elseif name == "Fake Lag" then buildFakeLagTab()
    elseif name == "Weapon Skin" then buildWeaponSkinTab()
    elseif name == "Name Spoof" then buildNameSpoofTab()
    elseif name == "Villa" then buildVillaTab()
    elseif name == "Settings" then buildSettingsTab()
    end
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

            -- Anti-Kick (bloque Kick/KickPlayer appelés sur LocalPlayer)
            if Config.AntiKick then
                if (method == "Kick" or method == "kick" or method == "KickPlayer") then
                    local target = self
                    if (typeof(target) == "Instance" and target == LocalPlayer)
                        or (typeof(args[1]) == "Instance" and args[1] == LocalPlayer) then
                        return nil
                    end
                end
            end

            local isFire = method == "Raycast" or method == "Fire" or method == "Hit"
                or method == "Shoot" or method == "FireWeapon" or method == "FireServer" or method == "Attack"
            if isFire then
                if Config.WallbangAllWalls then
                    for i = 1, #args do
                        if typeof(args[i]) == "RaycastParams" then
                            pcall(function()
                                args[i].FilterDescendantsInstances = { LocalPlayer.Character }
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
                            if d < bd then bd = d; best = plr end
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

    -- Anti-AFK
    if Config.AntiAFK and now - antiState.lastAFK >= 25 then
        antiState.lastAFK = now
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new(0, 0))
        end)
    end

    -- Anti-Slow (force min WalkSpeed si > 0 anormalement bas)
    if Config.AntiSlow and hum then
        local targetSpeed = Config.SpeedBoostEnabled and Config.WalkSpeed or 16
        if hum.WalkSpeed > 0 and hum.WalkSpeed < targetSpeed then
            pcall(function() hum.WalkSpeed = targetSpeed end)
        end
    end

    -- Anti-Knock (clamp velocity)
    if Config.AntiKnock and root then
        local v = root.AssemblyLinearVelocity
        local mag = math.sqrt(v.X*v.X + v.Z*v.Z)
        if mag > 80 then
            pcall(function()
                root.AssemblyLinearVelocity = Vector3.new(v.X/mag*40, v.Y, v.Z/mag*40)
            end)
        end
    end

    -- Anti-Ragdoll
    if Config.AntiRagdoll and hum then
        pcall(function()
            hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
            hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
            if hum.PlatformStand then hum.PlatformStand = false end
        end)
    end

    -- Anti-Arrest : force Running si le hum est en état bizarre
    if Config.AntiArrest and hum then
        local state = hum:GetState()
        if state == Enum.HumanoidStateType.PlatformStanding then
            pcall(function()
                hum.PlatformStand = false
                hum:ChangeState(Enum.HumanoidStateType.Running)
            end)
        end
    end

    -- Anti-Flycar
    if Config.AntiFlycarEnabled then
        checkAntiFlycar()
    end

    -- Anti-God : si un joueur a > 1e6 HP, on log
    if Config.AntiGod then
        if now - antiState.lastSpeedKick >= 2 then
            antiState.lastSpeedKick = now
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr == LocalPlayer then continue end
                if Config.AntiFlycarIgnoreWhitelist and isWhitelisted(plr) then continue end
                local c = plr.Character
                if c then
                    local h = c:FindFirstChildOfClass("Humanoid")
                    if h and h.MaxHealth > 100000 then
                        pcall(function() h.MaxHealth = 100; h.Health = 1 end)
                    end
                end
            end
        end
    end

    -- Anti-Speed & Anti-FlyChar : log seulement (pas de kill par défaut)
    if Config.AntiSpeed and root then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr == LocalPlayer then continue end
            if isWhitelisted(plr) and not Config.AntiFlycarIgnoreWhitelist then continue end
            local c = plr.Character
            if c then
                local hrp = c:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local v = hrp.AssemblyLinearVelocity
                    local spd = math.sqrt(v.X*v.X + v.Y*v.Y + v.Z*v.Z)
                    if spd > Config.AntiSpeedMax then
                        -- log seulement, pas de kill
                    end
                end
            end
        end
    end
    if Config.AntiFlyChar and root then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr == LocalPlayer then continue end
            local c = plr.Character
            if c then
                local hrp = c:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local vy = hrp.AssemblyLinearVelocity.Y
                    if vy > Config.AntiFlyCharY then
                        -- log seulement
                    end
                end
            end
        end
    end
end

-- ========== MAIN LOOP ==========
RunService.Heartbeat:Connect(function()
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
                            origWalk=hum.WalkSpeed, origJump=hum.JumpPower,
                            origPlatform=hum.PlatformStand }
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
                if not char then
                    freezeState.frozen[plr] = nil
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

    local s = "V-Suite v5.6"
    if Config.AimbotEnabled then s = s.." | AIM" end
    if Config.SilentAim then s = s.." | SILENT" end
    if Config.Ragebot then s = s.." | RAGE" end
    if Config.FakeLagEnabled then s = s.." | FL" end
    if Config.WeaponSkinEnabled then s = s.." | SKIN" end
    if Config.NameSpoofEnabled then s = s.." | SPOOF" end
    if Config.InvisibleEnabled then s = s.." | INVIS" end
    if Config.VillaTeleportEnabled then s = s.." | VILLA" end
    if Config.AntiFlycarEnabled then s = s.." | ANTIFLY:"..tostring(antiState.flycarLog) end
    StatusLbl.Text = s
end)

-- ========== INIT ==========
task.wait(0.1)
switchTab("Combat")
enableHook()

warn("[V-Suite v5.6] Loaded — Anti tab + Flycar killer active.")
