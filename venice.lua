--[[ VENICE.WTF v11 — ROB RUSH | RShift menu · End panic · F fly · V noclip · X spin · G tung ]]
local VERSION = "11.0"
if getgenv and getgenv().VeniceRR then pcall(getgenv().VeniceRR.Unload) end

local bootOk, bootErr = pcall(function()

-- ===================== SERVICES =====================
local Players    = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS        = game:GetService("UserInputService")
local VIM        = game:GetService("VirtualInputManager")
local VU         = game:GetService("VirtualUser")
local Tween      = game:GetService("TweenService")
local HS         = game:GetService("HttpService")
local TS         = game:GetService("TeleportService")
local Lighting   = game:GetService("Lighting")
local Stats      = game:GetService("Stats")
local LP         = Players.LocalPlayer
local Mouse      = LP:GetMouse()
local Camera     = workspace.CurrentCamera
local fpp        = rawget(getfenv(), "fireproximityprompt")
local fcd        = rawget(getfenv(), "fireclickdetector")
local hasDrawing = pcall(function() return Drawing.new("Square") end)

-- ===================== THEME =====================
local THEMES = {
    Blue     = { accent=Color3.fromRGB(56,132,255), accent2=Color3.fromRGB(24,72,200), bg=Color3.fromRGB(8,10,15),   panel=Color3.fromRGB(13,17,24), card=Color3.fromRGB(19,24,33), hover=Color3.fromRGB(27,33,45), border=Color3.fromRGB(34,42,56), text=Color3.fromRGB(236,241,250), dim=Color3.fromRGB(128,140,160), good=Color3.fromRGB(90,235,150), warn=Color3.fromRGB(255,196,88), bad=Color3.fromRGB(255,96,110) },
    Midnight = { accent=Color3.fromRGB(112,116,255),accent2=Color3.fromRGB(64,54,206), bg=Color3.fromRGB(7,8,13),    panel=Color3.fromRGB(12,14,22), card=Color3.fromRGB(18,21,31), hover=Color3.fromRGB(26,30,43), border=Color3.fromRGB(31,36,50), text=Color3.fromRGB(234,237,248), dim=Color3.fromRGB(126,132,155), good=Color3.fromRGB(90,235,150), warn=Color3.fromRGB(255,196,88), bad=Color3.fromRGB(255,96,110) },
    Violet   = { accent=Color3.fromRGB(176,92,255), accent2=Color3.fromRGB(122,32,204), bg=Color3.fromRGB(10,8,15),   panel=Color3.fromRGB(16,13,24), card=Color3.fromRGB(23,18,33), hover=Color3.fromRGB(32,25,45), border=Color3.fromRGB(40,32,55), text=Color3.fromRGB(241,237,250), dim=Color3.fromRGB(148,134,168), good=Color3.fromRGB(90,235,150), warn=Color3.fromRGB(255,196,88), bad=Color3.fromRGB(255,96,110) },
    Emerald  = { accent=Color3.fromRGB(24,196,138), accent2=Color3.fromRGB(6,124,90),   bg=Color3.fromRGB(7,11,10),  panel=Color3.fromRGB(12,19,17), card=Color3.fromRGB(17,26,23), hover=Color3.fromRGB(24,36,32), border=Color3.fromRGB(30,45,40), text=Color3.fromRGB(232,245,240), dim=Color3.fromRGB(128,152,142), good=Color3.fromRGB(90,235,150), warn=Color3.fromRGB(255,196,88), bad=Color3.fromRGB(255,96,110) },
    Rose     = { accent=Color3.fromRGB(246,68,102), accent2=Color3.fromRGB(190,18,60),  bg=Color3.fromRGB(12,8,11),   panel=Color3.fromRGB(19,13,17), card=Color3.fromRGB(26,18,24), hover=Color3.fromRGB(36,25,33), border=Color3.fromRGB(45,31,40), text=Color3.fromRGB(249,237,241), dim=Color3.fromRGB(163,138,148), good=Color3.fromRGB(90,235,150), warn=Color3.fromRGB(255,196,88), bad=Color3.fromRGB(255,96,110) },
    Mono     = { accent=Color3.fromRGB(226,226,232),accent2=Color3.fromRGB(146,146,155),bg=Color3.fromRGB(9,9,10),    panel=Color3.fromRGB(16,16,18), card=Color3.fromRGB(23,23,26), hover=Color3.fromRGB(32,32,36), border=Color3.fromRGB(41,41,46), text=Color3.fromRGB(246,246,248), dim=Color3.fromRGB(138,138,146), good=Color3.fromRGB(140,235,170), warn=Color3.fromRGB(230,200,120), bad=Color3.fromRGB(240,120,130) },
}
local THEME_ORDER = { "Blue", "Midnight", "Violet", "Emerald", "Rose", "Mono" }
local T = THEMES.Blue
local themed = {}
local function bind(inst, prop, key)
    table.insert(themed, function() inst[prop] = T[key] end)
    inst[prop] = T[key]
end
local function bindStroke(s, key, trans)
    table.insert(themed, function() s.Color = T[key] end)
    s.Color = T[key]
    if trans then s.Transparency = trans end
end

-- forward declarations
local gui, main, orb, notifyHolder, tooltipText, scale, blur, applyTheme, xhair, logFrame
local hud, hudBar, hudVal, hudWanted, farmHud, tungHud, wm, kb, statLabel, brandSub
local hitGui, hitLabel, setPanic, dash, applyTung, swingBat
local aimPos, aimTargetChar, aimTargetPart, fireHold = nil, nil, nil, 0

-- ===================== CONFIG =====================
local cfg = {
    Theme="Blue", AimKey="Always", SilentAim=false, Aimbot=false, FOV=150, FovShape="Circle", AimPart="Head",
    HitChance=1, Prediction=0.12, Smooth=0.28, Priority="Crosshair", TeamCheck=true, WallCheck=true,
    AliveCheck=true, ToolOnly=false, IgnoreDowned=true, IgnoreInCar=false, IgnoreGlass=false,
    AutoShoot=false, FireDelay=0.12, Triggerbot=false, TriggerDelay=0.06, HitNotify=true,
    KillAura=false, AuraRange=22, MeleeAura=false, PunchSpeed=0.08, Rage360=false,
    AimOffset=0, TargetLine=false, NoHeadBob=false, NoMuzzleFlash=false,
    Hitbox=false, HitboxSize=8, HitboxTransparent=true,
    NoRecoil=false, RecoilAmt=0.85, NoSway=false, SwayAmt=0.85, InstantEquip=false,
    DrawTracers=false, HitSound=true, Hitmarker=true,
    TargetLock=false, LockRange=400, HeadOnly=false, BurstFire=false, BurstCount=3, BurstGap=.35,
    AmmoSave=false, AmmoMin=1, SmoothCurve="Linear", FovAutoFire=false,
    HitLog=true, DamageNumbers=true,
    MagicBullet=false, MagicCurve=3, MagicSpeed=2.2, MagicTrail=true, MagicThroughWalls=true,
    MagicPoke=true, MagicPokeMax=40, MagicRange=900,
    CopESP=false, RoleLabels=false, CopAlert=false, AlertRadius=120, CopRadar=true,
    OffScreenArrows=false, AutoFlee=false, FleeRadius=45, FleeDist=90,
    AntiArrest=false, PauseOnCop=false, CopSafeDist=110, HeatBoost=false, WantedHud=true,
    AutoLoot=false, InstantLoot=true, PromptBoost=true, ContainerTake=true, ClickDetectors=true,
    AutoSell=false, AutoDeposit=false, AutoSellOnFull=false, FullThreshold=90, AutoMask=false,
    FarmMode="TP", FarmTools=true, FarmTouch=true, SellEvery=0, FarmReturn=true, FarmBounce=true,
    FarmInCar=false, PrioritizeValue=true, PriorityNames="",
    TPFarm=true, LootRadius=140, LootDelay=0.35, ValueFilter=false, MinValue=100,
    Include="", Exclude="",
    PlayerESP=false, LootESP=false, CarESP=false, SafeESP=false, BagESP=false, MaxDist=900,
    BoxESP=true, CornerBox=false, Box3D=false, ToolESP=false, NameESP=true, DistESP=true,
    HealthESP=true, ArmorESP=false, Skeleton=false, Chams=false, EspTracers=false, EspFade=true,
    TracerOrigin="Bottom", FovCircle=true, LootValues=true, MaxObjects=60, RainbowFov=false,
    Speed=false, SpeedVal=45, SpeedMode="Property", Jump=false, JumpVal=120, InfJump=false, Bhop=false,
    Noclip=false, Fly=false, FlySpeed=80, FlySmooth=0.2, FlyVertical=true, LongJump=false,
    LongJumpPower=140, AutoStrafe=false, Hover=false, ClickTP=false, WalkOnAir=false,
    DashKey="Q", DashPower=60, AirControl=false, AirControlForce=.4,
    Gravity=false, GravityVal=196, AntiFling=false, AntiFlingMax=400, WallClimb=false,
    Spinbot=false, SpinMode="Yaw", SpinSpeed=720, SpinOnlyAim=false,
    CarSpeed=false, CarSpeedVal=180, CarFly=false, CarFlySpeed=140, AutoFlip=false,
    CarNoclip=false, AutoDrive=false, CarSeatBoost=true,
    Fullbright=false, NoFog=false, TimeChanger=false, ClockTime=14, Brightness=2,
    NoBloom=false, NoDOF=false, NoCC=false, NoSunRays=false, NoParticles=false, NoDecals=false,
    HideAccessories=false, CamFov=false, CamFovVal=90, NoSky=false, Crosshair=false, CrosshairSize=8,
    TungMode=false, HitSoundMode="Ping", HitSoundId="", TungSkin="Bat", TungFollower=true,
    TungAura=false, TungVoice=true, TungText="🥁 TUNG TUNG TUNG",
    AntiAFK=true, AutoRespawn=false, AutoRejoin=false, Watermark=true, Notifications=true, Keybinds=true,
    Tooltips=true, Blur=true, Scale=1, PingHud=false, FpsCap=false, FpsCapVal=240,
    ProfileName="default", PickTarget="", _targets = {},
}

-- ===================== STATE =====================
local espData, objLabels, labelPool = {}, {}, {}
local chamData, hbStore, roleCache, knownCops = {}, {}, {}, {}
local noclipStore, waypoints = {}, {}
local routeIndex, routeOn = 1, false
local spinAngle = 0
local hookIdx, hookNewIdx, hookNC, hooked = nil, nil, nil, false
local fireAcc, trigAcc, fpsCount, fpsValue, frameAcc = 0, 0, 0, 0, 0
local savedPos, allRows, allCards, pages, promptCache = nil, {}, {}, {}, {}
local wasFlying, flyPos, flyAttach = false, nil, {}
local lootStats = { items = 0, sells = 0 }
local copCache, copCacheAt = { dist = math.huge, count = 0 }, 0
local bagCache, bagCacheAt = false, 0
local lastArrestText, threatLevel = "", 0
local carState = { lastSeat=nil, lastChassis=nil, origTorque=nil, origSpeed=nil }
local cachedPlayers, playerCacheAt = {}, 0
local throttles, tracerLive = {}, {}
local hitWatch, lightOrig = nil, {}
local openMenu, dragging, dragStart, startPos, panic = nil, false, nil, nil, false
local xhair = nil

-- ===================== UTIL =====================
local function safe(fn, ...) local ok, r = pcall(fn, ...) if ok then return r end return nil end
local function throttle(key, iv)
    local n = tick()
    if (throttles[key] or 0) + iv > n then return false end
    throttles[key] = n; return true
end
local function alive(c) local h = c and c:FindFirstChildOfClass("Humanoid"); return h ~= nil and h.Health > 0 end
local function hasTool() local c = LP.Character; return c ~= nil and c:FindFirstChildWhichIsA("Tool") ~= nil end
local function myChar() return LP.Character end
local function myHum() local c = LP.Character; return c and c:FindFirstChildOfClass("Humanoid") end
local function myRoot() local c = LP.Character; return c and c:FindFirstChild("HumanoidRootPart") end
local function isEnemy(pl)
    if pl == LP then return false end
    if cfg.TeamCheck and LP.Team and pl.Team and pl.Team == LP.Team then return false end
    return true
end
local function wallClear(part)
    if not part then return false end
    local p = RaycastParams.new()
    p.FilterType = Enum.RaycastFilterType.Exclude
    p.FilterDescendantsInstances = { LP.Character, part.Parent }
    local hit = workspace:Raycast(Camera.CFrame.Position, part.Position - Camera.CFrame.Position, p)
    if not hit then return true end
    if cfg.IgnoreGlass and hit.Instance then
        local n = hit.Instance.Name:lower()
        if n:find("glass") or n:find("window") or n:find("windshield") then return true end
    end
    return false
end
local function roleOf(pl)
    local c = roleCache[pl]
    if c and tick() - c.t < 2 then return c.r end
    local r = "unknown"
    local ch = pl.Character
    local head = ch and ch:FindFirstChild("Head")
    if head then
        for _, g in ipairs(head:GetDescendants()) do
            if g:IsA("TextLabel") and g.Text ~= "" then
                local t = g.Text:lower()
                if t:find("cop") or t:find("police") or t:find("officer") then r = "cop" break end
                if t:find("crim") or t:find("robber") or t:find("suspect") then r = "crim" break end
                local col = g.TextColor3
                if col.B > .55 and col.R < .55 then r = "cop" break end
                if col.R > .6 and col.B < .55 then r = "crim" break end
            end
        end
    end
    if r == "unknown" then
        for _, a in ipairs({ "Role", "Job", "Occupation", "Class" }) do
            local v = pl:GetAttribute(a) or (ch and ch:GetAttribute(a))
            if type(v) == "string" then
                local l = v:lower()
                if l:find("cop") or l:find("police") then r = "cop" break end
                if l:find("crim") then r = "crim" break end
            end
        end
    end
    if r == "unknown" and pl.Team then
        local n = pl.Team.Name:lower()
        if n:find("cop") or n:find("police") then r = "cop" end
    end
    roleCache[pl] = { r = r, t = tick() }
    return r
end
local function roleColor(pl)
    local r = roleOf(pl)
    if r == "cop" then return T.bad end
    if r == "crim" then return T.warn end
    return T.accent
end
local function predict(part)
    local pos = part.Position + Vector3.new(0, cfg.AimOffset, 0)
    local v = part.AssemblyLinearVelocity
    if cfg.Prediction > 0 and v then pos = pos + v * cfg.Prediction end
    return pos
end
local function isDowned(ch)
    local h = ch and ch:FindFirstChildOfClass("Humanoid")
    if not h then return false end
    local s = h:GetState()
    if s == Enum.HumanoidStateType.Dead or s == Enum.HumanoidStateType.Physics then return true end
    for _, a in ipairs({ "Downed", "IsDowned", "Knocked" }) do if ch:GetAttribute(a) == true then return true end end
    return false
end
local function inCar(ch)
    local h = ch and ch:FindFirstChildOfClass("Humanoid")
    return h ~= nil and h.SeatPart ~= nil
end
local function refreshCop()
    local now = tick()
    if now - copCacheAt < .25 then return copCache.pl, copCache.dist, copCache.count end
    copCacheAt = now
    local best, bestD, count = nil, math.huge, 0
    local root = myRoot()
    for _, pl in ipairs(Players:GetPlayers()) do
        if pl ~= LP and pl.Character and roleOf(pl) == "cop" and alive(pl.Character) then
            count += 1
            local r = pl.Character:FindFirstChild("HumanoidRootPart")
            if r and root then
                local d = (r.Position - root.Position).Magnitude
                if d < bestD then best, bestD = pl, d end
            end
        end
    end
    copCache = { pl = best, dist = bestD, count = count }
    return best, bestD, count
end
local function wantedLevel()
    local pg = LP:FindFirstChild("PlayerGui")
    if not pg then return 0 end
    for _, g in ipairs(pg:GetDescendants()) do
        if g:IsA("TextLabel") and g.Text ~= "" then
            local stars = select(2, g.Text:gsub("★", ""))
            if stars > 0 then return stars end
            local t = g.Text:lower()
            if t:find("wanted") then return tonumber(t:match("(%d+)")) or 1 end
        end
    end
    return 0
end
local function loop(iv, fn)
    task.spawn(function()
        while gui and gui.Parent do
            local ok, e = pcall(fn)
            if not ok then warn("[Venice] " .. tostring(e)) end
            task.wait(iv)
        end
    end)
end
local function overUI()
    if not (main and main.Visible) then return false end
    local m = UIS:GetMouseLocation()
    local ap, sz = main.AbsolutePosition, main.AbsoluteSize
    return m.X >= ap.X and m.X <= ap.X + sz.X and m.Y >= ap.Y and m.Y <= ap.Y + sz.Y
end

-- ===================== TOASTS =====================
local function notify(text, col)
    if not cfg.Notifications or not notifyHolder then return end
    local c = col or T.accent
    local f = Instance.new("Frame")
    f.Size = UDim2.fromOffset(238, 34); f.BackgroundColor3 = T.card
    f.BackgroundTransparency = .04; f.BorderSizePixel = 0; f.Parent = notifyHolder
    f.Position = UDim2.new(1, 34, 0, 0)
    Instance.new("UICorner", f).CornerRadius = UDim.new(0, 9)
    local s = Instance.new("UIStroke", f); s.Color = c; s.Transparency = .3
    local bar = Instance.new("Frame", f)
    bar.Size = UDim2.fromOffset(3, 20); bar.Position = UDim2.new(0, 5, .5, -10)
    bar.BackgroundColor3 = c; bar.BorderSizePixel = 0
    Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)
    local t = Instance.new("TextLabel", f)
    t.Size = UDim2.new(1, -20, 1, 0); t.Position = UDim2.fromOffset(14, 0)
    t.BackgroundTransparency = 1; t.Text = text; t.TextColor3 = T.text
    t.TextSize = 11; t.Font = Enum.Font.GothamMedium; t.TextXAlignment = Enum.TextXAlignment.Left
    Tween:Create(f, TweenInfo.new(.2, Enum.EasingStyle.Quint), { Position = UDim2.new(1, -246, 0, 0) }):Play()
    task.delay(2.6, function()
        if not f.Parent then return end
        Tween:Create(f, TweenInfo.new(.22, Enum.EasingStyle.Quint), { Position = UDim2.new(1, 34, 0, 0) }):Play()
        Tween:Create(t, TweenInfo.new(.2), { TextTransparency = 1 }):Play()
        task.wait(.26); f:Destroy()
    end)
end
local function ping()
    safe(function()
        local s = Instance.new("Sound")
        s.SoundId = "rbxasset://sounds/electronicpingshort.wav"
        s.Volume = .45; s.Parent = workspace; s:Play()
        task.delay(1, function() s:Destroy() end)
    end)
end

-- ===================== TARGETING =====================
local function getTarget(mode)
    local best, bestScore
    local ctr = Camera.ViewportSize / 2
    local root = myRoot()
    local fovUse = (cfg.Rage360 and (cfg.AutoShoot or cfg.KillAura)) and 1e6 or cfg.FOV
    for _, pl in ipairs(cachedPlayers) do
        if isEnemy(pl) and pl.Character then
            local ch = pl.Character
            local hum = ch:FindFirstChildOfClass("Humanoid")
            local ok = (not cfg.AliveCheck) or alive(ch)
            if ok and cfg.IgnoreDowned and isDowned(ch) then ok = false end
            if ok and cfg.IgnoreInCar and inCar(ch) then ok = false end
            if ok and hum then
                local part = ch:FindFirstChild(cfg.HeadOnly and "Head" or cfg.AimPart) or ch:FindFirstChild("HumanoidRootPart")
                local pr = ch:FindFirstChild("HumanoidRootPart")
                if part and pr then
                    local pass = true
                    if mode == "aura" then
                        pass = root ~= nil and (pr.Position - root.Position).Magnitude <= cfg.AuraRange
                    elseif cfg.WallCheck and not (cfg.MagicBullet and cfg.MagicThroughWalls) then
                        pass = wallClear(part)
                    end
                    if pass and cfg.MagicBullet and (pr.Position - Camera.CFrame.Position).Magnitude > cfg.MagicRange then
                        pass = false
                    end
                    if pass then
                        local sp, on = Camera:WorldToViewportPoint(predict(part))
                        if on and sp.Z > 0 then
                            local sd = (Vector2.new(sp.X, sp.Y) - ctr).Magnitude
                            if mode == "aura" or sd <= fovUse then
                                local score
                                if cfg.Priority == "Health" then score = hum.Health
                                elseif cfg.Priority == "Distance" then score = (pr.Position - Camera.CFrame.Position).Magnitude
                                else score = sd end
                                if not bestScore or score < bestScore then
                                    best, bestScore = { part = part, plr = pl, char = ch, pos = predict(part) }, score
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    if cfg.TargetLock then
        if lockedTarget and tick() - lockedAt < 3 then
            local lc = lockedTarget.Character
            local lh = lc and lc:FindFirstChild(cfg.HeadOnly and "Head" or cfg.AimPart)
            if lh and alive(lc) and (lh.Position - Camera.CFrame.Position).Magnitude <= cfg.LockRange then
                local sp, on = Camera:WorldToViewportPoint(lh.Position)
                if on then best = { part = lh, plr = lockedTarget, char = lc, pos = predict(lh) } end
            else lockedTarget = nil end
        end
        if best then lockedTarget = best.plr; lockedAt = tick() end
    end
    if best and cfg.HitChance < 1 and math.random() > cfg.HitChance then return nil end
    return best
end
local function click()
    local c = Camera.ViewportSize / 2
    VIM:SendMouseButtonEvent(c.X, c.Y, 0, true, game, 1)
    VIM:SendMouseButtonEvent(c.X, c.Y, 0, false, game, 1)
end

-- ===================== HOOKS =====================
local function installHooks()
    if hooked or not hookmetamethod then return end
    hooked = true
    hookIdx = safe(function()
        local idx = hookmetamethod(game, "__index", function(self, key)
            local hum = myHum()
            if hum and self == hum then
                if key == "WalkSpeed" and cfg.Speed then return cfg.SpeedVal end
                if key == "JumpPower" and cfg.Jump then return cfg.JumpVal end
            end
            if aimPos and getgenv().VeniceFiring then
                if self == Camera or self == workspace.CurrentCamera then
                    if key == "CFrame" then
                        return CFrame.new(idx(self, key).Position, aimPos)
                    end
                elseif self == Mouse then
                    if key == "Hit" then return CFrame.new(aimPos) end
                    if key == "Target" then return aimTargetPart end
                    if key == "TargetSurface" then return Enum.NormalId.Front end
                    if key == "UnitRay" then
                        local o = idx(Mouse, "UnitRay").Origin
                        return Ray.new(o, (aimPos - o).Unit)
                    end
                end
            end
            return idx(self, key)
        end)
        return idx
    end)
    hookNewIdx = safe(function()
        local ni = hookmetamethod(game, "__newindex", function(self, key, val)
            if key == "CFrame" and self == workspace.CurrentCamera and (cfg.NoRecoil or cfg.NoSway) then
                local cur = hookIdx(self, "CFrame")
                local rx, ry, rz = val:ToEulerAnglesYXZ()
                local crx, cry = cur:ToEulerAnglesYXZ()
                local dx, dy = rx - crx, ry - cry
                if math.abs(dx) < .3 and math.abs(dy) < .3 then
                    val = CFrame.new(val.Position) * CFrame.fromEulerAnglesYXZ(
                        rx - dx * (cfg.NoRecoil and cfg.RecoilAmt or 0),
                        ry - dy * (cfg.NoSway and cfg.SwayAmt or 0), rz)
                end
            end
            return ni(self, key, val)
        end)
        return ni
    end)
    hookNC = safe(function()
        local nc = hookmetamethod(game, "__namecall", function(self, ...)
            local m = getnamecallmethod()
            if m == "GetState" and cfg.Fly and self:IsA("Humanoid") and self.Parent == LP.Character then
                local s = nc(self)
                if s == Enum.HumanoidStateType.Physics then return Enum.HumanoidStateType.Running end
                return s
            end
            if m == "Raycast" and self == workspace and cfg.MagicBullet
                and cfg.MagicThroughWalls and getgenv().VeniceFiring and aimTargetChar then
                local origin, dir = ...
                local res = nc(self, ...)
                if res and res.Instance and not res.Instance:IsDescendantOf(aimTargetChar) then
                    local p = RaycastParams.new()
                    if not pcall(function() p.FilterType = Enum.RaycastFilterType.Include end) then
                        p.FilterType = Enum.RaycastFilterType.Whitelist
                    end
                    p.FilterDescendantsInstances = { aimTargetChar }
                    local r2 = nc(self, origin, dir, p)
                    if r2 then return r2 end
                end
                return res
            end
            return nc(self, ...)
        end)
        return nc
    end)
end

-- ===================== DRAWING =====================
local fovCircle, fovSquare
if hasDrawing then
    fovCircle = Drawing.new("Circle"); fovCircle.Thickness = 1; fovCircle.Filled = false; fovCircle.Visible = false
    fovSquare = Drawing.new("Square"); fovSquare.Thickness = 1; fovSquare.Filled = false; fovSquare.Visible = false
end
local function drawTracer(from, to, col, life)
    if not hasDrawing then return end
    local l = Drawing.new("Line")
    l.From, l.To, l.Color, l.Thickness = from, to, col or T.accent, 1.6
    l.Transparency, l.Visible = 1, true
    tracerLive[#tracerLive + 1] = { l = l, t = tick() + (life or .38) }
end

-- ===================== NOCLIP / HITBOX =====================
local function noclipParts(inst)
    if not inst then return end
    for _, p in ipairs(inst:GetDescendants()) do
        if p:IsA("BasePart") and p.CanCollide then noclipStore[p] = true; p.CanCollide = false end
    end
end
local function noclipRestore()
    for p in pairs(noclipStore) do if p.Parent then safe(function() p.CanCollide = true end) end end
    noclipStore = {}
end
local function applyHitbox()
    for _, pl in ipairs(cachedPlayers) do
        if pl ~= LP and pl.Character then
            local hrp = pl.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                if not hbStore[pl] then hbStore[pl] = hrp.Size end
                hrp.Size = Vector3.new(cfg.HitboxSize, cfg.HitboxSize, cfg.HitboxSize)
                hrp.Transparency = cfg.HitboxTransparent and .6 or 1
            end
        end
    end
end
local function clearHitbox()
    for pl, size in pairs(hbStore) do
        local hrp = pl.Character and pl.Character:FindFirstChild("HumanoidRootPart")
        if hrp then hrp.Size = size; hrp.Transparency = 1 end
    end
    hbStore = {}
end

-- ===================== VEHICLE =====================
local function myCar()
    local hum = myHum()
    local seat = hum and hum.SeatPart
    if not seat then return nil, nil end
    local node, found = seat, nil
    while node and node ~= workspace do
        if node:IsA("Model") and node:FindFirstChildOfClass("VehicleSeat") then found = node end
        node = node.Parent
    end
    return found, seat
end
local function carChassis(car, seat)
    if car and car.PrimaryPart then return car.PrimaryPart end
    if seat and seat.Parent and seat.Parent:IsA("BasePart") then return seat.Parent end
    if car then return car:FindFirstChildWhichIsA("BasePart") end
    return nil
end
local function releaseCar()
    if carState.lastSeat and carState.lastSeat.Parent then
        safe(function() carState.lastSeat.Torque = carState.origTorque end)
        safe(function() carState.lastSeat.MaxSpeed = carState.origSpeed end)
    end
    carState = {}
end

-- ===================== MAGIC BULLET =====================
local magicLive, pokeStore, pokeUntil = {}, {}, 0
local function bezier(a, c, b, s)
    local u = 1 - s
    return a * (u * u) + c * (2 * u * s) + b * (s * s)
end
local function restorePoke()
    for part, d in pairs(pokeStore) do
        if part.Parent then part.Size = d.size; part.CanCollide = d.collide end
    end
    pokeStore = {}
end
local function magicPoke(pl)
    if not cfg.MagicPoke then return end
    local ch = pl and pl.Character
    local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local toShooter = Camera.CFrame.Position - hrp.Position
    if toShooter.Magnitude < 2 then return end
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    rp.FilterDescendantsInstances = { ch, LP.Character }
    local hit = workspace:Raycast(hrp.Position, toShooter.Unit * (toShooter.Magnitude + 6), rp)
    local wallDist = hit and (hit.Position - hrp.Position).Magnitude or 0
    if wallDist <= .5 then return end
    local poke = math.min(wallDist + 9, cfg.MagicPokeMax)
    for _, p in ipairs({ hrp, ch:FindFirstChild("Head"), ch:FindFirstChild("UpperTorso"), ch:FindFirstChild("Torso") }) do
        if p and p:IsA("BasePart") and not pokeStore[p] then
            pokeStore[p] = { size = p.Size, collide = p.CanCollide }
            p.CanCollide = false
            p.Size = p.Size + Vector3.new(poke, poke, poke)
        end
    end
    pokeUntil = tick() + .3
end
local function magicShot(from, to)
    if not hasDrawing or not cfg.MagicTrail then return end
    local dir = to - from
    if dir.Magnitude < 1 then return end
    local perp = dir.Unit:Cross(Vector3.yAxis)
    if perp.Magnitude < .1 then perp = dir.Unit:Cross(Vector3.xAxis) end
    local ctrl = from:Lerp(to, .5) + perp.Unit * cfg.MagicCurve
    local lines = {}
    for i = 1, 16 do
        local l = Drawing.new("Line")
        l.Thickness = 1.8; l.Color = T.accent; l.Transparency = 1; l.Visible = true
        lines[i] = l
    end
    magicLive[#magicLive + 1] = { from = from, ctrl = ctrl, to = to, t = 0, lines = lines, fade = 0 }
end
local function updateMagic(dt)
    if next(pokeStore) and tick() > pokeUntil then
        restorePoke()
        if cfg.Hitbox then applyHitbox() end
    end
    for i = #magicLive, 1, -1 do
        local m = magicLive[i]
        m.t += dt * cfg.MagicSpeed
        local head = math.min(m.t, 1)
        local tail = math.max(head - .28, 0)
        for k = 1, #m.lines do
            local s = tail + (head - tail) * (k / #m.lines)
            local l = m.lines[k]
            l.From = Camera:WorldToViewportPoint(bezier(m.from, m.ctrl, m.to, math.max(s - .02, 0)))
            l.To = Camera:WorldToViewportPoint(bezier(m.from, m.ctrl, m.to, s))
            l.Transparency = 1; l.Visible = true
        end
        if head >= 1 then
            m.fade += dt * 3
            for _, l in ipairs(m.lines) do l.Transparency = 1 - m.fade end
            if m.fade >= 1 then
                for _, l in ipairs(m.lines) do safe(function() l:Remove() end) end
                table.remove(magicLive, i)
            end
        end
    end
end

-- ===================== TUNG SKIN =====================
local tung = { bat = nil, swing = 0, aura = 0, auraParts = {}, follower = nil }
local VOICE = { "TUNG TUNG TUNG SAHUR", "tung.", "SAHUR!", "tung tung tung", "you got tung'd",
                "bat to the face", "tung tung tung tung", "SAHUR SAHUR" }
local function buildBat()
    if tung.bat then return end
    local m = Instance.new("Model"); m.Name = "VeniceTung"
    local handle = Instance.new("Part", m)
    handle.Size = Vector3.new(.34, .34, 2.1); handle.Color = Color3.fromRGB(112, 76, 44)
    handle.Material = Enum.Material.Wood; handle.Anchored = true
    handle.CanCollide = false; handle.CanQuery = false; handle.CastShadow = false
    local head = Instance.new("Part", m)
    head.Size = Vector3.new(.85, .85, 1.5); head.Color = Color3.fromRGB(146, 100, 58)
    head.Material = Enum.Material.Wood; head.Anchored = true
    head.CanCollide = false; head.CanQuery = false; head.CastShadow = false
    m.PrimaryPart = handle; m.Parent = workspace
    tung.bat = { model = m, handle = handle, head = head }
end
local function clearAura()
    for _, p in ipairs(tung.auraParts) do safe(function() p:Destroy() end) end
    tung.auraParts = {}
end
function swingBat() tung.swing = 1 end
local function updateTung(dt)
    if cfg.TungSkin ~= "None" then buildBat() end
    if cfg.TungAura and #tung.auraParts == 0 then
        for i = 1, 6 do
            local p = Instance.new("Part")
            p.Size = Vector3.new(.45, .45, .45); p.Shape = Enum.PartType.Ball
            p.Color = Color3.fromRGB(150, 104, 60); p.Material = Enum.Material.Wood
            p.Anchored = true; p.CanCollide = false; p.CanQuery = false; p.CastShadow = false
            p.Parent = workspace; tung.auraParts[i] = p
        end
    elseif not cfg.TungAura then clearAura() end
    local ch = myChar()
    local hand = ch and (ch:FindFirstChild("RightHand") or ch:FindFirstChild("Right Arm"))
    local root = myRoot()
    if tung.bat then
        local show = cfg.TungSkin ~= "None" and hand ~= nil
        tung.bat.handle.Transparency = show and 0 or 1
        tung.bat.head.Transparency = show and 0 or 1
        if show then
            local arc = 0
            if tung.swing > 0 then
                tung.swing = math.max(0, tung.swing - dt * 4.5)
                arc = math.sin((1 - tung.swing) * math.pi) * 2.6
            end
            local cf = hand.CFrame * CFrame.new(0, -.35, -.55) * CFrame.Angles(math.rad(-75) + arc, 0, math.rad(14))
            tung.bat.handle.CFrame = cf
            tung.bat.head.CFrame = cf * CFrame.new(0, 0, -1.45)
        end
    end
    if cfg.TungAura and root then
        tung.aura += dt * 2.4
        for i, p in ipairs(tung.auraParts) do
            local a = tung.aura + (i / #tung.auraParts) * math.pi * 2
            p.CFrame = root.CFrame * CFrame.new(math.cos(a) * 3.2, math.sin(tung.aura * 1.7 + i) * .7, math.sin(a) * 3.2)
        end
    end
    if cfg.TungFollower and hasDrawing and ch then
        local head = ch:FindFirstChild("Head")
        if head then
            local sp, on = Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 2.4 + math.sin(tick() * 3) * .25, 0))
            if on then
                if not tung.follower then
                    tung.follower = Drawing.new("Text")
                    tung.follower.Size = 15; tung.follower.Center = true
                    tung.follower.Outline = true
                end
                tung.follower.Text = cfg.TungText
                tung.follower.Color = T.warn
                tung.follower.Position = Vector2.new(sp.X, sp.Y)
                tung.follower.Visible = true
            elseif tung.follower then tung.follower.Visible = false end
        elseif tung.follower then tung.follower.Visible = false end
    elseif tung.follower then tung.follower.Visible = false end
end

-- ===================== LOOT =====================
local function partOf(p)
    local parent = p.Parent
    if not parent then return nil end
    if parent:IsA("BasePart") then return parent end
    if parent:IsA("Attachment") then return parent.Parent end
    if parent:IsA("Model") then return parent.PrimaryPart or parent:FindFirstChildWhichIsA("BasePart", true) end
    local a = p:FindFirstChild("Adornee")
    if a and a.Value and a.Value:IsA("BasePart") then return a.Value end
    return parent:FindFirstChildWhichIsA("BasePart", true)
end
local function readValue(part)
    if not part then return 0 end
    for _, src in ipairs({ part, part.Parent }) do
        if src then
            for _, a in ipairs({ "Value", "Price", "Worth", "Amount", "Cash", "LootValue" }) do
                local v = src:GetAttribute(a)
                if type(v) == "number" then return v end
                local o = src:FindFirstChild(a)
                if o and o:IsA("ValueBase") then return tonumber(o.Value) or 0 end
            end
        end
    end
    return 0
end
local function boostPrompts()
    if not (cfg.PromptBoost or cfg.InstantLoot) then return end
    for _, d in ipairs(workspace:GetDescendants()) do
        if d:IsA("ProximityPrompt") then
            if cfg.PromptBoost then safe(function() d.MaxActivationDistance = 100000; d.RequiresLineOfSight = false end) end
            if cfg.InstantLoot then safe(function() d.HoldDuration = 0 end) end
        end
    end
end
local function refreshPrompts()
    local out = {}
    local root = myRoot()
    if not root then promptCache = out; return end
    for _, d in ipairs(workspace:GetDescendants()) do
        if d:IsA("ProximityPrompt") and d.Enabled then
            local part = partOf(d)
            if part and part:IsDescendantOf(workspace) then
                out[#out + 1] = { prompt = d, part = part, dist = (part.Position - root.Position).Magnitude,
                    text = (d.ActionText .. " " .. d.ObjectText .. " " .. d.Name):lower() }
            end
        end
    end
    table.sort(out, function(a, b) return a.dist < b.dist end)
    promptCache = out
end
local function passesFilter(e)
    if cfg.Include ~= "" and not e.text:find(cfg.Include:lower(), 1, true) then return false end
    if cfg.Exclude ~= "" then
        for w in cfg.Exclude:lower():gmatch("[^,]+") do
            local c = w:gsub("^%s+", ""):gsub("%s+$", "")
            if c ~= "" and e.text:find(c, 1, true) then return false end
        end
    end
    if cfg.ValueFilter and readValue(e.part) < cfg.MinValue then return false end
    return true
end
local function fireClickDetectors(r)
    local root = myRoot()
    if not root then return end
    for _, d in ipairs(workspace:GetDescendants()) do
        if d:IsA("ClickDetector") then
            local part = partOf(d)
            if part and (part.Position - root.Position).Magnitude <= r then
                if fcd then safe(fcd, d) else safe(function() d.MouseClick:Fire() end) end
            end
        end
    end
end
local GUI_KEYS = { "take all", "grab all", "collect all", "take", "grab", "collect", "loot" }
local function clickGuiButtons(keys)
    local pg = LP:FindFirstChild("PlayerGui")
    if not pg then return false end
    local hit = false
    for _, g in ipairs(pg:GetDescendants()) do
        if g:IsA("TextButton") and g.Visible and g.AbsoluteSize.X > 8 and g.AbsoluteSize.Y > 8 then
            local t = (g.Text .. " " .. g.Name):lower()
            for _, k in ipairs(keys) do
                if t:find(k, 1, true) then
                    local pos = g.AbsolutePosition + g.AbsoluteSize / 2
                    VIM:SendMouseButtonEvent(pos.X, pos.Y, 0, true, game, 1)
                    VIM:SendMouseButtonEvent(pos.X, pos.Y, 0, false, game, 1)
                    hit = true; break
                end
            end
        end
    end
    return hit
end
local function bagFull()
    local now = tick()
    if now - bagCacheAt < .4 then return bagCache end
    bagCacheAt = now; bagCache = false
    local pg = LP:FindFirstChild("PlayerGui")
    if not pg then return false end
    for _, g in ipairs(pg:GetDescendants()) do
        if g:IsA("TextLabel") and g.Text ~= "" then
            local t = g.Text:lower()
            if t:find("full") and (t:find("bag") or t:find("inventory")) then bagCache = true; return true end
            local pct = tonumber(t:match("(%d+)%%"))
            if pct and pct >= cfg.FullThreshold then bagCache = true; return true end
        end
    end
    return false
end

-- ===================== FARM =====================
local FARM_WORDS = { "take","grab","collect","loot","steal","open","search","pick","harvest",
                     "crack","rob","register","shelf","crate","locker","drawer","cabinet","safe","vault","cash" }
local SELL_WORDS = { "sell","cash in","hand in","fence","trade in" }
local DEPOSIT_WORDS = { "deposit","store","stash","bank" }
local VALUE_TIERS = {
    vault=100, diamond=100, gold=95, safe=95, atm=95, jewellery=90, jewelry=90,
    register=85, till=85, cash=80, art=72, painting=72, chest=70, stash=65,
    crate=60, locker=55, cabinet=50, container=45, drawer=45, box=40, display=40,
    shelf=35, bin=30, bag=30,
}
local firedAt, failCount, farmCache, farmCacheAt = {}, {}, {}, 0
local farm = { state = "idle", target = nil, nextSell = 0, lastPos = nil, stuckSince = 0, lastFarmPos = nil }
local function matchesAny(text, words)
    for _, w in ipairs(words) do if text:find(w, 1, true) then return true end end
    return false
end
local function tierOf(text)
    local best = 0
    for w, v in pairs(VALUE_TIERS) do
        if text:find(w, 1, true) and v > best then best = v end
    end
    if cfg.PriorityNames ~= "" then
        for w in cfg.PriorityNames:lower():gmatch("[^,]+") do
            local c = w:gsub("^%s+", ""):gsub("%s+$", "")
            if c ~= "" and text:find(c, 1, true) then best = math.max(best, 120) end
        end
    end
    return best
end
local function bandOf(t) if t >= 80 then return 3 elseif t >= 45 then return 2 elseif t >= 1 then return 1 end return 0 end
local function cooldownLeft(inst)
    local t = firedAt[inst]
    if not t then return 0 end
    return (t + math.max(cfg.LootDelay * 6, 2)) - tick()
end
local function tpTo(pos)
    local root = myRoot()
    if not root then return end
    root.CFrame = CFrame.new(pos + Vector3.new(0, 2.5, 0))
    root.AssemblyLinearVelocity = Vector3.zero
    RunService.Heartbeat:Wait(); RunService.Heartbeat:Wait()
end
local function fireCandidate(c)
    if c.kind == "prompt" then
        if not c.inst.Enabled then return false end
        if fpp then return safe(fpp, c.inst) and true or false end
        return safe(function() c.inst:InputHoldBegin(); task.wait(math.max(c.inst.HoldDuration, .02)); c.inst:InputHoldEnd() end) and true or false
    elseif c.kind == "click" then
        if fcd then return safe(fcd, c.inst) and true or false end
        return safe(function() c.inst.MouseClick:Fire() end) and true or false
    end
    return true
end
local function scanFarm()
    local now = tick()
    if now - farmCacheAt < .4 then return farmCache end
    farmCacheAt = now
    local root = myRoot()
    farmCache = {}
    if not root then return farmCache end
    local seen = {}
    local function push(inst, part, kind, text)
        if not part or seen[inst] or not part:IsDescendantOf(workspace) then return end
        if cooldownLeft(inst) > 0 then return end
        local d = (part.Position - root.Position).Magnitude
        if d > cfg.LootRadius then return end
        local tier = tierOf(text)
        local val = readValue(part)
        if val > 0 then tier = math.max(tier, 80) end
        if cfg.ValueFilter and val < cfg.MinValue and tier < 80 then return end
        seen[inst] = true
        farmCache[#farmCache + 1] = { inst=inst, part=part, kind=kind, text=text, dist=d, tier=tier, band=bandOf(tier) }
    end
    for _, d in ipairs(workspace:GetDescendants()) do
        if d:IsA("ProximityPrompt") then
            if d.Enabled then
                local t = (d.ActionText .. " " .. d.ObjectText .. " " .. d.Name):lower()
                if not matchesAny(t, SELL_WORDS) and not matchesAny(t, DEPOSIT_WORDS) then
                    push(d, partOf(d), "prompt", t)
                end
            end
        elseif d:IsA("ClickDetector") and cfg.ClickDetectors then
            local part = partOf(d)
            push(d, part, "click", (part and part.Name or d.Name):lower())
        end
    end
    if cfg.FarmTools then
        for _, c in ipairs(workspace:GetChildren()) do
            if c:IsA("Tool") then push(c, c:FindFirstChild("Handle") or c:FindFirstChildWhichIsA("BasePart"), "tool", c.Name:lower()) end
        end
    end
    if cfg.FarmTouch then
        for _, c in ipairs(workspace:GetChildren()) do
            if c:IsA("Model") and not c:FindFirstChildWhichIsA("Humanoid") and matchesAny(c.Name:lower(), FARM_WORDS) then
                if not c:FindFirstChildWhichIsA("ProximityPrompt", true) and not c:FindFirstChildWhichIsA("ClickDetector", true) then
                    push(c, c.PrimaryPart or c:FindFirstChildWhichIsA("BasePart"), "touch", c.Name:lower())
                end
            end
        end
    end
    table.sort(farmCache, function(a, b)
        if cfg.PrioritizeValue and a.band ~= b.band then return a.band > b.band end
        return a.dist < b.dist
    end)
    return farmCache
end
local function findPoint(words)
    local root = myRoot()
    if not root then return nil end
    local best, bestD
    for _, d in ipairs(workspace:GetDescendants()) do
        if d:IsA("ProximityPrompt") and d.Enabled then
            local part = partOf(d)
            if part then
                local t = (d.ActionText .. " " .. d.ObjectText .. " " .. d.Name):lower()
                if matchesAny(t, words) then
                    local dist = (part.Position - root.Position).Magnitude
                    if not bestD or dist < bestD then best, bestD = { inst = d, part = part, kind = "prompt", text = t }, dist end
                end
            end
        end
    end
    return best, bestD
end
local function servicePoint(c, label)
    local root = myRoot()
    if not root or not c then return false end
    if (c.part.Position - root.Position).Magnitude > 14 then
        tpTo(c.part.Position); farm.state = "travel " .. label; return false
    end
    if fireCandidate(c) then
        firedAt[c.inst] = tick(); farm.state = label .. " done"; task.wait(.3); return true
    end
    farm.state = label .. " blocked"
    return false
end
local function farmStuck()
    local root = myRoot()
    if not root then return end
    local p = root.Position
    if not farm.lastPos or (p - farm.lastPos).Magnitude > 3 then farm.lastPos = p; farm.stuckSince = tick(); return false end
    if tick() - farm.stuckSince > 2.5 then
        farm.stuckSince = tick()
        if cfg.FarmBounce then root.CFrame = CFrame.new(p + Vector3.new(math.random(-6, 6), 5, math.random(-6, 6))) end
        return true
    end
    return false
end
local function farmStep()
    if not cfg.AutoLoot then farm.state = "off"; return end
    local root, hum = myRoot(), myHum()
    if not root or not hum or hum.Health <= 0 then farm.state = "dead"; return end
    if not cfg.FarmInCar and hum.SeatPart then safe(function() hum.Sit = false end); task.wait(.2) end
    if hum.PlatformStand then hum.PlatformStand = false end
    if cfg.PauseOnCop then
        local _, d = refreshCop()
        if d <= cfg.CopSafeDist then farm.state = "paused · cop"; return end
    end
    local full = cfg.AutoSellOnFull and bagFull()
    local timedSell = cfg.SellEvery > 0 and tick() >= farm.nextSell
    if full or timedSell then
        local sell = findPoint(SELL_WORDS)
        if sell then
            farm.lastFarmPos = farm.lastFarmPos or root.Position
            if servicePoint(sell, "sell") then
                lootStats.sells += 1
                farm.nextSell = tick() + cfg.SellEvery
                if cfg.FarmReturn and farm.lastFarmPos then tpTo(farm.lastFarmPos) end
            end
            return
        end
        if full and cfg.AutoDeposit then
            local dep = findPoint(DEPOSIT_WORDS)
            if dep then servicePoint(dep, "deposit"); return end
        end
        farm.nextSell = tick() + math.max(cfg.SellEvery, 15)
    end
    if cfg.AutoMask and not hasTool() then
        local mask, md = findPoint({ "mask" })
        if mask and md and md < 200 then servicePoint(mask, "mask"); return end
    end
    local list = scanFarm()
    local target
    for _, e in ipairs(list) do if cooldownLeft(e.inst) <= 0 then target = e; break end end
    if not target then
        farm.state = "searching"
        if cfg.ClickDetectors then fireClickDetectors(cfg.LootRadius) end
        if cfg.ContainerTake then clickGuiButtons(GUI_KEYS) end
        return
    end
    farm.target = target
    if farmStuck() then return end
    local d = (target.part.Position - root.Position).Magnitude
    if cfg.FarmMode == "TP" or (cfg.FarmMode == "Hybrid" and d > 18) then tpTo(target.part.Position)
    elseif d > 11 then hum:MoveTo(target.part.Position); farm.state = "walking · " .. math.floor(d) .. "m"; return end
    if target.kind == "tool" or target.kind == "touch" then
        firedAt[target.inst] = tick(); lootStats.items += 1
        farm.state = target.kind == "tool" and "picked tool" or "touched"
        task.wait(.2); return
    end
    if fireCandidate(target) then
        firedAt[target.inst] = tick(); failCount[target.inst] = nil
        lootStats.items += 1; farm.state = "looted"; task.wait(cfg.LootDelay)
    else
        failCount[target.inst] = (failCount[target.inst] or 0) + 1
        if failCount[target.inst] >= 3 then firedAt[target.inst] = tick() + 30; failCount[target.inst] = nil end
        farm.state = "retry"; task.wait(.15)
    end
end

-- ===================== WORLD =====================
local function worldTick()
    local L = Lighting
    lightOrig.Brightness = lightOrig.Brightness or L.Brightness
    lightOrig.FogEnd = lightOrig.FogEnd or L.FogEnd
    if cfg.Fullbright then
        L.Brightness = 3; L.Ambient = Color3.fromRGB(178,178,178)
        L.OutdoorAmbient = Color3.fromRGB(178,178,178); L.GlobalShadows = false
    else L.Brightness = cfg.Brightness; L.GlobalShadows = true end
    if cfg.NoFog then L.FogEnd = 1e6 else L.FogEnd = lightOrig.FogEnd end
    if cfg.TimeChanger then L.ClockTime = cfg.ClockTime end
    for _, c in ipairs(L:GetChildren()) do
        if c:IsA("BloomEffect") then c.Enabled = not cfg.NoBloom
        elseif c:IsA("DepthOfFieldEffect") then c.Enabled = not cfg.NoDOF
        elseif c:IsA("ColorCorrectionEffect") then c.Enabled = not cfg.NoCC
        elseif c:IsA("SunRaysEffect") then c.Enabled = not cfg.NoSunRays end
    end
    if cfg.NoParticles then
        for _, p in ipairs(workspace:GetDescendants()) do if p:IsA("ParticleEmitter") then p.Enabled = false end end
    end
    if cfg.NoDecals then
        for _, d in ipairs(workspace:GetDescendants()) do
            if d:IsA("Decal") or d:IsA("Texture") then d.Transparency = 1 end
        end
    end
    if cfg.CamFov then Camera.FieldOfView = cfg.CamFovVal end
    if cfg.NoSky then
        local sky = L:FindFirstChildOfClass("Sky")
        if sky then for _, c in ipairs(sky:GetChildren()) do if c:IsA("Decal") then c.Transparency = 1 end end end
    end
    local ch = myChar()
    if ch and cfg.HideAccessories then
        for _, a in ipairs(ch:GetChildren()) do
            if a:IsA("Accessory") then
                local p = a:FindFirstChildWhichIsA("BasePart")
                if p then p.Transparency = 1 end
            end
        end
    end
    if ch and cfg.NoMuzzleFlash then
        for _, d in ipairs(ch:GetDescendants()) do
            if d:IsA("BasePart") and (d.Name:lower():find("muzzle") or d.Name:lower():find("flash")) then d.Transparency = 1 end
        end
    end
end

-- ===================== EXTRAS =====================
local extras = { kills = 0, damage = 0, dmgNums = {}, log = {}, lastHit = {} }
local lockedTarget, lockedAt = nil, 0
local burstLeft, burstPause = 0, 0
local spectating, wpSlots = nil, { nil, nil, nil }
local HIT_SOUNDS = {
    Ping = "rbxasset://sounds/electronicpingshort.wav",
    Tung = "rbxasset://sounds/bass.wav",
    Bonk = "rbxasset://sounds/snap.wav",
    Thud = "rbxasset://sounds/action_get_up.mp3",
}
local function playHitSound()
    if not cfg.HitSound then return end
    local id = HIT_SOUNDS[cfg.HitSoundMode]
    if cfg.HitSoundMode == "Custom" then id = cfg.HitSoundId end
    if not id or id == "" then return end
    safe(function()
        local s = Instance.new("Sound")
        s.SoundId = id; s.Volume = .5; s.Parent = workspace; s:Play()
        task.delay(2, function() s:Destroy() end)
    end)
end
local function logHit(pl, dmg)
    if not cfg.HitLog then return end
    extras.log[#extras.log + 1] = { text = string.format("%s  -%d", pl.Name, math.floor(dmg)), at = tick() }
    if #extras.log > 40 then table.remove(extras.log, 1) end
end
local function damageNumber(pos, amount)
    if not cfg.DamageNumbers or not hasDrawing then return end
    local d = Drawing.new("Text")
    d.Text = "-" .. math.floor(amount); d.Size = 16; d.Center = true; d.Outline = true
    d.Color = amount >= 30 and T.bad or T.warn; d.Visible = true
    extras.dmgNums[#extras.dmgNums + 1] = { d = d, pos = pos, born = tick(), dx = math.random(-26, 26) }
end
local function onKill(pl)
    extras.kills += 1
    if cfg.HitNotify then notify("kill · " .. pl.Name .. " · " .. extras.kills .. " tungs", T.good) end
    if cfg.TungVoice and cfg.TungMode then notify(VOICE[math.random(#VOICE)], T.warn) end
    if cfg.HitSoundMode == "Tung" then
        safe(function()
            local s = Instance.new("Sound")
            s.SoundId = "rbxasset://sounds/bass.wav"; s.Volume = .8; s.PlaybackSpeed = .85
            s.Parent = workspace; s:Play(); task.delay(2, function() s:Destroy() end)
        end)
    end
end
local killWatch = {}
local function watchKills()
    for _, pl in ipairs(cachedPlayers) do
        if pl ~= LP and not killWatch[pl] then
            killWatch[pl] = true
            pl.CharacterAdded:Connect(function(ch)
                local hum = ch:WaitForChild("Humanoid", 5)
                if not hum then return end
                hum.Died:Connect(function()
                    if extras.lastHit[pl] and tick() - extras.lastHit[pl] < 5 then onKill(pl) end
                end)
            end)
        end
    end
end
local function ammoOf(tool)
    if not tool then return nil end
    for _, n in ipairs({ "Ammo", "AmmoValue", "Clip", "Mag" }) do
        local a = tool:GetAttribute(n)
        if type(a) == "number" then return a end
        local c = tool:FindFirstChild(n)
        if c and c:IsA("ValueBase") then return tonumber(c.Value) end
    end
    return nil
end
local function canShoot(tool)
    if not cfg.AmmoSave then return true end
    local a = ammoOf(tool)
    return a == nil or a > cfg.AmmoMin
end
function dash()
    local root = myRoot()
    if not root then return end
    local dir = Camera.CFrame.LookVector
    local p = RaycastParams.new()
    p.FilterType = Enum.RaycastFilterType.Exclude
    p.FilterDescendantsInstances = { LP.Character }
    local hit = workspace:Raycast(root.Position, dir * cfg.DashPower, p)
    local dist = hit and (hit.Position - root.Position).Magnitude - 2 or cfg.DashPower
    root.CFrame = root.CFrame + dir * math.max(dist, 4)
end
local function antiFling()
    local root = myRoot()
    if not root then return end
    local v = root.AssemblyLinearVelocity
    if v.Magnitude > cfg.AntiFlingMax then root.AssemblyLinearVelocity = v.Unit * cfg.AntiFlingMax end
end
local function wallClimb()
    local root = myRoot()
    if not root or not UIS:IsKeyDown(Enum.KeyCode.Space) then return end
    local p = RaycastParams.new()
    p.FilterType = Enum.RaycastFilterType.Exclude
    p.FilterDescendantsInstances = { LP.Character }
    for _, d in ipairs({ Camera.CFrame.LookVector, Camera.CFrame.RightVector, -Camera.CFrame.RightVector }) do
        if workspace:Raycast(root.Position, Vector3.new(d.X, 0, d.Z).Unit * 3, p) then
            root.AssemblyLinearVelocity = Vector3.new(root.AssemblyLinearVelocity.X, cfg.SpeedVal * .9, root.AssemblyLinearVelocity.Z)
            return
        end
    end
end
local function applySpeed()
    local root, hum = myRoot(), myHum()
    if not root or not hum then return end
    if cfg.SpeedMode == "Property" then hum.WalkSpeed = cfg.SpeedVal
    elseif cfg.SpeedMode == "Velocity" then
        hum.WalkSpeed = 16
        local mv = hum.MoveDirection
        if mv.Magnitude > 0 then
            root.AssemblyLinearVelocity = Vector3.new(mv.X * cfg.SpeedVal, root.AssemblyLinearVelocity.Y, mv.Z * cfg.SpeedVal)
        end
    else
        hum.WalkSpeed = cfg.SpeedVal
        local mv = hum.MoveDirection
        if mv.Magnitude > 0 and root.AssemblyLinearVelocity.Magnitude < cfg.SpeedVal * .8 then
            root.AssemblyLinearVelocity += Vector3.new(mv.X, 0, mv.Z) * cfg.SpeedVal * .25
        end
    end
end
local function airControl()
    local root, hum = myRoot(), myHum()
    if not root or not hum or hum:GetState() ~= Enum.HumanoidStateType.Freefall then return end
    local mv = hum.MoveDirection
    if mv.Magnitude > 0 then root.AssemblyLinearVelocity += Vector3.new(mv.X, 0, mv.Z) * cfg.AirControlForce * .1 end
end
local function tpToPlayer(pl)
    local root, tr = myRoot(), pl and pl.Character and pl.Character:FindFirstChild("HumanoidRootPart")
    if root and tr then root.CFrame = tr.CFrame * CFrame.new(0, 3, 4); notify("tp: " .. pl.Name)
    else notify("no target", T.bad) end
end
local function toggleSpectate(pl)
    if spectating == pl then
        spectating = nil
        local hum = myHum(); if hum then Camera.CameraSubject = hum end
        notify("spectate off")
    else
        local hum = pl and pl.Character and pl.Character:FindFirstChildOfClass("Humanoid")
        if hum then spectating = pl; Camera.CameraSubject = hum; notify("spectating " .. pl.Name) end
    end
end
function applyTung(on)
    cfg.TungMode = on
    if on then
        cfg.HitSoundMode = "Tung"; cfg.HitSound = true; cfg.SpinMode = "Bat"
        cfg.TungWatermark = true; cfg.HitNotify = true
        notify("TUNG TUNG TUNG", T.warn)
    else
        cfg.HitSoundMode = "Ping"; cfg.SpinMode = "Yaw"; cfg.TungWatermark = false
        notify("tung off", T.dim)
    end
end
local function profilePath(n) return "venice_profile_" .. n .. ".json" end
local function saveProfile(n)
    local d = {}
    for k, v in pairs(cfg) do if type(v) ~= "table" then d[k] = v end end
    safe(function() writefile(profilePath(n), HS:JSONEncode(d)) end)
    notify("profile saved: " .. n)
end
local function loadProfile(n)
    safe(function()
        local d = HS:JSONDecode(readfile(profilePath(n)))
        for k, v in pairs(d) do if cfg[k] ~= nil then cfg[k] = v end end
    end)
    notify("profile loaded: " .. n)
end
local function dumpContainers()
    local list = scanFarm()
    print("---- CONTAINERS ----")
    for i = 1, math.min(#list, 30) do
        local e = list[i]
        print(string.format("[t%d] %s  %.0fm  %s", e.tier, e.kind, e.dist, e.text))
    end
    notify("dumped " .. math.min(#list, 30))
end
local function flashHitmarker()
    if not cfg.Hitmarker or not hitLabel then return end
    hitLabel.TextTransparency = 0
    Tween:Create(hitLabel, TweenInfo.new(.3), { TextTransparency = 1 }):Play()
end
local function onFire(t)
    playHitSound()
    if t then
        extras.lastHit[t.plr] = tick()
        hitWatch = { pl = t.plr, hp = (t.char:FindFirstChildOfClass("Humanoid") or {}).Health or 0, at = tick() }
    end
    if cfg.DrawTracers then
        local vp = Camera.ViewportSize
        drawTracer(Vector2.new(vp.X / 2, vp.Y), Vector2.new(vp.X / 2, vp.Y / 2))
    end
end
local function checkHitWatch()
    if not hitWatch then return end
    if tick() - hitWatch.at > .3 then hitWatch = nil; return end
    local ch = hitWatch.pl and hitWatch.pl.Character
    local hum = ch and ch:FindFirstChildOfClass("Humanoid")
    if hum and hum.Health < hitWatch.hp then
        local dmg = hitWatch.hp - hum.Health
        extras.damage += dmg
        local head = ch:FindFirstChild("Head") or ch:FindFirstChild("HumanoidRootPart")
        if head then damageNumber(head.Position, dmg) end
        logHit(hitWatch.pl, dmg)
        flashHitmarker()
        if cfg.HitNotify then notify("hit · " .. math.floor(hum.Health) .. "hp", T.good) end
        hitWatch = nil
    end
end
function setPanic(on)
    panic = on
    if on then
        for _, n in ipairs({ "SilentAim","Aimbot","AutoShoot","Triggerbot","KillAura","MeleeAura",
                             "AutoLoot","Spinbot","Fly","Hitbox","MagicBullet" }) do cfg[n] = false end
        notify("PANIC ON", T.bad)
    else notify("panic off", T.good) end
end

-- ===================== UI SHELL =====================
gui = Instance.new("ScreenGui")
gui.Name = "VeniceRR"; gui.ResetOnSpawn = false; gui.IgnoreGuiInset = true
gui.DisplayOrder = 99; gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
if not pcall(function() gui.Parent = game:GetService("CoreGui") end) then gui.Parent = LP:WaitForChild("PlayerGui") end
blur = Instance.new("BlurEffect"); blur.Size = 0; blur.Parent = Lighting

main = Instance.new("Frame", gui)
main.AnchorPoint = Vector2.new(.5, .5)
main.Position = UDim2.fromScale(.5, .5)
main.Size = UDim2.fromOffset(690, 668)
main.BackgroundColor3 = T.bg; main.BorderSizePixel = 0; main.ZIndex = 1
main.BackgroundTransparency = 1
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 16)
scale = Instance.new("UIScale", main); scale.Scale = 0

local shadow = Instance.new("Frame", main)
shadow.Size = UDim2.fromScale(1, 1); shadow.Position = UDim2.fromOffset(0, 14)
shadow.BackgroundColor3 = Color3.new(0,0,0); shadow.BackgroundTransparency = .62
shadow.BorderSizePixel = 0; shadow.ZIndex = 0
Instance.new("UICorner", shadow).CornerRadius = UDim.new(0, 18)
local stroke = Instance.new("UIStroke", main)
stroke.Thickness = 1; bindStroke(stroke, "border", .1)
bind(main, "BackgroundColor3", "bg")

local glow = Instance.new("Frame", main)
glow.Size = UDim2.new(1, 0, 0, 130); glow.BackgroundTransparency = .93
glow.BorderSizePixel = 0
Instance.new("UICorner", glow).CornerRadius = UDim.new(0, 16)
local glowGrad = Instance.new("UIGradient", glow)
glowGrad.Rotation = 90
glowGrad.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, .82), NumberSequenceKeypoint.new(1, 1) })
bind(glow, "BackgroundColor3", "accent")

local header = Instance.new("Frame", main)
header.Size = UDim2.new(1, 0, 0, 56); header.BackgroundTransparency = 1; header.ZIndex = 2
local hLine = Instance.new("Frame", header)
hLine.Size = UDim2.new(1, -28, 0, 1); hLine.Position = UDim2.new(0, 14, 1, -1)
hLine.BorderSizePixel = 0
bind(hLine, "BackgroundColor3", "border"); hLine.BackgroundTransparency = .45

local logo = Instance.new("Frame", header)
logo.Size = UDim2.fromOffset(30, 30); logo.Position = UDim2.new(0, 16, .5, -15)
logo.BorderSizePixel = 0
Instance.new("UICorner", logo).CornerRadius = UDim.new(0, 9)
local lGrad = Instance.new("UIGradient", logo)
lGrad.Color = ColorSequence.new(Color3.new(1,1,1), Color3.fromRGB(190,210,255)); lGrad.Rotation = 45
bind(logo, "BackgroundColor3", "accent")
local logoT = Instance.new("TextLabel", logo)
logoT.Size = UDim2.fromScale(1,1); logoT.BackgroundTransparency = 1; logoT.Text = "V"
logoT.TextColor3 = Color3.fromRGB(8,12,18); logoT.Font = Enum.Font.GothamBlack; logoT.TextSize = 16

local brand = Instance.new("TextLabel", header)
brand.Size = UDim2.fromOffset(220, 16); brand.Position = UDim2.fromOffset(56, 12)
brand.BackgroundTransparency = 1; brand.Text = "VENICE.WTF"
brand.Font = Enum.Font.GothamBlack; brand.TextSize = 14; brand.TextXAlignment = Enum.TextXAlignment.Left
bind(brand, "TextColor3", "text")
brandSub = Instance.new("TextLabel", header)
brandSub.Size = UDim2.fromOffset(240, 12); brandSub.Position = UDim2.fromOffset(56, 29)
brandSub.BackgroundTransparency = 1; brandSub.Text = "v" .. VERSION .. " · rob rush"
brandSub.Font = Enum.Font.Gotham; brandSub.TextSize = 10
brandSub.TextXAlignment = Enum.TextXAlignment.Left
bind(brandSub, "TextColor3", "dim")

local searchWrap = Instance.new("Frame", header)
searchWrap.Size = UDim2.fromOffset(176, 30); searchWrap.Position = UDim2.new(1, -230, .5, -15)
searchWrap.BorderSizePixel = 0; searchWrap.ZIndex = 2
Instance.new("UICorner", searchWrap).CornerRadius = UDim.new(0, 8)
bind(searchWrap, "BackgroundColor3", "card")
local swStroke = Instance.new("UIStroke", searchWrap); bindStroke(swStroke, "border", .3)
local searchIcon = Instance.new("TextLabel", searchWrap)
searchIcon.Size = UDim2.fromOffset(20, 30); searchIcon.Position = UDim2.fromOffset(8, 0)
searchIcon.BackgroundTransparency = 1; searchIcon.Text = "⌕"
searchIcon.TextSize = 14; searchIcon.Font = Enum.Font.GothamBold
bind(searchIcon, "TextColor3", "dim")
local search = Instance.new("TextBox", searchWrap)
search.Size = UDim2.new(1, -32, 1, 0); search.Position = UDim2.fromOffset(26, 0)
search.BackgroundTransparency = 1; search.PlaceholderText = "search"
search.Text = ""; search.TextSize = 11; search.Font = Enum.Font.Gotham; search.ClearTextOnFocus = false
bind(search, "TextColor3", "text"); bind(search, "PlaceholderColor3", "dim")
search.Focused:Connect(function() Tween:Create(swStroke, TweenInfo.new(.15), { Color = T.accent, Transparency = 0 }):Play() end)
search.FocusLost:Connect(function() Tween:Create(swStroke, TweenInfo.new(.15), { Color = T.border, Transparency = .3 }):Play() end)

local function headerBtn(txt, x, cb)
    local b = Instance.new("TextButton", header)
    b.Size = UDim2.fromOffset(28, 28); b.Position = UDim2.new(1, x, .5, -14)
    b.Text = txt; b.TextSize = 12; b.Font = Enum.Font.GothamBold
    b.BorderSizePixel = 0; b.AutoButtonColor = false; b.ZIndex = 2
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    bind(b, "BackgroundColor3", "card"); bind(b, "TextColor3", "dim")
    b.MouseEnter:Connect(function() Tween:Create(b, TweenInfo.new(.12), { BackgroundColor3 = T.hover }):Play() end)
    b.MouseLeave:Connect(function() Tween:Create(b, TweenInfo.new(.12), { BackgroundColor3 = T.card }):Play() end)
    b.MouseButton1Click:Connect(cb)
    return b
end
headerBtn("−", -86, function() main.Visible = false; orb.Visible = true end)
headerBtn("✕", -52, function() main.Visible = false end)

local rail = Instance.new("Frame", main)
rail.Size = UDim2.new(0, 160, 1, -112); rail.Position = UDim2.fromOffset(14, 68)
rail.BorderSizePixel = 0
Instance.new("UICorner", rail).CornerRadius = UDim.new(0, 10)
bind(rail, "BackgroundColor3", "panel")
local rStroke = Instance.new("UIStroke", rail); bindStroke(rStroke, "border", .45)
local railLayout = Instance.new("UIListLayout", rail)
railLayout.Padding = UDim.new(0, 2); railLayout.SortOrder = Enum.SortOrder.LayoutOrder
local railPad = Instance.new("UIPadding", rail)
railPad.PaddingTop = UDim.new(0, 8); railPad.PaddingLeft = UDim.new(0, 7); railPad.PaddingRight = UDim.new(0, 7)

local content = Instance.new("Frame", main)
content.Size = UDim2.new(1, -198, 1, -126); content.Position = UDim2.fromOffset(184, 68)
content.BackgroundTransparency = 1; content.ClipsDescendants = true

local footer = Instance.new("Frame", main)
footer.Size = UDim2.new(1, -28, 0, 32); footer.Position = UDim2.new(0, 14, 1, -46)
footer.BorderSizePixel = 0
Instance.new("UICorner", footer).CornerRadius = UDim.new(0, 8)
bind(footer, "BackgroundColor3", "panel")
local fStroke = Instance.new("UIStroke", footer); bindStroke(fStroke, "border", .5)
local tipDot = Instance.new("Frame", footer)
tipDot.Size = UDim2.fromOffset(5, 5); tipDot.Position = UDim2.new(0, 11, .5, -2.5)
tipDot.BorderSizePixel = 0
Instance.new("UICorner", tipDot).CornerRadius = UDim.new(1, 0)
bind(tipDot, "BackgroundColor3", "accent")
tooltipText = Instance.new("TextLabel", footer)
tooltipText.Size = UDim2.new(1, -170, 1, 0); tooltipText.Position = UDim2.fromOffset(22, 0)
tooltipText.BackgroundTransparency = 1; tooltipText.Text = "hover a control for info"
tooltipText.TextSize = 10; tooltipText.Font = Enum.Font.Gotham
tooltipText.TextXAlignment = Enum.TextXAlignment.Left
bind(tooltipText, "TextColor3", "dim")
statLabel = Instance.new("TextLabel", footer)
statLabel.Size = UDim2.fromOffset(140, 32); statLabel.Position = UDim2.new(1, -146, 0, 0)
statLabel.BackgroundTransparency = 1; statLabel.Text = ""
statLabel.TextSize = 10; statLabel.Font = Enum.Font.Code
statLabel.TextXAlignment = Enum.TextXAlignment.Right
bind(statLabel, "TextColor3", "accent")

notifyHolder = Instance.new("Frame", gui)
notifyHolder.Size = UDim2.fromOffset(250, 300); notifyHolder.Position = UDim2.new(1, 8, 0, 58)
notifyHolder.BackgroundTransparency = 1
Instance.new("UIListLayout", notifyHolder).Padding = UDim.new(0, 5)

orb = Instance.new("TextButton", gui)
orb.Size = UDim2.fromOffset(46, 46); orb.Position = UDim2.fromOffset(16, 16)
orb.Text = "V"; orb.Font = Enum.Font.GothamBlack; orb.TextSize = 18
orb.BorderSizePixel = 0; orb.Visible = false
Instance.new("UICorner", orb).CornerRadius = UDim.new(1, 0)
local orbStroke = Instance.new("UIStroke", orb); bindStroke(orbStroke, "accent", .3)
bind(orb, "BackgroundColor3", "bg"); bind(orb, "TextColor3", "accent")
orb.MouseButton1Click:Connect(function() orb.Visible = false; main.Visible = true end)

hud = Instance.new("Frame", gui)
hud.Size = UDim2.fromOffset(176, 96); hud.Position = UDim2.new(1, -192, 0, 64)
hud.BackgroundTransparency = .05; hud.BorderSizePixel = 0
Instance.new("UICorner", hud).CornerRadius = UDim.new(0, 10)
bind(hud, "BackgroundColor3", "card")
local hudStroke = Instance.new("UIStroke", hud); bindStroke(hudStroke, "border")
local hudTitle = Instance.new("TextLabel", hud)
hudTitle.Size = UDim2.new(1, -14, 0, 14); hudTitle.Position = UDim2.fromOffset(10, 8)
hudTitle.BackgroundTransparency = 1; hudTitle.Text = "THREAT"
hudTitle.TextSize = 9; hudTitle.Font = Enum.Font.GothamBold
hudTitle.TextXAlignment = Enum.TextXAlignment.Left
bind(hudTitle, "TextColor3", "dim")
local hudBarBg = Instance.new("Frame", hud)
hudBarBg.Size = UDim2.new(1, -20, 0, 3); hudBarBg.Position = UDim2.fromOffset(10, 24)
hudBarBg.BorderSizePixel = 0
Instance.new("UICorner", hudBarBg).CornerRadius = UDim.new(1, 0)
bind(hudBarBg, "BackgroundColor3", "hover")
hudBar = Instance.new("Frame", hudBarBg)
hudBar.Size = UDim2.new(0, 0, 1, 0); hudBar.BorderSizePixel = 0
Instance.new("UICorner", hudBar).CornerRadius = UDim.new(1, 0)
bind(hudBar, "BackgroundColor3", "good")
hudVal = Instance.new("TextLabel", hud)
hudVal.Size = UDim2.new(1, -14, 0, 22); hudVal.Position = UDim2.fromOffset(10, 30)
hudVal.BackgroundTransparency = 1; hudVal.Text = "clear"
hudVal.TextSize = 14; hudVal.Font = Enum.Font.GothamBlack
hudVal.TextXAlignment = Enum.TextXAlignment.Left
bind(hudVal, "TextColor3", "good")
hudWanted = Instance.new("TextLabel", hud)
hudWanted.Size = UDim2.new(1, -14, 0, 12); hudWanted.Position = UDim2.fromOffset(10, 53)
hudWanted.BackgroundTransparency = 1; hudWanted.Text = ""
hudWanted.TextSize = 10; hudWanted.Font = Enum.Font.Code
hudWanted.TextXAlignment = Enum.TextXAlignment.Left
bind(hudWanted, "TextColor3", "warn")
farmHud = Instance.new("TextLabel", hud)
farmHud.Size = UDim2.new(1, -14, 0, 12); farmHud.Position = UDim2.fromOffset(10, 68)
farmHud.BackgroundTransparency = 1; farmHud.Text = ""
farmHud.TextSize = 9; farmHud.Font = Enum.Font.Code
farmHud.TextXAlignment = Enum.TextXAlignment.Left
bind(farmHud, "TextColor3", "dim")
tungHud = Instance.new("TextLabel", hud)
tungHud.Size = UDim2.new(1, -14, 0, 12); tungHud.Position = UDim2.fromOffset(10, 81)
tungHud.BackgroundTransparency = 1; tungHud.Text = ""
tungHud.TextSize = 9; tungHud.Font = Enum.Font.Code
tungHud.TextXAlignment = Enum.TextXAlignment.Left
bind(tungHud, "TextColor3", "warn")

wm = Instance.new("TextLabel", gui)
wm.Size = UDim2.fromOffset(360, 16); wm.Position = UDim2.fromOffset(16, 68)
wm.BackgroundTransparency = 1; wm.Font = Enum.Font.Code; wm.TextSize = 11
wm.TextXAlignment = Enum.TextXAlignment.Left
bind(wm, "TextColor3", "accent")
kb = Instance.new("TextLabel", gui)
kb.Size = UDim2.fromOffset(300, 80); kb.Position = UDim2.fromOffset(16, 86)
kb.BackgroundTransparency = 1; kb.Font = Enum.Font.Code; kb.TextSize = 10
kb.TextXAlignment = Enum.TextXAlignment.Left; kb.TextYAlignment = Enum.TextYAlignment.Top
bind(kb, "TextColor3", "dim")

logFrame = Instance.new("Frame", gui)
logFrame.Size = UDim2.fromOffset(210, 150); logFrame.Position = UDim2.new(1, -220, 0, 172)
logFrame.BackgroundTransparency = 1
Instance.new("UIListLayout", logFrame)

hitGui = Instance.new("ScreenGui")
hitGui.ResetOnSpawn = false; hitGui.IgnoreGuiInset = true; hitGui.DisplayOrder = 100
if not pcall(function() hitGui.Parent = game:GetService("CoreGui") end) then hitGui.Parent = LP:WaitForChild("PlayerGui") end
hitLabel = Instance.new("TextLabel", hitGui)
hitLabel.Size = UDim2.fromOffset(34, 34); hitLabel.Position = UDim2.new(.5, -17, .5, -17)
hitLabel.BackgroundTransparency = 1; hitLabel.Text = "✕"; hitLabel.TextColor3 = Color3.new(1,1,1)
hitLabel.TextSize = 26; hitLabel.Font = Enum.Font.GothamBold; hitLabel.TextTransparency = 1

-- ===================== COMPONENTS =====================
local function setTip(t) if cfg.Tooltips then tooltipText.Text = t end end
local function pressFx(b)
    b.AutoButtonColor = false
    b.MouseButton1Down:Connect(function() Tween:Create(b, TweenInfo.new(.07), { BackgroundTransparency = .25 }):Play() end)
    b.MouseButton1Up:Connect(function() Tween:Create(b, TweenInfo.new(.1), { BackgroundTransparency = 0 }):Play() end)
end
local function makePage(name, glyph, order)
    local b = Instance.new("TextButton", rail)
    b.Size = UDim2.new(1, 0, 0, 32); b.BorderSizePixel = 0
    b.Text = "   " .. glyph .. "     " .. name; b.TextSize = 11
    b.Font = Enum.Font.GothamSemibold; b.TextXAlignment = Enum.TextXAlignment.Left
    b.LayoutOrder = order; b.AutoButtonColor = false
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    bind(b, "BackgroundColor3", "panel"); bind(b, "TextColor3", "dim")
    local pill = Instance.new("Frame", b)
    pill.Size = UDim2.fromOffset(2, 16); pill.Position = UDim2.new(0, 0, .5, -8)
    pill.BorderSizePixel = 0; pill.Visible = false
    Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)
    bind(pill, "BackgroundColor3", "accent")
    local f = Instance.new("ScrollingFrame", content)
    f.Size = UDim2.fromScale(1, 1); f.BackgroundTransparency = 1; f.BorderSizePixel = 0
    f.ScrollBarThickness = 3; f.Visible = false
    f.AutomaticCanvasSize = Enum.AutomaticSize.Y; f.CanvasSize = UDim2.fromOffset(0, 0)
    f.ScrollBarImageTransparency = .5
    bind(f, "ScrollBarImageColor3", "accent")
    local l = Instance.new("UIListLayout", f); l.Padding = UDim.new(0, 9); l.SortOrder = Enum.SortOrder.LayoutOrder
    pages[name] = { btn = b, frame = f, pill = pill }
    b.MouseButton1Click:Connect(function()
        for n, d in pairs(pages) do
            d.frame.Visible = (n == name)
            d.pill.Visible = (n == name)
            Tween:Create(d.btn, TweenInfo.new(.13), {
                BackgroundColor3 = (n == name) and T.card or T.panel,
                TextColor3 = (n == name) and T.text or T.dim }):Play()
        end
        f.Position = UDim2.fromOffset(10, 0)
        Tween:Create(f, TweenInfo.new(.2, Enum.EasingStyle.Quint), { Position = UDim2.fromOffset(0, 0) }):Play()
    end)
    b.MouseEnter:Connect(function() if not pages[name].frame.Visible then Tween:Create(b, TweenInfo.new(.1), { BackgroundColor3 = T.hover }):Play() end end)
    b.MouseLeave:Connect(function() if not pages[name].frame.Visible then Tween:Create(b, TweenInfo.new(.1), { BackgroundColor3 = T.panel }):Play() end end)
    return f
end
local function card(parent, title, order, sub)
    local c = Instance.new("Frame", parent)
    c.Size = UDim2.new(1, 0, 0, 0); c.AutomaticSize = Enum.AutomaticSize.Y
    c.BorderSizePixel = 0; c.LayoutOrder = order
    Instance.new("UICorner", c).CornerRadius = UDim.new(0, 10)
    local cs = Instance.new("UIStroke", c); bindStroke(cs, "border", .35)
    bind(c, "BackgroundColor3", "card")
    local pad = Instance.new("UIPadding", c)
    pad.PaddingTop = UDim.new(0, 9); pad.PaddingBottom = UDim.new(0, 11)
    pad.PaddingLeft = UDim.new(0, 11); pad.PaddingRight = UDim.new(0, 11)
    local lay = Instance.new("UIListLayout", c); lay.Padding = UDim.new(0, 3)
    local head = Instance.new("Frame", c)
    head.Size = UDim2.new(1, 0, 0, sub and 30 or 20); head.BackgroundTransparency = 1
    local dot = Instance.new("Frame", head)
    dot.Size = UDim2.fromOffset(4, 4); dot.Position = UDim2.fromOffset(0, 5); dot.BorderSizePixel = 0
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
    bind(dot, "BackgroundColor3", "accent")
    local t = Instance.new("TextLabel", head)
    t.Size = UDim2.new(1, -12, 0, 15); t.Position = UDim2.fromOffset(10, 0)
    t.BackgroundTransparency = 1; t.Text = title:upper()
    t.TextSize = 10; t.Font = Enum.Font.GothamBold; t.TextXAlignment = Enum.TextXAlignment.Left
    bind(t, "TextColor3", "text")
    if sub then
        local s = Instance.new("TextLabel", head)
        s.Size = UDim2.new(1, -12, 0, 13); s.Position = UDim2.fromOffset(10, 15)
        s.BackgroundTransparency = 1; s.Text = sub
        s.TextSize = 9; s.Font = Enum.Font.Gotham; s.TextXAlignment = Enum.TextXAlignment.Left
        bind(s, "TextColor3", "dim")
    end
    local line = Instance.new("Frame", head)
    line.Size = UDim2.new(1, 0, 0, 1); line.Position = UDim2.new(0, 0, 1, 0); line.BorderSizePixel = 0
    bind(line, "BackgroundColor3", "border"); line.BackgroundTransparency = .5
    table.insert(allCards, c)
    return c
end
local function row(parent, text, order, h, desc)
    local r = Instance.new("Frame", parent)
    r.Size = UDim2.new(1, 0, 0, h or 30); r.BorderSizePixel = 0; r.LayoutOrder = order
    Instance.new("UICorner", r).CornerRadius = UDim.new(0, 6)
    bind(r, "BackgroundColor3", "card")
    local t = Instance.new("TextLabel", r)
    t.Size = UDim2.new(1, -104, 1, 0); t.Position = UDim2.fromOffset(8, 0); t.BackgroundTransparency = 1
    t.Text = text; t.TextSize = 11; t.Font = Enum.Font.Gotham
    t.TextXAlignment = Enum.TextXAlignment.Left
    bind(t, "TextColor3", "text")
    r.MouseEnter:Connect(function()
        if desc then setTip(desc) end
        Tween:Create(r, TweenInfo.new(.1), { BackgroundColor3 = T.hover }):Play()
    end)
    r.MouseLeave:Connect(function() Tween:Create(r, TweenInfo.new(.1), { BackgroundColor3 = T.card }):Play() end)
    table.insert(allRows, { frame = r, text = text:lower(), card = parent })
    return r
end
local function toggle(parent, text, key, order, desc, onChange)
    local r = row(parent, text, order, 30, desc)
    local b = Instance.new("TextButton", r)
    b.Size = UDim2.fromOffset(38, 20); b.Position = UDim2.new(1, -46, .5, -10)
    b.BorderSizePixel = 0; b.Text = ""; b.AutoButtonColor = false
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 10)
    local bStroke = Instance.new("UIStroke", b)
    local knob = Instance.new("Frame", b)
    knob.Size = UDim2.fromOffset(14, 14); knob.BackgroundColor3 = Color3.new(1,1,1); knob.BorderSizePixel = 0
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)
    local kStroke = Instance.new("UIStroke", knob); kStroke.Color = Color3.new(0,0,0); kStroke.Transparency = .8
    local function paint(animate)
        local on = cfg[key]
        local info = TweenInfo.new(animate and .16 or 0, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        Tween:Create(b, info, { BackgroundColor3 = on and T.accent or T.hover }):Play()
        bStroke.Color = on and T.accent or T.border
        Tween:Create(knob, info, { Position = on and UDim2.new(1, -18, .5, -7) or UDim2.fromOffset(4, 0) }):Play()
    end
    paint(false)
    table.insert(themed, function() paint(false) end)
    b.MouseButton1Click:Connect(function()
        cfg[key] = not cfg[key]; paint(true)
        if onChange then safe(onChange, cfg[key]) end
    end)
    return b
end
local function slider(parent, text, min, max, key, order, desc, fmt, onChange)
    local r = row(parent, text, order, 46, desc)
    local chip = Instance.new("TextLabel", r)
    chip.Size = UDim2.fromOffset(58, 16); chip.Position = UDim2.new(1, -66, 0, 3)
    chip.Text = fmt and fmt(cfg[key]) or tostring(cfg[key])
    chip.TextSize = 10; chip.Font = Enum.Font.GothamBold
    chip.TextXAlignment = Enum.TextXAlignment.Center
    Instance.new("UICorner", chip).CornerRadius = UDim.new(0, 4)
    bind(chip, "BackgroundColor3", "hover"); bind(chip, "TextColor3", "accent")
    local track = Instance.new("Frame", r)
    track.Size = UDim2.new(1, -20, 0, 4); track.Position = UDim2.new(0, 10, 1, -13); track.BorderSizePixel = 0
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)
    bind(track, "BackgroundColor3", "hover")
    local fill = Instance.new("Frame", track)
    fill.Size = UDim2.new((cfg[key] - min) / (max - min), 0, 1, 0); fill.BorderSizePixel = 0
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)
    bind(fill, "BackgroundColor3", "accent")
    local fGrad = Instance.new("UIGradient", fill)
    fGrad.Color = ColorSequence.new(T.accent, T.accent2)
    table.insert(themed, function() fGrad.Color = ColorSequence.new(T.accent, T.accent2) end)
    local thumb = Instance.new("Frame", track)
    thumb.Size = UDim2.fromOffset(10, 10); thumb.Position = UDim2.new(fill.Size.X.Scale, -5, .5, -5)
    thumb.BackgroundColor3 = Color3.new(1,1,1); thumb.BorderSizePixel = 0
    Instance.new("UICorner", thumb).CornerRadius = UDim.new(1, 0)
    local tStroke = Instance.new("UIStroke", thumb); tStroke.Thickness = 2
    bindStroke(tStroke, "accent")
    local drag = false
    local function apply(rel)
        local v = min + (max - min) * rel
        cfg[key] = (max > 3) and math.floor(v) or math.floor(v * 100) / 100
        fill.Size = UDim2.new(rel, 0, 1, 0)
        thumb.Position = UDim2.new(rel, -5, .5, -5)
        chip.Text = fmt and fmt(cfg[key]) or tostring(cfg[key])
        if onChange then safe(onChange, cfg[key]) end
    end
    track.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then
            drag = true
            Tween:Create(thumb, TweenInfo.new(.1), { Size = UDim2.fromOffset(13, 13) }):Play()
            apply(math.clamp((i.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1))
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if drag and i.UserInputType == Enum.UserInputType.MouseMovement then
            apply(math.clamp((i.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1))
        end
    end)
    UIS.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 and drag then
            drag = false
            Tween:Create(thumb, TweenInfo.new(.1), { Size = UDim2.fromOffset(10, 10) }):Play()
        end
    end)
end
local function button(parent, text, cb, order, desc, muted)
    local b = Instance.new("TextButton", parent)
    b.Size = UDim2.new(1, 0, 0, 30)
    b.Text = text; b.Font = Enum.Font.GothamBold; b.TextSize = 11; b.BorderSizePixel = 0
    b.LayoutOrder = order
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    local bs = Instance.new("UIStroke", b); bs.Transparency = muted and .5 or .75
    if not muted then
        bind(b, "BackgroundColor3", "accent"); b.TextColor3 = Color3.new(1,1,1)
        bindStroke(bs, "accent")
        local grad = Instance.new("UIGradient", b)
        grad.Color = ColorSequence.new(T.accent, T.accent2); grad.Rotation = 90
        table.insert(themed, function() grad.Color = ColorSequence.new(T.accent, T.accent2) end)
    else
        bind(b, "BackgroundColor3", "hover"); bind(b, "TextColor3", "text")
        bindStroke(bs, "border")
    end
    pressFx(b)
    b.MouseEnter:Connect(function() setTip(desc or text) end)
    b.MouseButton1Click:Connect(function() safe(cb, b) end)
    table.insert(allRows, { frame = b, text = text:lower(), card = parent })
    return b
end
local function dropdown(parent, label, key, list, order, desc, onChange)
    local box = row(parent, label, order, 30, desc)
    local b = Instance.new("TextButton", box)
    b.Size = UDim2.fromOffset(112, 22); b.Position = UDim2.new(1, -120, .5, -11)
    b.Text = "  " .. tostring(cfg[key]) .. "   ▾"
    b.TextSize = 10; b.Font = Enum.Font.Gotham; b.BorderSizePixel = 0
    b.AutoButtonColor = false; b.ZIndex = 3
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    bind(b, "BackgroundColor3", "hover"); bind(b, "TextColor3", "text")
    local bs = Instance.new("UIStroke", b); bindStroke(bs, "border")
    b.MouseButton1Click:Connect(function()
        if openMenu then openMenu:Destroy(); openMenu = nil end
        local rel = b.AbsolutePosition - main.AbsolutePosition
        local menu = Instance.new("Frame", main)
        menu.Size = UDim2.fromOffset(112, math.max(#list, 1) * 22 + 8)
        menu.Position = UDim2.fromOffset(rel.X, rel.Y + b.AbsoluteSize.Y + 3)
        menu.BorderSizePixel = 0; menu.ZIndex = 50
        Instance.new("UICorner", menu).CornerRadius = UDim.new(0, 7)
        bind(menu, "BackgroundColor3", "card")
        local ms = Instance.new("UIStroke", menu); bindStroke(ms, "border")
        local ml = Instance.new("UIListLayout", menu); ml.Padding = UDim.new(0, 2)
        local mp = Instance.new("UIPadding", menu)
        mp.PaddingTop = UDim.new(0, 4); mp.PaddingLeft = UDim.new(0, 4); mp.PaddingRight = UDim.new(0, 4)
        for _, opt in ipairs(list) do
            local ob = Instance.new("TextButton", menu)
            ob.Size = UDim2.new(1, 0, 0, 20)
            ob.Text = "  " .. tostring(opt); ob.TextSize = 10
            ob.Font = Enum.Font.Gotham; ob.BorderSizePixel = 0; ob.ZIndex = 51; ob.AutoButtonColor = false
            Instance.new("UICorner", ob).CornerRadius = UDim.new(0, 5)
            bind(ob, "BackgroundColor3", "card"); bind(ob, "TextColor3", "dim")
            ob.MouseEnter:Connect(function() ob.BackgroundColor3 = T.hover; ob.TextColor3 = T.text end)
            ob.MouseLeave:Connect(function() ob.BackgroundColor3 = T.card; ob.TextColor3 = T.dim end)
            ob.MouseButton1Click:Connect(function()
                cfg[key] = opt; b.Text = "  " .. tostring(opt) .. "   ▾"
                menu:Destroy(); openMenu = nil
                if onChange then safe(onChange, opt) end
            end)
        end
        openMenu = menu
    end)
    return b
end
local function textbox(parent, label, key, order, desc)
    local r = row(parent, label, order, 30, desc)
    local tb = Instance.new("TextBox", r)
    tb.Size = UDim2.fromOffset(138, 22); tb.Position = UDim2.new(1, -146, .5, -11)
    tb.Text = cfg[key]; tb.PlaceholderText = "…"; tb.TextSize = 10
    tb.Font = Enum.Font.Code; tb.BorderSizePixel = 0; tb.ClearTextOnFocus = false
    Instance.new("UICorner", tb).CornerRadius = UDim.new(0, 6)
    bind(tb, "BackgroundColor3", "hover"); bind(tb, "TextColor3", "text")
    local ts = Instance.new("UIStroke", tb); bindStroke(ts, "border")
    tb.Focused:Connect(function() Tween:Create(ts, TweenInfo.new(.15), { Color = T.accent }):Play() end)
    tb.FocusLost:Connect(function() Tween:Create(ts, TweenInfo.new(.15), { Color = T.border }):Play() end)
    tb:GetPropertyChangedSignal("Text"):Connect(function() cfg[key] = tb.Text end)
end
local function swatches(parent, order)
    local r = row(parent, "Theme", order, 44, "Changes the whole colour palette")
    local holder = Instance.new("Frame", r)
    holder.Size = UDim2.fromOffset(140, 24); holder.Position = UDim2.new(1, -148, .5, -12)
    holder.BackgroundTransparency = 1
    local lay = Instance.new("UIListLayout", holder)
    lay.FillDirection = Enum.FillDirection.Horizontal; lay.Padding = UDim.new(0, 6)
    lay.SortOrder = Enum.SortOrder.LayoutOrder
    for i, name in ipairs(THEME_ORDER) do
        local th = THEMES[name]
        local b = Instance.new("TextButton", holder)
        b.Size = UDim2.fromOffset(18, 18); b.BackgroundColor3 = th.accent
        b.Text = ""; b.BorderSizePixel = 0; b.LayoutOrder = i; b.AutoButtonColor = false
        Instance.new("UICorner", b).CornerRadius = UDim.new(1, 0)
        local s = Instance.new("UIStroke", b); s.Color = th.accent; s.Transparency = 1; s.Thickness = 2
        b:SetAttribute("themeName", name)
        b.MouseButton1Click:Connect(function()
            applyTheme(name)
            for _, other in ipairs(holder:GetChildren()) do
                if other:IsA("TextButton") then other.UIStroke.Transparency = 1 end
            end
            s.Transparency = 0
        end)
    end
end
search:GetPropertyChangedSignal("Text"):Connect(function()
    local q = search.Text:lower()
    for _, e in ipairs(allRows) do e.frame.Visible = (q == "") or (e.text:find(q, 1, true) ~= nil) end
    for _, c in ipairs(allCards) do
        local any = (q == "")
        if not any then
            for _, e in ipairs(allRows) do
                if e.card == c and e.frame.Visible then any = true; break end
            end
        end
        c.Visible = any
    end
end)
