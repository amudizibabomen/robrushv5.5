--// 909090 // PROJECT PANPA v5.0
--// Spotify Sharp Dark Theme + RobRush Native GunFeel Silent Aim + Upgraded Aimbot + Corner/DeathBag ESP + Freecam Input Sink

if getgenv()._LiquidGlassCleanup then
    pcall(getgenv()._LiquidGlassCleanup)
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ContextActionService = game:GetService("ContextActionService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local TeleportService = game:GetService("TeleportService")
local VirtualUser = game:GetService("VirtualUser")
local SoundService = game:GetService("SoundService")
local HttpService = game:GetService("HttpService")
local ProximityPromptService = game:GetService("ProximityPromptService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

local CFG_FILE = "project_panpa_v4.json"

local State = {
    Open = true,
    ActiveTab = "Aim",

    -- Aim
    Aimbot = false,
    AimbotHold = true,
    SilentAim = false,
    TriggerBot = false,
    RageBot = false,
    Wallbang = false,
    VehicleWallbang = false,
    NoRecoil = false,
    NoSpread = false,
    Spinbot = false,
    SpinSpeed = 35,
    UpsideDown = false,
    AimPart = "Head", -- "Head", "UpperTorso", "Closest"
    TargetPriority = "Distance", -- "Distance", "Crosshair"
    AimSmooth = 0.25,
    AimInstant = false,
    AimMouseLock = true,
    AimTeamCheck = true,
    AimFriendCheck = true,
    AimVisibleCheck = false,
    FOVEnabled = true,
    FOVRadius = 220,

    -- Visuals & Audio/Kill FX
    ShotSoundEnabled = false,
    ShotSoundIdx = 1,
    ShotSoundVol = 0.75,
    HitSoundEnabled = true,
    HitSoundIdx = 1,
    HitSoundVol = 0.85,
    HitmarkerEnabled = true,
    KillEffectEnabled = true,
    KillEffectIdx = 1,
    ESPEnabled = true,
    ESPBox = true,
    ESPCornerBox = true,
    ESPSkeleton = true,
    ESPHeadDot = false,
    ESPName = true,
    ESPRole = true,
    ESPWealth = true,
    ESPHealth = true,
    ESPDistance = true,
    ESPWeapon = true,
    ESPWeaponIcon = true,
    ESPReload = true,
    ESPDeathBags = true,
    ESPDroppedLoot = true,
    PoliceAlert = true,
    InventoryViewer = false,
    ESPMaxDist = 1500,
    ESPTextSize = 13,
    FPSBoost = false,
    ESPTracer = false,
    ESPChams = false,
    ESPTeamCheck = false,

    -- Misc
    ACBypass = true,
    FastStrafe = false,
    StrafeSpeed = 26,
    NoFallDamage = false,
    NoStun = false,
    InstantRespawn = false,
    FastLoot = false,
    VehicleBoost = false,
    VehicleMult = 1.5,
    CarColorEnabled = false,
    RainbowCar = false,
    CarColorIdx = 1,
    RainbowSpeed = 0.6,
    AspectEnabled = false,
    AspectRatio = 0.75,
    InfiniteJump = false,
    Fly = false,
    FlySpeed = 55,
    Noclip = false,
    Freecam = false,
    Zoom = false,

    -- World
    Fullbright = false,
    NoFog = false,
    SkyboxEnabled = false,
    SkyboxPreset = 1,
    CameraFOVEnabled = false,
    CameraFOV = 90,
    AntiAFK = true,
    Unlocked = false,
    KeyTier = "NONE",
}

local HasTier, EnforceTierLimits
do
    local TIER_RANK = { NONE = 0, BASIC = 1, PRO = 2, GOD = 3 }
    HasTier = function(minTier)
        if not State.Unlocked then return false end
        return (TIER_RANK[State.KeyTier] or 0) >= (TIER_RANK[minTier] or 1)
    end

    EnforceTierLimits = function()
        if not HasTier("BASIC") then return end
        if not HasTier("PRO") then
            State.TriggerBot = false
            State.NoRecoil = false
            State.AimInstant = false
            State.AimSmooth = math.clamp(State.AimSmooth or 0.22, 0.05, 0.35)
            State.FOVRadius = math.clamp(State.FOVRadius or 180, 40, 220)
            State.ESPWealth = false
            State.ESPDeathBags = false
            State.ESPDroppedLoot = false
            State.PoliceAlert = false
            State.InventoryViewer = false
            State.ESPTracer = false
            State.ESPChams = false
            State.FastStrafe = false
            State.NoFallDamage = false
            State.NoStun = false
            State.FastLoot = false
            State.VehicleBoost = false
            State.VehicleMult = math.min(State.VehicleMult or 1.5, 2.0)
            State.CarColorEnabled = false
            State.AspectEnabled = false
            State.InfiniteJump = false
            State.Freecam = false
            State.Zoom = false
            State.SkyboxEnabled = false
        end
        if not HasTier("GOD") then
            State.SilentAim = false
            State.RageBot = false
            State.Wallbang = false
            State.VehicleWallbang = false
            State.NoSpread = false
            State.Spinbot = false
            State.UpsideDown = false
            State.RainbowCar = false
            State.InstantRespawn = false
            State.Fly = false
            State.Noclip = false
            State.VehicleMult = math.min(State.VehicleMult or 1.5, 2.0)
        end
    end
end

--// Load Saved Config (never auto-unlock or spoof tier from config)
if readfile and isfile and pcall(isfile, CFG_FILE) and isfile(CFG_FILE) then
    local ok, data = pcall(function() return HttpService:JSONDecode(readfile(CFG_FILE)) end)
    if ok and type(data) == "table" then
        for k, v in pairs(data) do
            if k ~= "Unlocked" and k ~= "KeyTier" and State[k] ~= nil and type(v) == type(State[k]) then
                State[k] = v
            end
        end
    end
end
State.Unlocked = false
State.KeyTier = "NONE"

local function SaveConfig()
    if not State.Unlocked then return end
    if writefile then
        local payload = {}
        for k, v in pairs(State) do
            if k ~= "Unlocked" and k ~= "KeyTier" then
                payload[k] = v
            end
        end
        pcall(function() writefile(CFG_FILE, HttpService:JSONEncode(payload)) end)
    end
end

local Connections, RenderSteps, Drawings, Highlights, ESPObjects, BagDrawings, FriendCache, WealthCache = {}, {}, {}, {}, {}, {}, {}, {}
local OrigLighting = {
    Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime, FogEnd = Lighting.FogEnd,
    GlobalShadows = Lighting.GlobalShadows, Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient,
}

local function AddConn(conn) table.insert(Connections, conn); return conn end
local function BindStep(name, priority, fn) RunService:BindToRenderStep(name, priority, fn); table.insert(RenderSteps, name) end

--// Click SFX
local ClickSound = Instance.new("Sound")
ClickSound.SoundId = "rbxassetid://6895079853"; ClickSound.Volume = 0.35; ClickSound.Parent = SoundService
local function PlayClick() pcall(function() SoundService:PlayLocalSound(ClickSound) end) end

local function IsFriend(plr)
    if FriendCache[plr.UserId] ~= nil then return FriendCache[plr.UserId] end
    FriendCache[plr.UserId] = false
    task.spawn(function()
        local ok, res = pcall(function() return LocalPlayer:IsFriendsWith(plr.UserId) end)
        if ok then FriendCache[plr.UserId] = res end
    end)
    return false
end

--// Drawings: FOV Circle, Target Dot, Custom Cursor + Trail
local FOVCircle = Drawing.new("Circle")
FOVCircle.Visible = false; FOVCircle.Radius = State.FOVRadius; FOVCircle.Thickness = 1.5
FOVCircle.NumSides = 64; FOVCircle.Color = Color3.fromRGB(29, 185, 84); FOVCircle.Transparency = 0.85; FOVCircle.Filled = false
table.insert(Drawings, FOVCircle)

local TargetDot = Drawing.new("Circle")
TargetDot.Visible = false; TargetDot.Radius = 4; TargetDot.Color = Color3.fromRGB(255, 65, 95); TargetDot.Filled = true; TargetDot.Transparency = 0.95
table.insert(Drawings, TargetDot)

local CursorOuter = Drawing.new("Circle")
CursorOuter.Radius = 5; CursorOuter.Thickness = 1.5; CursorOuter.Color = Color3.fromRGB(29, 185, 84); CursorOuter.Filled = false; CursorOuter.Visible = false
local CursorInner = Drawing.new("Circle")
CursorInner.Radius = 2; CursorInner.Color = Color3.fromRGB(255, 255, 255); CursorInner.Filled = true; CursorInner.Visible = false
table.insert(Drawings, CursorOuter); table.insert(Drawings, CursorInner)

local CursorTrail = {}
for i = 1, 7 do
    local t = Drawing.new("Circle")
    t.Radius = math.max(1.5, 4.2 - i * 0.4)
    t.Color = Color3.fromRGB(29, 185, 84)
    t.Transparency = 0.85 - (i * 0.1)
    t.Filled = true
    t.Visible = false
    table.insert(CursorTrail, { Draw = t, Pos = Vector2.new(0, 0) })
    table.insert(Drawings, t)
end

--// UI Root
local GuiParent = (gethui and gethui()) or game:GetService("CoreGui")
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ProjectPanpa_v5"; ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling; ScreenGui.IgnoreGuiInset = true; ScreenGui.Parent = GuiParent

local EspIconLayer = Instance.new("Frame", ScreenGui)
EspIconLayer.Name = "EspIconLayer"
EspIconLayer.Size = UDim2.fromScale(1, 1)
EspIconLayer.BackgroundTransparency = 1
EspIconLayer.ZIndex = 1

--// FPS Pill
local FpsPill = Instance.new("Frame", ScreenGui)
FpsPill.Size = UDim2.fromOffset(96, 24); FpsPill.Position = UDim2.new(0.5, -48, 0, 76); FpsPill.Visible = false
FpsPill.BackgroundColor3 = Color3.fromRGB(10, 10, 10); FpsPill.BackgroundTransparency = 0.12; FpsPill.BorderSizePixel = 0
local FpsStroke = Instance.new("UIStroke", FpsPill); FpsStroke.Color = Color3.fromRGB(29, 185, 84); FpsStroke.Transparency = 0.35; FpsStroke.Thickness = 1
local FpsLabel = Instance.new("TextLabel", FpsPill)
FpsLabel.Size = UDim2.fromScale(1, 1); FpsLabel.BackgroundTransparency = 1; FpsLabel.Font = Enum.Font.GothamBold
FpsLabel.TextSize = 12; FpsLabel.TextColor3 = Color3.fromRGB(235, 245, 238); FpsLabel.Text = "FPS: --"

local UpdatePoliceAlert
do
    local PolicePill = Instance.new("Frame", ScreenGui)
    PolicePill.Size = UDim2.fromOffset(220, 22); PolicePill.Position = UDim2.new(0.5, -110, 0, 104)
    PolicePill.BackgroundColor3 = Color3.fromRGB(28, 12, 16); PolicePill.BackgroundTransparency = 0.1
    PolicePill.BorderSizePixel = 0; PolicePill.Visible = false
    local pStroke = Instance.new("UIStroke", PolicePill)
    pStroke.Color = Color3.fromRGB(255, 75, 95); pStroke.Transparency = 0.2; pStroke.Thickness = 1
    local pLbl = Instance.new("TextLabel", PolicePill)
    pLbl.Size = UDim2.fromScale(1, 1); pLbl.BackgroundTransparency = 1; pLbl.Font = Enum.Font.GothamBold
    pLbl.TextSize = 11; pLbl.TextColor3 = Color3.fromRGB(255, 130, 145); pLbl.Text = ""
    local lastCheck = 0
    UpdatePoliceAlert = function(now)
        if not State.PoliceAlert or LocalPlayer:GetAttribute("RRRole") == "Police" then
            PolicePill.Visible = false
            return
        end
        if now - lastCheck < 0.25 then return end
        lastCheck = now
        local myChar = LocalPlayer.Character
        local myHrp = myChar and myChar:FindFirstChild("HumanoidRootPart")
        if not myHrp then PolicePill.Visible = false; return end
        local nearName, nearDist = nil, 70
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer then
                local r = plr:GetAttribute("RRRole")
                if r == "Police" or r == "Cop" then
                    local ch = plr.Character
                    local hum = ch and ch:FindFirstChildOfClass("Humanoid")
                    local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
                    if hrp and hum and hum.Health > 0 then
                        local d = (hrp.Position - myHrp.Position).Magnitude
                        if d < nearDist then
                            nearDist = d
                            nearName = plr.Name
                        end
                    end
                end
            end
        end
        if nearName then
            pLbl.Text = string.format("POLICE: %s (%.0fm)", nearName, nearDist)
            PolicePill.Visible = true
        else
            PolicePill.Visible = false
        end
    end
end

--// Inventory Viewer Panel
local InvPanel, SetInvViewerTarget, ResetInvViewerCache
do
    InvPanel = Instance.new("Frame", ScreenGui)
    InvPanel.Name = "InvPanel"
    InvPanel.Size = UDim2.fromOffset(286, 86); InvPanel.Position = UDim2.new(1, -302, 0.5, -43)
    InvPanel.BackgroundColor3 = Color3.fromRGB(12, 12, 12); InvPanel.BackgroundTransparency = 0.06; InvPanel.BorderSizePixel = 0
    InvPanel.Visible = State.InventoryViewer
    Instance.new("UIStroke", InvPanel).Color = Color3.fromRGB(40, 40, 40)
    local InvAccent = Instance.new("Frame", InvPanel)
    InvAccent.Size = UDim2.new(1, 0, 0, 2); InvAccent.BackgroundColor3 = Color3.fromRGB(29, 185, 84); InvAccent.BorderSizePixel = 0

    local InvTitle = Instance.new("TextLabel", InvPanel)
    InvTitle.Size = UDim2.new(1, -92, 0, 24); InvTitle.Position = UDim2.fromOffset(10, 6); InvTitle.BackgroundTransparency = 1
    InvTitle.Font = Enum.Font.GothamBold; InvTitle.TextSize = 12; InvTitle.TextXAlignment = Enum.TextXAlignment.Left
    InvTitle.TextTruncate = Enum.TextTruncate.AtEnd
    InvTitle.TextColor3 = Color3.fromRGB(235, 242, 238); InvTitle.Text = "INVENTORY VIEWER"

    local InvTotal = Instance.new("TextLabel", InvPanel)
    InvTotal.Size = UDim2.fromOffset(78, 24); InvTotal.Position = UDim2.new(1, -86, 0, 6); InvTotal.BackgroundTransparency = 1
    InvTotal.Font = Enum.Font.GothamBold; InvTotal.TextSize = 12; InvTotal.TextXAlignment = Enum.TextXAlignment.Right
    InvTotal.TextColor3 = Color3.fromRGB(29, 185, 84); InvTotal.Text = ""

    local InvSep = Instance.new("Frame", InvPanel)
    InvSep.Size = UDim2.new(1, -16, 0, 1); InvSep.Position = UDim2.fromOffset(8, 32)
    InvSep.BackgroundColor3 = Color3.fromRGB(34, 34, 34); InvSep.BorderSizePixel = 0

    local InvEmpty = Instance.new("TextLabel", InvPanel)
    InvEmpty.Size = UDim2.new(1, -20, 0, 36); InvEmpty.Position = UDim2.fromOffset(10, 40); InvEmpty.BackgroundTransparency = 1
    InvEmpty.Font = Enum.Font.Gotham; InvEmpty.TextSize = 11; InvEmpty.TextXAlignment = Enum.TextXAlignment.Left
    InvEmpty.TextColor3 = Color3.fromRGB(165, 175, 170); InvEmpty.Text = "No player in FOV..."

    local InvScroll = Instance.new("ScrollingFrame", InvPanel)
    InvScroll.Size = UDim2.new(1, -12, 1, -40); InvScroll.Position = UDim2.fromOffset(6, 36)
    InvScroll.BackgroundTransparency = 1; InvScroll.BorderSizePixel = 0; InvScroll.Visible = false
    InvScroll.ScrollBarThickness = 2; InvScroll.ScrollBarImageColor3 = Color3.fromRGB(29, 185, 84)
    InvScroll.CanvasSize = UDim2.new(0, 0, 0, 0); InvScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    local InvListLayout = Instance.new("UIListLayout", InvScroll)
    InvListLayout.Padding = UDim.new(0, 2); InvListLayout.SortOrder = Enum.SortOrder.LayoutOrder

    local InvRows = {}
    for i = 1, 45 do
        local row = Instance.new("Frame", InvScroll)
        row.Size = UDim2.new(1, -4, 0, 18); row.BackgroundColor3 = Color3.fromRGB(20, 22, 21)
        row.BackgroundTransparency = 0.45; row.BorderSizePixel = 0; row.LayoutOrder = i; row.Visible = false
        local bar = Instance.new("Frame", row)
        bar.Size = UDim2.fromOffset(3, 12); bar.Position = UDim2.fromOffset(3, 3); bar.BorderSizePixel = 0
        local nameLbl = Instance.new("TextLabel", row)
        nameLbl.Size = UDim2.new(1, -82, 1, 0); nameLbl.Position = UDim2.fromOffset(10, 0); nameLbl.BackgroundTransparency = 1
        nameLbl.Font = Enum.Font.GothamMedium; nameLbl.TextSize = 11; nameLbl.TextXAlignment = Enum.TextXAlignment.Left
        nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
        local valLbl = Instance.new("TextLabel", row)
        valLbl.Size = UDim2.fromOffset(68, 18); valLbl.Position = UDim2.new(1, -72, 0, 0); valLbl.BackgroundTransparency = 1
        valLbl.Font = Enum.Font.GothamBold; valLbl.TextSize = 11; valLbl.TextXAlignment = Enum.TextXAlignment.Right
        InvRows[i] = { Row = row, Bar = bar, Name = nameLbl, Val = valLbl }
    end

    local LastInvKey = nil
    ResetInvViewerCache = function()
        LastInvKey = nil
    end
    SetInvViewerTarget = function(plr, roleName, getInvDataFn, formatMoneyFn)
        if not plr then
            if LastInvKey ~= "__NONE__" then
                LastInvKey = "__NONE__"
                InvTitle.Text = "INVENTORY VIEWER"
                InvTotal.Text = ""
                InvEmpty.Text = "No player in FOV..."
                InvEmpty.Visible = true
                InvScroll.Visible = false
                for i = 1, #InvRows do InvRows[i].Row.Visible = false end
                InvPanel.Size = UDim2.fromOffset(286, 86)
                InvPanel.Position = UDim2.new(1, -302, 0.5, -43)
            end
            return
        end
        local data, key = getInvDataFn(plr)
        local fullKey = key .. "|" .. tostring(roleName)
        if LastInvKey == fullKey then return end
        LastInvKey = fullKey
        InvTitle.Text = plr.Name .. " [" .. tostring(roleName) .. "]"
        InvTotal.Text = formatMoneyFn(data.total)
        local count = math.min(#data.items, #InvRows)
        for i = 1, #InvRows do
            local r = InvRows[i]
            if i <= count then
                local it = data.items[i]
                r.Bar.BackgroundColor3 = it.col
                r.Name.TextColor3 = it.col
                r.Name.Text = it.label
                r.Val.Text = (it.val > 0) and formatMoneyFn(it.val) or "$0"
                r.Val.TextColor3 = (it.val >= 10000) and Color3.fromRGB(255, 215, 70) or Color3.fromRGB(165, 240, 185)
                r.Row.Visible = true
            else
                r.Row.Visible = false
            end
        end
        InvEmpty.Text = "(Empty inventory)"
        InvEmpty.Visible = (count == 0)
        InvScroll.Visible = (count > 0)
        local panelH = (count == 0) and 86 or math.clamp(44 + count * 20, 86, 400)
        InvPanel.Size = UDim2.fromOffset(286, panelH)
        InvPanel.Position = UDim2.new(1, -302, 0.5, -math.floor(panelH / 2))
    end
end

--// Main Spotify Sharp Frame
local Main = Instance.new("CanvasGroup"); Main.Name = "Main"
Main.Size = UDim2.fromOffset(790, 500); Main.Position = UDim2.new(0.5, -395, 0.5, -250)
Main.BackgroundColor3 = Color3.fromRGB(0, 0, 0); Main.BackgroundTransparency = 0.02
Main.GroupTransparency = 1; Main.BorderSizePixel = 0; Main.Parent = ScreenGui
local MainStroke = Instance.new("UIStroke", Main); MainStroke.Thickness = 1.2; MainStroke.Color = Color3.fromRGB(36, 36, 36)

local MainAccent = Instance.new("Frame", Main)
MainAccent.Size = UDim2.new(1, 0, 0, 2); MainAccent.BackgroundColor3 = Color3.fromRGB(29, 185, 84); MainAccent.BorderSizePixel = 0; MainAccent.ZIndex = 5

local ModalBtn = Instance.new("TextButton", Main)
ModalBtn.Size = UDim2.fromScale(1, 1); ModalBtn.BackgroundTransparency = 1; ModalBtn.Text = ""
ModalBtn.Modal = false; ModalBtn.Active = false; ModalBtn.ZIndex = 0

local UIScale = Instance.new("UIScale", Main); UIScale.Scale = 0.92
Main.Visible = false

--// Background Green Particles
local ParticleLayer = Instance.new("Frame", Main)
ParticleLayer.Size = UDim2.fromScale(1, 1); ParticleLayer.BackgroundTransparency = 1; ParticleLayer.ClipsDescendants = true; ParticleLayer.ZIndex = 0
for i = 1, 16 do
    local dot = Instance.new("Frame", ParticleLayer)
    local sz = math.random(2, 3)
    dot.Size = UDim2.fromOffset(sz, sz)
    dot.Position = UDim2.fromScale(math.random(), math.random())
    dot.BackgroundColor3 = Color3.fromRGB(29, 185, 84)
    dot.BackgroundTransparency = math.random(45, 78) / 100
    dot.BorderSizePixel = 0
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
    task.spawn(function()
        while dot and dot.Parent do
            if not State.Unlocked or not State.Open then
                task.wait(0.5)
                continue
            end
            local dur = math.random(6, 11)
            local tw = TweenService:Create(dot, TweenInfo.new(dur, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                Position = UDim2.fromScale(math.random(), math.random()),
                BackgroundTransparency = math.random(40, 82) / 100,
            })
            tw:Play(); tw.Completed:Wait()
        end
    end)
end

--// Top Navigation Bar
local Topbar = Instance.new("Frame", Main); Topbar.Size = UDim2.new(1, 0, 0, 52); Topbar.Position = UDim2.fromOffset(0, 2)
Topbar.BackgroundColor3 = Color3.fromRGB(16, 16, 16); Topbar.BorderSizePixel = 0

local Brand = Instance.new("TextLabel", Topbar); Brand.Size = UDim2.fromOffset(145, 52); Brand.Position = UDim2.fromOffset(16, 0)
Brand.BackgroundTransparency = 1; Brand.Font = Enum.Font.GothamBold; Brand.TextSize = 14; Brand.TextXAlignment = Enum.TextXAlignment.Left
Brand.TextColor3 = Color3.fromRGB(245, 248, 245); Brand.Text = "PROJECT PANPA"

local SearchBox = Instance.new("TextBox", Topbar)
SearchBox.Size = UDim2.fromOffset(150, 30); SearchBox.Position = UDim2.fromOffset(166, 11)
SearchBox.BackgroundColor3 = Color3.fromRGB(26, 26, 26); SearchBox.BorderSizePixel = 0
SearchBox.Font = Enum.Font.Gotham; SearchBox.TextSize = 12; SearchBox.TextColor3 = Color3.fromRGB(235, 242, 238)
SearchBox.PlaceholderText = "Search..."; SearchBox.PlaceholderColor3 = Color3.fromRGB(125, 130, 128); SearchBox.Text = ""
SearchBox.TextXAlignment = Enum.TextXAlignment.Left; SearchBox.ClearTextOnFocus = false
Instance.new("UIPadding", SearchBox).PaddingLeft = UDim.new(0, 10)
Instance.new("UIStroke", SearchBox).Color = Color3.fromRGB(45, 45, 45)

local NavContainer = Instance.new("Frame", Topbar); NavContainer.Size = UDim2.new(0, 448, 1, 0); NavContainer.Position = UDim2.new(1, -460, 0, 0)
NavContainer.BackgroundTransparency = 1
local NavLayout = Instance.new("UIListLayout", NavContainer); NavLayout.FillDirection = Enum.FillDirection.Horizontal
NavLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right; NavLayout.VerticalAlignment = Enum.VerticalAlignment.Center; NavLayout.Padding = UDim.new(0, 6)

do
    local dragging, dragStart, startPos
    AddConn(Topbar.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true; dragStart = i.Position; startPos = Main.Position end end))
    AddConn(UserInputService.InputChanged:Connect(function(i) if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then local d = i.Position - dragStart; Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y) end end))
    AddConn(UserInputService.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end end))
end

local Breadcrumb = Instance.new("TextLabel", Main); Breadcrumb.Size = UDim2.new(1, -32, 0, 22); Breadcrumb.Position = UDim2.fromOffset(18, 58)
Breadcrumb.BackgroundTransparency = 1; Breadcrumb.Font = Enum.Font.GothamMedium; Breadcrumb.TextSize = 11; Breadcrumb.TextXAlignment = Enum.TextXAlignment.Left
Breadcrumb.TextColor3 = Color3.fromRGB(150, 155, 152); Breadcrumb.Text = "PROJECT PANPA  >  " .. State.ActiveTab

local Content = Instance.new("Frame", Main); Content.Size = UDim2.new(1, -28, 1, -126); Content.Position = UDim2.fromOffset(14, 84)
Content.BackgroundTransparency = 1; Content.BorderSizePixel = 0; Content.ClipsDescendants = true

--// Bottom Profile Bar
local TierPill, TierPillStroke
do
    local ProfileBar = Instance.new("Frame", Main); ProfileBar.Size = UDim2.new(1, 0, 0, 38); ProfileBar.Position = UDim2.new(0, 0, 1, -38)
    ProfileBar.BackgroundColor3 = Color3.fromRGB(12, 12, 12); ProfileBar.BorderSizePixel = 0
    local ProfileTopLine = Instance.new("Frame", ProfileBar); ProfileTopLine.Size = UDim2.new(1, 0, 0, 1); ProfileTopLine.BackgroundColor3 = Color3.fromRGB(32, 32, 32); ProfileTopLine.BorderSizePixel = 0

    local AvatarImg = Instance.new("ImageLabel", ProfileBar); AvatarImg.Size = UDim2.fromOffset(26, 26); AvatarImg.Position = UDim2.fromOffset(14, 6)
    AvatarImg.BackgroundColor3 = Color3.fromRGB(28, 28, 28); AvatarImg.BorderSizePixel = 0
    AvatarImg.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(LocalPlayer.UserId) .. "&w=100&h=100"
    Instance.new("UICorner", AvatarImg).CornerRadius = UDim.new(1, 0)

    local ProfileName = Instance.new("TextLabel", ProfileBar); ProfileName.Size = UDim2.fromOffset(192, 38); ProfileName.Position = UDim2.fromOffset(48, 0)
    ProfileName.BackgroundTransparency = 1; ProfileName.Font = Enum.Font.GothamSemibold; ProfileName.TextSize = 12; ProfileName.TextXAlignment = Enum.TextXAlignment.Left
    ProfileName.TextColor3 = Color3.fromRGB(230, 235, 232); ProfileName.TextTruncate = Enum.TextTruncate.AtEnd
    ProfileName.Text = LocalPlayer.DisplayName .. " (@" .. LocalPlayer.Name .. ")"

    TierPill = Instance.new("TextLabel", ProfileBar)
    TierPill.Size = UDim2.fromOffset(0, 22); TierPill.Position = UDim2.fromOffset(248, 8); TierPill.AutomaticSize = Enum.AutomaticSize.X
    TierPill.BackgroundColor3 = Color3.fromRGB(22, 22, 22); TierPill.BorderSizePixel = 0
    TierPill.Font = Enum.Font.GothamBold; TierPill.TextSize = 10
    TierPill.TextColor3 = Color3.fromRGB(29, 185, 84); TierPill.Text = "LOCKED"
    local tpPad = Instance.new("UIPadding", TierPill); tpPad.PaddingLeft = UDim.new(0, 8); tpPad.PaddingRight = UDim.new(0, 8)
    Instance.new("UICorner", TierPill).CornerRadius = UDim.new(1, 0)
    TierPillStroke = Instance.new("UIStroke", TierPill); TierPillStroke.Color = Color3.fromRGB(48, 48, 48); TierPillStroke.Thickness = 1

    local KeyHint = Instance.new("TextLabel", ProfileBar); KeyHint.Size = UDim2.fromOffset(280, 38); KeyHint.Position = UDim2.new(1, -294, 0, 0)
    KeyHint.BackgroundTransparency = 1; KeyHint.Font = Enum.Font.Gotham; KeyHint.TextSize = 11; KeyHint.TextXAlignment = Enum.TextXAlignment.Right
    KeyHint.TextColor3 = Color3.fromRGB(140, 145, 142); KeyHint.Text = "RightShift: Menu  |  V: Fly  |  0: Freecam  |  Z: Zoom"
end

local TabPages, TabButtons, Searchables, TierRefreshers = {}, {}, {}, {}
local NotifyTierLock = nil

local function RefreshTierUI()
    for _, fn in ipairs(TierRefreshers) do
        pcall(fn)
    end
end

local function CreateTierBadge(parent, pos, minTier)
    local b = Instance.new("TextLabel", parent)
    b.Size = UDim2.fromOffset(38, 16); b.Position = pos
    b.BackgroundColor3 = (minTier == "GOD") and Color3.fromRGB(48, 38, 12) or Color3.fromRGB(16, 40, 26)
    b.BorderSizePixel = 0; b.Font = Enum.Font.GothamBold; b.TextSize = 9
    b.TextColor3 = (minTier == "GOD") and Color3.fromRGB(250, 204, 21) or Color3.fromRGB(29, 185, 84)
    b.Text = minTier; b.Visible = false
    local s = Instance.new("UIStroke", b)
    s.Color = (minTier == "GOD") and Color3.fromRGB(160, 125, 22) or Color3.fromRGB(29, 185, 84)
    s.Thickness = 1; s.Transparency = 0.35
    return b
end

local function CreateTab(name)
    local btn = Instance.new("TextButton", NavContainer)
    btn.Size = UDim2.fromOffset(82, 32); btn.BackgroundColor3 = Color3.fromRGB(29, 185, 84); btn.BackgroundTransparency = 1
    btn.BorderSizePixel = 0; btn.Font = Enum.Font.GothamSemibold; btn.TextSize = 12
    btn.TextColor3 = Color3.fromRGB(165, 168, 166); btn.Text = name; btn.AutoButtonColor = false

    local page = Instance.new("ScrollingFrame", Content); page.Size = UDim2.fromScale(1, 1)
    page.BackgroundTransparency = 1; page.BorderSizePixel = 0; page.ScrollBarThickness = 3; page.ScrollBarImageColor3 = Color3.fromRGB(29, 185, 84)
    page.CanvasSize = UDim2.new(0, 0, 0, 0); page.AutomaticCanvasSize = Enum.AutomaticSize.Y; page.Visible = false

    local cols = Instance.new("Frame", page); cols.Size = UDim2.new(1, -6, 0, 0); cols.AutomaticSize = Enum.AutomaticSize.Y; cols.BackgroundTransparency = 1
    local leftCol = Instance.new("Frame", cols); leftCol.Size = UDim2.new(0.49, 0, 0, 0); leftCol.AutomaticSize = Enum.AutomaticSize.Y
    leftCol.BackgroundColor3 = Color3.fromRGB(18, 18, 18); leftCol.BorderSizePixel = 0
    Instance.new("UIStroke", leftCol).Color = Color3.fromRGB(34, 34, 34)
    local ll = Instance.new("UIListLayout", leftCol); ll.Padding = UDim.new(0, 6); ll.SortOrder = Enum.SortOrder.LayoutOrder
    local lp = Instance.new("UIPadding", leftCol); lp.PaddingTop = UDim.new(0, 10); lp.PaddingBottom = UDim.new(0, 10); lp.PaddingLeft = UDim.new(0, 12); lp.PaddingRight = UDim.new(0, 12)

    local rightCol = Instance.new("Frame", cols); rightCol.Size = UDim2.new(0.49, 0, 0, 0); rightCol.Position = UDim2.new(0.51, 0, 0, 0); rightCol.AutomaticSize = Enum.AutomaticSize.Y
    rightCol.BackgroundColor3 = Color3.fromRGB(18, 18, 18); rightCol.BorderSizePixel = 0
    Instance.new("UIStroke", rightCol).Color = Color3.fromRGB(34, 34, 34)
    local rl = Instance.new("UIListLayout", rightCol); rl.Padding = UDim.new(0, 6); rl.SortOrder = Enum.SortOrder.LayoutOrder
    local rp = Instance.new("UIPadding", rightCol); rp.PaddingTop = UDim.new(0, 10); rp.PaddingBottom = UDim.new(0, 10); rp.PaddingLeft = UDim.new(0, 12); rp.PaddingRight = UDim.new(0, 12)

    TabPages[name] = page; TabButtons[name] = btn

    btn.MouseButton1Click:Connect(function()
        PlayClick(); State.ActiveTab = name; Breadcrumb.Text = "PROJECT PANPA  >  " .. name
        for tName, p in pairs(TabPages) do
            if tName == name then
                p.Visible = true; p.Position = UDim2.fromOffset(14, 0)
                TweenService:Create(p, TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Position = UDim2.fromOffset(0, 0) }):Play()
            else p.Visible = false end
        end
        for tName, b in pairs(TabButtons) do
            local active = (tName == name)
            TweenService:Create(b, TweenInfo.new(0.16), {
                BackgroundTransparency = active and 0.12 or 1,
                TextColor3 = active and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(175, 178, 176)
            }):Play()
        end
    end)

    return leftCol, rightCol
end

local LayoutCounter = 0
local function NextOrder() LayoutCounter += 1; return LayoutCounter end

local function AddSection(parent, title)
    local lbl = Instance.new("TextLabel", parent); lbl.Size = UDim2.new(1, 0, 0, 20); lbl.BackgroundTransparency = 1; lbl.LayoutOrder = NextOrder()
    lbl.Font = Enum.Font.GothamBold; lbl.TextSize = 11; lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextColor3 = Color3.fromRGB(29, 185, 84); lbl.Text = string.upper(title)
end

local function AddToggle(parent, label, stateKey, callback, minTier)
    minTier = minTier or "BASIC"
    local default = State[stateKey]
    local row = Instance.new("Frame", parent); row.Size = UDim2.new(1, 0, 0, 30); row.BackgroundTransparency = 1; row.LayoutOrder = NextOrder()
    local txt = Instance.new("TextLabel", row); txt.Size = UDim2.new(1, -92, 1, 0); txt.BackgroundTransparency = 1
    txt.Font = Enum.Font.GothamMedium; txt.TextSize = 12; txt.TextXAlignment = Enum.TextXAlignment.Left; txt.TextColor3 = Color3.fromRGB(230, 234, 232); txt.Text = label
    txt.TextTruncate = Enum.TextTruncate.AtEnd
    local badge = (minTier ~= "BASIC") and CreateTierBadge(row, UDim2.new(1, -82, 0.5, -8), minTier) or nil
    local pill = Instance.new("TextButton", row); pill.Size = UDim2.fromOffset(38, 20); pill.Position = UDim2.new(1, -38, 0.5, -10)
    pill.BackgroundColor3 = default and Color3.fromRGB(29, 185, 84) or Color3.fromRGB(45, 45, 45); pill.Text = ""; pill.AutoButtonColor = false
    Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)
    local knob = Instance.new("Frame", pill); knob.Size = UDim2.fromOffset(14, 14); knob.Position = default and UDim2.fromOffset(21, 3) or UDim2.fromOffset(3, 3)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255); knob.BorderSizePixel = 0; Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)
    table.insert(Searchables, { Row = row, Text = string.lower(label .. " " .. minTier) })
    local function Sync()
        local unlocked = HasTier(minTier)
        if State.Unlocked and not unlocked then State[stateKey] = false end
        local val = unlocked and State[stateKey] or false
        txt.TextColor3 = unlocked and Color3.fromRGB(230, 234, 232) or Color3.fromRGB(115, 120, 118)
        pill.BackgroundColor3 = val and Color3.fromRGB(29, 185, 84) or (unlocked and Color3.fromRGB(45, 45, 45) or Color3.fromRGB(28, 28, 28))
        knob.Position = val and UDim2.fromOffset(21, 3) or UDim2.fromOffset(3, 3)
        if badge then badge.Visible = not unlocked end
    end
    table.insert(TierRefreshers, Sync)
    Sync()
    pill.MouseButton1Click:Connect(function()
        PlayClick()
        if not HasTier(minTier) then
            if NotifyTierLock then NotifyTierLock(minTier) end
            return
        end
        local val = not State[stateKey]
        State[stateKey] = val
        TweenService:Create(pill, TweenInfo.new(0.14), {BackgroundColor3 = val and Color3.fromRGB(29, 185, 84) or Color3.fromRGB(45, 45, 45)}):Play()
        TweenService:Create(knob, TweenInfo.new(0.14, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = val and UDim2.fromOffset(21, 3) or UDim2.fromOffset(3, 3)}):Play()
        if callback then callback(val) end
        SaveConfig()
    end)
end

local function AddSlider(parent, label, minVal, maxVal, stateKey, decimals, callback, minTier)
    minTier = minTier or "BASIC"
    local default = State[stateKey]
    local box = Instance.new("Frame", parent); box.Size = UDim2.new(1, 0, 0, 40); box.BackgroundTransparency = 1; box.LayoutOrder = NextOrder()
    local txt = Instance.new("TextLabel", box); txt.Size = UDim2.new(1, -104, 0, 18); txt.BackgroundTransparency = 1
    txt.Font = Enum.Font.GothamMedium; txt.TextSize = 12; txt.TextXAlignment = Enum.TextXAlignment.Left; txt.TextColor3 = Color3.fromRGB(230, 234, 232); txt.Text = label
    txt.TextTruncate = Enum.TextTruncate.AtEnd
    local badge = (minTier ~= "BASIC") and CreateTierBadge(box, UDim2.new(1, -98, 0, 1), minTier) or nil
    local valLbl = Instance.new("TextLabel", box); valLbl.Size = UDim2.new(0, 54, 0, 18); valLbl.Position = UDim2.new(1, -54, 0, 0); valLbl.BackgroundTransparency = 1
    valLbl.Font = Enum.Font.GothamBold; valLbl.TextSize = 12; valLbl.TextXAlignment = Enum.TextXAlignment.Right; valLbl.TextColor3 = Color3.fromRGB(29, 185, 84)
    valLbl.Text = string.format("%." .. tostring(decimals) .. "f", default)
    local track = Instance.new("Frame", box); track.Size = UDim2.new(1, 0, 0, 5); track.Position = UDim2.fromOffset(0, 26); track.BackgroundColor3 = Color3.fromRGB(42, 42, 42); track.BorderSizePixel = 0
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)
    local fill = Instance.new("Frame", track); fill.Size = UDim2.new(math.clamp((default - minVal) / (maxVal - minVal), 0, 1), 0, 1, 0); fill.BackgroundColor3 = Color3.fromRGB(29, 185, 84); fill.BorderSizePixel = 0
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)
    table.insert(Searchables, { Row = box, Text = string.lower(label .. " " .. minTier) })
    local function Sync()
        local unlocked = HasTier(minTier)
        local cur = State[stateKey]
        if State.Unlocked and not HasTier("PRO") then
            if stateKey == "AimSmooth" then
                cur = math.min(cur, 0.35); State[stateKey] = cur
            elseif stateKey == "FOVRadius" then
                cur = math.min(cur, 220); State[stateKey] = cur
            end
        end
        local rel = math.clamp((cur - minVal) / (maxVal - minVal), 0, 1)
        fill.Size = UDim2.new(rel, 0, 1, 0)
        valLbl.Text = string.format("%." .. tostring(decimals) .. "f", cur)
        txt.TextColor3 = unlocked and Color3.fromRGB(230, 234, 232) or Color3.fromRGB(115, 120, 118)
        fill.BackgroundColor3 = unlocked and Color3.fromRGB(29, 185, 84) or Color3.fromRGB(70, 74, 72)
        if badge then badge.Visible = not unlocked end
        if State.Unlocked and callback then callback(cur) end
    end
    table.insert(TierRefreshers, Sync)
    Sync()
    local sliding = false
    local function update(x)
        if not HasTier(minTier) then return end
        local rel = math.clamp((x - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
        local raw = minVal + (maxVal - minVal) * rel; local mult = 10 ^ decimals; local rounded = math.floor(raw * mult + 0.5) / mult
        if stateKey == "AimSmooth" and not HasTier("PRO") then
            rounded = math.min(rounded, 0.35)
            rel = math.clamp((rounded - minVal) / (maxVal - minVal), 0, 1)
        elseif stateKey == "FOVRadius" and not HasTier("PRO") then
            rounded = math.min(rounded, 220)
            rel = math.clamp((rounded - minVal) / (maxVal - minVal), 0, 1)
        end
        State[stateKey] = rounded
        fill.Size = UDim2.new(rel, 0, 1, 0); valLbl.Text = string.format("%." .. tostring(decimals) .. "f", rounded)
        if callback then callback(rounded) end
    end
    AddConn(track.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then
            PlayClick()
            if not HasTier(minTier) then
                if NotifyTierLock then NotifyTierLock(minTier) end
                return
            end
            sliding = true; update(i.Position.X)
        end
    end))
    AddConn(UserInputService.InputChanged:Connect(function(i) if sliding and i.UserInputType == Enum.UserInputType.MouseMovement then update(i.Position.X) end end))
    AddConn(UserInputService.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 and sliding then sliding = false; SaveConfig() end end))
end

local function AddButton(parent, label, callback, minTier)
    minTier = minTier or "BASIC"
    local btn = Instance.new("TextButton", parent); btn.Size = UDim2.new(1, 0, 0, 28); btn.BackgroundColor3 = Color3.fromRGB(28, 28, 28); btn.BorderSizePixel = 0; btn.LayoutOrder = NextOrder()
    btn.Font = Enum.Font.GothamSemibold; btn.TextSize = 12; btn.TextColor3 = Color3.fromRGB(232, 236, 234); btn.Text = label; btn.AutoButtonColor = false
    Instance.new("UIStroke", btn).Color = Color3.fromRGB(45, 45, 45)
    local badge = (minTier ~= "BASIC") and CreateTierBadge(btn, UDim2.new(1, -44, 0.5, -8), minTier) or nil
    table.insert(Searchables, { Row = btn, Text = string.lower(label .. " " .. minTier) })
    local function Sync()
        local unlocked = HasTier(minTier)
        btn.TextColor3 = unlocked and Color3.fromRGB(232, 236, 234) or Color3.fromRGB(115, 120, 118)
        if badge then badge.Visible = not unlocked end
    end
    table.insert(TierRefreshers, Sync)
    Sync()
    btn.MouseButton1Click:Connect(function()
        PlayClick()
        if not HasTier(minTier) then
            if NotifyTierLock then NotifyTierLock(minTier) end
            return
        end
        callback(btn)
    end)
    return btn
end

AddConn(SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
    local q = string.lower(SearchBox.Text)
    for _, item in ipairs(Searchables) do
        item.Row.Visible = (q == "" or string.find(item.Text, q, 1, true) ~= nil)
    end
end))

--// Create Tabs
local AimL, AimR = CreateTab("Aim")
local VisL, VisR = CreateTab("Visuals")
local MiscL, MiscR = CreateTab("Misc")
local WorldL, WorldR = CreateTab("World")
local SetL, SetR = CreateTab("Settings")

local initTab = TabPages[State.ActiveTab] and State.ActiveTab or "Aim"
TabPages[initTab].Visible = true
TabButtons[initTab].BackgroundTransparency = 0.12
TabButtons[initTab].TextColor3 = Color3.fromRGB(0, 0, 0)
Breadcrumb.Text = "PROJECT PANPA  >  " .. initTab

--// Aim Tab
AddSection(AimL, "Combat & Silent")
AddToggle(AimL, "Enable Aimbot", "Aimbot", nil, "BASIC")
AddToggle(AimL, "Silent Aim (Head)", "SilentAim", nil, "GOD")
AddToggle(AimL, "Trigger Bot", "TriggerBot", nil, "PRO")
AddToggle(AimL, "Rage Bot (360)", "RageBot", nil, "GOD")
AddToggle(AimL, "Wallbang (Pass Walls)", "Wallbang", nil, "GOD")
AddToggle(AimL, "Vehicle Wallbang", "VehicleWallbang", nil, "GOD")
AddToggle(AimL, "No Recoil", "NoRecoil", nil, "PRO")
AddToggle(AimL, "No Spread", "NoSpread", nil, "GOD")
AddToggle(AimL, "Spinbot", "Spinbot", nil, "GOD")
AddSlider(AimL, "Spinbot Speed", 10, 100, "SpinSpeed", 0, nil, "GOD")
AddToggle(AimL, "Upside Down (Anti-Head)", "UpsideDown", function(v)
    if not v and CombatFX and CombatFX.RestoreUpright then
        pcall(CombatFX.RestoreUpright)
    end
end, "GOD")

AddSection(AimR, "Targeting & FOV")
AddToggle(AimR, "Hold Right-Click", "AimbotHold", nil, "BASIC")
AddToggle(AimR, "Instant Lock (Snap)", "AimInstant", nil, "PRO")
AddToggle(AimR, "Lock Mouse On Target", "AimMouseLock", nil, "BASIC")
AddToggle(AimR, "Ignore Friends", "AimFriendCheck", nil, "BASIC")
AddToggle(AimR, "Team / Police / Party Check", "AimTeamCheck", nil, "BASIC")
AddToggle(AimR, "Visible Check", "AimVisibleCheck", nil, "BASIC")
AddToggle(AimR, "Show FOV Circle", "FOVEnabled", nil, "BASIC")
AddSlider(AimR, "FOV Radius", 40, 500, "FOVRadius", 0, function(v) FOVCircle.Radius = v end, "BASIC")
AddSlider(AimR, "Aimbot Smoothness", 0.05, 1.0, "AimSmooth", 2, nil, "BASIC")
AddButton(AimR, "Target Bone: " .. State.AimPart, function(b)
    if State.AimPart == "Head" then State.AimPart = "UpperTorso"
    elseif State.AimPart == "UpperTorso" then State.AimPart = "Closest"
    else State.AimPart = "Head" end
    b.Text = "Target Bone: " .. State.AimPart
    SaveConfig()
end, "BASIC")
AddButton(AimR, "Priority: " .. State.TargetPriority, function(b)
    State.TargetPriority = (State.TargetPriority == "Distance") and "Crosshair" or "Distance"
    b.Text = "Priority: " .. State.TargetPriority
    SaveConfig()
end, "BASIC")

--// Visuals Tab
AddSection(VisL, "Player ESP")
AddToggle(VisL, "Master ESP", "ESPEnabled", nil, "BASIC")
AddToggle(VisL, "Box ESP", "ESPBox", nil, "BASIC")
AddToggle(VisL, "Corner Box Style", "ESPCornerBox", nil, "BASIC")
AddToggle(VisL, "Skeleton", "ESPSkeleton", nil, "BASIC")
AddToggle(VisL, "Head Dot", "ESPHeadDot", nil, "BASIC")
AddToggle(VisL, "Role (Robber/Police/Civ)", "ESPRole", nil, "BASIC")
AddToggle(VisL, "Name", "ESPName", nil, "BASIC")
AddToggle(VisL, "Inventory Value", "ESPWealth", nil, "PRO")

AddSection(VisL, "Combat Audio & Hitmarker")
AddToggle(VisL, "Shot Sound (Mermi Sesi)", "ShotSoundEnabled", nil, "BASIC")
do
    local shotNames = { "Heavy AWP", "Silenced USP", "Deagle Crack", "Hyper Laser", "Tactical Snap", "Soft Click" }
    local hitNames  = { "Skeet (CS)", "Neverlose", "COD Marker", "Rust Crunch", "Crystal Bell", "Tap Ding" }
    AddButton(VisL, "Shot Preset: " .. (shotNames[State.ShotSoundIdx] or shotNames[1]), function(b)
        State.ShotSoundIdx = (State.ShotSoundIdx % #shotNames) + 1
        b.Text = "Shot Preset: " .. shotNames[State.ShotSoundIdx]
        if CombatFX and CombatFX.PlayShot then pcall(CombatFX.PlayShot, true) end
        SaveConfig()
    end, "BASIC")
    AddSlider(VisL, "Shot Volume", 0.10, 1.50, "ShotSoundVol", 2, nil, "BASIC")
    AddToggle(VisL, "Hit / Headshot Sound", "HitSoundEnabled", nil, "BASIC")
    AddButton(VisL, "Hit Preset: " .. (hitNames[State.HitSoundIdx] or hitNames[1]), function(b)
        State.HitSoundIdx = (State.HitSoundIdx % #hitNames) + 1
        b.Text = "Hit Preset: " .. hitNames[State.HitSoundIdx]
        if CombatFX and CombatFX.PlayHit then pcall(CombatFX.PlayHit, true) end
        SaveConfig()
    end, "BASIC")
    AddSlider(VisL, "Hit Volume", 0.10, 1.50, "HitSoundVol", 2, nil, "BASIC")
    AddToggle(VisL, "Visual Hitmarker (X)", "HitmarkerEnabled", nil, "BASIC")

    AddSection(VisL, "Kill Effects (Gorsel Secim)")
    AddToggle(VisL, "Enable Kill Effect", "KillEffectEnabled", nil, "BASIC")

    local gridHolder = Instance.new("Frame", VisL)
    gridHolder.Size = UDim2.new(1, 0, 0, 268)
    gridHolder.BackgroundTransparency = 1
    gridHolder.LayoutOrder = NextOrder()
    table.insert(Searchables, { Row = gridHolder, Text = "kill effect oldurme efekti gorsel yildirim ruh kara delik havai fisek buz kan" })

    local gridLayout = Instance.new("UIGridLayout", gridHolder)
    gridLayout.CellSize = UDim2.new(0.485, 0, 0, 84)
    gridLayout.CellPadding = UDim2.new(0.03, 0, 0, 7)
    gridLayout.SortOrder = Enum.SortOrder.LayoutOrder

    local fxMeta = {
        { name = "Yildirim",      sub = "Elektrik",  accent = Color3.fromRGB(56, 189, 248),  bg = Color3.fromRGB(9, 17, 28)  },
        { name = "Ruh Yukselisi", sub = "Yesil Halo",accent = Color3.fromRGB(29, 185, 84),   bg = Color3.fromRGB(9, 22, 14)  },
        { name = "Kara Delik",    sub = "Mor Void",  accent = Color3.fromRGB(168, 85, 247),  bg = Color3.fromRGB(17, 9, 27)  },
        { name = "Havai Fisek",   sub = "Renkli",    accent = Color3.fromRGB(245, 158, 11),  bg = Color3.fromRGB(22, 14, 9)  },
        { name = "Buz Patlamasi", sub = "Kristal",   accent = Color3.fromRGB(103, 232, 249), bg = Color3.fromRGB(10, 20, 26) },
        { name = "Kan Patlamasi", sub = "Kirmizi",   accent = Color3.fromRGB(239, 68, 68),   bg = Color3.fromRGB(25, 9, 11)  },
    }

    local cardRefs = {}
    local function RefreshCards()
        local sel = State.KillEffectIdx or 1
        for idx, c in ipairs(cardRefs) do
            local active = (idx == sel)
            c.Stroke.Color = active and Color3.fromRGB(29, 185, 84) or Color3.fromRGB(42, 42, 42)
            c.Stroke.Thickness = active and 2 or 1
            c.Btn.BackgroundColor3 = active and Color3.fromRGB(18, 30, 22) or Color3.fromRGB(18, 18, 18)
            c.Title.TextColor3 = active and Color3.fromRGB(29, 185, 84) or Color3.fromRGB(232, 236, 234)
            c.Dot.BackgroundColor3 = active and Color3.fromRGB(29, 185, 84) or Color3.fromRGB(55, 55, 55)
            c.Badge.Visible = active
        end
    end

    local function Bar(parent, size, pos, col, rot, trans, round, zi)
        local f = Instance.new("Frame", parent)
        f.Size = size; f.Position = pos; f.AnchorPoint = Vector2.new(0.5, 0.5)
        f.BackgroundColor3 = col; f.BackgroundTransparency = trans or 0
        f.BorderSizePixel = 0; f.Rotation = rot or 0; f.ZIndex = zi or 2
        if round then Instance.new("UICorner", f).CornerRadius = UDim.new(1, 0) end
        return f
    end

    for idx, meta in ipairs(fxMeta) do
        local btn = Instance.new("TextButton", gridHolder)
        btn.LayoutOrder = idx; btn.Text = ""; btn.AutoButtonColor = false; btn.BorderSizePixel = 0
        btn.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
        local stroke = Instance.new("UIStroke", btn); stroke.Color = Color3.fromRGB(42, 42, 42); stroke.Thickness = 1

        local stage = Instance.new("Frame", btn)
        stage.Size = UDim2.new(1, -8, 0, 54); stage.Position = UDim2.fromOffset(4, 4)
        stage.BackgroundColor3 = meta.bg; stage.BorderSizePixel = 0; stage.ClipsDescendants = true
        Instance.new("UIStroke", stage).Color = Color3.fromRGB(30, 30, 30)

        -- Subtle ambient center glow matching effect color
        Bar(stage, UDim2.fromOffset(72, 44), UDim2.new(0.5, 0, 0.52, 0), meta.accent, 0, 0.86, true, 1)

        if idx == 1 then -- Lightning
            Bar(stage, UDim2.fromOffset(8, 20), UDim2.new(0.45, 0, 0.22, 0), meta.accent, 22, 0.45, false, 2)
            Bar(stage, UDim2.fromOffset(8, 22), UDim2.new(0.54, 0, 0.50, 0), meta.accent, -24, 0.45, false, 2)
            Bar(stage, UDim2.fromOffset(7, 20), UDim2.new(0.47, 0, 0.76, 0), meta.accent, 20, 0.45, false, 2)
            Bar(stage, UDim2.fromOffset(3, 20), UDim2.new(0.45, 0, 0.22, 0), Color3.fromRGB(240, 249, 255), 22, 0, false, 3)
            Bar(stage, UDim2.fromOffset(3, 22), UDim2.new(0.54, 0, 0.50, 0), Color3.fromRGB(240, 249, 255), -24, 0, false, 3)
            Bar(stage, UDim2.fromOffset(3, 20), UDim2.new(0.47, 0, 0.76, 0), Color3.fromRGB(240, 249, 255), 20, 0, false, 3)
            local gr = Bar(stage, UDim2.fromOffset(48, 8), UDim2.new(0.5, 0, 0.90, 0), meta.accent, 0, 0.2, true, 2)
            Instance.new("UIStroke", gr).Color = Color3.fromRGB(224, 242, 254)
            Bar(stage, UDim2.fromOffset(5, 5), UDim2.new(0.28, 0, 0.68, 0), Color3.fromRGB(224, 242, 254), 0, 0.1, true, 3)
            Bar(stage, UDim2.fromOffset(4, 4), UDim2.new(0.73, 0, 0.64, 0), meta.accent, 0, 0.1, true, 3)
        elseif idx == 2 then -- Soul Ascend
            Bar(stage, UDim2.fromOffset(14, 42), UDim2.new(0.5, 0, 0.52, 0), meta.accent, 0, 0.68, true, 2)
            Bar(stage, UDim2.fromOffset(5, 36), UDim2.new(0.5, 0, 0.54, 0), Color3.fromRGB(167, 243, 208), 0, 0.25, true, 3)
            local orb = Bar(stage, UDim2.fromOffset(18, 18), UDim2.new(0.5, 0, 0.30, 0), Color3.fromRGB(110, 231, 183), 0, 0, true, 4)
            local os = Instance.new("UIStroke", orb); os.Color = Color3.fromRGB(255, 255, 255); os.Thickness = 1.2
            Bar(stage, UDim2.fromOffset(46, 8), UDim2.new(0.5, 0, 0.84, 0), meta.accent, 0, 0.2, true, 2)
            Bar(stage, UDim2.fromOffset(6, 6), UDim2.new(0.29, 0, 0.44, 0), Color3.fromRGB(167, 243, 208), 0, 0.05, true, 4)
            Bar(stage, UDim2.fromOffset(6, 6), UDim2.new(0.71, 0, 0.54, 0), Color3.fromRGB(52, 211, 153), 0, 0.05, true, 4)
        elseif idx == 3 then -- Black Hole
            local r2 = Bar(stage, UDim2.fromOffset(64, 18), UDim2.new(0.5, 0, 0.52, 0), meta.accent, -18, 0.45, true, 2)
            Instance.new("UIStroke", r2).Color = Color3.fromRGB(216, 180, 254)
            Bar(stage, UDim2.fromOffset(54, 10), UDim2.new(0.5, 0, 0.52, 0), Color3.fromRGB(192, 132, 252), 14, 0.25, true, 2)
            local core = Bar(stage, UDim2.fromOffset(22, 22), UDim2.new(0.5, 0, 0.52, 0), Color3.fromRGB(3, 3, 6), 0, 0, true, 4)
            local cs = Instance.new("UIStroke", core); cs.Color = Color3.fromRGB(233, 213, 255); cs.Thickness = 1.6
            Bar(stage, UDim2.fromOffset(4, 4), UDim2.new(0.22, 0, 0.28, 0), Color3.fromRGB(216, 180, 254), 0, 0, true, 3)
            Bar(stage, UDim2.fromOffset(4, 4), UDim2.new(0.78, 0, 0.72, 0), Color3.fromRGB(216, 180, 254), 0, 0, true, 3)
        elseif idx == 4 then -- Fireworks
            local fCols = { Color3.fromRGB(251, 191, 36), Color3.fromRGB(244, 114, 182), Color3.fromRGB(34, 211, 238), Color3.fromRGB(74, 222, 128) }
            for k = 1, 6 do
                local ang = (k - 1) * 30
                Bar(stage, UDim2.fromOffset(44, 3), UDim2.new(0.5, 0, 0.52, 0), fCols[((k - 1) % #fCols) + 1], ang, 0.05, true, 3)
            end
            Bar(stage, UDim2.fromOffset(12, 12), UDim2.new(0.5, 0, 0.52, 0), Color3.fromRGB(254, 249, 195), 0, 0, true, 4)
        elseif idx == 5 then -- Ice Shatter
            Bar(stage, UDim2.fromOffset(8, 34), UDim2.new(0.5, 0, 0.48, 0), Color3.fromRGB(224, 242, 254), 0, 0.05, false, 4)
            Bar(stage, UDim2.fromOffset(7, 28), UDim2.new(0.37, 0, 0.55, 0), meta.accent, -24, 0.1, false, 3)
            Bar(stage, UDim2.fromOffset(7, 28), UDim2.new(0.63, 0, 0.55, 0), meta.accent, 24, 0.1, false, 3)
            Bar(stage, UDim2.fromOffset(5, 20), UDim2.new(0.25, 0, 0.65, 0), Color3.fromRGB(56, 189, 248), -42, 0.15, false, 2)
            Bar(stage, UDim2.fromOffset(5, 20), UDim2.new(0.75, 0, 0.65, 0), Color3.fromRGB(56, 189, 248), 42, 0.15, false, 2)
            Bar(stage, UDim2.fromOffset(52, 5), UDim2.new(0.5, 0, 0.85, 0), Color3.fromRGB(186, 230, 253), 0, 0.15, true, 3)
        else -- Blood Burst
            Bar(stage, UDim2.fromOffset(48, 10), UDim2.new(0.5, 0, 0.82, 0), Color3.fromRGB(185, 28, 28), 0, 0.15, true, 2)
            Bar(stage, UDim2.fromOffset(20, 20), UDim2.new(0.5, 0, 0.52, 0), meta.accent, 0, 0.05, true, 3)
            Bar(stage, UDim2.fromOffset(8, 8), UDim2.new(0.28, 0, 0.28, 0), Color3.fromRGB(248, 113, 113), 0, 0, true, 4)
            Bar(stage, UDim2.fromOffset(9, 9), UDim2.new(0.72, 0, 0.30, 0), Color3.fromRGB(220, 38, 38), 0, 0, true, 4)
            Bar(stage, UDim2.fromOffset(6, 6), UDim2.new(0.22, 0, 0.64, 0), meta.accent, 0, 0.05, true, 4)
            Bar(stage, UDim2.fromOffset(7, 7), UDim2.new(0.76, 0, 0.66, 0), Color3.fromRGB(248, 113, 113), 0, 0.05, true, 4)
            Bar(stage, UDim2.fromOffset(5, 5), UDim2.new(0.42, 0, 0.22, 0), Color3.fromRGB(252, 165, 165), 0, 0, true, 4)
        end

        local badge = Instance.new("TextLabel", stage)
        badge.Size = UDim2.fromOffset(38, 13); badge.Position = UDim2.new(1, -40, 0, 2); badge.ZIndex = 6
        badge.BackgroundColor3 = Color3.fromRGB(29, 185, 84); badge.BorderSizePixel = 0
        badge.Font = Enum.Font.GothamBold; badge.TextSize = 8; badge.TextColor3 = Color3.fromRGB(0, 0, 0); badge.Text = "AKTIF"

        local dot = Instance.new("Frame", btn)
        dot.Size = UDim2.fromOffset(6, 6); dot.Position = UDim2.fromOffset(6, 67)
        dot.BorderSizePixel = 0; Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

        local title = Instance.new("TextLabel", btn)
        title.Size = UDim2.new(1, -20, 0, 20); title.Position = UDim2.fromOffset(16, 60)
        title.BackgroundTransparency = 1; title.Font = Enum.Font.GothamBold; title.TextSize = 11
        title.TextXAlignment = Enum.TextXAlignment.Left; title.Text = meta.name; title.TextTruncate = Enum.TextTruncate.AtEnd

        cardRefs[idx] = { Btn = btn, Stroke = stroke, Title = title, Dot = dot, Badge = badge }
        btn.MouseEnter:Connect(function()
            if State.KillEffectIdx ~= idx then stroke.Color = Color3.fromRGB(85, 92, 88) end
        end)
        btn.MouseLeave:Connect(function()
            if State.KillEffectIdx ~= idx then stroke.Color = Color3.fromRGB(42, 42, 42) end
        end)
        btn.MouseButton1Click:Connect(function()
            PlayClick()
            State.KillEffectIdx = idx
            RefreshCards()
            SaveConfig()
        end)
    end
    RefreshCards()
    table.insert(TierRefreshers, RefreshCards)

    AddButton(VisL, "Test Kill Effect + Ses", function()
        if CombatFX and CombatFX.PlayHit then pcall(CombatFX.PlayHit, true) end
        if CombatFX and CombatFX.TriggerHitmarker then pcall(CombatFX.TriggerHitmarker, true) end
        local ch = LocalPlayer.Character
        local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
        local p = (hrp and (hrp.Position + hrp.CFrame.LookVector * 8)) or (Camera and (Camera.CFrame.Position + Camera.CFrame.LookVector * 10))
        if p and CombatFX and CombatFX.SpawnKillEffect then pcall(CombatFX.SpawnKillEffect, p, State.KillEffectIdx) end
    end, "BASIC")
end

AddSection(VisR, "Extra & Loot")
AddToggle(VisR, "Distance", "ESPDistance", nil, "BASIC")
AddToggle(VisR, "Weapon + Rarity", "ESPWeapon", nil, "BASIC")
AddToggle(VisR, "Weapon Icons (ESP)", "ESPWeaponIcon", nil, "BASIC")
AddToggle(VisR, "Reload Indicator (ESP)", "ESPReload", nil, "BASIC")
AddToggle(VisR, "Health & Shield Bars", "ESPHealth", nil, "BASIC")
AddToggle(VisR, "Death Bags ESP", "ESPDeathBags", nil, "PRO")
AddToggle(VisR, "Dropped Loot ESP", "ESPDroppedLoot", nil, "PRO")
AddToggle(VisR, "Police Alert (70m)", "PoliceAlert", nil, "PRO")
AddToggle(VisR, "Inventory Viewer", "InventoryViewer", nil, "PRO")
AddToggle(VisR, "Tracers", "ESPTracer", nil, "PRO")
AddToggle(VisR, "Chams (Highlight)", "ESPChams", nil, "PRO")
AddToggle(VisR, "Team Check", "ESPTeamCheck", nil, "BASIC")
AddSlider(VisR, "ESP Max Distance", 50, 2500, "ESPMaxDist", 0, nil, "BASIC")
AddSlider(VisR, "ESP Text Size", 10, 20, "ESPTextSize", 0, nil, "BASIC")
AddToggle(VisR, "FPS Boost (Low GFX)", "FPSBoost", function(v)
    if v and State.Unlocked then
        Lighting.GlobalShadows = false
        task.spawn(function()
            local descs = Workspace:GetDescendants()
            for i = 1, #descs do
                local o = descs[i]
                if o:IsA("ParticleEmitter") or o:IsA("Trail") then o.Enabled = false end
                if i % 3000 == 0 then task.wait() end
            end
        end)
    end
end, "BASIC")

--// Misc Tab
AddSection(MiscL, "Movement & Loot")
AddToggle(MiscL, "AC Bypass (Client)", "ACBypass", nil, "BASIC")
AddToggle(MiscL, "Right-Click Fast Strafe", "FastStrafe", nil, "PRO")
AddSlider(MiscL, "Strafe Speed", 18, 40, "StrafeSpeed", 0, nil, "PRO")
AddToggle(MiscL, "No Fall Damage", "NoFallDamage", nil, "PRO")
AddToggle(MiscL, "No Stun", "NoStun", nil, "PRO")
local RefreshFastLoot = nil
AddToggle(MiscL, "Fast Loot (Instant E)", "FastLoot", function(v)
    if RefreshFastLoot then RefreshFastLoot(v) end
end, "PRO")
AddToggle(MiscL, "Vehicle Speed Boost", "VehicleBoost", nil, "PRO")
local boostBtns = {}
local function RefreshBoostBtns()
    for m, b in pairs(boostBtns) do
        local tierReq = (m >= 3.0) and "GOD" or "PRO"
        local allowed = HasTier(tierReq)
        b.BackgroundColor3 = (State.VehicleMult == m and allowed) and Color3.fromRGB(29, 185, 84) or Color3.fromRGB(28, 28, 28)
        b.TextColor3 = (State.VehicleMult == m and allowed) and Color3.fromRGB(0, 0, 0) or (allowed and Color3.fromRGB(232, 236, 234) or Color3.fromRGB(115, 120, 118))
    end
end
boostBtns[1.5] = AddButton(MiscL, "Car Boost: 1.5x (Safe)", function() State.VehicleMult = 1.5; RefreshBoostBtns(); SaveConfig() end, "PRO")
boostBtns[2.0] = AddButton(MiscL, "Car Boost: 2.0x (Fast)", function() State.VehicleMult = 2.0; RefreshBoostBtns(); SaveConfig() end, "PRO")
boostBtns[3.0] = AddButton(MiscL, "Car Boost: 3.0x (Risky)", function() State.VehicleMult = 3.0; RefreshBoostBtns(); SaveConfig() end, "GOD")
table.insert(TierRefreshers, RefreshBoostBtns)
RefreshBoostBtns()
local CarColorPalette = {
    { Name = "Spotify Green", Col = Color3.fromRGB(29, 185, 84) },
    { Name = "Crimson Red",   Col = Color3.fromRGB(220, 38, 60) },
    { Name = "Neon Cyan",     Col = Color3.fromRGB(34, 211, 238) },
    { Name = "Gold",          Col = Color3.fromRGB(250, 204, 21) },
    { Name = "Royal Purple",  Col = Color3.fromRGB(168, 85, 247) },
    { Name = "Pure Black",    Col = Color3.fromRGB(18, 18, 22) },
    { Name = "Pure White",    Col = Color3.fromRGB(245, 245, 248) },
}
AddToggle(MiscL, "Car Color Changer", "CarColorEnabled", nil, "PRO")
AddToggle(MiscL, "Rainbow Car", "RainbowCar", nil, "GOD")
AddSlider(MiscL, "Rainbow Speed", 0.1, 2.5, "RainbowSpeed", 1, nil, "GOD")
AddButton(MiscL, "Car Color: " .. (CarColorPalette[State.CarColorIdx] and CarColorPalette[State.CarColorIdx].Name or "Spotify Green"), function(b)
    State.CarColorIdx = (State.CarColorIdx % #CarColorPalette) + 1
    b.Text = "Car Color: " .. CarColorPalette[State.CarColorIdx].Name
    SaveConfig()
end, "PRO")

local TriggerState = { busy = false, last = 0 }
AddConn(UserInputService.WindowFocusReleased:Connect(function()
    if TriggerState.busy and mouse1release then
        pcall(mouse1release)
        TriggerState.busy = false
    end
end))
local RestoreCarColors, StepCarColor
do
    local OrigColors = {}
    local PaintTargets = {}
    local ActiveCar = nil
    local LastScan = 0
    local LastAppliedCol = nil

    local function IsExcludedPart(partName)
        local n = string.lower(partName)
        return string.find(n, "_glass", 1, true) ~= nil
            or string.find(n, "_interior", 1, true) ~= nil
            or string.find(n, "wheel_", 1, true) ~= nil
            or string.find(n, "steering", 1, true) ~= nil
            or string.find(n, "brake_", 1, true) ~= nil
            or string.find(n, "hull", 1, true) ~= nil
            or string.find(n, "chassis", 1, true) ~= nil
            or string.find(n, "ballast", 1, true) ~= nil
            or string.find(n, "seat", 1, true) ~= nil
            or string.find(n, "plate", 1, true) ~= nil
    end

    local function GetMyCar()
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum and hum.SeatPart then
            local cur = hum.SeatPart
            while cur and cur ~= Workspace do
                if cur:IsA("Model") and (cur.Parent == Workspace or (cur.Parent and cur.Parent.Name == "Cars")) then
                    return cur
                end
                cur = cur.Parent
            end
        end
        local carsFolder = Workspace:FindFirstChild("Cars")
        if carsFolder then
            for _, car in ipairs(carsFolder:GetChildren()) do
                if car:IsA("Model") and car:GetAttribute("RROwnerId") == LocalPlayer.UserId then
                    return car
                end
            end
        end
        return nil
    end

    local function RebuildTargets(car)
        table.clear(PaintTargets)
        LastAppliedCol = nil
        for _, desc in ipairs(car:GetDescendants()) do
            if desc:IsA("BasePart") and not IsExcludedPart(desc.Name) then
                local sa = desc:FindFirstChildOfClass("SurfaceAppearance")
                if sa then
                    if OrigColors[sa] == nil then OrigColors[sa] = sa.Color end
                    table.insert(PaintTargets, sa)
                elseif desc.Transparency < 0.5 then
                    if OrigColors[desc] == nil then OrigColors[desc] = desc.Color end
                    table.insert(PaintTargets, desc)
                end
            end
        end
    end

    RestoreCarColors = function()
        for obj, orig in pairs(OrigColors) do
            if obj and obj.Parent then
                pcall(function() obj.Color = orig end)
            end
        end
        table.clear(OrigColors)
        table.clear(PaintTargets)
        ActiveCar = nil
        LastAppliedCol = nil
    end

    StepCarColor = function(now)
        if not State.CarColorEnabled then
            if next(OrigColors) ~= nil then RestoreCarColors() end
            return
        end
        local myCar = GetMyCar()
        if myCar ~= ActiveCar then
            if ActiveCar then RestoreCarColors() end
            ActiveCar = myCar
            if myCar then
                RebuildTargets(myCar)
                LastScan = now
            end
        elseif myCar and (now - LastScan) > 8.0 then
            LastScan = now
            LastScan = now
        end
        if not ActiveCar or #PaintTargets == 0 then return end
        local col
        if State.RainbowCar and HasTier("GOD") then
            col = Color3.fromHSV((now * (State.RainbowSpeed or 0.6)) % 1, 0.9, 1)
        else
            local entry = CarColorPalette[State.CarColorIdx] or CarColorPalette[1]
            col = entry.Col
        end
        if not State.RainbowCar and LastAppliedCol == col then return end
        LastAppliedCol = col
        for i = 1, #PaintTargets do
            local obj = PaintTargets[i]
            if obj and obj.Parent and obj.Color ~= col then
                obj.Color = col
            end
        end
    end
end

AddSection(MiscR, "Camera & Flight")
AddToggle(MiscR, "Aspect Ratio", "AspectEnabled", nil, "PRO")
AddSlider(MiscR, "Aspect Y Scale", 0.45, 1.35, "AspectRatio", 2, nil, "PRO")
AddToggle(MiscR, "Infinite Jump", "InfiniteJump", nil, "PRO")
AddToggle(MiscR, "Fly (Key: V)", "Fly", nil, "GOD")
AddSlider(MiscR, "Fly Speed", 20, 200, "FlySpeed", 0, nil, "GOD")
AddToggle(MiscR, "Noclip", "Noclip", nil, "GOD")
AddToggle(MiscR, "Freecam (Key: 0)", "Freecam", nil, "PRO")
AddToggle(MiscR, "Zoom (Key: Z)", "Zoom", nil, "PRO")

--// World Tab
local SkyPresets = {
    { Name = "Space Nebula",   Bk = "rbxassetid://159454299", Dn = "rbxassetid://159454296", Ft = "rbxassetid://159454293", Lf = "rbxassetid://159454286", Rt = "rbxassetid://159454300", Up = "rbxassetid://159454288" },
    { Name = "Evening Sunset", Bk = "rbxassetid://150939022", Dn = "rbxassetid://150939038", Ft = "rbxassetid://150939047", Lf = "rbxassetid://150939056", Rt = "rbxassetid://150939063", Up = "rbxassetid://150939082" },
    { Name = "Pink Sky",       Bk = "rbxassetid://271042516", Dn = "rbxassetid://271077243", Ft = "rbxassetid://271042556", Lf = "rbxassetid://271042310", Rt = "rbxassetid://271042467", Up = "rbxassetid://271042556" },
    { Name = "Midnight Blue",  Bk = "rbxassetid://12064107",  Dn = "rbxassetid://12064152",  Ft = "rbxassetid://12064121",  Lf = "rbxassetid://12063984",  Rt = "rbxassetid://12064115",  Up = "rbxassetid://12064131"  },
    { Name = "Cloudy Day",     Bk = "rbxassetid://570557514", Dn = "rbxassetid://570557775", Ft = "rbxassetid://570557559", Lf = "rbxassetid://570557620", Rt = "rbxassetid://570557672", Up = "rbxassetid://570557727" },
}
local CustomSky = nil
local function ApplySky()
    if CustomSky then CustomSky:Destroy(); CustomSky = nil end
    if State.Unlocked and HasTier("PRO") and State.SkyboxEnabled then
        local p = SkyPresets[State.SkyboxPreset] or SkyPresets[1]
        CustomSky = Instance.new("Sky", Lighting)
        CustomSky.SkyboxBk = p.Bk; CustomSky.SkyboxDn = p.Dn; CustomSky.SkyboxFt = p.Ft
        CustomSky.SkyboxLf = p.Lf; CustomSky.SkyboxRt = p.Rt; CustomSky.SkyboxUp = p.Up
    end
end

AddSection(WorldL, "Lighting & Camera")
AddToggle(WorldL, "Fullbright", "Fullbright", function(v)
    if not v then
        Lighting.Brightness = OrigLighting.Brightness; Lighting.ClockTime = OrigLighting.ClockTime
        Lighting.GlobalShadows = OrigLighting.GlobalShadows; Lighting.Ambient = OrigLighting.Ambient; Lighting.OutdoorAmbient = OrigLighting.OutdoorAmbient
    end
end, "BASIC")
AddToggle(WorldL, "No Fog", "NoFog", function(v) if not v then Lighting.FogEnd = OrigLighting.FogEnd end end, "BASIC")
AddToggle(WorldL, "Skybox Changer", "SkyboxEnabled", ApplySky, "PRO")
AddButton(WorldL, "Sky: " .. (SkyPresets[State.SkyboxPreset] and SkyPresets[State.SkyboxPreset].Name or "Space Nebula"), function(b)
    State.SkyboxPreset = (State.SkyboxPreset % #SkyPresets) + 1
    b.Text = "Sky: " .. SkyPresets[State.SkyboxPreset].Name
    ApplySky(); SaveConfig()
end, "PRO")
AddToggle(WorldL, "Camera FOV", "CameraFOVEnabled", function(v) if not v and Camera then Camera.FieldOfView = 70 end end, "BASIC")
AddSlider(WorldL, "FOV Value", 60, 120, "CameraFOV", 0, nil, "BASIC")

AddSection(WorldR, "Character & Server")
AddToggle(WorldR, "Anti-AFK", "AntiAFK", nil, "BASIC")
local MaskIdx = 1
AddButton(WorldR, "Skin Changer: Cycle Mask", function()
    MaskIdx = (MaskIdx % 24) + 1
    LocalPlayer:SetAttribute("RRMaskSkin", "Mask" .. tostring(MaskIdx))
end, "PRO")
AddButton(WorldR, "Teleport to My Plot", function()
    local plot = LocalPlayer:GetAttribute("Plot"); local homes = Workspace:FindFirstChild("LS_Homes")
    if plot and homes and homes:FindFirstChild(tostring(plot)) then
        local sp = homes[tostring(plot)]:FindFirstChild("Spawn"); local char = LocalPlayer.Character; local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if sp and hrp then hrp.CFrame = sp.CFrame + Vector3.new(0, 4, 0) end
    end
end, "PRO")
AddButton(WorldR, "Rejoin Server", function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer) end, "BASIC")

--// Settings Tab
AddSection(SetL, "Configuration")
AddButton(SetL, "Save Config Now", SaveConfig, "BASIC")
AddSection(SetR, "Session")
AddButton(SetR, "Unload / Destroy Hub", function() if getgenv()._LiquidGlassCleanup then getgenv()._LiquidGlassCleanup() end end, "BASIC")

--// Freecam Input Sink (prevents character from moving while flying camera)
local FreecamFrozen = false
local function SetFreecamFreeze(enable)
    if enable == FreecamFrozen then return end
    FreecamFrozen = enable
    if enable then
        pcall(function()
            ContextActionService:BindActionAtPriority(
                "PanpaFreecamSink",
                function() return Enum.ContextActionResult.Sink end,
                false,
                Enum.ContextActionPriority.High.Value + 500,
                Enum.KeyCode.W, Enum.KeyCode.A, Enum.KeyCode.S, Enum.KeyCode.D,
                Enum.KeyCode.Space, Enum.KeyCode.LeftShift, Enum.KeyCode.LeftControl,
                Enum.KeyCode.Up, Enum.KeyCode.Down, Enum.KeyCode.Left, Enum.KeyCode.Right
            )
        end)
    else
        pcall(function() ContextActionService:UnbindAction("PanpaFreecamSink") end)
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 16 end
    end
end

--// Keybinds
AddConn(UserInputService.InputBegan:Connect(function(input, gp)
    if gp or not State.Unlocked then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        PlayClick(); State.Open = not State.Open
        CursorOuter.Visible = State.Open; CursorInner.Visible = State.Open
        UserInputService.MouseIconEnabled = not State.Open
        ModalBtn.Modal = State.Open
        if State.Open then
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default
            Main.Visible = true; UIScale.Scale = 0.94
            TweenService:Create(Main, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {GroupTransparency = 0}):Play()
            TweenService:Create(UIScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
        else
            local tw = TweenService:Create(Main, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {GroupTransparency = 1})
            TweenService:Create(UIScale, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Scale = 0.94}):Play()
            tw:Play(); tw.Completed:Connect(function() if not State.Open then Main.Visible = false end end)
        end
    elseif input.KeyCode == Enum.KeyCode.V and HasTier("GOD") then
        State.Fly = not State.Fly
    elseif input.KeyCode == Enum.KeyCode.Zero and HasTier("PRO") then
        State.Freecam = not State.Freecam
        SetFreecamFreeze(State.Freecam)
    elseif input.KeyCode == Enum.KeyCode.Z and HasTier("PRO") then
        State.Zoom = not State.Zoom
    end
end))

AddConn(UserInputService.JumpRequest:Connect(function()
    if State.Unlocked and HasTier("PRO") and State.InfiniteJump and not State.Freecam then
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end))

local OrigPromptHolds = {}
local OrigLootSearchTime, OrigLootTakeTime = nil, nil

local function IsProtectedPrompt(prompt)
    local pName = string.lower(prompt.Name or "")
    if pName == "rrarrest" or pName == "rrimprison" or pName == "rrrelease"
        or pName == "rrtakebribe" or pName == "rrrevive" or pName == "rrtrunkarrest"
        or pName == "rrtrunkrepair" or pName == "lsfirstaid" then
        return true
    end
    local model = prompt:FindFirstAncestorOfClass("Model")
    if model and Players:GetPlayerFromCharacter(model) then
        return true
    end
    local txt = string.lower((prompt.ActionText or "") .. " " .. (prompt.ObjectText or "") .. " " .. (prompt.Name or ""))
    if string.find(txt, "revive", 1, true) or string.find(txt, "arrest", 1, true)
        or string.find(txt, "imprison", 1, true) or string.find(txt, "release", 1, true)
        or string.find(txt, "cuff", 1, true) or string.find(txt, "confiscate", 1, true)
        or string.find(txt, "bribe", 1, true) or string.find(txt, "ticket", 1, true)
        or string.find(txt, "repair", 1, true) or string.find(txt, "heal", 1, true)
        or string.find(txt, "first aid", 1, true) or string.find(txt, "cure", 1, true)
        or string.find(txt, "downed", 1, true) or string.find(txt, "carry", 1, true)
        or string.find(txt, "drag", 1, true) or string.find(txt, "get in", 1, true)
        or string.find(txt, "get out", 1, true) then
        return true
    end
    return false
end

local function IsLootOrContainerPrompt(prompt)
    if prompt:GetAttribute("RRLoot") or prompt:GetAttribute("RRSmash") then return true end
    local pName = string.lower(prompt.Name or "")
    if pName == "rrlootprompt" or string.find(pName, "^lsstorage") or string.find(pName, "^lsdesk")
        or string.find(pName, "^rrbench") or string.find(pName, "^rrstash")
        or pName == "rrtrunkopen" or pName == "rrtrunkbreach" then
        return true
    end
    local txt = string.lower((prompt.ActionText or "") .. " " .. (prompt.ObjectText or "") .. " " .. (prompt.Name or ""))
    for _, kw in ipairs({
        "loot", "open", "search", "take", "grab", "collect", "steal",
        "drawer", "cabinet", "cupboard", "closet", "wardrobe", "fridge",
        "safe", "vault", "crate", "stash", "death", "bag", "drop",
        "box", "case", "chest", "locker", "shelf", "desk", "table",
        "register", "atm", "smash", "breach", "break", "cargo", "drill", "hack"
    }) do
        if string.find(txt, kw, 1, true) then return true end
    end
    return false
end

local function ApplyFastLootPrompt(prompt)
    if not prompt or not prompt.Parent then return end
    if IsProtectedPrompt(prompt) then return end
    if IsLootOrContainerPrompt(prompt) and prompt.HoldDuration > 0 then
        if OrigPromptHolds[prompt] == nil then
            OrigPromptHolds[prompt] = prompt.HoldDuration
        end
        prompt.HoldDuration = 0
    end
end

AddConn(ProximityPromptService.PromptShown:Connect(function(prompt)
    if State.Unlocked and HasTier("PRO") and State.FastLoot then
        pcall(ApplyFastLootPrompt, prompt)
    end
end))

AddConn(LocalPlayer.Idled:Connect(function()
    if State.AntiAFK then VirtualUser:CaptureController(); VirtualUser:ClickButton2(Vector2.new()) end
end))

--// Game Databases (Loot + Weapons)
local LootMod, LootDB = nil, nil
pcall(function()
    local charFolder = ReplicatedStorage:FindFirstChild("RobRushCharacter")
    if charFolder and charFolder:FindFirstChild("Loot") then
        local mod = require(charFolder.Loot)
        if mod then
            LootMod = mod
            if mod.ITEMS then LootDB = mod.ITEMS end
            if mod.SEARCH_TIME ~= nil then OrigLootSearchTime = mod.SEARCH_TIME end
            if mod.TAKE_TIME ~= nil then OrigLootTakeTime = mod.TAKE_TIME end
        end
    end
end)

RefreshFastLoot = function(enabled)
    if enabled then
        pcall(function()
            for _, folderName in ipairs({ "RRDeathBags", "RRCargo", "Cars", "LS_Homes" }) do
                local f = Workspace:FindFirstChild(folderName)
                if f then
                    for _, desc in ipairs(f:GetDescendants()) do
                        if desc:IsA("ProximityPrompt") then ApplyFastLootPrompt(desc) end
                    end
                end
            end
            for _, ch in ipairs(Workspace:GetChildren()) do
                if ch.Name == "RRDroppedItem" then
                    local pr = ch:FindFirstChildOfClass("ProximityPrompt") or ch:FindFirstChild("RRLootPrompt", true)
                    if pr then ApplyFastLootPrompt(pr) end
                end
            end
        end)
        if LootMod then
            pcall(function()
                if OrigLootSearchTime ~= nil then LootMod.SEARCH_TIME = 0.05 end
                if OrigLootTakeTime ~= nil then LootMod.TAKE_TIME = 0 end
            end)
        end
    else
        for prompt, origDur in pairs(OrigPromptHolds) do
            if prompt and prompt.Parent then
                pcall(function() prompt.HoldDuration = origDur end)
            end
        end
        table.clear(OrigPromptHolds)
        if LootMod then
            pcall(function()
                if OrigLootSearchTime ~= nil then LootMod.SEARCH_TIME = OrigLootSearchTime end
                if OrigLootTakeTime ~= nil then LootMod.TAKE_TIME = OrigLootTakeTime end
            end)
        end
    end
end
--// License Verification & Spotify Key Gate
do
local LICENSE_URL = "https://iqwufjijbbvwktwefcrc.supabase.co/functions/v1/verify-roblox-license"
local LICENSE_FILE = "project_panpa_rob_rush_" .. tostring(LocalPlayer.UserId) .. ".key"
local GET_KEY_URL = "https://projectpanpagg.netlify.app/"
local KeySession = nil
local LockBannerSeq = 0

NotifyTierLock = function(reqTier)
    LockBannerSeq += 1
    local mySeq = LockBannerSeq
    local accentCol = (reqTier == "GOD") and Color3.fromRGB(250, 204, 21) or Color3.fromRGB(255, 95, 95)
    TierPill.TextColor3 = accentCol
    TierPillStroke.Color = accentCol
    TierPill.Text = reqTier .. " GEREKİR"
    task.delay(1.6, function()
        if LockBannerSeq == mySeq and TierPill and TierPill.Parent and State.Unlocked then
            TierPillStroke.Color = Color3.fromRGB(48, 48, 48)
        end
    end)
end

local function parseExpiryUTC(iso)
    if type(iso) ~= "string" then return nil end
    local y, mo, d, h, mi, sec = iso:match("^(%d%d%d%d)%-(%d%d)%-(%d%d)T(%d%d):(%d%d):(%d%d)")
    if not y then return nil end
    local ok, dtObj = pcall(DateTime.fromUniversalTime, tonumber(y), tonumber(mo), tonumber(d), tonumber(h), tonumber(mi), tonumber(sec))
    return (ok and dtObj) and dtObj.UnixTimestamp or nil
end

local function remainingText(d)
    if not d then return "--" end
    if d.lifetime == true then return "Lifetime" end
    local expiry = parseExpiryUTC(d.expires_at)
    if not expiry then return "--g --s --sn" end
    local left = math.max(0, expiry - os.time())
    local days = math.floor(left / 86400)
    local hours = math.floor((left % 86400) / 3600)
    local minutes = math.floor((left % 3600) / 60)
    local seconds = left % 60
    return string.format("%dg %02ds %02dd %02dsn", days, hours, minutes, seconds)
end

local function UpdateTierPill()
    if not TierPill or not TierPill.Parent then return end
    if not State.Unlocked then
        TierPill.Text = "LOCKED"
        TierPill.TextColor3 = Color3.fromRGB(165, 170, 168)
        return
    end
    local plan = tostring(State.KeyTier)
    local col = Color3.fromRGB(165, 225, 185)
    if plan == "PRO" then col = Color3.fromRGB(29, 185, 84)
    elseif plan == "GOD" then col = Color3.fromRGB(250, 204, 21) end
    TierPill.TextColor3 = col
    local d = KeySession and KeySession.data
    TierPill.Text = plan .. " • " .. remainingText(d)
end

local function cleanKey(key)
    key = tostring(key or ""):match("^%s*(.-)%s*$"):upper()
    local prefix, suffix = key:match("^(PANPA)([A-Z0-9%-]+)$")
    if not prefix then prefix, suffix = key:match("^(PNP)([A-Z0-9%-]+)$") end
    if not prefix or #suffix < 6 or #suffix > 24 then return nil end
    return key
end

local function removeSavedKey()
    if type(delfile) == "function" and type(isfile) == "function" then
        pcall(function() if isfile(LICENSE_FILE) then delfile(LICENSE_FILE) end end)
    elseif type(writefile) == "function" then
        pcall(writefile, LICENSE_FILE, "")
    end
end

local function readSavedKey()
    if type(isfile) ~= "function" or type(readfile) ~= "function" then return nil end
    local ok, value = pcall(function() if isfile(LICENSE_FILE) then return readfile(LICENSE_FILE) end end)
    return ok and cleanKey(value) or nil
end

local function saveVerifiedKey(key)
    if type(writefile) ~= "function" then return end
    key = cleanKey(key)
    if key then pcall(writefile, LICENSE_FILE, key) end
end

local function verifyLicense(raw)
    local key = cleanKey(raw)
    if not key then return nil, "Format: PANPA/PNP + 6-24 chars (A-Z, 0-9, -)." end
    local uid = tostring(LocalPlayer.UserId)
    if not uid:match("^%d+$") then return nil, "Invalid Roblox user ID." end
    local requestFn = (syn and syn.request) or http_request or request
    if type(requestFn) ~= "function" then return nil, "HTTPS POST is not available on this executor." end
    local payload = {
        redeem_key = key,
        roblox_user_id = uid,
        timestamp = os.time(),
        nonce = HttpService:GenerateGUID(false),
        game = "rob_rush",
        place_id = game.PlaceId,
    }
    local ok, response = pcall(requestFn, {
        Url = LICENSE_URL,
        Method = "POST",
        Headers = { ["Content-Type"] = "application/json" },
        Body = HttpService:JSONEncode(payload),
    })
    if not ok or type(response) ~= "table" then return nil, "Could not reach the license server." end
    local status = tonumber(response.StatusCode or response.Status) or 0
    local parsedOk, data = pcall(function() return HttpService:JSONDecode(response.Body or "") end)
    if not parsedOk or type(data) ~= "table" then return nil, "Invalid response from server." end
    if status ~= 200 or data.valid ~= true then
        local serverError = tostring(data.error or "")
        local lowerError = serverError:lower()
        if (status == 400 or status == 401 or status == 404) and (lowerError:find("invalid key", 1, true) or lowerError:find("invalid license", 1, true) or lowerError:find("not found", 1, true) or lowerError:find("unknown key", 1, true)) then
            return nil, "Invalid or incorrect license key."
        end
        if status == 429 then return nil, "Too many attempts. Please wait a moment." end
        if status == 403 and lowerError:find("bound", 1, true) then return nil, "This key is bound to another Roblox account." end
        return nil, tostring(data.error or data.status or ("Verification failed (HTTP " .. status .. ")"))
    end
    if data.game ~= "rob_rush" then
        return nil, "License server did not verify this game."
    end
    if data.roblox_user_id ~= uid or (data.plan ~= "BASIC" and data.plan ~= "PRO" and data.plan ~= "GOD") or data.status ~= "Active" or type(data.account_id) ~= "string" then
        return nil, "License response failed validation."
    end
    if data.lifetime ~= true then
        if type(data.expires_at) ~= "string" or not parseExpiryUTC(data.expires_at) then
            return nil, "Invalid expiration date."
        end
    end
    return { key = key, data = data }
end

local function InstallCombatTweaks()
    pcall(function()
        if type(filtergc) == "function" then
            local sprintLock = filtergc("table", { Keys = { "locked", "T", "endAt" } }, true)
            if type(sprintLock) == "table" and type(sprintLock.locked) == "function" then
                if not getgenv()._PanpaOrigSprintLocked then
                    getgenv()._PanpaOrigSprintLocked = sprintLock.locked
                end
                sprintLock.locked = function() return false end
                sprintLock.endAt = -10
                sprintLock.T = 0
            end
        end
    end)
    pcall(function()
        local ch = LocalPlayer.Character
        if ch and ch:GetAttribute("RRCombatAiming") == true and not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
            local wf = ReplicatedStorage:FindFirstChild("RobRushWeapons")
            local cr = wf and wf:FindFirstChild("Combat")
            if cr then
                cr:FireServer("aimstate", false, ch:GetAttribute("RRCrouch") == true)
            end
        end
    end)
end

local function OnHubUnlocked()
    pcall(function() RunService:UnbindFromRenderStep("PanpaKeyGateMouse") end)
    FpsPill.Visible = true
    RefreshTierUI()
    UpdateTierPill()
    InstallCombatTweaks()
    if State.SkyboxEnabled and HasTier("PRO") then ApplySky() end
    if State.FastLoot and HasTier("PRO") then task.defer(function() RefreshFastLoot(true) end) end
    if State.FPSBoost then Lighting.GlobalShadows = false end
    ModalBtn.Modal = State.Open
    UserInputService.MouseIconEnabled = not State.Open
    CursorOuter.Visible = State.Open
    CursorInner.Visible = State.Open
    for _, node in ipairs(CursorTrail) do node.Draw.Visible = State.Open end
    if State.Open then
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        Main.Visible = true; UIScale.Scale = 0.92; Main.GroupTransparency = 1
        TweenService:Create(Main, TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { GroupTransparency = 0 }):Play()
        TweenService:Create(UIScale, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
    else
        Main.Visible = false
    end
    task.spawn(function()
        while ScreenGui and ScreenGui.Parent and State.Unlocked do
            if LockBannerSeq == 0 or TierPillStroke.Color == Color3.fromRGB(48, 48, 48) then
                UpdateTierPill()
            end
            task.wait(1)
        end
    end)
end

local function acceptLicense(result)
    KeySession = result
    State.KeyTier = result.data.plan
    State.Unlocked = true
    EnforceTierLimits()
    saveVerifiedKey(result.key)
    OnHubUnlocked()
end

do
    local KeyGate = Instance.new("Frame", ScreenGui)
    KeyGate.Name = "PanpaKeyGate"
    KeyGate.Size = UDim2.fromScale(1, 1)
    KeyGate.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    KeyGate.BackgroundTransparency = 0.42
    KeyGate.BorderSizePixel = 0
    KeyGate.ZIndex = 20

    local KeyModalBtn = Instance.new("TextButton", KeyGate)
    KeyModalBtn.Size = UDim2.fromScale(1, 1); KeyModalBtn.BackgroundTransparency = 1; KeyModalBtn.Text = ""
    KeyModalBtn.AutoButtonColor = false; KeyModalBtn.Modal = true; KeyModalBtn.Active = true; KeyModalBtn.ZIndex = 0

    local GateCard = Instance.new("Frame", KeyGate)
    GateCard.Name = "GateCard"
    GateCard.AnchorPoint = Vector2.new(0.5, 0.5)
    GateCard.Position = UDim2.fromScale(0.5, 0.5)
    GateCard.Size = UDim2.fromOffset(440, 232)
    GateCard.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
    GateCard.BorderSizePixel = 0
    GateCard.Active = true
    GateCard.ZIndex = 2
    local gateStroke = Instance.new("UIStroke", GateCard); gateStroke.Color = Color3.fromRGB(38, 38, 38); gateStroke.Thickness = 1.2

    local GateAccent = Instance.new("Frame", GateCard)
    GateAccent.Size = UDim2.new(1, 0, 0, 2); GateAccent.BackgroundColor3 = Color3.fromRGB(29, 185, 84); GateAccent.BorderSizePixel = 0; GateAccent.ZIndex = 4

    local GateHeader = Instance.new("Frame", GateCard)
    GateHeader.Size = UDim2.new(1, 0, 0, 56); GateHeader.BackgroundColor3 = Color3.fromRGB(14, 14, 14); GateHeader.BorderSizePixel = 0
    local hdrLine = Instance.new("Frame", GateHeader); hdrLine.Size = UDim2.new(1, 0, 0, 1); hdrLine.Position = UDim2.new(0, 0, 1, -1); hdrLine.BackgroundColor3 = Color3.fromRGB(30, 30, 30); hdrLine.BorderSizePixel = 0

    do
        local dragging, dragStart, startPos
        GateHeader.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true; dragStart = i.Position; startPos = GateCard.Position end end)
        AddConn(UserInputService.InputChanged:Connect(function(i) if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then local d = i.Position - dragStart; GateCard.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y) end end))
        AddConn(UserInputService.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end end))
    end

    local gBrand = Instance.new("TextLabel", GateHeader)
    gBrand.Position = UDim2.fromOffset(18, 8); gBrand.Size = UDim2.fromOffset(260, 22); gBrand.BackgroundTransparency = 1
    gBrand.Font = Enum.Font.GothamBold; gBrand.TextSize = 16; gBrand.TextXAlignment = Enum.TextXAlignment.Left
    gBrand.TextColor3 = Color3.fromRGB(245, 248, 245); gBrand.Text = "PROJECT PANPA"

    local gSub = Instance.new("TextLabel", GateHeader)
    gSub.Position = UDim2.fromOffset(18, 30); gSub.Size = UDim2.fromOffset(300, 16); gSub.BackgroundTransparency = 1
    gSub.Font = Enum.Font.GothamBold; gSub.TextSize = 10; gSub.TextXAlignment = Enum.TextXAlignment.Left
    gSub.TextColor3 = Color3.fromRGB(29, 185, 84); gSub.Text = "ROB RUSH  •  LICENSE VERIFICATION"

    local closeGate = Instance.new("TextButton", GateHeader)
    closeGate.Position = UDim2.new(1, -42, 0.5, -14); closeGate.Size = UDim2.fromOffset(28, 28)
    closeGate.BackgroundColor3 = Color3.fromRGB(24, 24, 24); closeGate.BorderSizePixel = 0; closeGate.AutoButtonColor = false
    closeGate.Font = Enum.Font.GothamBold; closeGate.TextSize = 12; closeGate.TextColor3 = Color3.fromRGB(185, 190, 188); closeGate.Text = "X"
    Instance.new("UIStroke", closeGate).Color = Color3.fromRGB(45, 45, 45)
    closeGate.MouseButton1Click:Connect(function()
        PlayClick()
        if getgenv()._LiquidGlassCleanup then getgenv()._LiquidGlassCleanup() end
    end)

    local KeyBox = Instance.new("TextBox", GateCard)
    KeyBox.Position = UDim2.fromOffset(20, 72); KeyBox.Size = UDim2.new(1, -40, 0, 42)
    KeyBox.BackgroundColor3 = Color3.fromRGB(16, 16, 16); KeyBox.BorderSizePixel = 0
    KeyBox.Font = Enum.Font.GothamBold; KeyBox.TextSize = 13; KeyBox.TextColor3 = Color3.fromRGB(245, 248, 245)
    KeyBox.PlaceholderText = "Enter your PANPA-... or PNP-... key"
    KeyBox.PlaceholderColor3 = Color3.fromRGB(120, 126, 124); KeyBox.Text = ""; KeyBox.ClearTextOnFocus = false
    KeyBox.TextXAlignment = Enum.TextXAlignment.Left
    Instance.new("UIPadding", KeyBox).PaddingLeft = UDim.new(0, 12)
    local kbStroke = Instance.new("UIStroke", KeyBox); kbStroke.Color = Color3.fromRGB(45, 45, 45); kbStroke.Thickness = 1

    local StatusLbl = Instance.new("TextLabel", GateCard)
    StatusLbl.Position = UDim2.fromOffset(20, 118); StatusLbl.Size = UDim2.new(1, -40, 0, 20)
    StatusLbl.BackgroundTransparency = 1; StatusLbl.Font = Enum.Font.GothamSemibold; StatusLbl.TextSize = 11
    StatusLbl.TextXAlignment = Enum.TextXAlignment.Left; StatusLbl.TextColor3 = Color3.fromRGB(255, 85, 95); StatusLbl.Text = ""
    StatusLbl.TextTruncate = Enum.TextTruncate.AtEnd

    local LoginBtn = Instance.new("TextButton", GateCard)
    LoginBtn.Name = "LoginBtn"
    LoginBtn.Position = UDim2.fromOffset(20, 144); LoginBtn.Size = UDim2.new(0.58, -24, 0, 40)
    LoginBtn.BackgroundColor3 = Color3.fromRGB(29, 185, 84); LoginBtn.BorderSizePixel = 0; LoginBtn.AutoButtonColor = false
    LoginBtn.Font = Enum.Font.GothamBold; LoginBtn.TextSize = 13; LoginBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
    LoginBtn.Text = "LOGIN / VERIFY"

    local GetKeyBtn = Instance.new("TextButton", GateCard)
    GetKeyBtn.Name = "GetKeyBtn"
    GetKeyBtn.Position = UDim2.new(0.58, 4, 0, 144); GetKeyBtn.Size = UDim2.new(0.42, -24, 0, 40)
    GetKeyBtn.BackgroundColor3 = Color3.fromRGB(24, 24, 24); GetKeyBtn.BorderSizePixel = 0; GetKeyBtn.AutoButtonColor = false
    GetKeyBtn.Font = Enum.Font.GothamBold; GetKeyBtn.TextSize = 13; GetKeyBtn.TextColor3 = Color3.fromRGB(29, 185, 84)
    GetKeyBtn.Text = "GET KEY"
    local gkStroke = Instance.new("UIStroke", GetKeyBtn); gkStroke.Color = Color3.fromRGB(29, 185, 84); gkStroke.Thickness = 1.1

    local DC_URL = "https://discord.gg/hykwqugTQf"
    local GateFooter = Instance.new("TextButton", GateCard)
    GateFooter.Position = UDim2.fromOffset(20, 194); GateFooter.Size = UDim2.new(1, -40, 0, 24)
    GateFooter.BackgroundColor3 = Color3.fromRGB(16, 16, 16); GateFooter.BorderSizePixel = 0; GateFooter.AutoButtonColor = false
    GateFooter.Font = Enum.Font.GothamSemibold; GateFooter.TextSize = 10; GateFooter.TextColor3 = Color3.fromRGB(150, 185, 165)
    GateFooter.Text = "Discord: " .. DC_URL .. "  (Click to Copy)"
    Instance.new("UIStroke", GateFooter).Color = Color3.fromRGB(32, 32, 32)
    GateFooter.MouseButton1Click:Connect(function()
        PlayClick()
        local copyFn = setclipboard or toclipboard or (Clipboard and Clipboard.set)
        if type(copyFn) == "function" then pcall(copyFn, DC_URL) end
        StatusLbl.TextColor3 = Color3.fromRGB(29, 185, 84)
        StatusLbl.Text = "Discord link copied: " .. DC_URL
    end)

    table.insert(RenderSteps, "PanpaKeyGateMouse")
    pcall(function() RunService:UnbindFromRenderStep("PanpaKeyGateMouse") end)
    RunService:BindToRenderStep("PanpaKeyGateMouse", Enum.RenderPriority.Last.Value + 10, function()
        if State.Unlocked or not KeyGate or not KeyGate.Parent then
            pcall(function() RunService:UnbindFromRenderStep("PanpaKeyGateMouse") end)
            return
        end
        KeyModalBtn.Modal = true
        pcall(function()
            if UserInputService.MouseBehavior ~= Enum.MouseBehavior.Default then
                UserInputService.MouseBehavior = Enum.MouseBehavior.Default
            end
            UserInputService.MouseIconEnabled = false
        end)
        local mPos = UserInputService:GetMouseLocation()
        CursorOuter.Visible = true; CursorOuter.Position = mPos
        CursorInner.Visible = true; CursorInner.Position = mPos
        local prev = mPos
        for _, node in ipairs(CursorTrail) do
            node.Draw.Visible = true
            node.Pos = node.Pos:Lerp(prev, 0.45)
            node.Draw.Position = node.Pos
            prev = node.Pos
        end
    end)

    local busy = false
    local function SubmitKey(value)
        if busy or State.Unlocked then return end
        busy = true
        LoginBtn.Active = false
        LoginBtn.Text = "CHECKING..."
        StatusLbl.TextColor3 = Color3.fromRGB(250, 204, 21)
        StatusLbl.Text = "Verifying with server..."
        task.spawn(function()
            local result, err = verifyLicense(value)
            if not KeyGate or not KeyGate.Parent then return end
            busy = false
            LoginBtn.Active = true
            LoginBtn.Text = "LOGIN / VERIFY"
            if not result then
                StatusLbl.TextColor3 = Color3.fromRGB(255, 85, 95)
                StatusLbl.Text = err or "License verification failed."
                if value == readSavedKey() then
                    local msg = tostring(err or ""):lower()
                    if msg:find("invalid", 1, true) or msg:find("incorrect", 1, true) or msg:find("expired", 1, true) or msg:find("bound", 1, true) then
                        removeSavedKey()
                    end
                end
                return
            end
            StatusLbl.TextColor3 = Color3.fromRGB(29, 185, 84)
            StatusLbl.Text = "Success! Plan: " .. tostring(result.data.plan)
            KeyGate:Destroy()
            acceptLicense(result)
        end)
    end

    LoginBtn.MouseButton1Click:Connect(function()
        PlayClick()
        SubmitKey(KeyBox.Text)
    end)
    KeyBox.FocusLost:Connect(function(enterPressed)
        if enterPressed and KeyBox.Text ~= "" then
            SubmitKey(KeyBox.Text)
        end
    end)
    GetKeyBtn.MouseButton1Click:Connect(function()
        PlayClick()
        local copyFn = setclipboard or toclipboard or (Clipboard and Clipboard.set)
        local copied = false
        if type(copyFn) == "function" then
            copied = pcall(copyFn, GET_KEY_URL)
        end
        StatusLbl.TextColor3 = Color3.fromRGB(29, 185, 84)
        if copied then
            StatusLbl.Text = "Link copied: " .. GET_KEY_URL
            GetKeyBtn.Text = "COPIED!"
            task.delay(1.5, function()
                if GetKeyBtn and GetKeyBtn.Parent then GetKeyBtn.Text = "GET KEY" end
            end)
        else
            KeyBox.Text = GET_KEY_URL
            StatusLbl.Text = "Link pasted into box: " .. GET_KEY_URL
        end
    end)

    local cachedKey = readSavedKey()
    if cachedKey then
        KeyBox.Text = ""
        SubmitKey(cachedKey)
    end
end
end

local RarityColors = {
    Mythic    = Color3.fromRGB(255, 65, 95),
    Exotic    = Color3.fromRGB(255, 110, 220),
    Legendary = Color3.fromRGB(255, 213, 0),
    Epic      = Color3.fromRGB(227, 117, 255),
    Rare      = Color3.fromRGB(0, 166, 236),
    Uncommon  = Color3.fromRGB(103, 248, 53),
    Common    = Color3.fromRGB(170, 174, 182),
}
local NumToRarity = { [1] = "Common", [2] = "Uncommon", [3] = "Rare", [4] = "Epic", [5] = "Legendary", [6] = "Mythic" }
local RarityRank = { Common = 1, Uncommon = 2, Rare = 3, Epic = 4, Legendary = 5, Exotic = 6, Mythic = 7 }
if LootMod and type(LootMod.RARITY_COLORS) == "table" then
    for idx, rarName in pairs(NumToRarity) do
        local c = LootMod.RARITY_COLORS[idx]
        if typeof(c) == "Color3" then
            RarityColors[rarName] = c
        end
    end
end

local WeaponRarities = {
    lmgg2 = "Mythic", lmgmg2 = "Mythic", lmgm2 = "Mythic", lm249 = "Exotic",
    srreaper = "Legendary", apscalar = "Legendary", tag12k = "Legendary", drm14 = "Legendary", vulture50 = "Legendary",
    rc556 = "Epic", pdw90 = "Epic", jp7 = "Epic", ordr12 = "Epic", starh = "Epic", lbr44 = "Epic",
    kl545 = "Uncommon", cb45 = "Uncommon", mc10 = "Uncommon", harris500 = "Uncommon", dp9 = "Uncommon",
}

local WeaponValues = { Mythic = 45000, Exotic = 30000, Legendary = 18000, Epic = 9500, Rare = 6000, Uncommon = 3500, Common = 1000 }
local function NormKey(s) return string.lower(tostring(s or "")):gsub("[%s%-_]", "") end

local function CapRarity(r)
    if type(r) == "number" then
        return NumToRarity[r] or (r >= 6 and "Mythic" or "Common")
    end
    if type(r) ~= "string" then return "Common" end
    local num = tonumber(r)
    if num then return NumToRarity[num] or (num >= 6 and "Mythic" or "Common") end
    local l = string.lower(r)
    if l == "mythic" then return "Mythic"
    elseif l == "exotic" then return "Exotic"
    elseif l == "legendary" then return "Legendary"
    elseif l == "epic" then return "Epic"
    elseif l == "rare" then return "Rare"
    elseif l == "uncommon" then return "Uncommon"
    else return "Common" end
end

local function ResolveLootEntry(rawId)
    if not LootDB then return rawId, nil, nil end
    if LootDB[rawId] then return rawId, LootDB[rawId], nil end
    local cumBase, cumPts = string.match(rawId, "^(.+):cumulative:(%d+)$")
    if cumBase then
        local candidates = {
            cumBase .. "_cumulative_p" .. cumPts,
            cumBase .. "_cumulative",
            cumBase,
        }
        for _, cand in ipairs(candidates) do
            if LootDB[cand] then
                return cand, LootDB[cand], tonumber(cumPts)
            end
        end
    end
    return rawId, nil, nil
end

local function GetItemInfo(rawEntry, rawCountOverride)
    local rawStr = tostring(rawEntry or "")
    local id = string.match(rawStr, "^([^%*]+)") or rawStr
    local rawNum = rawCountOverride or tonumber(string.match(rawStr, "%*(%d+)"))
    local resId, it, cumPts = ResolveLootEntry(id)

    if it then
        local rar = CapRarity(it.rarity)
        if it.kind == "weapon" then
            local norm = NormKey(resId)
            for k, wr in pairs(WeaponRarities) do
                if string.find(norm, k, 1, true) then rar = wr; break end
            end
        end
        local col = RarityColors[rar] or RarityColors.Common
        local val = 0
        if resId == "cash_1" then
            val = rawNum or 1
        elseif LootMod and LootMod.worth then
            local okW, w = pcall(LootMod.worth, resId, rawNum)
            if okW and tonumber(w) and tonumber(w) > 0 then
                val = tonumber(w)
            end
        end
        if val <= 0 then
            local qtyNum = (it.stack and (rawNum or 1)) or 1
            val = math.floor((tonumber(it.value) or tonumber(it.price) or WeaponValues[rar] or 50) * qtyNum)
        end
        local isWears = LootMod and LootMod.wears and LootMod.wears(resId)
        local dispQty = (it.stack and not isWears) and (rawNum or 1) or 1
        local dispName = it.name or resId
        if cumPts and not string.find(resId, "_p" .. tostring(cumPts), 1, true) then
            dispName = dispName .. " (" .. tostring(cumPts) .. ")"
        end
        return dispName, col, val, dispQty, RarityRank[rar] or 1
    end

    local qty = rawNum or 1
    local norm = NormKey(id)
    for k, rar in pairs(WeaponRarities) do
        if string.find(norm, k, 1, true) then
            return id, RarityColors[rar] or RarityColors.Common, WeaponValues[rar] or 1000, 1, RarityRank[rar] or 1
        end
    end
    return id, RarityColors.Common, qty * 40, qty, 1
end

local function GetWeaponInfo(plr, char)
    local tool = char and char:FindFirstChildOfClass("Tool")
    local name = tool and tool.Name or nil
    if not name then local eq = plr:GetAttribute("RREq_weapon_0"); if eq and eq ~= "" then name = tostring(eq) end end
    if not name then return nil, RarityColors.Common, 0 end
    local dispName, col, val = GetItemInfo(name)
    return dispName, col, val
end

local GetWeaponIconData
do
    local HudR, HudAtlas = nil, nil
    pcall(function()
        local wf = ReplicatedStorage:FindFirstChild("RobRushWeapons")
        if wf and wf:FindFirstChild("Hud") then
            local hm = require(wf.Hud)
            if type(hm) == "table" then
                if type(hm.R) == "table" then HudR = hm.R end
                if type(hm.ATLAS) == "string" then HudAtlas = hm.ATLAS end
            end
        end
    end)

    local WeaponIconCache = {}
    local NormWeaponLookup, NormWeaponNameLookup, NormHudLookup = nil, nil, nil
    local function BuildWeaponIconLookup()
        if NormWeaponLookup then return end
        NormWeaponLookup, NormWeaponNameLookup, NormHudLookup = {}, {}, {}
        if type(LootDB) == "table" then
            for id, it in pairs(LootDB) do
                if type(it) == "table" then
                    NormWeaponLookup[NormKey(id)] = id
                    if it.kind == "weapon" and it.name then
                        local nn = NormKey(it.name)
                        if not NormWeaponNameLookup[nn] or string.find(id, "_m1", 1, true) then
                            NormWeaponNameLookup[nn] = id
                        end
                    end
                end
            end
        end
        if type(HudR) == "table" then
            for hk, _ in pairs(HudR) do
                local nh = NormKey(hk)
                NormHudLookup[nh] = hk
                local baseHk = string.match(tostring(hk), "^([^_]+)")
                if baseHk then
                    local nb = NormKey(baseHk)
                    if not NormHudLookup[nb] then NormHudLookup[nb] = hk end
                end
            end
        end
    end

    local function ExtractSpriteRect(rect)
        if typeof(rect) == "Rect" then
            return rect.Min.X, rect.Min.Y, rect.Width, rect.Height
        elseif type(rect) == "table" then
            local x, y, w, h = tonumber(rect[1]), tonumber(rect[2]), tonumber(rect[3]), tonumber(rect[4])
            return x, y, w, h
        end
        return nil
    end

    GetWeaponIconData = function(rawWep)
        local key = tostring(rawWep or "")
        if key == "" then return nil end
        local cached = WeaponIconCache[key]
        if cached ~= nil then return cached or nil end

        local id = string.match(key, "^([^%*]+)") or key
        id = string.match(id, "^([^:]+)") or id
        local resId, it = ResolveLootEntry(id)
        BuildWeaponIconLookup()
        if not it and LootDB then
            local nk = NormKey(id)
            local matchedId = NormWeaponLookup[nk] or NormWeaponNameLookup[nk]
            if not matchedId then
                local base = string.match(id, "^([^_]+)")
                if base then
                    local nb = NormKey(base)
                    matchedId = NormWeaponLookup[nb] or NormWeaponNameLookup[nb]
                end
            end
            if matchedId and LootDB[matchedId] then
                resId, it = matchedId, LootDB[matchedId]
            end
        end

        local sheet, rect
        if type(it) == "table" and it.rect then
            sheet = it.sheet or it.icon or it.image or (LootMod and LootMod.ICONS)
            rect = it.rect
        end
        if (not sheet or not rect) and HudR and HudAtlas then
            local hr = HudR[resId] or HudR[id]
            if not hr then
                local nk = NormKey(resId or id)
                local hk = NormHudLookup[nk] or NormHudLookup[NormKey(string.match(id, "^([^_]+)") or id)]
                if hk then hr = HudR[hk] end
            end
            if hr then
                sheet = HudAtlas
                rect = hr
            end
        end

        local rx, ry, rw, rh = ExtractSpriteRect(rect)
        if type(sheet) == "string" and sheet ~= "" and rx and ry and rw and rh and rw > 0 and rh > 0 then
            local iconData = {
                sheet = sheet,
                offset = Vector2.new(rx, ry),
                size = Vector2.new(rw, rh),
                aspect = math.clamp(rw / rh, 0.9, 4.2),
            }
            WeaponIconCache[key] = iconData
            return iconData
        end
        WeaponIconCache[key] = false
        return nil
    end
end

local function FormatMoney(n)
    if n >= 1e6 then return string.format("$%.2fM", n / 1e6)
    elseif n >= 1e3 then return string.format("$%.1fK", n / 1e3)
    else return string.format("$%d", math.floor(n)) end
end

local function GetInventoryData(plr, fallbackWepVal)
    local dirty = tonumber(plr:GetAttribute("RRDirtyCash")) or 0
    local inv = tostring(plr:GetAttribute("RRInv") or "")
    local eq0 = tostring(plr:GetAttribute("RREq_weapon_0") or "")
    local eq1 = tostring(plr:GetAttribute("RREq_weapon_1") or "")
    local vest = tostring(plr:GetAttribute("RREq_vest") or "")
    local bp = tostring(plr:GetAttribute("RREq_backpack") or "")
    local belt = tostring(plr:GetAttribute("RREq_belt") or "")
    local tool = plr.Character and plr.Character:FindFirstChildOfClass("Tool")
    local toolName = tool and tool.Name or ""
    local key = table.concat({inv, tostring(dirty), eq0, eq1, vest, bp, belt, toolName, tostring(fallbackWepVal or 0)}, "|")
    local cached = WealthCache[plr.UserId]
    if cached and cached.key == key then
        return cached.data, key
    end

    local items = {}
    local eqSeen = {}
    local eqTotal = 0
    local function addEquip(rawName)
        if rawName == "" then return end
        local dName, col, val, _, rank = GetItemInfo(rawName)
        eqSeen[NormKey(rawName)] = true
        eqSeen[NormKey(dName)] = true
        eqTotal += val
        table.insert(items, {
            label = "[Eq] " .. dName,
            col = col,
            val = val,
            rank = rank,
            isEq = true,
            order = #items + 1
        })
    end
    addEquip(eq0); addEquip(eq1); addEquip(vest); addEquip(bp); addEquip(belt)
    if toolName ~= "" and not eqSeen[NormKey(toolName)] then
        addEquip(toolName)
    elseif eq0 == "" and eq1 == "" and (fallbackWepVal or 0) > 0 then
        eqTotal += fallbackWepVal
    end

    local invTotal = 0
    local sawCash = false
    local mergedStacks = {}
    local function pushInvSlot(rawId, rawCount)
        if not rawId or rawId == "" then return end
        local baseId = string.match(tostring(rawId), "^([^%*]+)") or tostring(rawId)
        if baseId == "cash_1" then
            sawCash = true
            local cashAmt = (dirty > 0) and dirty or (tonumber(rawCount) or 0)
            if cashAmt > 0 then
                local _, cashCol, _, _, cashRank = GetItemInfo("cash_1", cashAmt)
                invTotal += cashAmt
                table.insert(items, {
                    label = "Cash (Dirty)",
                    col = cashCol,
                    val = cashAmt,
                    rank = cashRank,
                    isEq = false,
                    order = #items + 1
                })
            end
            return
        end
        local dName, col, val, qty, rank = GetItemInfo(rawId, rawCount)
        invTotal += val
        local resId, it = ResolveLootEntry(baseId)
        if it and it.stack then
            local m = mergedStacks[resId]
            if m then
                m.qty += qty
                m.val += val
                m.label = (qty > 1 or m.qty > 1) and (dName .. " x" .. tostring(m.qty)) or dName
                return
            end
            local entryObj = {
                label = (qty > 1) and (dName .. " x" .. tostring(qty)) or dName,
                col = col,
                val = val,
                qty = qty,
                rank = rank,
                isEq = false,
                order = #items + 1
            }
            mergedStacks[resId] = entryObj
            table.insert(items, entryObj)
        else
            table.insert(items, {
                label = (qty > 1) and (dName .. " x" .. tostring(qty)) or dName,
                col = col,
                val = val,
                rank = rank,
                isEq = false,
                order = #items + 1
            })
        end
    end

    if inv ~= "" then
        if LootMod and LootMod.decode then
            local okD, ids, count, counts = pcall(LootMod.decode, inv)
            if okD and type(ids) == "table" and tonumber(count) then
                for i = 1, count do
                    pushInvSlot(ids[i], type(counts) == "table" and counts[i] or nil)
                end
            else
                for entry in string.gmatch(inv, "([^,]+)") do pushInvSlot(entry) end
            end
        else
            for entry in string.gmatch(inv, "([^,]+)") do pushInvSlot(entry) end
        end
    end
    if not sawCash and dirty > 0 then
        local _, cashCol, _, _, cashRank = GetItemInfo("cash_1", dirty)
        invTotal += dirty
        table.insert(items, {
            label = "Cash (Dirty)",
            col = cashCol,
            val = dirty,
            rank = cashRank,
            isEq = false,
            order = #items + 1
        })
    end

    table.sort(items, function(a, b)
        if a.isEq ~= b.isEq then return a.isEq end
        if a.rank ~= b.rank then return a.rank > b.rank end
        if a.val ~= b.val then return a.val > b.val end
        return a.order < b.order
    end)

    local data = { items = items, total = eqTotal + invTotal }
    WealthCache[plr.UserId] = { key = key, val = data.total, data = data }
    return data, key
end

local function GetInventoryWealth(plr, wepVal)
    local data = GetInventoryData(plr, wepVal)
    return data.total
end

local function IsSameTeam(plr)
    if LocalPlayer.Team ~= nil and plr.Team == LocalPlayer.Team then return true end
    local myParty = LocalPlayer:GetAttribute("RRParty")
    if myParty ~= nil and myParty ~= "" and myParty == plr:GetAttribute("RRParty") then return true end
    local myRole = LocalPlayer:GetAttribute("RRRole")
    local theirRole = plr:GetAttribute("RRRole")
    if myRole == "Police" and theirRole == "Police" then return true end
    return false
end

local function GetRoleInfo(plr)
    local raw = plr:GetAttribute("RRRole")
    if raw == "Criminal" or raw == "Robber" then return "Robber", Color3.fromRGB(255, 85, 85), 15
    elseif raw == "Police" or raw == "Cop" then return "Police", Color3.fromRGB(90, 175, 255), 13
    elseif raw and raw ~= "" then return tostring(raw), Color3.fromRGB(165, 235, 165), 13 end
    return "Civilian", Color3.fromRGB(165, 235, 165), 13
end

local function IsTargetAlive(plr, char)
    if not char or not char.Parent then return false end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return false end
    local st = hum:GetState()
    if st == Enum.HumanoidStateType.Dead then return false end
    local rrState = char:GetAttribute("RRState")
    if rrState == "Dead" or rrState == "Knocked" or rrState == "KO" or rrState == "Hidden" then return false end
    if char:GetAttribute("Downed") or char:GetAttribute("Knocked") or plr:GetAttribute("Downed") then return false end
    return true
end

local function GetAimBone(char, mode)
    if mode == "Closest" then
        local center = Camera.ViewportSize / 2
        local bestP, bestD = nil, math.huge
        for _, name in ipairs({"RRHitHead", "Hitbox_Chest", "Hitbox_Belly", "Hitbox_Legs"}) do
            local p = char:FindFirstChild(name)
            if p then
                local v = Camera:WorldToViewportPoint(p.Position)
                if v.Z > 0 then
                    local d = (Vector2.new(v.X, v.Y) - center).Magnitude
                    if d < bestD then bestD = d; bestP = p end
                end
            end
        end
        if bestP then return bestP end
        for _, name in ipairs({"Head", "UpperTorso"}) do
            local p = char:FindFirstChild(name)
            if p then
                local v = Camera:WorldToViewportPoint(p.Position)
                if v.Z > 0 then
                    local d = (Vector2.new(v.X, v.Y) - center).Magnitude
                    if d < bestD then bestD = d; bestP = p end
                end
            end
        end
        if bestP then return bestP end
    elseif mode == "UpperTorso" or mode == "Chest" then
        return char:FindFirstChild("Hitbox_Chest") or char:FindFirstChild("Hitbox_Belly") or char:FindFirstChild("Hitbox_Legs") or char:FindFirstChild("RRHitHead") or char:FindFirstChild("UpperTorso") or char:FindFirstChild("Head")
    end
    return char:FindFirstChild("RRHitHead") or char:FindFirstChild("Hitbox_Chest") or char:FindFirstChild("Hitbox_Belly") or char:FindFirstChild("Head") or char:FindFirstChild("UpperTorso")
end

local CachedVehicles, GetVehicleList = {}, nil
do
    local VehSet, VehDirty, LastVehRebuild = {}, true, 0
    local function LooksLikeVeh(obj)
        if not obj or not obj.Parent then return false end
        local p = obj.Parent
        if p and (p.Name == "Cars" or p.Name == "RRHelicopters") then
            return obj:IsA("Model") or obj:IsA("BasePart")
        end
        if obj:IsA("Model") then
            if obj:FindFirstChildOfClass("VehicleSeat") then return true end
            local n = string.lower(obj.Name)
            if string.find(n, "car", 1, true) or string.find(n, "veh", 1, true) or string.find(n, "royale", 1, true) or string.find(n, "tensa", 1, true) or string.find(n, "heli", 1, true) then
                return true
            end
        end
        return false
    end
    local function WatchFolder(folder)
        if not folder then return end
        for _, obj in ipairs(folder:GetChildren()) do
            if obj:IsA("Model") or obj:IsA("BasePart") then VehSet[obj] = true; VehDirty = true end
        end
        AddConn(folder.ChildAdded:Connect(function(obj)
            if obj:IsA("Model") or obj:IsA("BasePart") then VehSet[obj] = true; VehDirty = true end
        end))
        AddConn(folder.ChildRemoved:Connect(function(obj)
            if VehSet[obj] then VehSet[obj] = nil; VehDirty = true end
        end))
    end
    for _, fname in ipairs({ "Cars", "RRHelicopters" }) do
        WatchFolder(Workspace:FindFirstChild(fname))
    end
    AddConn(Workspace.ChildAdded:Connect(function(obj)
        if obj.Name == "Cars" or obj.Name == "RRHelicopters" then
            WatchFolder(obj)
        elseif LooksLikeVeh(obj) then
            VehSet[obj] = true; VehDirty = true
        end
    end))
    AddConn(Workspace.ChildRemoved:Connect(function(obj)
        if VehSet[obj] then VehSet[obj] = nil; VehDirty = true end
    end))
    task.spawn(function()
        task.wait(0.35)
        local children = Workspace:GetChildren()
        for i = 1, #children do
            local obj = children[i]
            if obj and obj.Parent and LooksLikeVeh(obj) then
                VehSet[obj] = true; VehDirty = true
            end
            if i % 120 == 0 then task.wait() end
        end
    end)
    GetVehicleList = function()
        local now = os.clock()
        if VehDirty and (now - LastVehRebuild) >= 0.25 then
            LastVehRebuild = now
            VehDirty = false
            local list = {}
            for obj in pairs(VehSet) do
                if obj and obj.Parent then table.insert(list, obj) else VehSet[obj] = nil end
            end
            CachedVehicles = list
        end
        return CachedVehicles
    end
end

local function IsVehiclePart(inst)
    for _, folderName in ipairs({ "Cars", "RRHelicopters" }) do
        local folder = Workspace:FindFirstChild(folderName)
        if folder and inst:IsDescendantOf(folder) then return true end
    end
    local cur = inst
    while cur and cur ~= Workspace do
        if cur:IsA("Model") then
            if cur:FindFirstChildOfClass("VehicleSeat") then return true end
            local n = string.lower(cur.Name)
            if string.find(n, "car") or string.find(n, "veh") or string.find(n, "royale") or string.find(n, "tensa") or string.find(n, "heli") then return true end
        end
        cur = cur.Parent
    end
    return false
end

local function GetShotBaseOrigin()
    if not State.Freecam and LocalPlayer.Character then
        local head = LocalPlayer.Character:FindFirstChild("Head")
        if head then return head.Position end
        local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then return hrp.Position + Vector3.new(0, 1.5, 0) end
    end
    return Camera and Camera.CFrame.Position or Vector3.zero
end

local function AppendVfxExclusions(ignoreList)
    for _, fname in ipairs({ "RRVfx", "RRVfxHost", "RRInteractFx", "_PanpaKillVFX" }) do
        local inst = Workspace:FindFirstChild(fname)
        if inst then table.insert(ignoreList, inst) end
    end
end

local function SetSeatedCollisionGroup(rp)
    pcall(function() rp.CollisionGroup = "RRSeatedRay" end)
end

local SharedVisParams = RaycastParams.new()
SharedVisParams.FilterType = Enum.RaycastFilterType.Exclude
SetSeatedCollisionGroup(SharedVisParams)

local WallPullParams = RaycastParams.new()
WallPullParams.FilterType = Enum.RaycastFilterType.Exclude
SetSeatedCollisionGroup(WallPullParams)

local WallVerifyParams = RaycastParams.new()
WallVerifyParams.FilterType = Enum.RaycastFilterType.Exclude
SetSeatedCollisionGroup(WallVerifyParams)

local TriggerParams = RaycastParams.new()
TriggerParams.FilterType = Enum.RaycastFilterType.Exclude
SetSeatedCollisionGroup(TriggerParams)

local SafeUnit, IsVisible, AdjustWallbangOrigin, SyncVerifyBaseFilter
do
    local CachedVisListNoVeh, CachedVisListWithVeh, LastVisExclBuild, LastVisChar = {}, {}, 0, nil
    local CachedBaseExcl, LastBaseExclT, LastBaseExclChar = {}, 0, nil
    local CachedPullExcl, LastPullExclT, LastPullExclChar = {}, 0, nil
    local LastVisFilterUseVeh, LastSeatVeh = nil, nil
    local WallExitParams = RaycastParams.new()
    WallExitParams.FilterType = Enum.RaycastFilterType.Include

    local ShotPathMod = nil
    pcall(function()
        local wf = ReplicatedStorage:FindFirstChild("RobRushWeapons")
        if wf and wf:FindFirstChild("ShotPath") then
            local sp = require(wf.ShotPath)
            if type(sp) == "table" and type(sp.cast) == "function" then
                ShotPathMod = sp
            end
        end
    end)

    local function CastShotRay(origin, vec, params)
        if ShotPathMod then
            return ShotPathMod.cast(origin, vec, params)
        end
        return Workspace:Raycast(origin, vec, params)
    end

    SafeUnit = function(vec, fallback)
        local mag = vec.Magnitude
        if mag > 1e-4 then return vec / mag end
        return fallback or Vector3.new(0, 0, -1)
    end

    local function GetVisFilterList(withVeh)
        local now = os.clock()
        local ch = LocalPlayer.Character
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        local seatVeh = hum and hum.SeatPart and hum.SeatPart:FindFirstAncestorOfClass("Model")
        if now - LastVisExclBuild > 1.2 or ch ~= LastVisChar or seatVeh ~= LastSeatVeh then
            LastVisExclBuild = now
            LastVisChar = ch
            LastSeatVeh = seatVeh
            local noVeh = { ch, Camera }
            if seatVeh then table.insert(noVeh, seatVeh) end
            AppendVfxExclusions(noVeh)
            local withV = table.clone(noVeh)
            for _, v in ipairs(GetVehicleList()) do
                table.insert(withV, v)
            end
            CachedVisListNoVeh = noVeh
            CachedVisListWithVeh = withV
            SharedVisParams.FilterDescendantsInstances = withVeh and CachedVisListWithVeh or CachedVisListNoVeh
        end
        return withVeh and CachedVisListWithVeh or CachedVisListNoVeh
    end

    IsVisible = function(partOrPos, char, ignoreVehicles, customOrigin)
        local rayStart = customOrigin or GetShotBaseOrigin()
        local targetPos = typeof(partOrPos) == "Vector3" and partOrPos or partOrPos.Position
        local useVehIgnore = (ignoreVehicles == true) or (ignoreVehicles == nil and State.VehicleWallbang)
        local fl = GetVisFilterList(useVehIgnore)
        if LastVisFilterUseVeh ~= useVehIgnore then
            LastVisFilterUseVeh = useVehIgnore
            SharedVisParams.FilterDescendantsInstances = fl
        end
        local vec = targetPos - rayStart
        local dist = vec.Magnitude
        if dist < 0.05 then return true end
        local res = CastShotRay(rayStart, vec, SharedVisParams)
        if not res or res.Instance:IsDescendantOf(char) or (res.Distance >= dist - 0.14) then
            return true
        end
        if (not res.Instance.CanCollide) and res.Instance.Transparency >= 0.70 then
            local remVec = targetPos - (res.Position + vec.Unit * 0.15)
            if remVec.Magnitude < 0.05 then return true end
            local res2 = CastShotRay(res.Position + vec.Unit * 0.15, remVec, SharedVisParams)
            return (res2 == nil) or res2.Instance:IsDescendantOf(char) or (res2.Distance >= remVec.Magnitude - 0.14)
        end
        return false
    end

    SyncVerifyBaseFilter = function()
        local now = os.clock()
        local ch = LocalPlayer.Character
        if now - LastBaseExclT > 0.6 or ch ~= LastBaseExclChar then
            LastBaseExclT = now
            LastBaseExclChar = ch
            local list = { ch, Camera }
            AppendVfxExclusions(list)
            CachedBaseExcl = list
            WallVerifyParams.FilterDescendantsInstances = list
        end
        return CachedBaseExcl
    end

    AdjustWallbangOrigin = function(origOrigin, aimPos, targetChar, allowEmptyHit)
        local camLook = Camera and Camera.CFrame.LookVector or Vector3.new(0, 0, -1)
        local dir = aimPos - origOrigin
        local totalDist = dir.Magnitude
        if totalDist < 0.05 then
            local ch = LocalPlayer.Character
            local now = os.clock()
            if now - LastPullExclT > 0.6 or ch ~= LastPullExclChar then
                LastPullExclT = now
                LastPullExclChar = ch
                local pExcl = { ch, Camera }
                AppendVfxExclusions(pExcl)
                CachedPullExcl = pExcl
                WallPullParams.FilterDescendantsInstances = pExcl
            end
            local backCheck = Workspace:Raycast(origOrigin, -camLook * 1.4, WallPullParams)
            if not backCheck or (targetChar and backCheck.Instance:IsDescendantOf(targetChar)) then
                origOrigin = origOrigin - camLook * 1.4
            else
                local clearDist = (backCheck.Position - origOrigin).Magnitude
                if clearDist > 0.2 then
                    origOrigin = origOrigin - camLook * (clearDist - 0.06)
                end
            end
            dir = aimPos - origOrigin
            totalDist = dir.Magnitude
            if totalDist < 0.05 then
                return origOrigin, camLook, false, false
            end
        end
        local unitDir = dir / totalDist

        -- Point-blank pullback: Roblox Raycast ignores parts it starts inside of (< 2.2 studs)
        if totalDist < 2.2 then
            WallPullParams.FilterDescendantsInstances = SyncVerifyBaseFilter()
            local backDist = 1.45
            local backCheck = Workspace:Raycast(origOrigin, -unitDir * backDist, WallPullParams)
            if not backCheck or (targetChar and backCheck.Instance:IsDescendantOf(targetChar)) then
                origOrigin = origOrigin - unitDir * backDist
            else
                local clearDist = (backCheck.Position - origOrigin).Magnitude
                if clearDist > 0.16 then
                    origOrigin = origOrigin - unitDir * (clearDist - 0.06)
                end
            end
            dir = aimPos - origOrigin
            totalDist = dir.Magnitude
            if totalDist < 0.05 then return origOrigin, unitDir, false, false end
            unitDir = dir / totalDist
        end

        local baseExcl = SyncVerifyBaseFilter()

        -- Fast clean verification on RRSeatedRay (zero unnecessary FilterDescendantsInstances rebuilds)
        local directCheck = CastShotRay(origOrigin, unitDir * (totalDist + 0.35), WallVerifyParams)
        if not directCheck or (targetChar and directCheck.Instance:IsDescendantOf(targetChar)) or (directCheck.Distance >= totalDist - 0.14) then
            return origOrigin, unitDir, true, false
        end

        if not State.Wallbang and not State.VehicleWallbang then
            return origOrigin, unitDir, false, false
        end

        -- Forward penetration capped at 9.0 studs for walls so server origin tolerance is respected with minimal raycasts
        local curOrigin = origOrigin
        local verified = false
        local steppedVeh = false
        local lastInst, stuck = nil, 0
        local extraExcl = nil

        for _ = 1, 14 do
            local rem = aimPos - curOrigin
            local remMag = rem.Magnitude
            if remMag < 0.05 then break end
            local stepDir = rem / remMag

            local res = CastShotRay(curOrigin, rem, WallVerifyParams)
            if not res or (targetChar and res.Instance:IsDescendantOf(targetChar)) then
                verified = true
                break
            end

            local isVeh = IsVehiclePart(res.Instance)
            if not (State.Wallbang or (State.VehicleWallbang and isVeh)) then
                break
            end
            if (not isVeh) and (res.Position - origOrigin).Magnitude > 8.5 then
                break
            end
            if isVeh then steppedVeh = true else steppedVeh = false end

            local hitD = (res.Position - curOrigin).Magnitude
            if res.Instance == lastInst and hitD < 0.02 then
                stuck = stuck + 1
            else
                stuck = 0
                lastInst = res.Instance
            end

            if stuck >= 2 then
                extraExcl = extraExcl or table.clone(baseExcl)
                table.insert(extraExcl, res.Instance)
                WallVerifyParams.FilterDescendantsInstances = extraExcl
            end

            local adv = (stuck >= 1) and 0.28 or 0.14
            local nextOrigin = res.Position + stepDir * adv
            local maxProbe = math.min(remMag - 0.08, 8.5)
            if maxProbe > 0.25 and res.Instance:IsA("BasePart") then
                WallExitParams.FilterDescendantsInstances = { res.Instance }
                local backPt = res.Position + stepDir * maxProbe
                local exitHit = Workspace:Raycast(backPt, -stepDir * maxProbe, WallExitParams)
                if exitHit then
                    local exitCand = exitHit.Position + stepDir * 0.08
                    if isVeh or (exitCand - origOrigin).Magnitude <= 8.5 then
                        nextOrigin = exitCand
                    end
                end
            end
            if (not isVeh) and (nextOrigin - origOrigin).Magnitude > 8.5 then
                break
            end
            if (aimPos - nextOrigin):Dot(stepDir) <= 0.04 then
                break
            end
            curOrigin = nextOrigin
        end

        if extraExcl then
            WallVerifyParams.FilterDescendantsInstances = baseExcl
        end

        local finalDir = aimPos - curOrigin
        local finalDist = finalDir.Magnitude
        if finalDist < 0.05 then return origOrigin, unitDir, false, steppedVeh end
        return curOrigin, finalDir / finalDist, verified, steppedVeh
    end
end

local StatsService = game:GetService("Stats")
local CachedPingMs, LastPingRead = 80, 0
local function GetLeadTime(inCar)
    local now = os.clock()
    if now - LastPingRead > 0.5 then
        LastPingRead = now
        pcall(function()
            local net = StatsService and StatsService:FindFirstChild("Network")
            local ssi = net and net:FindFirstChild("ServerStatsItem")
            local dp = ssi and ssi:FindFirstChild("Data Ping")
            if dp then
                local v = dp:GetValue()
                if type(v) == "number" and v > 0 and v < 1000 then
                    CachedPingMs = v
                end
            end
        end)
    end
    if inCar then
        return math.clamp((CachedPingMs / 1000) * 0.32 + 0.015, 0.02, 0.065)
    end
    return 0.015
end

local function GetTargetVelocity(char)
    if not char then return Vector3.zero end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum and hum.SeatPart and hum.SeatPart:IsA("BasePart") then
        local sv = hum.SeatPart.AssemblyLinearVelocity
        if sv.Magnitude > 1.2 and sv.Magnitude < 260 then
            return sv
        end
    end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local part = hrp or char:FindFirstChild("RRHitHead") or char:FindFirstChild("Head")
    if part and part:IsA("BasePart") then
        local v = part.AssemblyLinearVelocity
        if v.Magnitude > 1.2 and v.Magnitude < 220 then
            return Vector3.new(v.X, math.clamp(v.Y * 0.35, -14, 14), v.Z)
        end
    end
    return Vector3.zero
end

local function PredictTargetPoint(rawPos, char, inCar, forSilentAim)
    local vel = GetTargetVelocity(char)
    if forSilentAim and not inCar then
        if vel.Magnitude <= 3.5 then
            return rawPos, Vector3.zero
        end
        local lead = vel * math.clamp((CachedPingMs / 1000) * 0.34, 0.015, 0.055)
        if lead.Magnitude > 0.58 then
            lead = lead.Unit * 0.58
        end
        return rawPos + lead, lead
    end
    if vel.Magnitude <= 1.2 then
        return rawPos, Vector3.zero
    end
    local lead = vel * GetLeadTime(inCar)
    if not inCar and lead.Magnitude > 0.22 then
        lead = lead.Unit * 0.22
    end
    return rawPos + lead, lead
end

local function GetSilentAimTarget(char, shotOrigin, forceChest)
    local origin = shotOrigin or GetShotBaseOrigin()
    local order
    if State.AimPart == "Closest" and Camera then
        local center = Camera.ViewportSize / 2
        local sortable = {}
        for _, name in ipairs({ "RRHitHead", "Hitbox_Chest", "Hitbox_Belly", "Hitbox_Legs" }) do
            local p = char:FindFirstChild(name)
            if p and p:IsA("BasePart") then
                local v = Camera:WorldToViewportPoint(p.Position)
                local d = (v.Z > 0) and (Vector2.new(v.X, v.Y) - center).Magnitude or math.huge
                table.insert(sortable, { name = name, d = d })
            end
        end
        table.sort(sortable, function(a, b) return a.d < b.d end)
        order = {}
        for _, it in ipairs(sortable) do table.insert(order, it.name) end
        for _, fb in ipairs({ "RRHitHead", "Hitbox_Chest", "Hitbox_Belly", "Hitbox_Legs", "Head", "UpperTorso" }) do
            if not table.find(order, fb) then table.insert(order, fb) end
        end
    elseif State.AimPart == "UpperTorso" or State.AimPart == "Chest" or forceChest then
        order = { "Hitbox_Chest", "Hitbox_Belly", "RRHitHead", "Hitbox_Legs", "UpperTorso", "Head" }
    else
        order = { "RRHitHead", "Hitbox_Chest", "Hitbox_Belly", "Hitbox_Legs", "Head", "UpperTorso" }
    end

    local parts = {}
    for _, name in ipairs(order) do
        local p = char:FindFirstChild(name)
        if p and p:IsA("BasePart") then table.insert(parts, p) end
    end
    if #parts == 0 then
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if hrp then table.insert(parts, hrp) end
    end
    if #parts == 0 then return nil, nil, nil, Vector3.zero, false end

    local hum = char:FindFirstChildOfClass("Humanoid")
    local inCar = hum and hum.SeatPart ~= nil
    local headOffsets = {
        Vector3.new(0, 0.20, 0), Vector3.new(0, -0.18, 0),
        Vector3.new(0.18, 0, 0), Vector3.new(-0.18, 0, 0),
    }

    local function FindClearPointOnPart(p, ignoreVeh)
        if IsVisible(p.Position, char, ignoreVeh, origin) then
            return p.Position
        end
        local cf = p.CFrame
        local sx, sy, sz = p.Size.X, p.Size.Y, p.Size.Z
        for _, u in ipairs(headOffsets) do
            local pt = cf:PointToWorldSpace(Vector3.new(u.X * sx, u.Y * sy, u.Z * sz))
            if IsVisible(pt, char, ignoreVeh, origin) then
                return pt
            end
        end
        return nil
    end

    local function Finish(part, rawPt)
        local predPt, leadVec = PredictTargetPoint(rawPt, char, inCar, true)
        return part, predPt, rawPt, leadVec, inCar
    end

    local primaryPart = parts[1]

    -- 1) Direct LOS on primary hitbox
    local clearPrimary = FindClearPointOnPart(primaryPart, false)
    if clearPrimary then
        return Finish(primaryPart, clearPrimary)
    end

    -- 2) Direct LOS on secondary hitboxes BEFORE pushing origin through walls (stops server rejecting shots when torso is open)
    for i = 2, #parts do
        local pt = FindClearPointOnPart(parts[i], false)
        if pt then
            return Finish(parts[i], pt)
        end
    end

    -- 3) Vehicle-only clear LOS on primary hitbox
    if State.VehicleWallbang then
        local vehClearPrimary = FindClearPointOnPart(primaryPart, true)
        if vehClearPrimary then
            return Finish(primaryPart, vehClearPrimary)
        end
    end

    -- 4) Wallbang / VehicleWallbang on primary hitbox (max 4 edges to keep FPS high)
    if State.Wallbang or (State.VehicleWallbang and inCar) then
        local _, _, okCenter = AdjustWallbangOrigin(origin, primaryPart.Position, char, false)
        if okCenter then
            return Finish(primaryPart, primaryPart.Position)
        end
        local cf = primaryPart.CFrame
        local sx, sy, sz = primaryPart.Size.X, primaryPart.Size.Y, primaryPart.Size.Z
        for _, u in ipairs(headOffsets) do
            local pt = cf:PointToWorldSpace(Vector3.new(u.X * sx, u.Y * sy, u.Z * sz))
            local _, _, okPt = AdjustWallbangOrigin(origin, pt, char, false)
            if okPt then
                return Finish(primaryPart, pt)
            end
        end
    end

    -- 5) Fallback through vehicles or penetrable walls on secondary hitboxes
    if State.VehicleWallbang or State.Wallbang then
        for i = 2, #parts do
            local p = parts[i]
            if State.VehicleWallbang then
                local pt = FindClearPointOnPart(p, true)
                if pt then return Finish(p, pt) end
            end
            if State.Wallbang or (State.VehicleWallbang and inCar) then
                local _, _, okSec = AdjustWallbangOrigin(origin, p.Position, char, false)
                if okSec then return Finish(p, p.Position) end
            end
        end
    end

    return Finish(primaryPart, primaryPart.Position)
end

local function GetSilentPart(char)
    local p = GetSilentAimTarget(char, GetShotBaseOrigin())
    return p
end

local function GetClosestTarget(ignoreFov, stickyPlr, fastCheck, stickyBoost, forAimbot)
    if not Camera or not State.Unlocked then return nil, nil end
    local center = Camera.ViewportSize / 2
    local effRadius = HasTier("PRO") and State.FOVRadius or math.min(State.FOVRadius, 220)
    local maxRadius = ignoreFov and math.huge or effRadius
    local shotOrigin = GetShotBaseOrigin()
    local visOrigin = (forAimbot and Camera) and Camera.CFrame.Position or shotOrigin
    local wallbangOn = HasTier("GOD") and State.Wallbang
    local vehWbOn = HasTier("GOD") and State.VehicleWallbang
    local espFilterOn = State.ESPEnabled and (not ignoreFov)
    local maxDistLimit = espFilterOn and State.ESPMaxDist or math.huge
    local camPos = Camera.CFrame.Position

    local function PickBestBone(char, radiusLimit)
        local primary = GetAimBone(char, State.AimPart)
        -- Only score CanQuery=true hitboxes first so visibility checks never cast into non-queryable limbs/heads
        local candidates = {
            primary,
            char:FindFirstChild("RRHitHead"),
            char:FindFirstChild("Hitbox_Chest"),
            char:FindFirstChild("Hitbox_Belly"),
            char:FindFirstChild("Hitbox_Legs"),
        }
        local hasRealHitbox = false
        for _, b in ipairs(candidates) do
            if b then hasRealHitbox = true; break end
        end
        if not hasRealHitbox then
            candidates = {
                char:FindFirstChild("Head"),
                char:FindFirstChild("UpperTorso"),
                char:FindFirstChild("LowerTorso"),
                char:FindFirstChild("HumanoidRootPart"),
            }
        end
        local bestB, bestPx = nil, math.huge
        local checked = {}
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local cqc = hrp and (hrp.Position - shotOrigin).Magnitude <= (forAimbot and 12.0 or 14.0)
        local cqcLimit = cqc and math.max(radiusLimit, forAimbot and 150 or 180) or radiusLimit
        for _, bone in ipairs(candidates) do
            if bone and not checked[bone] then
                checked[bone] = true
                local pos = Camera:WorldToViewportPoint(bone.Position)
                local pxDist = (pos.Z > 0) and (Vector2.new(pos.X, pos.Y) - center).Magnitude or math.huge
                local inBounds = ignoreFov or (pos.Z > 0 and pxDist <= cqcLimit)
                if (not forAimbot) and (not inBounds) and cqc and (bone.Position - shotOrigin):Dot(Camera.CFrame.LookVector) > 0.55 then
                    inBounds = true
                    pxDist = math.min(pxDist, 10)
                end
                if inBounds then
                    local visPass
                    if forAimbot then
                        visPass = (not State.AimVisibleCheck) or IsVisible(bone, char, vehWbOn, visOrigin)
                    else
                        visPass = (not State.AimVisibleCheck) or wallbangOn or IsVisible(bone, char, vehWbOn, shotOrigin)
                    end
                    if visPass then
                        if pxDist < bestPx then
                            bestB, bestPx = bone, pxDist
                        end
                    end
                end
            end
        end
        return bestB, bestPx
    end

    local bestPart, bestPlr, bestTier, bestMetric = nil, nil, 9, math.huge
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer
            and (not State.AimTeamCheck or not IsSameTeam(plr))
            and (not (espFilterOn and State.ESPTeamCheck and IsSameTeam(plr)))
            and (not State.AimFriendCheck or not IsFriend(plr)) then
            local char = plr.Character
            local head = char and char:FindFirstChild("Head")
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hrp and (not (head and head:IsA("BasePart") and head.Transparency >= 0.99)) and (hrp.Position - camPos).Magnitude <= maxDistLimit and IsTargetAlive(plr, char) then
                local rLim = (plr == stickyPlr and not ignoreFov) and (stickyBoost and math.max(maxRadius * stickyBoost, effRadius + (forAimbot and 45 or 150)) or (maxRadius * 1.35)) or maxRadius
                local part, pxDist = PickBestBone(char, rLim)
                if part then
                    local prefBone = GetAimBone(char, State.AimPart) or part
                    local hum = char:FindFirstChildOfClass("Humanoid")
                    local inCar = hum and hum.SeatPart ~= nil
                    local tier = 4
                    if IsVisible(prefBone, char, false, visOrigin) or IsVisible(part, char, false, visOrigin) then
                        tier = 1
                    elseif vehWbOn and (IsVisible(prefBone, char, true, visOrigin) or IsVisible(part, char, true, visOrigin)) then
                        tier = 2
                    elseif (not forAimbot) and (not fastCheck) and (wallbangOn or (vehWbOn and inCar)) then
                        local _, _, okReach = AdjustWallbangOrigin(shotOrigin, prefBone.Position, char, false)
                        if okReach then
                            tier = 3
                        elseif part ~= prefBone then
                            local _, _, okPart = AdjustWallbangOrigin(shotOrigin, part.Position, char, false)
                            tier = okPart and 3 or 4
                        end
                    elseif (not forAimbot) and (wallbangOn or (vehWbOn and inCar)) then
                        tier = 3
                    end
                    local metric = (State.TargetPriority == "Distance")
                        and (part.Position - shotOrigin).Magnitude
                        or pxDist
                    if plr == stickyPlr and tier == bestTier then
                        metric = metric * 0.88
                    end
                    if tier < bestTier or (tier == bestTier and metric < bestMetric) then
                        bestPart, bestPlr, bestTier, bestMetric = part, plr, tier, metric
                    end
                end
            end
        end
    end
    return bestPart, bestPlr
end

--// Clean old metamethod hooks before re-installing
do
    local rf = restorefunction or restoreclosure
    local mt = getrawmetatable and getrawmetatable(game)
    if rf and mt then
        if mt.__index then pcall(rf, mt.__index) end
        if mt.__namecall then pcall(rf, mt.__namecall) end
    end
end

local WeaponsFolder = ReplicatedStorage:FindFirstChild("RobRushWeapons")
local CombatRemote = WeaponsFolder and WeaponsFolder:FindFirstChild("Combat")
local GunFeelMod = WeaponsFolder and WeaponsFolder:FindFirstChild("GunFeel") and require(WeaponsFolder.GunFeel)

local CombatFX = { EspShown = {}, EspShownReady = false }
local SilentCtx = { shot = nil, shotAt = nil, plr = nil, plrT = 0, faceDir = nil, faceUntil = 0, shotSeq = 0, lastShotT = 0 }
SilentCtx.align = function(dirVec, dur)
    if not dirVec or State.Freecam then return end
    local ch = LocalPlayer.Character
    local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
    local hum = ch and ch:FindFirstChildOfClass("Humanoid")
    if not hrp or (hum and hum.SeatPart ~= nil) then return end
    local flat = Vector3.new(dirVec.X, 0, dirVec.Z)
    if flat.Magnitude > 1e-4 then
        local u = flat.Unit
        local flip = (HasTier("GOD") and State.UpsideDown) and CFrame.Angles(0, 0, math.pi) or CFrame.identity
        SilentCtx.faceDir = u
        SilentCtx.faceUntil = os.clock() + (dur or 0.28)
        local cf = CFrame.lookAt(hrp.Position, hrp.Position + u) * flip
        hrp.CFrame = cf
        local ao = hrp:FindFirstChild("PanpaUpsideAO")
        if ao and ao:IsA("AlignOrientation") then ao.CFrame = cf end
    end
end
SilentCtx.tickAlign = function()
    if not State.Unlocked or not HasTier("GOD") or not State.SilentAim or State.Freecam then return end
    local ch = LocalPlayer.Character
    local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
    local hum = ch and ch:FindFirstChildOfClass("Humanoid")
    if not hrp or (hum and hum.SeatPart ~= nil) then return end
    local flip = State.UpsideDown and CFrame.Angles(0, 0, math.pi) or CFrame.identity
    local nowT = os.clock()
    if SilentCtx.faceDir and nowT < SilentCtx.faceUntil then
        local cf = CFrame.lookAt(hrp.Position, hrp.Position + SilentCtx.faceDir) * flip
        hrp.CFrame = cf
        local ao = hrp:FindFirstChild("PanpaUpsideAO")
        if ao and ao:IsA("AlignOrientation") then ao.CFrame = cf end
    elseif not State.Open and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
        local lpPart = nil
        if SilentCtx.plr and (nowT - SilentCtx.plrT) < 0.60 and IsTargetAlive(SilentCtx.plr, SilentCtx.plr.Character) then
            lpPart = GetAimBone(SilentCtx.plr.Character, State.AimPart) or SilentCtx.plr.Character:FindFirstChild("HumanoidRootPart")
        end
        if not lpPart and LastDotPart and LastDotPart.Parent and LastDotPlr and IsTargetAlive(LastDotPlr, LastDotPlr.Character) then
            lpPart = LastDotPart
        end
        if lpPart then
            local flat = Vector3.new(lpPart.Position.X - hrp.Position.X, 0, lpPart.Position.Z - hrp.Position.Z)
            if flat.Magnitude > 1e-4 then
                local cf = CFrame.lookAt(hrp.Position, hrp.Position + flat.Unit) * flip
                hrp.CFrame = cf
                local ao = hrp:FindFirstChild("PanpaUpsideAO")
                if ao and ao:IsA("AlignOrientation") then ao.CFrame = cf end
            end
        end
    end
end

local function ComputeAdjustedShot(startOrig, targetChar, predPos, rawPos, leadVec, inCar)
    if inCar and leadVec and leadVec.Magnitude > 0.25 then
        local cOrig, cDir, cOk, steppedVeh = AdjustWallbangOrigin(startOrig, rawPos, targetChar, false)
        if steppedVeh and cOk then
            local futOrig = cOrig + leadVec
            return futOrig, SafeUnit(predPos - futOrig, cDir), true
        end
    end
    local adjOrig, adjDir, verified = AdjustWallbangOrigin(startOrig, predPos, targetChar, leadVec ~= nil and leadVec.Magnitude > 0.2)
    return adjOrig, adjDir, verified
end

if GunFeelMod then
    local origGF = getgenv()._PanpaOrigGunFeel
    if type(origGF) ~= "table" then
        origGF = {}
        getgenv()._PanpaOrigGunFeel = origGF
    end
    for _, k in ipairs({"computeShot", "recoilShot", "kickShot", "kickStep", "recoilStep", "pointKick", "spread", "fakeSpread", "fakeShot", "bodyKick"}) do
        if origGF[k] == nil and GunFeelMod[k] ~= nil then
            origGF[k] = GunFeelMod[k]
        end
    end
    local OrigGF = origGF

    GunFeelMod.computeShot = function(a1, a2, a3, camCF, a5, filterList)
        if not State.Unlocked then
            return OrigGF.computeShot(a1, a2, a3, camCF, a5, filterList)
        end
        local silentOn = HasTier("GOD") and State.SilentAim
        local vehWbOn = HasTier("GOD") and State.VehicleWallbang
        local noSpreadOn = HasTier("GOD") and State.NoSpread
        local now = os.clock()
        local spraying = (not State.Open) and (UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) or (now - SilentCtx.lastShotT) < 0.28)
        local targetPart, targetPlr = nil, nil
        if silentOn then
            local sticky = (now - SilentCtx.plrT < (spraying and 0.65 or 0.35)) and SilentCtx.plr or nil
            targetPart, targetPlr = GetClosestTarget(false, sticky, false, spraying and 2.35 or nil)
            if (not targetPlr) and spraying and sticky and IsTargetAlive(sticky, sticky.Character) and Camera then
                local fallbackPart = GetAimBone(sticky.Character, State.AimPart)
                if fallbackPart then
                    local vp = Camera:WorldToViewportPoint(fallbackPart.Position)
                    local wbAllow = HasTier("GOD") and State.Wallbang
                    if vp.Z > 0 and (not State.AimVisibleCheck or wbAllow or IsVisible(fallbackPart, sticky.Character, vehWbOn, GetShotBaseOrigin())) then
                        targetPart, targetPlr = fallbackPart, sticky
                    end
                end
            end
        end
        if targetPart and targetPlr and targetPlr.Character then
            SilentCtx.plr = targetPlr
            SilentCtx.plrT = now
            SilentCtx.shotSeq = (now - SilentCtx.lastShotT < 0.35) and (SilentCtx.shotSeq + 1) or 1
            SilentCtx.lastShotT = now
            local modFilter = filterList
            if vehWbOn and type(filterList) == "table" then
                modFilter = table.clone(filterList)
                for _, v in ipairs(GetVehicleList()) do table.insert(modFilter, v) end
            end
            local res = OrigGF.computeShot(a1, a2, a3, camCF, a5, modFilter)
            if res and res.params then
                SetSeatedCollisionGroup(res.params)
            end
            local rawGFOrigin = res.inputOrigin
            local lChar = LocalPlayer.Character
            local head = lChar and lChar:FindFirstChild("Head")
            local hrp = lChar and lChar:FindFirstChild("HumanoidRootPart")
            local isCqc = hrp and (targetPart.Position - hrp.Position).Magnitude <= 12
            local headOrigin = (not State.Freecam and head and (head.Position - rawGFOrigin).Magnitude < 16) and head.Position
                or (isCqc and (hrp.Position + Vector3.new(0, 1.5, 0)))
                or rawGFOrigin

            -- Close-range 3rd-person fix: if enemy stepped between Camera and Head, slide origin toward Camera along LookVector
            if camCF and typeof(headOrigin) == "Vector3" then
                local camLook = camCF.LookVector
                local toT = targetPart.Position - headOrigin
                if toT:Dot(camLook) < 0.25 and (targetPart.Position - camCF.Position):Dot(camLook) > 0.8 then
                    local backNeed = math.max(0, (headOrigin - targetPart.Position):Dot(camLook)) + 2.2
                    local maxSlide = math.max(0, (headOrigin - camCF.Position).Magnitude - 0.6)
                    local slideDist = math.min(backNeed, maxSlide)
                    if slideDist > 0.1 then
                        WallPullParams.FilterDescendantsInstances = SyncVerifyBaseFilter()
                        local backHit = Workspace:Raycast(headOrigin, -camLook * slideDist, WallPullParams)
                        if backHit and not backHit.Instance:IsDescendantOf(targetPlr.Character) then
                            slideDist = math.max(0, (backHit.Position - headOrigin).Magnitude - 0.25)
                        end
                        headOrigin = headOrigin - camLook * slideDist
                    end
                end
            end

            -- Prefer RobRush's legit rawGFOrigin whenever clear & unblocked so server never rejects/clamps custom origin
            local origin = headOrigin
            local altOrigin = rawGFOrigin
            if (not res.blocked) and (not isCqc) and (not State.Freecam) and rawGFOrigin and (rawGFOrigin - headOrigin).Magnitude < 20
                and IsVisible(targetPart, targetPlr.Character, vehWbOn, rawGFOrigin) then
                origin = rawGFOrigin
                altOrigin = headOrigin
            elseif (not res.blocked) and rawGFOrigin and (rawGFOrigin - headOrigin).Magnitude < 20
                and (not IsVisible(targetPart, targetPlr.Character, vehWbOn, headOrigin))
                and IsVisible(targetPart, targetPlr.Character, vehWbOn, rawGFOrigin) then
                origin = rawGFOrigin
                altOrigin = headOrigin
            end

            local tgtVel = GetTargetVelocity(targetPlr.Character)
            local forceChest = (State.AimPart == "Head" and Vector3.new(tgtVel.X, 0, tgtVel.Z).Magnitude >= 15.5 and (SilentCtx.shotSeq % 3 == 0))
            local aimPart, predPos, rawPos, leadVec, inCar = GetSilentAimTarget(targetPlr.Character, origin, forceChest)
            rawPos = rawPos or (aimPart and aimPart.Position) or targetPart.Position
            predPos = predPos or rawPos
            leadVec = leadVec or Vector3.zero

            local adjOrigin, adjDir, verified = ComputeAdjustedShot(origin, targetPlr.Character, predPos, rawPos, leadVec, inCar)
            if not verified and altOrigin and altOrigin ~= origin and (altOrigin - origin).Magnitude < 20 then
                local rPart, rPred, rRaw, rLead, rCar = GetSilentAimTarget(targetPlr.Character, altOrigin, forceChest)
                rRaw = rRaw or (rPart and rPart.Position) or rawPos
                rPred = rPred or rRaw
                rLead = rLead or leadVec
                local rOrig, rDir, rOk = ComputeAdjustedShot(altOrigin, targetPlr.Character, rPred, rRaw, rLead, rCar)
                if rOk then
                    adjOrigin, adjDir = rOrig, rDir
                end
            end
            adjDir = SafeUnit(adjDir, SafeUnit(predPos - adjOrigin, camCF and camCF.LookVector))
            local baseRef = head and head.Position or (hrp and (hrp.Position + Vector3.new(0, 1.5, 0)))
            if baseRef and (adjOrigin - baseRef).Magnitude > 9.3 then
                local off = adjOrigin - baseRef
                adjOrigin = baseRef + off.Unit * 9.3
                adjDir = SafeUnit(predPos - adjOrigin, adjDir)
            end
            SilentCtx.align(adjDir, 0.28)
            res.origin = adjOrigin
            res.start = 0
            res.blocked = false
            res.inputOrigin = adjOrigin
            res.inputDir = adjDir
            res.dir = adjDir
            res.spreadX = 0
            res.spreadY = 0
            if type(res.pellets) == "table" then
                for i = 1, #res.pellets do res.pellets[i] = adjDir end
            end
            SilentCtx.shot = { origin = adjOrigin, dir = adjDir, t = now }
            if State.ShotSoundEnabled and CombatFX.PlayShot then pcall(CombatFX.PlayShot) end
            if CombatFX.WatchTarget then pcall(CombatFX.WatchTarget, targetPlr) end
            return res
        end
        SilentCtx.plr = nil
        SilentCtx.shotSeq = 0
        local res = OrigGF.computeShot(a1, a2, a3, camCF, a5, filterList)
        if res and res.params then
            SetSeatedCollisionGroup(res.params)
        end
        if (noSpreadOn or silentOn) and type(res) == "table" and res.inputDir then
            res.dir = res.inputDir
            res.spreadX = 0
            res.spreadY = 0
            if type(res.pellets) == "table" then
                for i = 1, #res.pellets do res.pellets[i] = res.inputDir end
            end
        end
        if State.ShotSoundEnabled and CombatFX.PlayShot then pcall(CombatFX.PlayShot) end
        return res
    end

    if OrigGF.spread then
        GunFeelMod.spread = function()
            if State.Unlocked and HasTier("GOD") and (State.NoSpread or State.SilentAim) then return 0 end
            return OrigGF.spread()
        end
    end
    if OrigGF.fakeSpread then
        GunFeelMod.fakeSpread = function()
            if State.Unlocked and HasTier("GOD") and (State.NoSpread or State.SilentAim) then return 0 end
            return OrigGF.fakeSpread()
        end
    end
    if OrigGF.fakeShot then
        GunFeelMod.fakeShot = function(...)
            if State.Unlocked and HasTier("PRO") and State.NoRecoil then return end
            return OrigGF.fakeShot(...)
        end
    end
    if OrigGF.bodyKick then
        GunFeelMod.bodyKick = function(...)
            if State.Unlocked and HasTier("PRO") and State.NoRecoil then return end
            return OrigGF.bodyKick(...)
        end
    end
    if OrigGF.kickStep then
        GunFeelMod.kickStep = function(...)
            if State.Unlocked and HasTier("PRO") and State.NoRecoil then return 0, 0 end
            return OrigGF.kickStep(...)
        end
    end
    GunFeelMod.recoilShot = function(...)
        if State.Unlocked and HasTier("PRO") and State.NoRecoil then return end
        return OrigGF.recoilShot(...)
    end
    GunFeelMod.kickShot = function(...)
        if State.Unlocked and HasTier("PRO") and State.NoRecoil then return end
        return OrigGF.kickShot(...)
    end
    GunFeelMod.pointKick = function(...)
        if State.Unlocked and HasTier("PRO") and State.NoRecoil then return end
        return OrigGF.pointKick(...)
    end
    GunFeelMod.recoilStep = function(...)
        if State.Unlocked and HasTier("PRO") and State.NoRecoil then return Vector2.zero end
        return OrigGF.recoilStep(...)
    end
end

local OldNamecall
local InNamecallHook = false
if hookmetamethod and newcclosure and checkcaller then
    pcall(function()
        OldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
            if InNamecallHook or not State.Unlocked or (not State.SilentAim and not State.ACBypass and not State.ShotSoundEnabled) then
                return OldNamecall(self, ...)
            end
            local method = getnamecallmethod()
            if method ~= "FireServer" or checkcaller() then
                return OldNamecall(self, ...)
            end
            if State.ACBypass and typeof(self) == "Instance" and self.Name == "RRACGuardEvent" then
                return nil
            end
            local isCombatRemote = (CombatRemote and self == CombatRemote) or (typeof(self) == "Instance" and self.Name == "Combat" and WeaponsFolder and self.Parent == WeaponsFolder)
            if isCombatRemote then
                local argc = select("#", ...)
                local args = {...}
                if args[1] == "shoot" and type(args[6]) == "table" then
                    if HasTier("GOD") and State.SilentAim then
                        local shotAt = args[6].at
                        if type(shotAt) == "number" and shotAt == SilentCtx.shotAt then
                            return nil
                        end
                        SilentCtx.shotAt = shotAt
                        local now = os.clock()
                        local cachedShot = SilentCtx.shot
                        if cachedShot and (now - cachedShot.t) < 0.25 then
                            args[2] = cachedShot.origin
                            args[6].direction = cachedShot.dir
                            SilentCtx.shot = nil
                            SilentCtx.align(args[6].direction, 0.28)
                        else
                            local spraying = (not State.Open) and (UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) or (now - SilentCtx.lastShotT) < 0.28)
                            local sticky = (now - SilentCtx.plrT < (spraying and 0.65 or 0.35)) and SilentCtx.plr or nil
                            local tp, tPlr = GetClosestTarget(false, sticky, false, spraying and 2.35 or nil)
                            if (not tPlr) and spraying and sticky and IsTargetAlive(sticky, sticky.Character) and Camera then
                                local fb = GetAimBone(sticky.Character, State.AimPart)
                                if fb then
                                    local vp = Camera:WorldToViewportPoint(fb.Position)
                                    local wbAllow = HasTier("GOD") and State.Wallbang
                                    if vp.Z > 0 and (not State.AimVisibleCheck or wbAllow or IsVisible(fb, sticky.Character, HasTier("GOD") and State.VehicleWallbang, GetShotBaseOrigin())) then
                                        tp, tPlr = fb, sticky
                                    end
                                end
                            end
                            if tp and tPlr and tPlr.Character and typeof(args[2]) == "Vector3" then
                                SilentCtx.plr = tPlr
                                SilentCtx.plrT = now
                                SilentCtx.shotSeq = (now - SilentCtx.lastShotT < 0.35) and (SilentCtx.shotSeq + 1) or 1
                                SilentCtx.lastShotT = now
                                local tgtVel = GetTargetVelocity(tPlr.Character)
                                local forceChest = (State.AimPart == "Head" and Vector3.new(tgtVel.X, 0, tgtVel.Z).Magnitude >= 15.5 and (SilentCtx.shotSeq % 3 == 0))
                                local aimPart, predPos, rawPos, leadVec, inCar = GetSilentAimTarget(tPlr.Character, args[2], forceChest)
                                rawPos = rawPos or (aimPart and aimPart.Position) or tp.Position
                                predPos = predPos or rawPos
                                leadVec = leadVec or Vector3.zero
                                local adjOrigin, adjDir = ComputeAdjustedShot(args[2], tPlr.Character, predPos, rawPos, leadVec, inCar)
                                args[2] = adjOrigin
                                args[6].direction = SafeUnit(adjDir, SafeUnit(predPos - adjOrigin, args[6].direction))
                                SilentCtx.align(args[6].direction, 0.28)
                            end
                        end
                    end
                    if State.ShotSoundEnabled and CombatFX.PlayShot then
                        pcall(CombatFX.PlayShot)
                    end
                    return OldNamecall(self, unpack(args, 1, argc))
                elseif type(args[1]) == "string" and string.find(string.lower(args[1]), "reload", 1, true) then
                    if CombatFX.MarkReload and LocalPlayer.Character then
                        pcall(CombatFX.MarkReload, LocalPlayer.Character, nil)
                    end
                end
            end
            return OldNamecall(self, ...)
        end))
    end)
end

--// ESP Setup (Full Box + Corner Box + Skeleton + HeadDot + Health/Armor Bars + Death Bags)
local R15Bones = {
    {"Head", "UpperTorso"}, {"UpperTorso", "LowerTorso"},
    {"UpperTorso", "LeftUpperArm"}, {"LeftUpperArm", "LeftLowerArm"}, {"LeftLowerArm", "LeftHand"},
    {"UpperTorso", "RightUpperArm"}, {"RightUpperArm", "RightLowerArm"}, {"RightLowerArm", "RightHand"},
    {"LowerTorso", "LeftUpperLeg"}, {"LeftUpperLeg", "LeftLowerLeg"}, {"LeftLowerLeg", "LeftFoot"},
    {"LowerTorso", "RightUpperLeg"}, {"RightUpperLeg", "RightLowerLeg"}, {"RightLowerLeg", "RightFoot"},
}

local function ClearESPFor(plr)
    if ESPObjects[plr] then
        for _, d in pairs(ESPObjects[plr]) do
            if typeof(d) == "Instance" then
                pcall(function() d:Destroy() end)
            elseif type(d) == "table" then
                for _, l in ipairs(d) do
                    if typeof(l) == "Instance" then pcall(function() l:Destroy() end)
                    else pcall(function() l:Remove() end) end
                end
            else
                pcall(function() d:Remove() end)
            end
        end
        ESPObjects[plr] = nil
    end
    if Highlights[plr] then pcall(function() Highlights[plr]:Destroy() end); Highlights[plr] = nil end
end
AddConn(Players.PlayerRemoving:Connect(ClearESPFor))

local function NewText(size, center)
    local t = Drawing.new("Text"); t.Size = size; t.Center = center; t.Outline = true; table.insert(Drawings, t); return t
end

local function NewLine(thickness)
    local l = Drawing.new("Line"); l.Thickness = thickness; table.insert(Drawings, l); return l
end

local BoneCache = setmetatable({}, { __mode = "k" })

local function GetESP(plr)
    if not ESPObjects[plr] then
        local box = Drawing.new("Square"); box.Thickness = 1.4; box.Filled = false; table.insert(Drawings, box)
        local corners = {}
        for i = 1, 8 do corners[i] = NewLine(1.8) end
        local hpBg = NewLine(4.5); hpBg.Color = Color3.fromRGB(10, 10, 10); hpBg.Transparency = 0.85
        local hp = NewLine(2.5)
        local armorBg = NewLine(4.5); armorBg.Color = Color3.fromRGB(10, 10, 10); armorBg.Transparency = 0.85
        local armor = NewLine(2.5)
        local tracer = NewLine(1.2)
        local headDot = Drawing.new("Circle"); headDot.Radius = 3; headDot.Filled = true; headDot.Thickness = 1; table.insert(Drawings, headDot)
        local bones = {}
        for i = 1, #R15Bones do bones[i] = NewLine(1.3) end
        local wepIcon = Instance.new("ImageLabel", EspIconLayer)
        wepIcon.Name = plr.Name .. "_WepIcon"
        wepIcon.BackgroundTransparency = 1
        wepIcon.BorderSizePixel = 0
        wepIcon.AnchorPoint = Vector2.new(0.5, 0)
        wepIcon.ScaleType = Enum.ScaleType.Fit
        wepIcon.Visible = false
        ESPObjects[plr] = {
            Box = box, Corners = corners, HPBg = hpBg, HP = hp, ArmorBg = armorBg, Armor = armor, Tracer = tracer, HeadDot = headDot,
            Role = NewText(13, true), Name = NewText(13, true),
            Wealth = NewText(12, false), Dist = NewText(12, true), Weapon = NewText(12, true),
            Reload = NewText(11, true),
            WeaponIcon = wepIcon,
            Bones = bones,
            Shown = false, SkelShown = false, CornersShown = false,
            LastWepRaw = "__INIT__", LastWepName = nil, LastWepCol = RarityColors.Common, LastWepVal = 0, LastWepIcon = nil,
            LastWealthT = math.random() * 0.6, LastWealthStr = "$0", LastWealthVal = 0,
            LastReloadCheckT = 0, ReloadEndT = 0, Anim = nil, BoneChar = nil,
        }
    end
    return ESPObjects[plr]
end

local function HideESP(esp, plr)
    if plr and CombatFX and CombatFX.EspShown then
        CombatFX.EspShown[plr] = false
    end
    if esp.WeaponIcon and esp.WeaponIcon.Visible then esp.WeaponIcon.Visible = false end
    if not esp.Shown then return end
    esp.Shown = false
    esp.SkelShown = false
    esp.CornersShown = false
    esp.Box.Visible = false; esp.Role.Visible = false; esp.Name.Visible = false; esp.Wealth.Visible = false
    esp.Dist.Visible = false; esp.Weapon.Visible = false; esp.Reload.Visible = false
    esp.HPBg.Visible = false; esp.HP.Visible = false
    esp.ArmorBg.Visible = false; esp.Armor.Visible = false; esp.Tracer.Visible = false; esp.HeadDot.Visible = false
    for _, c in ipairs(esp.Corners) do c.Visible = false end
    for _, l in ipairs(esp.Bones) do l.Visible = false end
end

local ScanDeathBags
do
    local BagMap, CachedBags, WatchedBagFolders, BagDirty, LastBagBuild, LastBagResolve = {}, {}, {}, true, 0, 0
    local function ClassifyBagOwner(obj)
        local roleLabel, col, ownerName, resolved = nil, Color3.fromRGB(215, 130, 255), nil, false
        local function applyRoleStr(raw)
            if type(raw) ~= "string" or raw == "" then return false end
            local l = string.lower(raw)
            if string.find(l, "police", 1, true) or string.find(l, "cop", 1, true) or string.find(l, "officer", 1, true) or string.find(l, "swat", 1, true) then
                roleLabel = "POLICE BAG"; col = Color3.fromRGB(90, 175, 255); resolved = true; return true
            elseif string.find(l, "robber", 1, true) or string.find(l, "criminal", 1, true) or string.find(l, "crim", 1, true) or string.find(l, "thief", 1, true) or string.find(l, "hirsiz", 1, true) then
                roleLabel = "ROBBER BAG"; col = Color3.fromRGB(255, 85, 85); resolved = true; return true
            elseif string.find(l, "civ", 1, true) then
                roleLabel = "CIV BAG"; col = Color3.fromRGB(165, 235, 165); resolved = true; return true
            end
            return false
        end

        local okAttrs, attrs = pcall(function() return obj:GetAttributes() end)
        local ownerPlr = nil
        if okAttrs and type(attrs) == "table" then
            for _, rk in ipairs({ "RRRole", "Role", "OwnerRole", "Team", "Faction", "BagType" }) do
                if attrs[rk] ~= nil and applyRoleStr(tostring(attrs[rk])) then break end
            end
            if not resolved then
                if attrs.IsPolice == true or attrs.IsCop == true then
                    roleLabel = "POLICE BAG"; col = Color3.fromRGB(90, 175, 255); resolved = true
                elseif attrs.IsRobber == true or attrs.IsCriminal == true then
                    roleLabel = "ROBBER BAG"; col = Color3.fromRGB(255, 85, 85); resolved = true
                end
            end
            for _, okKey in ipairs({ "RROwnerId", "OwnerId", "UserId", "PlayerId", "Owner", "Player", "OwnerName", "PlayerName" }) do
                local v = attrs[okKey]
                if v ~= nil then
                    local uid = tonumber(v)
                    if uid and uid > 0 then
                        ownerPlr = Players:GetPlayerByUserId(uid)
                        if ownerPlr then ownerName = ownerPlr.Name; break end
                    elseif typeof(v) == "Instance" and v:IsA("Player") then
                        ownerPlr = v; ownerName = v.Name; break
                    elseif type(v) == "string" and v ~= "" then
                        for _, p in ipairs(Players:GetPlayers()) do
                            if p.Name == v or p.DisplayName == v then
                                ownerPlr = p; ownerName = p.Name; break
                            end
                        end
                        if ownerPlr then break end
                    end
                end
            end
        end

        local bbText = ""
        local bb = obj:FindFirstChildWhichIsA("BillboardGui", true)
        if bb then
            for _, d in ipairs(bb:GetDescendants()) do
                if d:IsA("TextLabel") and d.Text ~= "" then bbText = bbText .. " " .. d.Text end
            end
        end
        local prompt = obj:FindFirstChildWhichIsA("ProximityPrompt", true)
        local textHint = string.lower((obj.Name or "") .. " " .. bbText .. " " .. (prompt and ((prompt.ObjectText or "") .. " " .. (prompt.ActionText or "")) or ""))
        if not resolved then
            applyRoleStr(textHint)
        end
        if not ownerPlr then
            for _, p in ipairs(Players:GetPlayers()) do
                local pn = string.lower(p.Name)
                local pd = string.lower(p.DisplayName)
                if (pn ~= "" and string.find(textHint, pn, 1, true)) or (pd ~= "" and #pd >= 3 and string.find(textHint, pd, 1, true)) then
                    ownerPlr = p; ownerName = p.Name; break
                end
            end
        end
        if ownerPlr and not resolved then
            local rn, rc = GetRoleInfo(ownerPlr)
            if rn == "Police" then
                roleLabel = "POLICE BAG"; col = rc or Color3.fromRGB(90, 175, 255); resolved = true
            elseif rn == "Robber" then
                roleLabel = "ROBBER BAG"; col = rc or Color3.fromRGB(255, 85, 85); resolved = true
            elseif rn == "Civilian" then
                roleLabel = "CIV BAG"; col = rc or Color3.fromRGB(165, 235, 165); resolved = true
            end
        end

        return roleLabel or "DEATH BAG", col, ownerName, resolved
    end
    local function TryAddBag(obj)
        if not obj or not obj.Parent then return end
        local p = obj.Parent
        if (p and p.Name == "RRDeathBags") or obj:GetAttribute("RRDeathBag") then
            local posPart = obj:IsA("BasePart") and obj or (obj:IsA("Model") and (obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")))
            if posPart then
                local label, col, ownerName, resolved = ClassifyBagOwner(obj)
                BagMap[obj] = { inst = obj, part = posPart, label = label, col = col, ownerName = ownerName, resolved = resolved }
                BagDirty = true
            end
        end
    end
    local function WatchBagFolder(f)
        if not f or WatchedBagFolders[f] then return end
        WatchedBagFolders[f] = true
        for _, obj in ipairs(f:GetChildren()) do TryAddBag(obj) end
        AddConn(f.ChildAdded:Connect(function(obj) task.defer(TryAddBag, obj) end))
        AddConn(f.ChildRemoved:Connect(function(obj) if BagMap[obj] then BagMap[obj] = nil; BagDirty = true end end))
    end
    WatchBagFolder(Workspace:FindFirstChild("RRDeathBags"))
    AddConn(Workspace.ChildAdded:Connect(function(obj)
        if obj.Name == "RRDeathBags" then WatchBagFolder(obj)
        elseif obj:GetAttribute("RRDeathBag") then task.defer(TryAddBag, obj) end
    end))
    AddConn(Workspace.ChildRemoved:Connect(function(obj)
        if BagMap[obj] then BagMap[obj] = nil; BagDirty = true end
    end))
    task.spawn(function()
        task.wait(0.45)
        local children = Workspace:GetChildren()
        for i = 1, #children do
            local obj = children[i]
            if obj and obj.Parent and obj:GetAttribute("RRDeathBag") then TryAddBag(obj) end
            if i % 120 == 0 then task.wait() end
        end
    end)
    ScanDeathBags = function()
        local now = os.clock()
        local needRefresh = (now - LastBagResolve) >= 1.2
        if (BagDirty or needRefresh) and (now - LastBagBuild) >= 0.25 then
            LastBagBuild = now
            if needRefresh then LastBagResolve = now end
            BagDirty = false
            local list = {}
            for obj, entry in pairs(BagMap) do
                if obj and obj.Parent and entry.part and entry.part.Parent then
                    if needRefresh and not entry.resolved then
                        entry.label, entry.col, entry.ownerName, entry.resolved = ClassifyBagOwner(obj)
                    end
                    table.insert(list, entry)
                else
                    BagMap[obj] = nil
                end
            end
            CachedBags = list
        end
        return CachedBags
    end
end

local ScanDroppedLoot, DropDrawings
do
    DropDrawings = {}
    local DropMap, CargoMap, CachedDrops, WatchedDropFolders, DropDirty, LastDropBuild, LastCargoRefresh = {}, {}, {}, {}, true, 0, 0
    local function TryAddDrop(obj)
        if not obj or not obj.Parent or obj.Name ~= "RRDroppedItem" then return end
        local part = obj:IsA("BasePart") and obj or obj:FindFirstChildWhichIsA("BasePart")
        if not part then return end
        local prompt = obj:FindFirstChild("RRLootPrompt", true)
        local rawLabel = prompt and prompt.ObjectText or "Dropped Item"
        local dispName, col, val = GetItemInfo(rawLabel)
        DropMap[obj] = { inst = obj, part = part, text = dispName, col = col, val = val or 0, isCargo = false, unresolved = (prompt == nil) }
        DropDirty = true
    end
    local function ResolveCargoInfo(obj)
        local dispName, rarCol, totalVal, bestRank = "CARGO", Color3.fromRGB(255, 213, 0), 0, 0
        local itemNameFound, rarityFound = nil, nil
        local function applyRar(rStr)
            if type(rStr) ~= "string" and type(rStr) ~= "number" then return false end
            local r = CapRarity(rStr)
            local rk = RarityRank[r] or 1
            if rk > bestRank or not rarityFound then
                bestRank = rk
                rarCol = RarityColors[r] or rarCol
                rarityFound = r
            end
            return true
        end
        local function parseMoneyStr(str)
            if type(str) ~= "string" then return 0 end
            local n, sfx = string.match(str, "%$%s*([%d%.,]+)%s*([kKmMbB]?)")
            if not n then return 0 end
            local num = tonumber((n:gsub(",", "")))
            if not num then return 0 end
            local sl = string.lower(sfx or "")
            if sl == "k" then num *= 1e3 elseif sl == "m" then num *= 1e6 elseif sl == "b" then num *= 1e9 end
            return math.floor(num + 0.5)
        end

        local invStr = nil
        local okA, attrs = pcall(function() return obj:GetAttributes() end)
        if okA and type(attrs) == "table" then
            for k, v in pairs(attrs) do
                local lk = string.lower(tostring(k))
                if lk == "rrinv" or lk == "loot" or lk == "items" or lk == "contents" then
                    if type(v) == "string" and v ~= "" then invStr = v end
                elseif lk == "rarity" or lk == "rrrariy" or lk == "rrrarity" or lk == "tier" or lk == "quality" then
                    applyRar(v)
                elseif lk == "item" or lk == "itemid" or lk == "itemname" or lk == "cargotype" or lk == "cargoname" or lk == "rrcargotype" or lk == "lootid" then
                    if type(v) == "string" and v ~= "" then
                        local dn, ic, iv, _, ir = GetItemInfo(v)
                        itemNameFound = dn
                        if ir and ir > bestRank then bestRank = ir; rarCol = ic end
                        if iv and iv > 0 then totalVal = math.max(totalVal, iv) end
                    end
                elseif lk == "value" or lk == "worth" or lk == "cash" or lk == "money" or lk == "price" or lk == "amount" or lk == "reward" or lk == "rrvalue" or lk == "rrworth" or lk == "rrcash" then
                    local nv = tonumber(v)
                    if nv and nv > 0 then totalVal = math.max(totalVal, nv) end
                elseif lk == "color" and typeof(v) == "Color3" then
                    rarCol = v
                end
            end
        end

        if invStr then
            local invSum = 0
            local function accSlot(rawId, rawCnt)
                local dn, ic, iv, _, ir = GetItemInfo(rawId, rawCnt)
                invSum += (iv or 0)
                if ir and ir > bestRank then bestRank = ir; rarCol = ic; if not itemNameFound then itemNameFound = dn end end
            end
            if LootMod and LootMod.decode then
                local okD, ids, cnt, cnts = pcall(LootMod.decode, invStr)
                if okD and type(ids) == "table" and tonumber(cnt) then
                    for i = 1, cnt do accSlot(ids[i], type(cnts) == "table" and cnts[i] or nil) end
                else
                    for entry in string.gmatch(invStr, "([^,]+)") do accSlot(entry) end
                end
            else
                for entry in string.gmatch(invStr, "([^,]+)") do accSlot(entry) end
            end
            if invSum > totalVal then totalVal = invSum end
        end

        for _, ch in ipairs(obj:GetChildren()) do
            if ch:IsA("IntValue") or ch:IsA("NumberValue") then
                local ln = string.lower(ch.Name)
                if (string.find(ln, "val", 1, true) or string.find(ln, "worth", 1, true) or string.find(ln, "cash", 1, true) or string.find(ln, "money", 1, true) or string.find(ln, "price", 1, true)) and ch.Value > 0 then
                    totalVal = math.max(totalVal, ch.Value)
                end
            elseif ch:IsA("StringValue") and ch.Value ~= "" then
                local ln = string.lower(ch.Name)
                if string.find(ln, "rar", 1, true) or string.find(ln, "tier", 1, true) then
                    applyRar(ch.Value)
                elseif string.find(ln, "item", 1, true) or string.find(ln, "loot", 1, true) or string.find(ln, "name", 1, true) then
                    local dn, ic, iv, _, ir = GetItemInfo(ch.Value)
                    itemNameFound = dn
                    if ir and ir > bestRank then bestRank = ir; rarCol = ic end
                    if iv and iv > 0 then totalVal = math.max(totalVal, iv) end
                end
            elseif ch:IsA("Color3Value") then
                rarCol = ch.Value
            end
        end

        local bbText = ""
        local bb = obj:FindFirstChildWhichIsA("BillboardGui", true)
        if bb then
            for _, d in ipairs(bb:GetDescendants()) do
                if d:IsA("TextLabel") and d.Text ~= "" then bbText = bbText .. " " .. d.Text end
            end
        end
        local prompt = obj:FindFirstChildWhichIsA("ProximityPrompt", true)
        local pObj = prompt and tostring(prompt.ObjectText or "") or ""
        local pAct = prompt and tostring(prompt.ActionText or "") or ""
        local combined = obj.Name .. " " .. bbText .. " " .. pObj .. " " .. pAct
        local lowComb = string.lower(combined)
        for _, rName in ipairs({ "Mythic", "Exotic", "Legendary", "Epic", "Rare", "Uncommon" }) do
            if string.find(lowComb, string.lower(rName), 1, true) then
                applyRar(rName); break
            end
        end
        if totalVal <= 0 then
            local pm = parseMoneyStr(combined)
            if pm > 0 then totalVal = pm end
        end
        if not itemNameFound and pObj ~= "" then
            local clean = pObj:gsub("^%s*[Oo][Pp][Ee][Nn]%s+", ""):gsub("^%s*[Ss][Ee][Aa][Rr][Cc][Hh]%s+", ""):gsub("^%s*[Cc][Oo][Ll][Ll][Ee][Cc][Tt]%s+", "")
            if clean ~= "" then
                local dn, ic, iv, _, ir = GetItemInfo(clean)
                itemNameFound = (iv and iv > 0 or ir and ir > 1) and dn or clean
                if ir and ir > bestRank then bestRank = ir; rarCol = ic end
                if iv and iv > 0 then totalVal = math.max(totalVal, iv) end
            end
        end
        if not itemNameFound and obj.Name ~= "" and obj.Name ~= "Cargo" and obj.Name ~= "Crate" and obj.Name ~= "Model" and obj.Name ~= "Part" then
            local dn, ic, iv, _, ir = GetItemInfo(obj.Name)
            itemNameFound = (iv and iv > 0 or ir and ir > 1) and dn or obj.Name
            if ir and ir > bestRank then bestRank = ir; rarCol = ic end
            if iv and iv > 0 then totalVal = math.max(totalVal, iv) end
        end

        if itemNameFound and string.lower(itemNameFound) ~= "cargo" then
            dispName = (string.find(string.lower(itemNameFound), "cargo", 1, true) and itemNameFound) or ("CARGO: " .. itemNameFound)
        elseif rarityFound then
            dispName = string.upper(rarityFound) .. " CARGO"
        else
            dispName = "CARGO"
        end
        return dispName, rarCol, totalVal
    end
    local function TryAddCargo(obj)
        if not obj or not obj.Parent then return end
        local part = obj:IsA("BasePart") and obj or (obj:IsA("Model") and (obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")))
        if part then
            local dn, col, val = ResolveCargoInfo(obj)
            CargoMap[obj] = { inst = obj, part = part, text = dn, col = col, val = val or 0, isCargo = true }
            DropDirty = true
        end
    end
    local function WatchCargo(f)
        if not f or WatchedDropFolders[f] then return end
        WatchedDropFolders[f] = true
        for _, obj in ipairs(f:GetChildren()) do TryAddCargo(obj) end
        AddConn(f.ChildAdded:Connect(function(obj) task.defer(TryAddCargo, obj) end))
        AddConn(f.ChildRemoved:Connect(function(obj) if CargoMap[obj] then CargoMap[obj] = nil; DropDirty = true end end))
    end
    WatchCargo(Workspace:FindFirstChild("RRCargo"))
    AddConn(Workspace.ChildAdded:Connect(function(obj)
        if obj.Name == "RRDroppedItem" then
            task.defer(TryAddDrop, obj)
        elseif obj.Name == "RRCargo" then
            WatchCargo(obj)
        end
    end))
    AddConn(Workspace.ChildRemoved:Connect(function(obj)
        if DropMap[obj] then DropMap[obj] = nil; DropDirty = true end
    end))
    task.spawn(function()
        task.wait(0.55)
        local children = Workspace:GetChildren()
        for i = 1, #children do
            local obj = children[i]
            if obj and obj.Parent and obj.Name == "RRDroppedItem" then TryAddDrop(obj) end
            if i % 120 == 0 then task.wait() end
        end
    end)
    ScanDroppedLoot = function()
        local now = os.clock()
        local cargoRefresh = (now - LastCargoRefresh) >= 3.5
        if (DropDirty or cargoRefresh) and (now - LastDropBuild) >= 0.30 then
            LastDropBuild = now
            if cargoRefresh then LastCargoRefresh = now end
            DropDirty = false
            local list = {}
            for obj, entry in pairs(DropMap) do
                if obj and obj.Parent and entry.part and entry.part.Parent then
                    if entry.unresolved then
                        local pr = obj:FindFirstChild("RRLootPrompt", true)
                        if pr then
                            entry.text, entry.col, entry.val = GetItemInfo(pr.ObjectText or "Dropped Item")
                            entry.unresolved = false
                        end
                    end
                    table.insert(list, entry)
                else
                    DropMap[obj] = nil
                end
            end
            for obj, entry in pairs(CargoMap) do
                if obj and obj.Parent and entry.part and entry.part.Parent then
                    if cargoRefresh then
                        entry.text, entry.col, entry.val = ResolveCargoInfo(obj)
                    end
                    table.insert(list, entry)
                else
                    CargoMap[obj] = nil
                end
            end
            CachedDrops = list
        end
        return CachedDrops
    end
end

local function DrawCornerBox(corners, x, y, w, h, col)
    local len = math.clamp(w * 0.28, math.max(1.5, w * 0.28), 16)
    local thick = (h < 14) and 1 or 1.6
    -- Top-left
    corners[1].From = Vector2.new(x, y);         corners[1].To = Vector2.new(x + len, y)
    corners[2].From = Vector2.new(x, y);         corners[2].To = Vector2.new(x, y + len)
    -- Top-right
    corners[3].From = Vector2.new(x + w, y);     corners[3].To = Vector2.new(x + w - len, y)
    corners[4].From = Vector2.new(x + w, y);     corners[4].To = Vector2.new(x + w, y + len)
    -- Bottom-left
    corners[5].From = Vector2.new(x, y + h);     corners[5].To = Vector2.new(x + len, y + h)
    corners[6].From = Vector2.new(x, y + h);     corners[6].To = Vector2.new(x, y + h - len)
    -- Bottom-right
    corners[7].From = Vector2.new(x + w, y + h); corners[7].To = Vector2.new(x + w - len, y + h)
    corners[8].From = Vector2.new(x + w, y + h); corners[8].To = Vector2.new(x + w, y + h - len)
    for _, c in ipairs(corners) do c.Color = col; c.Thickness = thick; c.Visible = true end
end

--// Main Visuals & ESP Loop (Camera + 1)
local fpsFrames, fpsLast, spinAngle = 0, os.clock(), 0
local FriendOrange = Color3.fromRGB(255, 155, 45)
local FreecamPitch, FreecamYaw = nil, nil

local LastTrailOpen = nil
local LastDotQueryT, LastDotPlr, LastDotPart, LastDotOff = 0, nil, nil, Vector3.zero
BindStep("LG_AimVisuals", Enum.RenderPriority.Camera.Value + 1, function(dt)
    if not State.Unlocked then
        FOVCircle.Visible = false
        TargetDot.Visible = false
        InvPanel.Visible = false
        return
    end
    fpsFrames += 1
    local now = os.clock()
    if now - fpsLast >= 0.4 then
        FpsLabel.Text = string.format("FPS: %d", math.floor(fpsFrames / (now - fpsLast) + 0.5))
        fpsFrames = 0; fpsLast = now
    end

    if State.Open then
        LastTrailOpen = true
        local mPos = UserInputService:GetMouseLocation()
        CursorOuter.Position = mPos; CursorInner.Position = mPos
        local prev = mPos
        for _, node in ipairs(CursorTrail) do
            node.Draw.Visible = true
            node.Pos = node.Pos:Lerp(prev, 0.45)
            node.Draw.Position = node.Pos
            prev = node.Pos
        end
    elseif LastTrailOpen ~= false then
        LastTrailOpen = false
        for _, node in ipairs(CursorTrail) do node.Draw.Visible = false end
    end

    local isPro = HasTier("PRO")
    local isGod = HasTier("GOD")
    Camera = Workspace.CurrentCamera; if not Camera then return end
    if isGod and State.UpsideDown and not State.Freecam then
        local ch = LocalPlayer.Character
        local uHrp = ch and ch:FindFirstChild("HumanoidRootPart")
        local uHum = ch and ch:FindFirstChildOfClass("Humanoid")
        if uHrp then
            if not State.Spinbot and not (uHum and uHum.SeatPart ~= nil) and CombatFX.ApplyUpsideDown then
                CombatFX.ApplyUpsideDown(uHrp, uHum)
            end
            local actualUp = uHrp.CFrame:VectorToWorldSpace(Vector3.new(0, 1.5, 0))
            local fixVec = Vector3.new(0, 1.5, 0) - actualUp
            if fixVec.Magnitude > 0.05 then
                Camera.CFrame = Camera.CFrame + fixVec
                Camera.Focus = Camera.Focus + fixVec
            end
        end
    end
    FOVCircle.Radius = isPro and State.FOVRadius or math.min(State.FOVRadius, 220)
    FOVCircle.Visible = State.FOVEnabled and (State.Aimbot or (isGod and State.SilentAim))
    FOVCircle.Position = Camera.ViewportSize / 2
    if State.CameraFOVEnabled then Camera.FieldOfView = State.CameraFOV end
    if isPro and State.Zoom then Camera.FieldOfView = 25 end

    -- Freecam
    if isPro and State.Freecam then
        SetFreecamFreeze(true)
        Camera.CameraType = Enum.CameraType.Scriptable
        if not FreecamPitch then
            local rx, ry = Camera.CFrame:ToOrientation()
            FreecamPitch, FreecamYaw = rx, ry
        end
        local delta = UserInputService:GetMouseDelta()
        FreecamPitch = math.clamp(FreecamPitch - delta.Y * 0.003, math.rad(-80), math.rad(80))
        FreecamYaw = FreecamYaw - delta.X * 0.003
        local rot = CFrame.fromOrientation(FreecamPitch, FreecamYaw, 0)
        local fcMove = Vector3.zero
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then fcMove += rot.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then fcMove -= rot.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then fcMove -= rot.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then fcMove += rot.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then fcMove += Vector3.yAxis end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then fcMove -= Vector3.yAxis end
        local pos = Camera.CFrame.Position + (fcMove.Magnitude > 0 and fcMove.Unit * (State.FlySpeed * dt) or Vector3.zero)
        Camera.CFrame = CFrame.new(pos) * rot
    else
        SetFreecamFreeze(false)
        FreecamPitch, FreecamYaw = nil, nil
        if Camera.CameraType == Enum.CameraType.Scriptable then
            Camera.CameraType = Enum.CameraType.Custom
        end
    end

    -- Inventory Viewer (throttled to 20Hz so 5-bone queries don't run every 165Hz frame)
    local showInv = isPro and State.InventoryViewer
    InvPanel.Visible = showInv
    if showInv and Camera then
        if not CombatFX.LastInvT or (now - CombatFX.LastInvT) >= 0.05 then
            CombatFX.LastInvT = now
            pcall(function()
                local center = Camera.ViewportSize / 2
                local fovLimit = State.FOVRadius
                local bestPlr, bestD = nil, fovLimit
                for _, plr in ipairs(Players:GetPlayers()) do
                    local char = plr ~= LocalPlayer and plr.Character
                    if char and char.Parent then
                        local hum = char:FindFirstChildOfClass("Humanoid")
                        local rrSt = char:GetAttribute("RRState")
                        if hum and hum.Health > 0 and rrSt ~= "Dead" then
                            local minBoneD = math.huge
                            for _, boneName in ipairs({ "RRHitHead", "Head", "Hitbox_Chest", "UpperTorso", "HumanoidRootPart" }) do
                                local bone = char:FindFirstChild(boneName)
                                if bone then
                                    local p = Camera:WorldToViewportPoint(bone.Position)
                                    if p.Z > 0 then
                                        local d = (Vector2.new(p.X, p.Y) - center).Magnitude
                                        if d < minBoneD then minBoneD = d end
                                    end
                                end
                            end
                            if minBoneD <= fovLimit and minBoneD < bestD then
                                bestD = minBoneD
                                bestPlr = plr
                            end
                        end
                    end
                end
                if bestPlr then
                    local rName = GetRoleInfo(bestPlr)
                    SetInvViewerTarget(bestPlr, rName, GetInventoryData, FormatMoney)
                else
                    SetInvViewerTarget(nil, nil, GetInventoryData, FormatMoney)
                end
            end)
        end
    else
        ResetInvViewerCache()
    end

    if isPro then
        pcall(StepCarColor, now)
        pcall(UpdatePoliceAlert, now)
    end

    -- TriggerBot & RageBot
    local rageOn = isGod and State.RageBot
    local trigOn = isPro and State.TriggerBot
    if (trigOn or rageOn) and not State.Open and not UserInputService:GetFocusedTextBox() then
        pcall(function()
            local fireTarget = nil
            if rageOn then
                local _, rPlr = GetClosestTarget(true)
                if rPlr and rPlr.Character then
                    local _, aimPos = GetSilentAimTarget(rPlr.Character, Camera.CFrame.Position)
                    if aimPos then
                        fireTarget = true
                        Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, aimPos)
                    end
                end
            elseif trigOn then
                local ignore = { LocalPlayer.Character, Camera }
                AppendVfxExclusions(ignore)
                if isGod and State.VehicleWallbang then
                    for _, v in ipairs(GetVehicleList()) do table.insert(ignore, v) end
                end
                TriggerParams.FilterDescendantsInstances = ignore
                local res = Workspace:Raycast(Camera.CFrame.Position, Camera.CFrame.LookVector * 500, TriggerParams)
                if res and res.Instance then
                    local m = res.Instance:FindFirstAncestorOfClass("Model")
                    local plr = m and Players:GetPlayerFromCharacter(m)
                    if plr and plr ~= LocalPlayer and IsTargetAlive(plr, m) and (not State.AimTeamCheck or not IsSameTeam(plr)) and (not State.AimFriendCheck or not IsFriend(plr)) then
                        fireTarget = res.Instance
                    end
                end
            end
            if fireTarget and mouse1press and mouse1release and not TriggerState.busy and (now - TriggerState.last) >= 0.11 then
                TriggerState.busy = true
                TriggerState.last = now
                task.spawn(function()
                    pcall(mouse1press)
                    task.wait(0.03)
                    pcall(mouse1release)
                    TriggerState.busy = false
                end)
            end
        end)
    end

    if State.Fullbright then
        Lighting.Brightness = 2; Lighting.ClockTime = 14; Lighting.GlobalShadows = false
        Lighting.Ambient = Color3.fromRGB(200, 200, 200); Lighting.OutdoorAmbient = Color3.fromRGB(200, 200, 200)
    end
    if State.NoFog then Lighting.FogEnd = 1e6 end

    -- Target Lock Indicator (lightweight 25Hz fastCheck = no heavy wallbang loops per frame!)
    local silentDot = isGod and State.SilentAim
    if silentDot or State.Aimbot then
        pcall(function()
            if now - LastDotQueryT >= 0.05 then
                LastDotQueryT = now
                local lockPart, lockPlr = GetClosestTarget(false, LastDotPlr, true, nil, not silentDot)
                if lockPart and lockPlr and lockPlr.Character then
                    LastDotPlr = lockPlr
                    LastDotPart = lockPart
                    LastDotOff = Vector3.zero
                    if silentDot then
                        local aimBone = GetAimBone(lockPlr.Character, State.AimPart)
                        if aimBone then
                            LastDotPart = aimBone
                        end
                    end
                else
                    LastDotPlr, LastDotPart, LastDotOff = nil, nil, Vector3.zero
                end
            end
            if LastDotPart and LastDotPart.Parent and LastDotPlr and IsTargetAlive(LastDotPlr, LastDotPlr.Character) then
                FOVCircle.Color = Color3.fromRGB(255, 75, 95)
                local tp, onS = Camera:WorldToViewportPoint(LastDotPart.Position + LastDotOff)
                TargetDot.Visible = onS and tp.Z > 0
                if TargetDot.Visible then TargetDot.Position = Vector2.new(tp.X, tp.Y) end
            else
                FOVCircle.Color = Color3.fromRGB(29, 185, 84)
                TargetDot.Visible = false
            end
        end)
    else
        LastDotPlr, LastDotPart = nil, nil
        FOVCircle.Color = Color3.fromRGB(29, 185, 84)
        TargetDot.Visible = false
    end

    -- Player ESP (optimized: early offscreen/distance cull + wealth budget + Chams cap + Reload timer)
    local camPos = Camera.CFrame.Position
    local vpSize = Camera.ViewportSize
    local fovScale = 70 / math.clamp(Camera.FieldOfView, 25, 120)
    local wealthBudget, chamsCount = 0, 0
    if CombatFX.EspShown then
        table.clear(CombatFX.EspShown)
        CombatFX.EspShownReady = true
    end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            local esp = GetESP(plr)
            local okPlr = pcall(function()
                local char = plr.Character; local hum = char and char:FindFirstChildOfClass("Humanoid")
                local hrp = char and char:FindFirstChild("HumanoidRootPart"); local head = char and char:FindFirstChild("Head")
                local alive = State.ESPEnabled and char and hum and hrp and hum.Health > 0 and IsTargetAlive(plr, char) and (not (head and head:IsA("BasePart") and head.Transparency >= 0.99))
                local show = alive and (not State.ESPTeamCheck or not IsSameTeam(plr))

                if show then
                    local dist = (camPos - hrp.Position).Magnitude
                    local pos, onScreen
                    if dist <= State.ESPMaxDist then
                        pos, onScreen = Camera:WorldToViewportPoint(hrp.Position)
                    end

                    local isFr, col, roleName, roleCol, roleSize
                    if onScreen and pos and pos.Z > 0 then
                    if CombatFX.EspShown then CombatFX.EspShown[plr] = true end
                    isFr = IsFriend(plr)
                    roleName, roleCol, roleSize = GetRoleInfo(plr)
                    if isFr then roleName = "FRIEND"; roleCol = FriendOrange; roleSize = 14 end
                    col = isFr and FriendOrange or (plr.Team and plr.TeamColor.Color) or roleCol

                    esp.Shown = true
                    local h = math.clamp((1950 * fovScale) / math.max(dist, 1), 4, 260); local w = math.max(3, h * 0.56)
                    local bx, by = pos.X - w / 2, pos.Y - h / 2
                    local txtScale = math.clamp(1 - math.max(dist - 35, 0) / 240, 0.36, 1.0)
                    local nameSz = math.max(7, math.floor(State.ESPTextSize * txtScale + 0.5))
                    local subSz = math.max(6, math.floor((State.ESPTextSize - 1) * txtScale + 0.5))
                    local roleSz = math.max(7, math.floor(roleSize * txtScale + 0.5))
                    if dist >= 350 then
                        nameSz = math.min(nameSz, 8); roleSz = math.min(roleSz, 8); subSz = math.min(subSz, 7)
                    elseif dist >= 160 then
                        nameSz = math.min(nameSz, 10); roleSz = math.min(roleSz, 10); subSz = math.min(subSz, 9)
                    end

                    if State.ESPBox then
                        if State.ESPCornerBox then
                            esp.Box.Visible = false
                            esp.CornersShown = true
                            DrawCornerBox(esp.Corners, bx, by, w, h, col)
                        else
                            if esp.CornersShown then
                                esp.CornersShown = false
                                for _, c in ipairs(esp.Corners) do c.Visible = false end
                            end
                            esp.Box.Visible = true; esp.Box.Thickness = (h < 14) and 1 or 1.4
                            esp.Box.Size = Vector2.new(w, h); esp.Box.Position = Vector2.new(bx, by); esp.Box.Color = col
                        end
                    else
                        esp.Box.Visible = false
                        if esp.CornersShown then
                            esp.CornersShown = false
                            for _, c in ipairs(esp.Corners) do c.Visible = false end
                        end
                    end

                    local headPos = head and Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 0.85, 0))
                    local topX = headPos and headPos.X or pos.X
                    local topY = math.min(by, headPos and headPos.Y or by)

                    if State.ESPHeadDot and head and h >= 7 then
                        local hpv, hon = Camera:WorldToViewportPoint(head.Position)
                        esp.HeadDot.Visible = hon
                        if hon then
                            esp.HeadDot.Position = Vector2.new(hpv.X, hpv.Y)
                            esp.HeadDot.Radius = math.clamp(h * 0.045, 1.5, 4)
                            esp.HeadDot.Color = col
                        end
                    else
                        esp.HeadDot.Visible = false
                    end

                    local nameH = math.max(12, nameSz + 4)
                    local roleH = math.max(12, roleSz + 4)
                    local subH = math.max(11, subSz + 4)
                    esp.Name.Visible = State.ESPName
                    if State.ESPName then
                        esp.Name.Size = nameSz; esp.Name.Position = Vector2.new(topX, topY - nameH)
                        esp.Name.Color = isFr and FriendOrange or Color3.fromRGB(240, 245, 255); esp.Name.Text = plr.Name
                    end
                    esp.Role.Visible = State.ESPRole
                    if State.ESPRole then
                        esp.Role.Size = roleSz; esp.Role.Position = Vector2.new(topX, topY - (State.ESPName and (nameH + roleH) or roleH))
                        esp.Role.Color = roleCol; esp.Role.Text = roleName
                    end

                    local tool = char:FindFirstChildOfClass("Tool")
                    local eq0 = tostring(plr:GetAttribute("RREq_weapon_0") or "")
                    local eq1 = tostring(plr:GetAttribute("RREq_weapon_1") or "")
                    local rawWep = (tool and tool.Name) or (eq0 ~= "" and eq0) or eq1
                    local wepCacheKey = rawWep .. "|" .. eq0 .. "|" .. eq1
                    if wepCacheKey ~= esp.LastWepRaw then
                        esp.LastWepRaw = wepCacheKey
                        if rawWep ~= "" then
                            esp.LastWepName, esp.LastWepCol, esp.LastWepVal = GetItemInfo(rawWep)
                            esp.LastWepIcon = GetWeaponIconData(rawWep) or (eq0 ~= "" and GetWeaponIconData(eq0)) or (eq1 ~= "" and GetWeaponIconData(eq1)) or nil
                            if esp.LastWepIcon and esp.WeaponIcon then
                                esp.WeaponIcon.Image = esp.LastWepIcon.sheet
                                esp.WeaponIcon.ImageRectOffset = esp.LastWepIcon.offset
                                esp.WeaponIcon.ImageRectSize = esp.LastWepIcon.size
                            end
                        else
                            esp.LastWepName, esp.LastWepCol, esp.LastWepVal = nil, RarityColors.Common, 0
                            esp.LastWepIcon = nil
                        end
                    end
                    local wepName, wepCol, wepVal = esp.LastWepName, esp.LastWepCol, esp.LastWepVal

                    if isPro and State.ESPWealth then
                        if wealthBudget < 2 and (now - esp.LastWealthT) >= 0.65 then
                            wealthBudget += 1
                            esp.LastWealthT = now
                            local okW, wealth = pcall(GetInventoryWealth, plr, wepVal)
                            if okW and type(wealth) == "number" and wealth ~= esp.LastWealthVal then
                                esp.LastWealthVal = wealth
                                esp.LastWealthStr = FormatMoney(wealth)
                            end
                        end
                        local wealthX = bx + w + 6
                        if w < 28 then
                            local nameHalf = esp.Name.Visible and (#plr.Name * nameSz * 0.30) or 0
                            local roleHalf = esp.Role.Visible and (#roleName * roleSz * 0.30) or 0
                            local distHalf = State.ESPDistance and 16 or 0
                            wealthX = math.max(wealthX, pos.X + math.max(nameHalf, roleHalf, distHalf) + 6)
                        end
                        esp.Wealth.Visible = true; esp.Wealth.Size = subSz
                        esp.Wealth.Position = Vector2.new(wealthX, math.min(topY, by)); esp.Wealth.Color = Color3.fromRGB(130, 240, 155)
                        esp.Wealth.Text = esp.LastWealthStr
                    else
                        esp.Wealth.Visible = false
                    end

                    local botY = by + h + 3
                    esp.Dist.Visible = State.ESPDistance
                    if State.ESPDistance then
                        esp.Dist.Size = subSz; esp.Dist.Position = Vector2.new(pos.X, botY)
                        esp.Dist.Color = Color3.fromRGB(210, 225, 245); esp.Dist.Text = string.format("%.0fm", dist)
                    end
                    local wepY = botY + (State.ESPDistance and subH or 0)
                    esp.Weapon.Visible = State.ESPWeapon and wepName ~= nil
                    if esp.Weapon.Visible then
                        esp.Weapon.Size = subSz; esp.Weapon.Position = Vector2.new(pos.X, wepY)
                        esp.Weapon.Color = wepCol; esp.Weapon.Text = wepName
                    end
                    local nextY = wepY + (esp.Weapon.Visible and (subH + 2) or 0)
                    local showWepIcon = State.ESPWeaponIcon and esp.LastWepIcon ~= nil and esp.WeaponIcon ~= nil
                    if esp.WeaponIcon then
                        if esp.WeaponIcon.Visible ~= showWepIcon then
                            esp.WeaponIcon.Visible = showWepIcon
                        end
                        if showWepIcon then
                            local iconData = esp.LastWepIcon
                            local iconH = math.clamp(math.floor(subSz * 1.85), 14, 28)
                            local iconW = math.floor(iconH * iconData.aspect + 0.5)
                            if iconW > 68 then
                                iconW = 68
                                iconH = math.max(12, math.floor(68 / iconData.aspect + 0.5))
                            end
                            local ix = math.floor(pos.X + 0.5)
                            local iy = math.floor(nextY)
                            if esp.LastIconW ~= iconW or esp.LastIconH ~= iconH then
                                esp.LastIconW, esp.LastIconH = iconW, iconH
                                esp.WeaponIcon.Size = UDim2.fromOffset(iconW, iconH)
                            end
                            if esp.LastIconX ~= ix or esp.LastIconY ~= iy then
                                esp.LastIconX, esp.LastIconY = ix, iy
                                esp.WeaponIcon.Position = UDim2.fromOffset(ix, iy)
                            end
                            if esp.LastIconTint ~= wepCol then
                                esp.LastIconTint = wepCol
                                esp.WeaponIcon.ImageColor3 = wepCol:Lerp(Color3.new(1, 1, 1), 0.25)
                            end
                            nextY = iy + iconH + 2
                        end
                    end

                    -- Reload Indicator + Countdown (RELOAD 1.4s)
                    if State.ESPReload and CombatFX.ProbeReload then
                        if (now - esp.LastReloadCheckT) >= 0.10 then
                            esp.LastReloadCheckT = now
                            pcall(CombatFX.ProbeReload, plr, char, rawWep, tool, esp, hum, now)
                        end
                        local rem = (esp.ReloadEndT or 0) - now
                        if rem > 0.04 then
                            esp.Reload.Visible = true
                            esp.Reload.Size = subSz
                            esp.Reload.Color = Color3.fromRGB(250, 204, 21)
                            esp.Reload.Position = Vector2.new(pos.X, nextY)
                            esp.Reload.Text = string.format("RELOAD %.1fs", math.max(0.1, rem))
                        else
                            esp.Reload.Visible = false
                        end
                    else
                        esp.Reload.Visible = false
                    end

                    if State.ESPHealth and h >= 7 then
                        local hpRatio = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
                        local barOff = (h < 18) and 3 or 5
                        local hpX = bx - barOff
                        local barThick = (h < 18) and 1.2 or 2.0
                        esp.HPBg.Thickness = barThick + 1; esp.HP.Thickness = barThick
                        esp.HPBg.Visible = true; esp.HPBg.From = Vector2.new(hpX, by + h + 1); esp.HPBg.To = Vector2.new(hpX, by - 1)
                        esp.HP.Visible = true; esp.HP.From = Vector2.new(hpX, by + h); esp.HP.To = Vector2.new(hpX, by + h - (h * hpRatio))
                        esp.HP.Color = Color3.fromRGB(80, 235, 130):Lerp(Color3.fromRGB(235, 70, 70), 1 - hpRatio)

                        local ar = tonumber(plr:GetAttribute("RRArmor")) or 0
                        if ar > 0 then
                            local arMax = tonumber(plr:GetAttribute("RRArmorMax")) or 50
                            local arRatio = math.clamp(ar / math.max(arMax, 1), 0, 1)
                            local arX = hpX - barOff
                            esp.ArmorBg.Thickness = barThick + 1; esp.Armor.Thickness = barThick
                            esp.ArmorBg.Visible = true; esp.ArmorBg.From = Vector2.new(arX, by + h + 1); esp.ArmorBg.To = Vector2.new(arX, by - 1)
                            esp.Armor.Visible = true; esp.Armor.From = Vector2.new(arX, by + h); esp.Armor.To = Vector2.new(arX, by + h - (h * arRatio))
                            esp.Armor.Color = Color3.fromRGB(70, 175, 255)
                        else
                            esp.ArmorBg.Visible = false; esp.Armor.Visible = false
                        end
                    else
                        esp.HPBg.Visible = false; esp.HP.Visible = false; esp.ArmorBg.Visible = false; esp.Armor.Visible = false
                    end

                    esp.Tracer.Visible = isPro and State.ESPTracer
                    if esp.Tracer.Visible then
                        esp.Tracer.From = Vector2.new(vpSize.X / 2, vpSize.Y); esp.Tracer.To = Vector2.new(pos.X, by + h); esp.Tracer.Color = col
                    end

                    if State.ESPSkeleton and dist <= 200 and h >= 10 then
                        esp.SkelShown = true
                        local bParts = BoneCache[char]
                        if not bParts then
                            bParts = {}
                            for i, pair in ipairs(R15Bones) do
                                bParts[i] = { char:FindFirstChild(pair[1]), char:FindFirstChild(pair[2]) }
                            end
                            BoneCache[char] = bParts
                        end
                        for i = 1, #R15Bones do
                            local line = esp.Bones[i]
                            local bp = bParts[i]
                            local p1, p2 = bp[1], bp[2]
                            if p1 and p2 and p1.Parent and p2.Parent then
                                local v1, s1 = Camera:WorldToViewportPoint(p1.Position); local v2, s2 = Camera:WorldToViewportPoint(p2.Position)
                                if s1 and s2 then line.Visible = true; line.From = Vector2.new(v1.X, v1.Y); line.To = Vector2.new(v2.X, v2.Y); line.Color = col
                                else line.Visible = false end
                            else line.Visible = false end
                        end
                    elseif esp.SkelShown then
                        esp.SkelShown = false
                        for _, l in ipairs(esp.Bones) do l.Visible = false end
                    end
                else
                    HideESP(esp, plr)
                end

                if isPro and State.ESPChams and dist <= math.min(State.ESPMaxDist, 280) and chamsCount < 14 then
                    chamsCount += 1
                    if not Highlights[plr] or Highlights[plr].Parent ~= char then
                        if Highlights[plr] then Highlights[plr]:Destroy() end
                        local chCol = col
                        if not chCol then local _, rc = GetRoleInfo(plr); chCol = rc or Color3.fromRGB(29, 185, 84) end
                        local hl = Instance.new("Highlight"); hl.FillColor = chCol; hl.FillTransparency = 0.55; hl.OutlineColor = Color3.fromRGB(255, 255, 255); hl.OutlineTransparency = 0.2; hl.Parent = char; Highlights[plr] = hl
                    end
                elseif Highlights[plr] then
                    Highlights[plr]:Destroy(); Highlights[plr] = nil
                end
            else
                HideESP(esp, plr)
                if Highlights[plr] then Highlights[plr]:Destroy(); Highlights[plr] = nil end
            end
            end)
            if not okPlr then
                HideESP(esp, plr)
            end
        end
    end

    -- Death Bags ESP (Police / Robber / Civilian role detection + dense slots)
    if State.ESPEnabled and isPro and State.ESPDeathBags then
        pcall(function()
            local bags = ScanDeathBags()
            local drawIdx = 0
            for i = 1, #bags do
                local b = bags[i]
                if b.inst and b.inst.Parent and b.part and b.part.Parent then
                    local dist = (camPos - b.part.Position).Magnitude
                    if dist <= State.ESPMaxDist then
                        local pos, on = Camera:WorldToViewportPoint(b.part.Position)
                        if on and pos.Z > 0 then
                            drawIdx += 1
                            local d = BagDrawings[drawIdx]
                            if not d then
                                d = NewText(11, true)
                                BagDrawings[drawIdx] = d
                            end
                            local dScale = math.clamp(1 - math.max(dist - 40, 0) / 260, 0.55, 1.0)
                            d.Size = math.max(8, math.floor(12 * dScale + 0.5))
                            d.Color = b.col or Color3.fromRGB(215, 130, 255)
                            d.Visible = true
                            d.Position = Vector2.new(pos.X, pos.Y)
                            local tag = b.label or "DEATH BAG"
                            if b.ownerName and dist <= 200 then
                                d.Text = string.format("[%s | %s] %.0fm", tag, b.ownerName, dist)
                            elseif dist > 200 then
                                d.Text = string.format("%s %.0fm", tag, dist)
                            else
                                d.Text = string.format("[%s] %.0fm", tag, dist)
                            end
                            if drawIdx >= 60 then break end
                        end
                    end
                end
            end
            for j = drawIdx + 1, #BagDrawings do
                BagDrawings[j].Visible = false
            end
        end)
    else
        for _, d in pairs(BagDrawings) do d.Visible = false end
    end

    -- Dropped Loot & Cargo ESP (strictly dense slots + rarity color + cash value + distance scaling)
    if State.ESPEnabled and isPro and State.ESPDroppedLoot then
        pcall(function()
            local drops = ScanDroppedLoot()
            local drawIdx = 0
            for i = 1, #drops do
                local item = drops[i]
                if item.inst and item.inst.Parent and item.part and item.part.Parent then
                    local dist = (camPos - item.part.Position).Magnitude
                    if dist <= State.ESPMaxDist then
                        local pos, on = Camera:WorldToViewportPoint(item.part.Position)
                        if on and pos.Z > 0 then
                            drawIdx += 1
                            local d = DropDrawings[drawIdx]
                            if not d then
                                d = NewText(11, true)
                                DropDrawings[drawIdx] = d
                            end
                            local dScale = math.clamp(1 - math.max(dist - 40, 0) / 260, 0.52, 1.0)
                            d.Size = math.max(8, math.floor(12 * dScale + 0.5))
                            d.Visible = true
                            d.Color = item.col
                            d.Position = Vector2.new(pos.X, pos.Y)
                            local valStr = (item.val and item.val > 0) and (" (" .. FormatMoney(item.val) .. ")") or ""
                            if dist > 220 then
                                d.Text = string.format("%s%s %.0fm", item.text, valStr, dist)
                            else
                                d.Text = string.format("[%s%s] %.0fm", item.text, valStr, dist)
                            end
                            if drawIdx >= 60 then break end
                        end
                    end
                end
            end
            for j = drawIdx + 1, #DropDrawings do
                DropDrawings[j].Visible = false
            end
        end)
    else
        for _, d in pairs(DropDrawings) do d.Visible = false end
    end
end)

--// Combat Audio (Guaranteed Built-in + RobRush Harvest), Hitmarker, Reload Tracker & Upgraded 3D Kill Effects
do
    local ContentProvider = game:GetService("ContentProvider")
    local StarterPack = game:GetService("StarterPack")

    -- Built-in Roblox local client assets (never 403) + ClickSound (6895079853, verified in-game) + DSP shaping
    local SafeShotFallback = "rbxassetid://6895079853"
    local SafeHitFallback  = "rbxassetid://6895079853"
    local BuiltinProbePaths = {
        shot = {
            "rbxasset://sounds/paintball.wav",
            "rbxasset://sounds/Rocket shot.wav",
            "rbxasset://sounds/Launching rocket.wav",
            "rbxasset://sounds/collide.wav",
            "rbxasset://sounds/Snap.wav",
            "rbxassetid://6895079853",
        },
        hit = {
            "rbxasset://sounds/electronicpingshort.wav",
            "rbxasset://sounds/switch.wav",
            "rbxasset://sounds/shortspring.wav",
            "rbxasset://sounds/button.wav",
            "rbxasset://sounds/Snap.wav",
            "rbxassetid://6895079853",
        },
    }

    local ShotPresets = {
        { name = "Heavy AWP",     id = "rbxasset://sounds/paintball.wav",           pitch = 0.62, dist = 0.48, eqLow = 6,  eqMid = 2,  eqHigh = 2,  reverb = -10, boost = 1.25 },
        { name = "Silenced USP",  id = "rbxasset://sounds/switch.wav",              pitch = 1.38, dist = 0.22, eqLow = -6, eqMid = 4,  eqHigh = 6,  reverb = -18, boost = 1.15 },
        { name = "Deagle Crack",  id = "rbxasset://sounds/paintball.wav",           pitch = 0.88, dist = 0.60, eqLow = 4,  eqMid = 5,  eqHigh = 4,  reverb = -8,  boost = 1.30 },
        { name = "Hyper Laser",   id = "rbxasset://sounds/electronicpingshort.wav", pitch = 1.45, dist = 0.30, eqLow = -4, eqMid = 3,  eqHigh = 8,  reverb = -12, boost = 1.10 },
        { name = "Tactical Snap", id = "rbxasset://sounds/Snap.wav",                pitch = 1.15, dist = 0.35, eqLow = 2,  eqMid = 4,  eqHigh = 5,  reverb = -15, boost = 1.20 },
        { name = "Soft Click",    id = "rbxassetid://6895079853",                   pitch = 0.85, dist = 0.15, eqLow = 0,  eqMid = 2,  eqHigh = 3,  reverb = -22, boost = 1.00 },
    }
    local HitPresets = {
        { name = "Skeet (CS)",   id = "rbxasset://sounds/electronicpingshort.wav", pitch = 1.25, hsPitch = 1.65, dist = 0.08, boost = 1.15 },
        { name = "Neverlose",    id = "rbxassetid://6895079853",                   pitch = 1.35, hsPitch = 1.85, dist = 0.10, boost = 1.15 },
        { name = "COD Marker",   id = "rbxasset://sounds/switch.wav",              pitch = 1.55, hsPitch = 2.05, dist = 0.30, boost = 1.25 },
        { name = "Rust Crunch",  id = "rbxasset://sounds/paintball.wav",           pitch = 1.65, hsPitch = 2.15, dist = 0.45, boost = 1.25 },
        { name = "Crystal Bell", id = "rbxasset://sounds/electronicpingshort.wav", pitch = 1.75, hsPitch = 2.25, dist = 0.00, boost = 1.10 },
        { name = "Tap Ding",     id = "rbxassetid://6895079853",                   pitch = 1.60, hsPitch = 2.15, dist = 0.05, boost = 1.10 },
    }
    local KillEffectInfo = {
        { name = "Yildirim",      sub = "Elektrik",  col = Color3.fromRGB(56, 189, 248) },
        { name = "Ruh Yukselisi", sub = "Yesil Halo",col = Color3.fromRGB(29, 185, 84)  },
        { name = "Kara Delik",    sub = "Mor Void",  col = Color3.fromRGB(168, 85, 247) },
        { name = "Havai Fisek",   sub = "Renkli",    col = Color3.fromRGB(245, 158, 11) },
        { name = "Buz Patlamasi", sub = "Kristal",   col = Color3.fromRGB(103, 232, 249)},
        { name = "Kan Patlamasi", sub = "Kirmizi",   col = Color3.fromRGB(239, 68, 68)  },
    }
    CombatFX.ShotPresets = ShotPresets
    CombatFX.HitPresets = HitPresets
    CombatFX.KillEffectInfo = KillEffectInfo

    local ValidCache = {}
    local function BuildVoicePool(n, withDsp)
        local p = {}
        for i = 1, n do
            local s = Instance.new("Sound")
            s.Name = "PanpaSFX_" .. tostring(i)
            s.SoundId = "rbxassetid://6895079853"
            s.Looped = false
            s.RollOffMaxDistance = 0
            s.Parent = SoundService
            local distFx, eqFx, revFx
            if withDsp then
                distFx = Instance.new("DistortionSoundEffect", s); distFx.Level = 0.25
                eqFx = Instance.new("EqualizerSoundEffect", s)
                revFx = Instance.new("ReverbSoundEffect", s); revFx.DryLevel = 0; revFx.WetLevel = -14; revFx.DecayTime = 0.4
            end
            p[i] = { snd = s, dist = distFx, eq = eqFx, rev = revFx }
        end
        return p
    end
    local ShotPool = BuildVoicePool(5, true)
    local HitPool = BuildVoicePool(5, true)
    local ShotCursor, HitCursor = 0, 0

    -- Fast non-blocking SFX validation & lightweight RobRushWeapons scan (zero startup ESP freeze)
    local ReloadAnimIds, WeaponReloadDur = {}, {}
    task.spawn(function()
        task.wait(0.25)
        local function testSoundId(cid)
            if not cid or cid == "" or ValidCache[cid] ~= nil then return ValidCache[cid] end
            if string.sub(cid, 1, 10) == "rbxasset://" then
                ValidCache[cid] = true
                return true
            end
            local probe = Instance.new("Sound")
            probe.SoundId = cid; probe.Volume = 0; probe.Parent = SoundService
            local failed = false
            pcall(function()
                ContentProvider:PreloadAsync({ probe }, function(_, st)
                    if st == Enum.AssetFetchStatus.Failure then failed = true end
                end)
            end)
            local ok = (not failed) and probe.IsLoaded and probe.TimeLength > 0.005
            ValidCache[cid] = ok
            pcall(function() probe:Destroy() end)
            return ok
        end

        testSoundId("rbxassetid://6895079853")

        -- Scan ONLY RobRushWeapons & direct SoundService children (never all of ReplicatedStorage)
        local discShot, discHit = {}, {}
        if WeaponsFolder then
            local descs = WeaponsFolder:GetDescendants()
            for i = 1, #descs do
                local d = descs[i]
                if d:IsA("Animation") then
                    local ln = string.lower(d.Name .. " " .. (d.Parent and d.Parent.Name or ""))
                    if string.find(ln, "reload", 1, true) or string.find(ln, "mag", 1, true) then
                        if d.AnimationId ~= "" then ReloadAnimIds[d.AnimationId] = true end
                    end
                elseif d:IsA("Sound") and d.SoundId ~= "" then
                    local ln = string.lower(d.Name .. " " .. (d.Parent and d.Parent.Name or ""))
                    if #discShot < 3 and (string.find(ln, "fire", 1, true) or string.find(ln, "shoot", 1, true) or string.find(ln, "shot", 1, true)) then
                        if d.TimeLength > 0 or testSoundId(d.SoundId) then table.insert(discShot, d.SoundId) end
                    elseif #discHit < 2 and (string.find(ln, "hit", 1, true) or string.find(ln, "head", 1, true) or string.find(ln, "marker", 1, true)) then
                        if d.TimeLength > 0 or testSoundId(d.SoundId) then table.insert(discHit, d.SoundId) end
                    end
                elseif d:IsA("ModuleScript") then
                    pcall(function()
                        local m = require(d)
                        if type(m) == "table" then
                            for k, v in pairs(m) do
                                if type(v) == "table" then
                                    local rt = tonumber(v.reloadTime or v.ReloadTime or v.reload or v.ReloadDuration)
                                    if rt and rt > 0.1 and rt < 15 then WeaponReloadDur[NormKey(tostring(k))] = rt end
                                end
                            end
                        end
                    end)
                end
                if i % 100 == 0 then task.wait() end
            end
        end
        if discShot[1] then
            ShotPresets[1].id = discShot[1]; ShotPresets[1].pitch = 1.00; ShotPresets[1].dist = 0.10
            if discShot[2] then ShotPresets[3].id = discShot[2]; ShotPresets[3].pitch = 1.02; ShotPresets[3].dist = 0.08 end
        end
        if discHit[1] then
            HitPresets[1].id = discHit[1]; HitPresets[1].pitch = 1.00; HitPresets[1].hsPitch = 1.32; HitPresets[1].dist = 0.00
        end
    end)

    local function PlayVoice(pool, cursorVal, preset, vol, speed)
        local nxt = (cursorVal % #pool) + 1
        local slot = pool[nxt]
        local s = slot and slot.snd
        if not s or not s.Parent then return nxt end
        local useId = preset.id
        if ValidCache[useId] == false or not useId or useId == "" then
            useId = (pool == ShotPool) and SafeShotFallback or SafeHitFallback
        end
        if s.SoundId ~= useId then s.SoundId = useId end
        if slot.dist then slot.dist.Level = preset.dist or 0.15 end
        if slot.eq then
            slot.eq.LowGain = preset.eqLow or 0
            slot.eq.MidGain = preset.eqMid or 2
            slot.eq.HighGain = preset.eqHigh or 3
        end
        if slot.rev then slot.rev.WetLevel = preset.reverb or -18 end
        s.Volume = math.clamp(vol or 0.85, 0.05, 3)
        s.PlaybackSpeed = math.clamp(speed or 1, 0.35, 2.5)
        s.TimePosition = 0
        local okPlay = pcall(function() s:Play() end)
        if not okPlay then
            pcall(function() SoundService:PlayLocalSound(s) end)
        end
        return nxt
    end

    local LastShotSoundT = 0
    CombatFX.PlayShot = function(force)
        if not State.ShotSoundEnabled and not force then return end
        local now = os.clock()
        if (not force) and (now - LastShotSoundT) < 0.032 then return end
        LastShotSoundT = now
        local preset = ShotPresets[State.ShotSoundIdx] or ShotPresets[1]
        local jit = 0.97 + math.random() * 0.06
        ShotCursor = PlayVoice(ShotPool, ShotCursor, preset, (State.ShotSoundVol or 0.75) * (preset.boost or 1), preset.pitch * jit)
    end

    CombatFX.PlayHit = function(isHS)
        local preset = HitPresets[State.HitSoundIdx] or HitPresets[1]
        local spd = isHS and preset.hsPitch or preset.pitch
        HitCursor = PlayVoice(HitPool, HitCursor, preset, (State.HitSoundVol or 0.85) * (preset.boost or 1) * (isHS and 1.15 or 1.0), spd)
    end

    -- Reload Tracker (Remote/Namecall + Attributes + Replicated Humanoid/Animator Tracks + Sound)
    local ReloadByChar = setmetatable({}, { __mode = "k" })
    local function GetWepReloadSec(rawWep, tool)
        local tr = tool and tonumber(tool:GetAttribute("ReloadTime") or tool:GetAttribute("RRReloadTime"))
        if tr and tr > 0.1 and tr < 15 then return tr end
        if rawWep and rawWep ~= "" then
            local k = NormKey(string.match(tostring(rawWep), "^([^%*]+)") or tostring(rawWep))
            if WeaponReloadDur[k] then return WeaponReloadDur[k] end
        end
        return 1.85
    end
    CombatFX.MarkReload = function(char, dur, rawWep, tool)
        if not char then return end
        local d = tonumber(dur) or GetWepReloadSec(rawWep, tool)
        ReloadByChar[char] = os.clock() + math.clamp(d, 0.3, 12)
    end
    CombatFX.ProbeReload = function(plr, char, rawWep, tool, esp, hum, now)
        local bestEnd = ReloadByChar[char] or 0
        if bestEnd <= now then ReloadByChar[char] = nil; bestEnd = 0 end

        -- 1) Character / Player / Tool attributes
        local attrEnd = tonumber(char:GetAttribute("RRReloadEnd") or char:GetAttribute("ReloadEnd") or plr:GetAttribute("RRReloadEnd") or (tool and tool:GetAttribute("ReloadEnd")))
        if attrEnd and attrEnd > now and attrEnd < (now + 15) then
            bestEnd = math.max(bestEnd, attrEnd)
        elseif char:GetAttribute("RRReloading") == true or char:GetAttribute("Reloading") == true or plr:GetAttribute("RRReloading") == true or (tool and (tool:GetAttribute("Reloading") == true or tool:GetAttribute("RRReloading") == true)) then
            local d = GetWepReloadSec(rawWep, tool)
            if bestEnd <= now then
                bestEnd = now + d
                ReloadByChar[char] = bestEnd
            end
        end

        -- 2) Replicated AnimationTrack on Animator / Humanoid (gives exact Length - TimePosition!)
        if hum then
            local anim = esp.Anim
            if not anim or anim.Parent ~= hum then
                anim = hum:FindFirstChildOfClass("Animator")
                esp.Anim = anim
            end
            local playerObj = anim or hum
            local okTracks, tracks = pcall(function() return playerObj:GetPlayingAnimationTracks() end)
            if okTracks and type(tracks) == "table" then
                for _, tr in ipairs(tracks) do
                    if tr.IsPlaying and tr.Length > 0.25 and tr.Length < 12 then
                        local aid = tr.Animation and tr.Animation.AnimationId or ""
                        local tn = string.lower(tr.Name or "")
                        if ReloadAnimIds[aid] or string.find(tn, "reload", 1, true) or string.find(tn, "mag", 1, true) or string.find(tn, "chamber", 1, true) then
                            local rem = (tr.Length - tr.TimePosition) / math.max(math.abs(tr.Speed), 0.2)
                            if rem > 0.04 and rem < 12 then
                                bestEnd = math.max(bestEnd, now + rem)
                            end
                        end
                    end
                end
            end
        end

        -- 3) Replicated Tool Sound (cached per tool so no GetDescendants() in render loop)
        if bestEnd <= now and tool then
            if esp.CachedTool ~= tool then
                esp.CachedTool = tool
                local list = {}
                for _, ch in ipairs(tool:GetChildren()) do
                    if ch:IsA("Sound") then
                        local sn = string.lower(ch.Name)
                        if string.find(sn, "reload", 1, true) or string.find(sn, "mag", 1, true) or string.find(sn, "rack", 1, true) then
                            table.insert(list, ch)
                        end
                    end
                end
                local handle = tool:FindFirstChild("Handle")
                if handle then
                    for _, ch in ipairs(handle:GetChildren()) do
                        if ch:IsA("Sound") then
                            local sn = string.lower(ch.Name)
                            if string.find(sn, "reload", 1, true) or string.find(sn, "mag", 1, true) or string.find(sn, "rack", 1, true) then
                                table.insert(list, ch)
                            end
                        end
                    end
                end
                esp.CachedToolSounds = list
            end
            if esp.CachedToolSounds then
                for _, ch in ipairs(esp.CachedToolSounds) do
                    if ch and ch.Parent and ch.IsPlaying and ch.TimeLength > 0.2 then
                        local rem = (ch.TimeLength - ch.TimePosition) / math.max(ch.PlaybackSpeed, 0.2)
                        if rem > 0.04 and rem < 12 then
                            bestEnd = math.max(bestEnd, now + rem)
                        end
                    end
                end
            end
        end

        esp.ReloadEndT = bestEnd
    end

    -- Visual Center Hitmarker (4 diagonal Drawing lines)
    local HM_Lines = {}
    for i = 1, 4 do
        local l = Drawing.new("Line"); l.Thickness = 2; l.Visible = false
        table.insert(Drawings, l)
        HM_Lines[i] = l
    end
    local HM_EndT, HM_Dur, HM_IsHS = 0, 0.16, false

    CombatFX.TriggerHitmarker = function(isHS)
        HM_IsHS = isHS == true
        HM_Dur = HM_IsHS and 0.24 or 0.16
        HM_EndT = os.clock() + HM_Dur
    end

    -- Backup Damage/Kill Monitor (catches hits/kills even if CombatRemote event shape differs)
    local WatchedTargets = {}
    local LastRemoteHitT = 0
    CombatFX.WatchTarget = function(plr)
        if not plr or plr == LocalPlayer or not plr.Character then return end
        local hum = plr.Character:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        local cur = WatchedTargets[plr]
        if cur and cur.char == plr.Character then
            cur.untilT = os.clock() + 0.75
        else
            WatchedTargets[plr] = { char = plr.Character, hp = hum.Health, untilT = os.clock() + 0.75, killed = false }
        end
    end

    CombatFX.TickHitmarker = function(now)
        if not State.Unlocked or not State.HitmarkerEnabled or now >= HM_EndT or not Camera then
            if HM_Lines[1].Visible then
                for i = 1, 4 do HM_Lines[i].Visible = false end
            end
        else
            local frac = math.clamp((HM_EndT - now) / HM_Dur, 0, 1)
            local cx, cy = Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y * 0.5
            local inner = (HM_IsHS and 5 or 4) + (1 - frac) * 3
            local outer = inner + (HM_IsHS and 9 or 7)
            local col = HM_IsHS and Color3.fromRGB(255, 70, 85) or Color3.fromRGB(240, 250, 245)
            local thick = HM_IsHS and 2.4 or 1.8
            local signs = { {-1, -1}, {1, -1}, {-1, 1}, {1, 1} }
            for i = 1, 4 do
                local sx, sy = signs[i][1], signs[i][2]
                local l = HM_Lines[i]
                l.From = Vector2.new(cx + sx * inner, cy + sy * inner)
                l.To = Vector2.new(cx + sx * outer, cy + sy * outer)
                l.Color = col; l.Thickness = thick; l.Transparency = frac; l.Visible = true
            end
        end

        if next(WatchedTargets) ~= nil then
            for plr, st in pairs(WatchedTargets) do
                local ch = st.char
                if now > st.untilT or not ch or not ch.Parent then
                    WatchedTargets[plr] = nil
                else
                    local hum = ch:FindFirstChildOfClass("Humanoid")
                    local rrSt = ch:GetAttribute("RRState")
                    local isDown = (rrSt == "Knocked" or rrSt == "Dead" or rrSt == "KO" or ch:GetAttribute("Downed") or (hum and hum.Health <= 0))
                    if hum and hum.Health < (st.hp - 0.5) then
                        st.hp = hum.Health
                        if (now - LastRemoteHitT) > 0.12 then
                            if State.HitSoundEnabled then CombatFX.PlayHit(false) end
                            if State.HitmarkerEnabled then CombatFX.TriggerHitmarker(false) end
                        end
                    end
                    if isDown and not st.killed then
                        st.killed = true
                        if State.KillEffectEnabled then
                            local hrp = ch:FindFirstChild("HumanoidRootPart")
                            if hrp then CombatFX.TryKill(ch, hrp.Position) end
                        end
                        WatchedTargets[plr] = nil
                    end
                end
            end
        end
    end

    -- 3D Client-Side Kill Effects (Upgraded 6 Cinematic Presets)
    local VfxFolder = Workspace:FindFirstChild("_PanpaKillVFX")
    if not VfxFolder then
        VfxFolder = Instance.new("Folder"); VfxFolder.Name = "_PanpaKillVFX"; VfxFolder.Parent = Workspace
    end
    local function MakeVfxPart(shape, size, cf, col, mat, trans)
        local p = Instance.new("Part")
        p.Shape = shape or Enum.PartType.Block
        p.Anchored = true; p.CanCollide = false; p.CanQuery = false; p.CanTouch = false; p.CastShadow = false
        p.Material = mat or Enum.Material.Neon
        p.Color = col; p.Size = size; p.CFrame = cf; p.Transparency = trans or 0.08
        p.Parent = VfxFolder
        return p
    end
    local function FlashLight(pos, col, range, dur)
        local l = Instance.new("PointLight", MakeVfxPart(Enum.PartType.Ball, Vector3.new(0.2, 0.2, 0.2), CFrame.new(pos), col, Enum.Material.Neon, 1))
        l.Color = col; l.Range = range or 24; l.Brightness = 4
        TweenService:Create(l, TweenInfo.new(dur or 0.45), { Brightness = 0, Range = 2 }):Play()
        return l.Parent
    end
    local function TwPart(p, dur, style, props, cb)
        local tw = TweenService:Create(p, TweenInfo.new(dur, style or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props)
        tw:Play()
        if cb then tw.Completed:Connect(cb) end
        return tw
    end

    local LastKillByChar = setmetatable({}, { __mode = "k" })
    CombatFX.SpawnKillEffect = function(pos, idxOverride)
        if typeof(pos) ~= "Vector3" then return end
        if not VfxFolder or not VfxFolder.Parent then
            VfxFolder = Instance.new("Folder"); VfxFolder.Name = "_PanpaKillVFX"; VfxFolder.Parent = Workspace
        end
        local idx = idxOverride or State.KillEffectIdx or 1
        local cleanupList = {}
        local function track(inst) table.insert(cleanupList, inst); return inst end

        if idx == 1 then -- Yildirim (Layered Electric Lightning + Shock Rings + Sparks)
            track(FlashLight(pos, Color3.fromRGB(56, 189, 248), 32, 0.48))
            local cur = pos + Vector3.new(0, 34, 0)
            for s = 1, 6 do
                local nxt = (s == 6) and (pos - Vector3.new(0, 1.5, 0)) or (cur:Lerp(pos, 0.26) + Vector3.new((math.random() - 0.5) * 4.8, 0, (math.random() - 0.5) * 4.8))
                local dist = (nxt - cur).Magnitude
                local cf = CFrame.lookAt((cur + nxt) * 0.5, nxt)
                local glow = track(MakeVfxPart(Enum.PartType.Block, Vector3.new(0.9, 0.9, dist), cf, Color3.fromRGB(56, 189, 248), Enum.Material.Neon, 0.45))
                local core = track(MakeVfxPart(Enum.PartType.Block, Vector3.new(0.28, 0.28, dist), cf, Color3.fromRGB(240, 249, 255), Enum.Material.Neon, 0))
                TwPart(glow, 0.48, Enum.EasingStyle.Quad, { Size = Vector3.new(0.05, 0.05, dist), Transparency = 1 })
                TwPart(core, 0.40, Enum.EasingStyle.Quad, { Size = Vector3.new(0.02, 0.02, dist), Transparency = 1 })
                cur = nxt
            end
            for r = 1, 2 do
                local ring = track(MakeVfxPart(Enum.PartType.Cylinder, Vector3.new(0.22, 1.4, 1.4), CFrame.new(pos - Vector3.new(0, 1.6, 0)) * CFrame.Angles(0, 0, math.rad(90)), (r == 1) and Color3.fromRGB(56, 189, 248) or Color3.fromRGB(224, 242, 254), Enum.Material.Neon, 0.08))
                TwPart(ring, 0.42 + r * 0.14, Enum.EasingStyle.Quart, { Size = Vector3.new(0.06, 10 + r * 4, 10 + r * 4), Transparency = 1 })
            end
            for i = 1, 10 do
                local ang = (i / 10) * math.pi * 2
                local sp = track(MakeVfxPart(Enum.PartType.Block, Vector3.new(0.22, 0.22, 1.1), CFrame.lookAt(pos, pos + Vector3.new(math.cos(ang), 0.7, math.sin(ang))), Color3.fromRGB(186, 230, 253), Enum.Material.Neon, 0))
                TwPart(sp, 0.55, Enum.EasingStyle.Quad, { Position = pos + Vector3.new(math.cos(ang) * 6.5, math.random(3, 8), math.sin(ang) * 6.5), Size = Vector3.new(0.04, 0.04, 0.2), Transparency = 1 })
            end
        elseif idx == 2 then -- Ruh Yukselisi (Sky Pillar Beam + Rising Core + Spiraling Wisps)
            track(FlashLight(pos + Vector3.new(0, 3, 0), Color3.fromRGB(29, 185, 84), 26, 0.85))
            local beam = track(MakeVfxPart(Enum.PartType.Cylinder, Vector3.new(26, 1.8, 1.8), CFrame.new(pos + Vector3.new(0, 11, 0)) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(29, 185, 84), Enum.Material.Neon, 0.55))
            TwPart(beam, 0.90, Enum.EasingStyle.Quart, { Size = Vector3.new(28, 0.15, 0.15), Transparency = 1 })
            local orb = track(MakeVfxPart(Enum.PartType.Ball, Vector3.new(1.8, 1.8, 1.8), CFrame.new(pos), Color3.fromRGB(110, 231, 183), Enum.Material.Neon, 0.02))
            TwPart(orb, 0.98, Enum.EasingStyle.Sine, { Position = pos + Vector3.new(0, 14, 0), Size = Vector3.new(0.25, 0.25, 0.25), Transparency = 1 })
            local halo = track(MakeVfxPart(Enum.PartType.Cylinder, Vector3.new(0.18, 2.2, 2.2), CFrame.new(pos - Vector3.new(0, 1.2, 0)) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(29, 185, 84), Enum.Material.Neon, 0.1))
            TwPart(halo, 0.88, Enum.EasingStyle.Quart, { Position = pos + Vector3.new(0, 10, 0), Size = Vector3.new(0.06, 9.5, 9.5), Transparency = 1 })
            for i = 1, 7 do
                local ang = (i / 7) * math.pi * 2
                local w = track(MakeVfxPart(Enum.PartType.Ball, Vector3.new(0.55, 0.55, 0.55), CFrame.new(pos + Vector3.new(math.cos(ang) * 2.2, 0, math.sin(ang) * 2.2)), Color3.fromRGB(167, 243, 208), Enum.Material.Neon, 0.05))
                TwPart(w, 0.95, Enum.EasingStyle.Quad, { Position = pos + Vector3.new(math.cos(ang + 3.0) * 0.4, 12 + i * 0.6, math.sin(ang + 3.0) * 0.4), Size = Vector3.new(0.1, 0.1, 0.1), Transparency = 1 })
            end
        elseif idx == 3 then -- Kara Delik (Dual Tilted Accretion Rings + Singularity Implosion + Shockwave)
            track(FlashLight(pos, Color3.fromRGB(168, 85, 247), 28, 0.78))
            local core = track(MakeVfxPart(Enum.PartType.Ball, Vector3.new(0.6, 0.6, 0.6), CFrame.new(pos), Color3.fromRGB(6, 6, 10), Enum.Material.SmoothPlastic, 0))
            local aura = track(MakeVfxPart(Enum.PartType.Ball, Vector3.new(1.0, 1.0, 1.0), CFrame.new(pos), Color3.fromRGB(147, 51, 234), Enum.Material.Neon, 0.6))
            TwPart(core, 0.42, Enum.EasingStyle.Back, { Size = Vector3.new(4.2, 4.2, 4.2) }, function()
                if core.Parent then TwPart(core, 0.28, Enum.EasingStyle.Quad, { Size = Vector3.new(0.1, 0.1, 0.1), Transparency = 1 }) end
            end)
            TwPart(aura, 0.45, Enum.EasingStyle.Back, { Size = Vector3.new(4.8, 4.8, 4.8) }, function()
                if aura.Parent then TwPart(aura, 0.32, Enum.EasingStyle.Quart, { Size = Vector3.new(11, 11, 11), Transparency = 1 }) end
            end)
            local disc1 = track(MakeVfxPart(Enum.PartType.Cylinder, Vector3.new(0.20, 1.5, 1.5), CFrame.new(pos) * CFrame.Angles(math.rad(22), 0, math.rad(90)), Color3.fromRGB(168, 85, 247), Enum.Material.Neon, 0.08))
            local disc2 = track(MakeVfxPart(Enum.PartType.Cylinder, Vector3.new(0.14, 1.2, 1.2), CFrame.new(pos) * CFrame.Angles(math.rad(-25), 0, math.rad(72)), Color3.fromRGB(216, 180, 254), Enum.Material.Neon, 0.2))
            TwPart(disc1, 0.78, Enum.EasingStyle.Quad, { Size = Vector3.new(0.06, 11, 11), Transparency = 1 })
            TwPart(disc2, 0.72, Enum.EasingStyle.Quad, { Size = Vector3.new(0.05, 8.5, 8.5), Transparency = 1 })
            for i = 1, 12 do
                local ang = (i / 12) * math.pi * 2
                local sp = track(MakeVfxPart(Enum.PartType.Block, Vector3.new(0.30, 0.30, 1.1), CFrame.lookAt(pos + Vector3.new(math.cos(ang) * 8.5, math.random(-2, 4), math.sin(ang) * 8.5), pos), Color3.fromRGB(233, 213, 255), Enum.Material.Neon, 0.05))
                TwPart(sp, 0.52, Enum.EasingStyle.Quad, { Position = pos, Size = Vector3.new(0.05, 0.05, 0.15), Transparency = 1 })
            end
        elseif idx == 4 then -- Havai Fisek (Dual Burst + Rocket Trail + 18 Multi-Color Comets)
            local cols = { Color3.fromRGB(251, 191, 36), Color3.fromRGB(244, 114, 182), Color3.fromRGB(34, 211, 238), Color3.fromRGB(74, 222, 128), Color3.fromRGB(192, 132, 252) }
            local apex = pos + Vector3.new(0, 5.5, 0)
            track(FlashLight(apex, Color3.fromRGB(254, 240, 138), 32, 0.55))
            local streak = track(MakeVfxPart(Enum.PartType.Block, Vector3.new(0.28, 5.5, 0.28), CFrame.new(pos + Vector3.new(0, 2.7, 0)), Color3.fromRGB(253, 224, 71), Enum.Material.Neon, 0.15))
            TwPart(streak, 0.35, Enum.EasingStyle.Quad, { Size = Vector3.new(0.05, 5.5, 0.05), Transparency = 1 })
            local flash = track(MakeVfxPart(Enum.PartType.Ball, Vector3.new(3.2, 3.2, 3.2), CFrame.new(apex), Color3.fromRGB(254, 249, 195), Enum.Material.Neon, 0.05))
            TwPart(flash, 0.38, Enum.EasingStyle.Quad, { Size = Vector3.new(0.1, 0.1, 0.1), Transparency = 1 })
            for i = 1, 18 do
                local dir = Vector3.new(math.random(-100, 100), math.random(-35, 100), math.random(-100, 100))
                if dir.Magnitude < 1 then dir = Vector3.new(0, 1, 0) end
                dir = dir.Unit
                local ray = track(MakeVfxPart(Enum.PartType.Block, Vector3.new(0.28, 0.28, 1.5), CFrame.lookAt(apex, apex + dir), cols[((i - 1) % #cols) + 1], Enum.Material.Neon, 0))
                TwPart(ray, 0.80, Enum.EasingStyle.Quad, { Position = apex + dir * 9.5 - Vector3.new(0, 3.2, 0), Size = Vector3.new(0.06, 0.06, 0.35), Transparency = 1 })
            end
        elseif idx == 5 then -- Buz Patlamasi (Frost Dome + 8 Tall Crystal Spires + Ice Ring)
            track(FlashLight(pos, Color3.fromRGB(103, 232, 249), 26, 0.65))
            local dome = track(MakeVfxPart(Enum.PartType.Ball, Vector3.new(1.2, 1.2, 1.2), CFrame.new(pos), Color3.fromRGB(186, 230, 253), Enum.Material.Neon, 0.45))
            TwPart(dome, 0.48, Enum.EasingStyle.Quart, { Size = Vector3.new(8.5, 8.5, 8.5), Transparency = 1 })
            for i = 1, 8 do
                local ang = (i / 8) * math.pi * 2
                local spike = track(MakeVfxPart(Enum.PartType.Wedge, Vector3.new(0.85, 5.2, 1.1), CFrame.new(pos + Vector3.new(math.cos(ang) * 1.8, -0.2, math.sin(ang) * 1.8)) * CFrame.Angles(0, -ang, math.rad(16)), (i % 2 == 0) and Color3.fromRGB(103, 232, 249) or Color3.fromRGB(224, 242, 254), Enum.Material.Glass, 0.1))
                TwPart(spike, 0.85, Enum.EasingStyle.Back, { Position = pos + Vector3.new(math.cos(ang) * 4.5, -1.6, math.sin(ang) * 4.5), Size = Vector3.new(0.2, 0.6, 0.2), Transparency = 1 })
            end
            local ring = track(MakeVfxPart(Enum.PartType.Cylinder, Vector3.new(0.18, 1.8, 1.8), CFrame.new(pos - Vector3.new(0, 1.5, 0)) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(186, 230, 253), Enum.Material.Neon, 0.1))
            TwPart(ring, 0.68, Enum.EasingStyle.Quart, { Size = Vector3.new(0.06, 12.5, 12.5), Transparency = 1 })
        else -- Kan Patlamasi (Crimson Shock Rings + Flash + 16 Blood Droplets)
            track(FlashLight(pos, Color3.fromRGB(239, 68, 68), 24, 0.55))
            for r = 1, 2 do
                local ring = track(MakeVfxPart(Enum.PartType.Cylinder, Vector3.new(0.20, 1.4, 1.4), CFrame.new(pos - Vector3.new(0, 1.5, 0)) * CFrame.Angles(0, 0, math.rad(90)), (r == 1) and Color3.fromRGB(239, 68, 68) or Color3.fromRGB(153, 27, 27), Enum.Material.Neon, 0.08))
                TwPart(ring, 0.45 + r * 0.14, Enum.EasingStyle.Quart, { Size = Vector3.new(0.06, 8.5 + r * 3.5, 8.5 + r * 3.5), Transparency = 1 })
            end
            local burst = track(MakeVfxPart(Enum.PartType.Ball, Vector3.new(2.0, 2.0, 2.0), CFrame.new(pos), Color3.fromRGB(220, 38, 38), Enum.Material.Neon, 0.25))
            TwPart(burst, 0.40, Enum.EasingStyle.Quad, { Size = Vector3.new(5.5, 5.5, 5.5), Transparency = 1 })
            for i = 1, 16 do
                local dir = Vector3.new(math.random(-100, 100), math.random(12, 95), math.random(-100, 100)).Unit
                local drop = track(MakeVfxPart(Enum.PartType.Ball, Vector3.new(0.55, 0.55, 0.55), CFrame.new(pos), (i % 2 == 0) and Color3.fromRGB(239, 68, 68) or Color3.fromRGB(153, 27, 27), Enum.Material.Neon, 0.04))
                TwPart(drop, 0.72, Enum.EasingStyle.Quad, { Position = pos + dir * 7.2 - Vector3.new(0, 2.4, 0), Size = Vector3.new(0.12, 0.12, 0.12), Transparency = 1 })
            end
        end

        task.delay(1.20, function()
            for _, inst in ipairs(cleanupList) do
                if inst and inst.Parent then pcall(function() inst:Destroy() end) end
            end
        end)
    end

    CombatFX.TryKill = function(victimChar, pos)
        local now = os.clock()
        local prev = LastKillByChar[victimChar]
        if prev and (now - prev) < 2.2 then return end
        LastKillByChar[victimChar] = now
        CombatFX.SpawnKillEffect(pos)
    end

    if CombatRemote then
        AddConn(CombatRemote.OnClientEvent:Connect(function(a1, a2, a3, a4, a5, a6, a7, a8, a9)
            if not State.Unlocked then return end
            if type(a1) == "string" and string.find(string.lower(a1), "reload", 1, true) then
                local ch = typeof(a2) == "Instance" and (a2:IsA("Model") and a2 or (a2:IsA("Player") and a2.Character))
                if ch then CombatFX.MarkReload(ch, tonumber(a3)) end
                return
            end
            if a1 ~= "hit" then return end
            local isMyHit = (a6 == LocalPlayer) or (a6 == LocalPlayer.Character) or (tostring(a6) == LocalPlayer.Name) or (a6 == LocalPlayer.UserId)
            if not isMyHit then return end
            LastRemoteHitT = os.clock()
            local isHS = (a5 == "head")
            if State.HitSoundEnabled then CombatFX.PlayHit(isHS) end
            if State.HitmarkerEnabled then CombatFX.TriggerHitmarker(isHS) end
            if State.KillEffectEnabled and typeof(a2) == "Instance" then
                local vHrp = a2:FindFirstChild("HumanoidRootPart")
                local effPos = (vHrp and vHrp.Position) or (typeof(a4) == "Vector3" and a4 or nil)
                if a9 == true then
                    CombatFX.TryKill(a2, effPos)
                else
                    for _, dly in ipairs({ 0.06, 0.18, 0.40 }) do
                        task.delay(dly, function()
                            if not State.Unlocked or not State.KillEffectEnabled or not a2 or not a2.Parent then return end
                            local rrSt = a2:GetAttribute("RRState")
                            local vHum = a2:FindFirstChildOfClass("Humanoid")
                            if rrSt == "Knocked" or rrSt == "Dead" or rrSt == "KO" or a2:GetAttribute("Downed") or (vHum and vHum.Health <= 0) then
                                local h2 = a2:FindFirstChild("HumanoidRootPart")
                                CombatFX.TryKill(a2, (h2 and h2.Position) or effPos)
                            end
                        end)
                    end
                end
            end
        end))
    end

    local UpsideCtx = { att = nil, ao = nil, hrp = nil, hum = nil, origAutoRotate = nil, seatWeld = nil, origSeatC1 = nil }
    local function RestoreSeatWeld()
        if UpsideCtx.seatWeld and UpsideCtx.origSeatC1 then
            pcall(function()
                if UpsideCtx.seatWeld.Parent then
                    UpsideCtx.seatWeld.C1 = UpsideCtx.origSeatC1
                end
            end)
        end
        UpsideCtx.seatWeld = nil
        UpsideCtx.origSeatC1 = nil
    end
    local function DisableUpsideConstraint()
        if UpsideCtx.ao and UpsideCtx.ao.Parent then UpsideCtx.ao.Enabled = false end
    end
    CombatFX.ApplyUpsideDown = function(hrp, hum, overrideFlat)
        if not hrp then return end
        if hum and hum.SeatPart ~= nil then
            DisableUpsideConstraint()
            if UpsideCtx.hum == hum and UpsideCtx.origAutoRotate ~= nil then
                pcall(function() hum.AutoRotate = UpsideCtx.origAutoRotate end)
            end
            local seat = hum.SeatPart
            local weld = seat:FindFirstChild("SeatWeld")
            if not (weld and weld:IsA("Weld")) then
                for _, ch in ipairs(seat:GetChildren()) do
                    if ch:IsA("Weld") and (ch.Part1 == hrp or ch.Part0 == hrp) then weld = ch; break end
                end
            end
            if weld and weld:IsA("Weld") then
                if UpsideCtx.seatWeld ~= weld then
                    RestoreSeatWeld()
                    UpsideCtx.seatWeld = weld
                    UpsideCtx.origSeatC1 = weld.C1
                end
                local targetC1 = UpsideCtx.origSeatC1 * CFrame.Angles(0, 0, math.pi)
                if weld.C1 ~= targetC1 then weld.C1 = targetC1 end
            end
            return
        end

        RestoreSeatWeld()
        if hum then
            if UpsideCtx.hum ~= hum then
                UpsideCtx.hum = hum
                UpsideCtx.origAutoRotate = hum.AutoRotate
            end
            hum.AutoRotate = false
            hum:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false)
            hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
            hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
            hum.PlatformStand = false
        end

        local flat = overrideFlat
        if not flat then
            local nowT = os.clock()
            if HasTier("GOD") and State.SilentAim and SilentCtx.faceDir and nowT < SilentCtx.faceUntil then
                flat = SilentCtx.faceDir
            elseif Camera and (UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) or UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter) then
                flat = Vector3.new(Camera.CFrame.LookVector.X, 0, Camera.CFrame.LookVector.Z)
            elseif hum and hum.MoveDirection.Magnitude > 0.08 then
                flat = Vector3.new(hum.MoveDirection.X, 0, hum.MoveDirection.Z)
            else
                local lv = hrp.CFrame.LookVector
                flat = Vector3.new(lv.X, 0, lv.Z)
            end
        end
        if not flat or flat.Magnitude < 1e-4 then
            flat = Camera and Vector3.new(Camera.CFrame.LookVector.X, 0, Camera.CFrame.LookVector.Z) or Vector3.new(0, 0, -1)
        end
        if flat.Magnitude < 1e-4 then flat = Vector3.new(0, 0, -1) else flat = flat.Unit end

        local goalCF = CFrame.lookAt(hrp.Position, hrp.Position + flat) * CFrame.Angles(0, 0, math.pi)
        if UpsideCtx.hrp ~= hrp or not UpsideCtx.ao or not UpsideCtx.ao.Parent or not UpsideCtx.att or not UpsideCtx.att.Parent then
            if UpsideCtx.ao then pcall(function() UpsideCtx.ao:Destroy() end) end
            if UpsideCtx.att then pcall(function() UpsideCtx.att:Destroy() end) end
            local att = hrp:FindFirstChild("PanpaUpsideAtt") or Instance.new("Attachment")
            att.Name = "PanpaUpsideAtt"; att.Parent = hrp
            local ao = hrp:FindFirstChild("PanpaUpsideAO") or Instance.new("AlignOrientation")
            ao.Name = "PanpaUpsideAO"
            ao.Mode = Enum.OrientationAlignmentMode.OneAttachment
            ao.Attachment0 = att
            ao.RigidityEnabled = true
            ao.MaxTorque = math.huge
            ao.Responsiveness = 200
            ao.CFrame = goalCF
            ao.Enabled = true
            ao.Parent = hrp
            UpsideCtx.att = att; UpsideCtx.ao = ao; UpsideCtx.hrp = hrp
        else
            UpsideCtx.ao.CFrame = goalCF
            UpsideCtx.ao.Enabled = true
        end
        hrp.AssemblyAngularVelocity = Vector3.zero
        hrp.CFrame = goalCF
    end
    CombatFX.TickUpsideDown = function()
        if not State.Unlocked or not HasTier("GOD") or not State.UpsideDown or State.Freecam then
            if UpsideCtx.ao or UpsideCtx.seatWeld or UpsideCtx.hum then
                CombatFX.RestoreUpright()
            end
            return
        end
        if State.Spinbot then return end
        local ch = LocalPlayer.Character
        local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        if hrp then CombatFX.ApplyUpsideDown(hrp, hum) end
    end
    CombatFX.RestoreUpright = function()
        RestoreSeatWeld()
        if UpsideCtx.ao then pcall(function() UpsideCtx.ao:Destroy() end); UpsideCtx.ao = nil end
        if UpsideCtx.att then pcall(function() UpsideCtx.att:Destroy() end); UpsideCtx.att = nil end
        UpsideCtx.hrp = nil
        local ch = LocalPlayer.Character
        local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        if hum then
            if UpsideCtx.hum == hum and UpsideCtx.origAutoRotate ~= nil then
                pcall(function() hum.AutoRotate = UpsideCtx.origAutoRotate end)
            else
                pcall(function() hum.AutoRotate = true end)
            end
            hum:SetStateEnabled(Enum.HumanoidStateType.GettingUp, true)
            if not (HasTier("PRO") and (State.NoFallDamage or State.NoStun)) then
                hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
                hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
            end
        end
        UpsideCtx.hum = nil; UpsideCtx.origAutoRotate = nil
        if hrp and not (hum and hum.SeatPart ~= nil) then
            local lv = hrp.CFrame.LookVector
            local flat = Vector3.new(lv.X, 0, lv.Z)
            if flat.Magnitude < 1e-4 then flat = Vector3.new(0, 0, -1) else flat = flat.Unit end
            hrp.AssemblyAngularVelocity = Vector3.zero
            hrp.CFrame = CFrame.lookAt(hrp.Position, hrp.Position + flat)
        end
    end

    CombatFX.Cleanup = function()
        pcall(CombatFX.RestoreUpright)
        for _, slot in ipairs(ShotPool) do pcall(function() slot.snd:Destroy() end) end
        for _, slot in ipairs(HitPool) do pcall(function() slot.snd:Destroy() end) end
        if VfxFolder then pcall(function() VfxFolder:Destroy() end) end
    end
end

--// Aimbot (Camera + 2, Instant Lock + Hard Mouse Lock + ESP Visibility Enforced)
do
    local AimCtx = { stickyPlr = nil, locked = false, aimPt = nil, origSens = nil, appliedAlpha = 1 }
    local function SetMouseLocked(on)
        if on then
            if AimCtx.origSens == nil then
                local cur = UserInputService.MouseDeltaSensitivity
                AimCtx.origSens = (cur and cur > 0) and cur or 1
            end
            UserInputService.MouseDeltaSensitivity = 0
            AimCtx.locked = true
        else
            if AimCtx.origSens ~= nil then
                UserInputService.MouseDeltaSensitivity = AimCtx.origSens
                AimCtx.origSens = nil
            end
            AimCtx.locked = false
        end
    end
    CombatFX.UnlockMouse = function()
        AimCtx.stickyPlr = nil
        AimCtx.aimPt = nil
        SetMouseLocked(false)
    end
    CombatFX.ReapplyAimLock = function()
        if not Camera or not AimCtx.locked or not AimCtx.aimPt or not State.AimMouseLock then return end
        if not State.Unlocked or not State.Aimbot or State.Open or (HasTier("PRO") and State.Freecam) then
            CombatFX.UnlockMouse()
            return
        end
        if AimCtx.stickyPlr and IsTargetAlive(AimCtx.stickyPlr, AimCtx.stickyPlr.Character) then
            local camPos = Camera.CFrame.Position
            if (AimCtx.aimPt - camPos).Magnitude > 0.25 then
                local goal = CFrame.lookAt(camPos, AimCtx.aimPt)
                local instant = (HasTier("PRO") and State.AimInstant) or (State.AimSmooth >= 0.99) or (AimCtx.appliedAlpha >= 0.99)
                Camera.CFrame = instant and goal or AimCtx.lastCF or Camera.CFrame:Lerp(goal, math.max(AimCtx.appliedAlpha or 0.35, 0.35))
            end
        else
            CombatFX.UnlockMouse()
        end
    end
    AddConn(UserInputService.WindowFocusReleased:Connect(function()
        CombatFX.UnlockMouse()
    end))

    BindStep("LG_Aimbot", Enum.RenderPriority.Camera.Value + 2, function(dt)
        Camera = Workspace.CurrentCamera
        if not Camera or not State.Unlocked or (HasTier("PRO") and State.Freecam) then
            CombatFX.UnlockMouse()
            return
        end
        if State.Aimbot and not State.Open then
            local aiming = (not State.AimbotHold) or UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
            if aiming then
                local targetPart, targetPlr = GetClosestTarget(false, AimCtx.stickyPlr, true, State.AimMouseLock and 1.35 or nil, true)
                if targetPart and targetPlr and targetPlr.Character then
                    AimCtx.stickyPlr = targetPlr
                    if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) and CombatFX.WatchTarget then
                        CombatFX.WatchTarget(targetPlr)
                    end
                    local aimBone = GetAimBone(targetPlr.Character, State.AimPart) or targetPart
                    local tHum = targetPlr.Character:FindFirstChildOfClass("Humanoid")
                    local aimPt = PredictTargetPoint(aimBone.Position, targetPlr.Character, tHum and tHum.SeatPart ~= nil)
                    local camPos = Camera.CFrame.Position
                    if (aimPt - camPos).Magnitude > 0.25 then
                        local instant = HasTier("PRO") and State.AimInstant
                        local effSmooth = instant and 1 or (HasTier("PRO") and State.AimSmooth or math.clamp(State.AimSmooth, 0.05, 0.35))
                        local alpha = (effSmooth >= 0.99) and 1 or (1 - math.pow(1 - effSmooth, math.clamp(dt, 0.001, 0.1) * 60))
                        local goal = CFrame.lookAt(camPos, aimPt)
                        local nextCF = (alpha >= 1) and goal or Camera.CFrame:Lerp(goal, alpha)
                        Camera.CFrame = nextCF
                        AimCtx.aimPt = aimPt
                        AimCtx.appliedAlpha = alpha
                        AimCtx.lastCF = nextCF
                        SetMouseLocked(State.AimMouseLock == true)
                    end
                else
                    CombatFX.UnlockMouse()
                end
            else
                CombatFX.UnlockMouse()
            end
        else
            CombatFX.UnlockMouse()
        end
    end)
end

--// Movement & Aspect Ratio (Last)
BindStep("LG_Movement", Enum.RenderPriority.Last.Value, function(dt)
    CombatFX.TickHitmarker(os.clock())
    if not State.Unlocked then return end
    local isPro = HasTier("PRO")
    local isGod = HasTier("GOD")
    if State.CameraFOVEnabled and not (isPro and State.Zoom) and Camera then
        Camera.FieldOfView = State.CameraFOV
    end
    if CombatFX.ReapplyAimLock then
        CombatFX.ReapplyAimLock()
    end
    if isPro and State.AspectEnabled and not State.Freecam and Camera then
        Camera.CFrame = Camera.CFrame * CFrame.new(0, 0, 0, 1, 0, 0, 0, State.AspectRatio, 0, 0, 0, 1)
    end
    local char = LocalPlayer.Character; if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid"); local hrp = char:FindFirstChild("HumanoidRootPart")

    if isPro and State.Freecam and hum then
        hum.WalkSpeed = 0
        return
    end

    if hum and hum.SeatPart ~= nil then
        if isGod and State.UpsideDown and CombatFX.ApplyUpsideDown then
            CombatFX.ApplyUpsideDown(hrp, hum)
        end
        if isPro and State.VehicleBoost and hum.SeatPart:IsA("VehicleSeat") then
            local seat = hum.SeatPart
            local effMult = isGod and State.VehicleMult or math.min(State.VehicleMult or 1.5, 2.0)
            local v = seat.AssemblyLinearVelocity
            local horiz = Vector3.new(v.X, 0, v.Z)
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                if horiz.Magnitude > 5 and horiz.Magnitude < (65 * effMult) then
                    seat:ApplyImpulse(horiz.Unit * (seat.AssemblyMass * (effMult - 1) * 18 * dt))
                end
            elseif UserInputService:IsKeyDown(Enum.KeyCode.S) then
                local fwd = Vector3.new(seat.CFrame.LookVector.X, 0, seat.CFrame.LookVector.Z)
                if fwd.Magnitude > 0 then fwd = fwd.Unit end
                if horiz:Dot(fwd) > 2 then
                    seat:ApplyImpulse(-horiz.Unit * (seat.AssemblyMass * effMult * 26 * dt))
                elseif horiz.Magnitude < (45 * effMult) then
                    seat:ApplyImpulse(-fwd * (seat.AssemblyMass * (effMult - 1) * 16 * dt))
                end
            elseif UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                if horiz.Magnitude > 4 then
                    seat:ApplyImpulse(-horiz.Unit * (seat.AssemblyMass * effMult * 26 * dt))
                end
            end
            if horiz.Magnitude > 5 then
                local steer = 0
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then steer += 1 end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then steer -= 1 end
                if steer ~= 0 then
                    seat:ApplyAngularImpulse(Vector3.new(0, steer * seat.AssemblyMass * effMult * 1.8 * dt, 0))
                end
            end
        end
        return
    end

    if isPro and (State.NoFallDamage or State.NoStun) and hum then
        hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
        if State.NoStun then hum.PlatformStand = false end
    end

    if isGod and State.Spinbot and hrp then
        spinAngle = (spinAngle + State.SpinSpeed * dt * 10) % 360
        local rad = math.rad(spinAngle)
        if State.UpsideDown and CombatFX.ApplyUpsideDown then
            CombatFX.ApplyUpsideDown(hrp, hum, Vector3.new(-math.sin(rad), 0, -math.cos(rad)))
        else
            hrp.AssemblyAngularVelocity = Vector3.zero
            hrp.CFrame = CFrame.new(hrp.Position) * CFrame.Angles(0, rad, 0)
        end
    end

    if isPro and State.FastStrafe and hum and hrp and Camera and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        hum.WalkSpeed = State.StrafeSpeed
        local move = Vector3.zero
        local look = Vector3.new(Camera.CFrame.LookVector.X, 0, Camera.CFrame.LookVector.Z)
        local right = Vector3.new(Camera.CFrame.RightVector.X, 0, Camera.CFrame.RightVector.Z)
        if look.Magnitude > 0 then look = look.Unit end
        if right.Magnitude > 0 then right = right.Unit end
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += look end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then move -= look end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then move -= right end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then move += right end
        if move.Magnitude > 0 then
            local vel = move.Unit * State.StrafeSpeed
            hrp.AssemblyLinearVelocity = Vector3.new(vel.X, hrp.AssemblyLinearVelocity.Y, vel.Z)
        end
    end

    SilentCtx.tickAlign()
    if isGod and State.UpsideDown and not State.Spinbot and hrp and CombatFX.ApplyUpsideDown then
        CombatFX.ApplyUpsideDown(hrp, hum)
    end

    if isGod and State.Noclip then for _, p in ipairs(char:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = false end end end
    if isGod and State.Fly and hrp and Camera then
        local dir = Vector3.zero
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += Camera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= Camera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir -= Camera.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir += Camera.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.yAxis end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.yAxis end
        hrp.AssemblyLinearVelocity = Vector3.zero
        if dir.Magnitude > 0 then hrp.CFrame = hrp.CFrame + dir.Unit * State.FlySpeed * dt end
    end
end)

AddConn(RunService.Stepped:Connect(function()
    SilentCtx.tickAlign()
    if CombatFX.TickUpsideDown then CombatFX.TickUpsideDown() end
end))
AddConn(RunService.Heartbeat:Connect(function()
    SilentCtx.tickAlign()
    if CombatFX.TickUpsideDown then CombatFX.TickUpsideDown() end
end))
BindStep("LG_UpsidePost", Enum.RenderPriority.Last.Value, function()
    if not State.Unlocked or not HasTier("GOD") or not State.UpsideDown or State.Freecam or State.Spinbot then return end
    local ch = LocalPlayer.Character
    local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
    local hum = ch and ch:FindFirstChildOfClass("Humanoid")
    if hrp and CombatFX.ApplyUpsideDown then
        CombatFX.ApplyUpsideDown(hrp, hum)
    end
end)

getgenv()._LiquidGlassCleanup = function()
    if CombatFX.RestoreUpright then pcall(CombatFX.RestoreUpright) end
    if CombatFX.UnlockMouse then pcall(CombatFX.UnlockMouse) end
    if CombatFX.Cleanup then pcall(CombatFX.Cleanup) end
    UserInputService.MouseIconEnabled = true
    SetFreecamFreeze(false)
    pcall(RestoreCarColors)
    if RefreshFastLoot then pcall(RefreshFastLoot, false) end
    if TriggerState and TriggerState.busy and mouse1release then pcall(mouse1release) end
    if Camera and Camera.CameraType == Enum.CameraType.Scriptable then
        Camera.CameraType = Enum.CameraType.Custom
    end
    if GunFeelMod and getgenv()._PanpaOrigGunFeel then
        local OrigGF = getgenv()._PanpaOrigGunFeel
        GunFeelMod.computeShot = OrigGF.computeShot
        GunFeelMod.recoilShot = OrigGF.recoilShot
        GunFeelMod.kickShot = OrigGF.kickShot
        GunFeelMod.recoilStep = OrigGF.recoilStep
        GunFeelMod.pointKick = OrigGF.pointKick
        if OrigGF.spread then GunFeelMod.spread = OrigGF.spread end
        if OrigGF.fakeSpread then GunFeelMod.fakeSpread = OrigGF.fakeSpread end
        if OrigGF.fakeShot then GunFeelMod.fakeShot = OrigGF.fakeShot end
        if OrigGF.bodyKick then GunFeelMod.bodyKick = OrigGF.bodyKick end
        if OrigGF.kickStep then GunFeelMod.kickStep = OrigGF.kickStep end
    end
    if getgenv()._PanpaOrigSprintLocked and type(filtergc) == "function" then
        pcall(function()
            local sprintLock = filtergc("table", { Keys = { "locked", "T", "endAt" } }, true)
            if type(sprintLock) == "table" then
                sprintLock.locked = getgenv()._PanpaOrigSprintLocked
                sprintLock.T = 0.2
            end
        end)
        getgenv()._PanpaOrigSprintLocked = nil
    end
    local rf = restorefunction or restoreclosure
    local mt = getrawmetatable and getrawmetatable(game)
    if rf and mt then
        if mt.__index then pcall(rf, mt.__index) end
        if mt.__namecall then pcall(rf, mt.__namecall) end
    end
    if CustomSky then pcall(function() CustomSky:Destroy() end) end
    for _, name in ipairs(RenderSteps) do pcall(function() RunService:UnbindFromRenderStep(name) end) end
    for _, c in ipairs(Connections) do pcall(function() c:Disconnect() end) end
    for _, d in ipairs(Drawings) do pcall(function() d:Remove() end) end
    for _, hl in pairs(Highlights) do pcall(function() hl:Destroy() end) end
    pcall(function() ClickSound:Destroy() end); pcall(function() ScreenGui:Destroy() end)
    getgenv()._LiquidGlassCleanup = nil
end
