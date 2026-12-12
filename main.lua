-- PROJECT PANPA V20 CHRISTMAS RED + LOCAL NIGHT
-- Single native Luau UI skin. UI integration does not guarantee server-authoritative
-- game mechanics (reload, movement, shooting) can be overridden client-side.
--[[
DEMON v2.2 REMASTERED — stability patch
* Original feature modules and keybinds preserved.
* Global action keys are ignored while menu is open.
* Insert/Delete remain available outside focused text boxes.
* Saved numeric settings are range-checked before UI creation.
* Repeated menu toggles are no longer discarded during transitions.
Note: Game-server-authoritative mechanics require game-specific validation.
]]
local function GetService(name)
    local svc = game:GetService(name)
    if typeof(cloneref) == "function" then
        local ok, cloned = pcall(cloneref, svc)
        if ok and cloned then return cloned end
    end
    return svc
end
local Services = {
    Players = GetService("Players"),
    RunService = GetService("RunService"),
    UserInputService = GetService("UserInputService"),
    TweenService = GetService("TweenService"),
    HttpService = GetService("HttpService"),
    Workspace = GetService("Workspace"),
    Lighting = GetService("Lighting"),
    SoundService = GetService("SoundService"),
    ProximityPromptService = GetService("ProximityPromptService"),
    ReplicatedStorage = GetService("ReplicatedStorage"),
    StarterPack = GetService("StarterPack"),
    CollectionService = GetService("CollectionService"),
    Stats = pcall(function() return GetService("Stats") end) and GetService("Stats") or nil,
    VirtualInputManager = pcall(function() return GetService("VirtualInputManager") end) and GetService("VirtualInputManager") or nil,
    VirtualUser = pcall(function() return GetService("VirtualUser") end) and GetService("VirtualUser") or nil,
}
local PANPA_REGISTRY
pcall(function()
    if type(getgenv) == "function" then PANPA_REGISTRY = getgenv() end
end)
if type(PANPA_REGISTRY) == "table" then
    local previous = rawget(PANPA_REGISTRY, "__PROJECT_PANPA_ACTIVE")
    if type(previous) == "table" and type(previous.unload) == "function" then
        pcall(previous.unload)
    end
end
local PANPA_INSTANCE = {alive = true}
if type(PANPA_REGISTRY) == "table" then
    PANPA_REGISTRY.__PROJECT_PANPA_ACTIVE = PANPA_INSTANCE
end
local LocalPlayer = Services.Players.LocalPlayer or Services.Players.PlayerAdded:Wait()
local Camera = Services.Workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()
local CONFIG_FILE = "panpa_kitty_v2.json" -- Local file; scoped by executor installation
local SCRIPT_CACHE_FILE = "demon_v2.lua"
local THEMES = {
    Champagne = {
        Name = "PANPA Christmas",
        BgMain = Color3.fromRGB(19, 14, 17),
        BgSidebar = Color3.fromRGB(28, 17, 21),
        BgHeader = Color3.fromRGB(39, 18, 24),
        BgCard = Color3.fromRGB(43, 25, 29),
        BgCardHover = Color3.fromRGB(64, 31, 37),
        BgControl = Color3.fromRGB(53, 30, 34),
        Accent = Color3.fromRGB(236, 55, 68),
        AccentGlow = Color3.fromRGB(255, 123, 129),
        TextMain = Color3.fromRGB(255, 249, 245),
        TextDim = Color3.fromRGB(205, 174, 174),
        Border = Color3.fromRGB(139, 57, 68),
        Horns = false, Halo = false,
    },
    Cat = {
        Name = "PROJECT PANPA Kitty Glass",
        BgMain = Color3.fromRGB(54,19,22), BgSidebar = Color3.fromRGB(60,22,25),
        BgHeader = Color3.fromRGB(79,29,33), BgCard = Color3.fromRGB(92,37,42),
        BgCardHover = Color3.fromRGB(119,50,56), BgControl = Color3.fromRGB(111,46,52),
        Accent = Color3.fromRGB(244, 116, 232), AccentGlow = Color3.fromRGB(255, 192, 246),
        TextMain = Color3.fromRGB(255, 247, 253), TextDim = Color3.fromRGB(205,176,179),
        Border = Color3.fromRGB(153,93,98), Horns = false, Halo = false,
    },
    Demon = {
        Name = "Demon Crimson",
        BgMain = Color3.fromRGB(17,13,13),
        BgSidebar = Color3.fromRGB(22,16,17),
        BgHeader = Color3.fromRGB(25,17,18),
        BgCard = Color3.fromRGB(29,20,21),
        BgCardHover = Color3.fromRGB(39,26,27),
        BgControl = Color3.fromRGB(41,28,29),
        Accent = Color3.fromRGB(235, 48, 76),
        AccentGlow = Color3.fromRGB(255, 132, 152),
        TextMain = Color3.fromRGB(246, 246, 250),
        TextDim = Color3.fromRGB(165, 155, 172),
        Border = Color3.fromRGB(58, 30, 40),
        Horns = false,
        Halo = false,
    },
    Angel = {
        Name = "Angel (Halo)",
        BgMain = Color3.fromRGB(14, 18, 28),
        BgSidebar = Color3.fromRGB(18, 23, 35),
        BgHeader = Color3.fromRGB(21, 27, 42),
        BgCard = Color3.fromRGB(24, 31, 48),
        BgCardHover = Color3.fromRGB(33, 42, 64),
        BgControl = Color3.fromRGB(36, 46, 70),
        Accent = Color3.fromRGB(245, 204, 96),
        AccentGlow = Color3.fromRGB(255, 234, 168),
        TextMain = Color3.fromRGB(250, 252, 255),
        TextDim = Color3.fromRGB(172, 186, 210),
        Border = Color3.fromRGB(76, 68, 52),
        Horns = false,
        Halo = true,
    },
    Midnight = {
        Name = "Obsidian Slate",
        BgMain = Color3.fromRGB(13, 16, 22),
        BgSidebar = Color3.fromRGB(17, 21, 29),
        BgHeader = Color3.fromRGB(20, 25, 34),
        BgCard = Color3.fromRGB(22, 28, 38),
        BgCardHover = Color3.fromRGB(30, 38, 52),
        BgControl = Color3.fromRGB(34, 42, 58),
        Accent = Color3.fromRGB(88, 166, 255),
        AccentGlow = Color3.fromRGB(162, 210, 255),
        TextMain = Color3.fromRGB(244, 248, 255),
        TextDim = Color3.fromRGB(158, 172, 194),
        Border = Color3.fromRGB(48, 58, 76),
        Horns = false,
        Halo = false,
    },
    Cyber = {
        Name = "Cyber Cyan",
        BgMain = Color3.fromRGB(10, 16, 22),
        BgSidebar = Color3.fromRGB(13, 20, 28),
        BgHeader = Color3.fromRGB(16, 24, 34),
        BgCard = Color3.fromRGB(18, 28, 38),
        BgCardHover = Color3.fromRGB(25, 39, 52),
        BgControl = Color3.fromRGB(28, 44, 58),
        Accent = Color3.fromRGB(38, 220, 248),
        AccentGlow = Color3.fromRGB(145, 240, 255),
        TextMain = Color3.fromRGB(242, 252, 255),
        TextDim = Color3.fromRGB(148, 186, 202),
        Border = Color3.fromRGB(36, 72, 90),
        Horns = false,
        Halo = false,
    },
    Amethyst = {
        Name = "Amethyst Dark",
        BgMain = Color3.fromRGB(24,12,13),
        BgSidebar = Color3.fromRGB(30,15,16),
        BgHeader = Color3.fromRGB(36,18,20),
        BgCard = Color3.fromRGB(27, 21, 41),
        BgCardHover = Color3.fromRGB(37, 29, 55),
        BgControl = Color3.fromRGB(62,32,35),
        Accent = Color3.fromRGB(255,108,121),
        AccentGlow = Color3.fromRGB(255,182,189),
        TextMain = Color3.fromRGB(248, 244, 255),
        TextDim = Color3.fromRGB(198,156,160),
        Border = Color3.fromRGB(92,44,48),
        Horns = false,
        Halo = false,
    },
    Emerald = {
        Name = "Emerald Tactical",
        BgMain = Color3.fromRGB(11, 18, 15),
        BgSidebar = Color3.fromRGB(14, 23, 19),
        BgHeader = Color3.fromRGB(17, 27, 22),
        BgCard = Color3.fromRGB(19, 31, 25),
        BgCardHover = Color3.fromRGB(26, 42, 34),
        BgControl = Color3.fromRGB(30, 48, 39),
        Accent = Color3.fromRGB(58, 224, 142),
        AccentGlow = Color3.fromRGB(152, 245, 198),
        TextMain = Color3.fromRGB(242, 252, 247),
        TextDim = Color3.fromRGB(148, 188, 168),
        Border = Color3.fromRGB(38, 72, 54),
        Horns = false,
        Halo = false,
    },
}
local LOCALE = {
    TR = {
        GalleryTitle = "SİLAH KAPLAMALARI • YEREL ÖNİZLEME",
        GalleryEmpty = "Silah önizlemesi için bir silah kuşan.",
        LocalSuffix = "(YEREL)",
        MobileMenu = "MENÜ",
        ActionApply = "UYGULA",
        ActionReset = "SIFIRLA",
        ActionSave = "KAYDET",
        ActionScan = "TARA",
        ActionRun = "ÇALIŞTIR",
        WhitelistYes = "İZİN VERİLEN",
        WhitelistFriend = "ARKADAŞ",
        WhitelistTarget = "HEDEF",
        SavedToast = "Kaydedildi",
        VehicleChamsEnabled = "Araç Chams (Duvar Arkası)",
        VehicleChamsTransparency = "Araç saydamlığı",
        SelectLang = "DİL SEÇİN",
        Continue = "DEVAM ET",
        KeyTitle = "DEMON ERİŞİM ANAHTARI",
        KeySub = "Plan seçin ve anahtarınızı girin (Test: OWNER / MEMBER)",
        KeyPlaceholder = "PANPA veya PNP lisans anahtarınızı girin...",
        KeyVerify = "GİRİŞ YAP",
        KeyInvalid = "Geçersiz lisans anahtarı (PANPA/PNP + 6-24 karakter)",
        TierBasic = "BASIC",
        TierPro = "PRO",
        TierGod = "GOD",
        RolePrefix = "ROL: ",
        LoadedMsg = "PROJECT PANPA v2.2 yüklendi",
        Refresh = "YENİLE",
        WhitelistHdr = "Sunucu Oyuncu & Arkadaş Whitelist",
        FriendTag = "[ARKADAŞ]",
        CatCombat = "Savaş",
        CatVisuals = "Görsel",
        CatWorld = "Dünya",
        CatPlayer = "Oyuncu",
        CatThemes = "Tema & Skin",
        SubAimbot = "Aimbot & Rage",
        SubSilent = "Silent & Silah",
        SubCrosshair = "Nişangah",
        SubWhitelist = "Whitelist",
        SubPlayerESP = "Oyuncu ESP",
        SubChams = "3D Chams & İskelet",
        SubCamHUD = "Kamera & HUD",
        SubLoot = "Loot & Kamera",
        SubPerf = "Dünya & Engel",
        SubSurvival = "Godmode & Can",
        SubMove = "Hareket & Loot",
        SubSystem = "Sistem",
        SubTheme = "Temalar",
        SubSkin = "Skinchanger",
        Aimbot = "Aimbot (Kafa Odaklı)",
        RageMode = "RAGE Aimbot (360° Anlık)",
        RageAutoFire = "Rage Otomatik Ateş",
        AimbotMode = "Hedefleme Yöntemi",
        AimbotPriority = "Hedef Önceliği",
        AimbotSticky = "Yapışkan Kilit",
        AimbotPrediction = "Hız Tahmini (Prediction)",
        AutoPingPrediction = "Otomatik Ping Tahmini",
        PredictionAmount = "Manuel Tahmin",
        SkipTeammates = "Takım & Arkadaş Atla",
        SkipDowned = "Baygınları Atla",
        DownedMode = "Baygın Algılama",
        WallCheck = "Duvar Kontrolü",
        AimbotPart = "Hedef Kemik",
        AimbotKey = "Kilit Tuşu",
        ShowFOV = "FOV Çemberi Göster",
        AimbotFOV = "FOV Yarıçapı",
        AimbotSmooth = "Yumuşaklık (1 = Anlık)",
        SilentAim = "Silent Aim (Full Fix)",
        BulletThroughCars = "Araçlardan Mermi Geçsin",
        SilentAimFOV = "Silent Aim FOV",
        SilentAimChance = "Silent İsabet %",
        Triggerbot = "Otomatik Triggerbot",
        TriggerDelayMs = "Trigger Gecikmesi",
        HitboxExpander = "Düşman Hitbox Büyüt",
        HitboxPart = "Hitbox Kemiği",
        HitboxSize = "Hitbox Boyutu",
        NoRecoil = "Tepmesiz (No Recoil)",
        NoSpread = "Sekmesiz (No Spread)",
        InstantReload = "Anlık Şarjör",
        RapidFire = "Seri Ateş (Rapid Fire)",
        FullAuto = "Tam Otomatik Yap",
        BulletTracer = "Yıldırım Mermi İzi",
        AutoReload = "Otomatik Şarjör",
        HitSoundEnabled = "Vuruş Sesi",
        HitSoundMode = "Vuruş Sesi Stili",
        CrosshairEnabled = "Özel Nişangah",
        HideGameCrosshair = "Oyun Nişangahını Gizle",
        CrosshairStyle = "Nişangah Stili",
        CrosshairDot = "Orta Nokta",
        CrosshairOutline = "Siyah Dış Çizgi",
        CrosshairSize = "Çizgi Uzunluğu",
        CrosshairGap = "Merkez Boşluğu",
        CrosshairThickness = "Çizgi Kalınlığı",
        PlayerESP = "2D Oyuncu ESP",
        BoxESP = "2D Kutu Çerçeve",
        ShowRole = "Rol Etiketi",
        ShowHealthArmor = "Can & Zırh Barı (Sol)",
        ShowWeaponIcon = "Silah İkonu",
        ShowItemValue = "Envanter Eşya Toplamı ($)",
        ShowCash = "Taşınan Nakit ($)",
        Snaplines = "Çizgi (Snaplines)",
        SnaplineOrigin = "Çizgi Başlangıcı",
        OffscreenArrows = "Ekran Dışı Oklar",
        LockerESP = "Dolap/Gizlenme ESP",
        PlayerMaxDist = "ESP Maks. Mesafe",
        ChamsEnabled = "3D Chams",
        ChamsMode = "Chams Tipi",
        ChamsThroughWalls = "Duvar Arkası Görünüm",
        ChamsRoleColor = "Rol Rengi Kullan",
        ChamsTransparency = "Chams Saydamlığı",
        SkeletonESP = "Avatar İskeleti",
        ShoulderSwapEnabled = "Omuz Değiş [X]",
        ShoulderOffsetDist = "Omuz Kaydırma",
        ShoulderSmooth = "Omuz Animasyon Hızı",
        CameraFOVEnabled = "Özel Kamera FOV",
        CameraFOV = "Kamera FOV",
        AspectRatioEnabled = "Ekran Oranı (Stretched)",
        AspectRatio = "Oran Değeri",
        Fullbright = "Fullbright & Sis Kaldır",
        HexBars = "Kompakt Can/Zırh Göstergesi",
        RainbowRing = "Gökkuşağı İsim Halkası",
        LootESP = "Yer & Masa Parası ESP",
        LootMaxDist = "Loot Menzili",
        BagESP = "Yer Çantaları ESP",
        BagMaxDist = "Çanta Menzili",
        CameraESP = "Güvenlik Kameraları",
        CameraMaxDist = "Kamera Menzili",
        NoBush = "No Bush (Görünmez + Geçiş)",
        NoTree = "No Tree (Görünmez + Geçiş)",
        NoDoorVisual = "Kapıları Gizle (Yerel)",
        GodMode = "Güvenli God Mode",
        AntiRagdoll = "Anti-Ragdoll / Düşmeme",
        CustomMaxHealthEnabled = "Özel Maks. Can",
        CustomMaxHealth = "Maks. Can (100-500)",
        ActionHeal = "Anlık Can Bas [H]",
        ActionShield = "Anlık Kalkan Bas [G]",
        Fly = "Uçma Modu (Fly) [V]",
        FlySpeed = "Uçuş Hızı",
        CtrlClickTP = "Ctrl + Sol Tık Işınlan",
        FastLoot = "Hızlı Loot (Revive Korumalı)",
        FastLootMode = "Fast Loot Modu",
        FastLootExcludeRevive = "Revive & Arkadaş Koru",
        FastLootHold = "Loot Bekleme Süresi",
        FastStrafe = "Sağ Tık Fast Strafe",
        StrafeSpeed = "Strafe Hızı",
        Noclip = "Duvar Geçme (Noclip) [J]",
        Spinbot = "Gelişmiş Spinbot",
        SpinMode = "Spinbot Modu",
        SpinSpeed = "Spin Hızı",
        HitboxAI = "Hitbox AI (Vuruş Kaçırıcı)",
        HitboxAIMode = "Hitbox AI Modu",
        HitboxAIShift = "Hitbox Kaydırma Gücü",
        AntiAFK = "Anti-AFK",
        AutoWhitelistFriends = "Arkadaşları Oto Whitelist",
        AutoReexecute = "Işınlanınca Oto Açıl",
        ActiveTheme = "Aktif UI Teması",
        RainbowTheme = "Dinamik Gökkuşağı Vurgusu",
        HeadHalo = "Kafa Üstü Melek Halosu",
        Language = "Arayüz Dili",
        SkinPreset = "Karakter Skini (Oto Bağlanır)",
        ApplySkinNow = "Skini Şimdi Uygula",
        ResetSkin = "Orijinal Avatara Dön",
        SkinMorphPlaceholder = "Roblox Kullanıcı Adı veya ID yaz...",
        SkinMorphBtn = "DÖNÜŞ",
        SaveCfg = "Ayarları Kaydet",
        RescanWorld = "Haritayı Yeniden Tara",
    },
    EN = {
        GalleryTitle = "WEAPON SKINS • LOCAL PREVIEW",
        GalleryEmpty = "Equip a weapon to show previews.",
        LocalSuffix = "(LOCAL)",
        MobileMenu = "MENU",
        ActionApply = "APPLY",
        ActionReset = "RESET",
        ActionSave = "SAVE",
        ActionScan = "SCAN",
        ActionRun = "RUN",
        WhitelistYes = "WHITELISTED",
        WhitelistFriend = "AUTO FRIEND",
        WhitelistTarget = "TARGET",
        SavedToast = "Saved",
        VehicleChamsEnabled = "Vehicle Chams (Through Walls)",
        VehicleChamsTransparency = "Araç saydamlığı",
        SelectLang = "SELECT LANGUAGE",
        Continue = "CONTINUE",
        KeyTitle = "DEMON ACCESS KEY",
        KeySub = "Choose your tier & enter key (Test: OWNER / MEMBER)",
        KeyPlaceholder = "Enter your PANPA or PNP license key...",
        KeyVerify = "AUTHENTICATE",
        KeyInvalid = "Invalid license key (PANPA/PNP + 6-24 characters)",
        TierBasic = "BASIC",
        TierPro = "PRO",
        TierGod = "GOD",
        RolePrefix = "ROLE: ",
        LoadedMsg = "PROJECT PANPA v2.2 loaded",
        Refresh = "REFRESH",
        WhitelistHdr = "Server Players & Friends Whitelist",
        FriendTag = "[FRIEND]",
        CatCombat = "Combat",
        CatVisuals = "Visuals",
        CatWorld = "World",
        CatPlayer = "Player",
        CatThemes = "Theme & Skin",
        SubAimbot = "Aimbot & Rage",
        SubSilent = "Silent & Gun",
        SubCrosshair = "Crosshair",
        SubWhitelist = "Whitelist",
        SubPlayerESP = "Player ESP",
        SubChams = "3D Chams & Skeleton",
        SubCamHUD = "Camera & HUD",
        SubLoot = "Loot & Cams",
        SubPerf = "World & Foliage",
        SubSurvival = "Godmode & Stats",
        SubMove = "Movement & Loot",
        SubSystem = "System",
        SubTheme = "Themes",
        SubSkin = "Skinchanger",
        Aimbot = "Aimbot (Head Lock)",
        RageMode = "RAGE Aimbot (360° Snap)",
        RageAutoFire = "Rage Auto-Fire",
        AimbotMode = "Aim Method",
        AimbotPriority = "Target Priority",
        AimbotSticky = "Sticky Lock",
        AimbotPrediction = "Velocity Prediction",
        AutoPingPrediction = "Auto Ping Prediction",
        PredictionAmount = "Manual Prediction",
        SkipTeammates = "Skip Teammates & Friends",
        SkipDowned = "Skip Downed",
        DownedMode = "Downed Detection",
        WallCheck = "Wall Check",
        AimbotPart = "Target Bone",
        AimbotKey = "Lock Keybind",
        ShowFOV = "Draw FOV Circle",
        AimbotFOV = "FOV Radius",
        AimbotSmooth = "Smoothness (1 = Instant)",
        SilentAim = "Silent Aim (Full Fix)",
        BulletThroughCars = "Bullets Pierce Vehicles",
        SilentAimFOV = "Silent Aim FOV",
        SilentAimChance = "Silent Hit Chance",
        Triggerbot = "Auto Triggerbot",
        TriggerDelayMs = "Trigger Delay",
        HitboxExpander = "Enemy Hitbox Expander",
        HitboxPart = "Hitbox Bone",
        HitboxSize = "Hitbox Size",
        NoRecoil = "No Recoil",
        NoSpread = "No Spread",
        InstantReload = "Instant Reload",
        RapidFire = "Rapid Fire",
        FullAuto = "Force Full-Auto",
        BulletTracer = "Lightning Bullet Tracer",
        AutoReload = "Auto Reload",
        HitSoundEnabled = "Variable Hitsound",
        HitSoundMode = "Hitsound Style",
        CrosshairEnabled = "Custom Crosshair",
        HideGameCrosshair = "Hide Game Crosshair",
        CrosshairStyle = "Crosshair Style",
        CrosshairDot = "Center Dot",
        CrosshairOutline = "Black Outline",
        CrosshairSize = "Crosshair Size",
        CrosshairGap = "Crosshair Gap",
        CrosshairThickness = "Thickness",
        PlayerESP = "2D Player ESP",
        BoxESP = "2D Box Frame",
        ShowRole = "Role Tag",
        ShowHealthArmor = "HP & Armor Bars (Left)",
        ShowWeaponIcon = "Weapon Icon",
        ShowItemValue = "Inventory Items Total ($)",
        ShowCash = "Carried Bag Cash ($)",
        Snaplines = "Snaplines",
        SnaplineOrigin = "Snapline Origin",
        OffscreenArrows = "Off-Screen Arrows",
        LockerESP = "Hiding ESP",
        PlayerMaxDist = "ESP Max Distance",
        ChamsEnabled = "3D Chams",
        ChamsMode = "Chams Type",
        ChamsThroughWalls = "Through Walls",
        ChamsRoleColor = "Use Role Colors",
        ChamsTransparency = "Chams Transparency",
        SkeletonESP = "Avatar Skeleton",
        ShoulderSwapEnabled = "Shoulder Swap [X]",
        ShoulderOffsetDist = "Shoulder Offset",
        ShoulderSmooth = "Shoulder Anim Speed",
        CameraFOVEnabled = "Custom Camera FOV",
        CameraFOV = "Camera FOV",
        AspectRatioEnabled = "Aspect Ratio",
        AspectRatio = "Ratio Value",
        Fullbright = "Fullbright & No Fog",
        HexBars = "Compact HP/Armor HUD",
        RainbowRing = "Rainbow Name Ring",
        LootESP = "Ground & Table Cash ESP",
        LootMaxDist = "Loot Range",
        BagESP = "Ground Bags ESP",
        BagMaxDist = "Bag Range",
        CameraESP = "Security Cameras",
        CameraMaxDist = "Camera Range",
        NoBush = "No Bush (Hide + Walk Through)",
        NoTree = "No Tree (Hide + Walk Through)",
        NoDoorVisual = "No Doors (Local Visuals)",
        GodMode = "Safe God Mode",
        AntiRagdoll = "Anti-Ragdoll",
        CustomMaxHealthEnabled = "Custom Max HP",
        CustomMaxHealth = "Max Health (100-500)",
        ActionHeal = "Instant Heal [H]",
        ActionShield = "Instant Shield [G]",
        Fly = "Fly Mode [V]",
        FlySpeed = "Fly Speed",
        CtrlClickTP = "Ctrl + Click Teleport",
        FastLoot = "Fast Loot (Revive Safe)",
        FastLootMode = "Fast Loot Mode",
        FastLootExcludeRevive = "Protect Revive Prompts",
        FastLootHold = "Loot Hold Duration",
        FastStrafe = "RMB Fast Strafe",
        StrafeSpeed = "Strafe Speed",
        Noclip = "Noclip [J]",
        Spinbot = "Upgraded Spinbot",
        SpinMode = "Spinbot Method",
        SpinSpeed = "Spin Speed",
        HitboxAI = "Hitbox AI (Anti-Hit Shift)",
        HitboxAIMode = "Hitbox AI Mode",
        HitboxAIShift = "Shift Intensity",
        AntiAFK = "Anti-AFK",
        AutoWhitelistFriends = "Auto-Whitelist Friends",
        AutoReexecute = "Auto Re-Load on TP",
        ActiveTheme = "Active UI Theme",
        RainbowTheme = "Dynamic Rainbow Accent",
        HeadHalo = "Angel Head Halo Ring",
        Language = "UI Language",
        SkinPreset = "Avatar Skin (Auto Attach)",
        ApplySkinNow = "Apply Skin Now",
        ResetSkin = "Restore Original Avatar",
        SkinMorphPlaceholder = "Enter Roblox Username or UserId...",
        SkinMorphBtn = "MORPH",
        SaveCfg = "Save Config",
        RescanWorld = "Rescan World & Items",
    },
    AR = {
        GalleryTitle = "مظاهر الأسلحة • معاينة محلية",
        GalleryEmpty = "جهّز سلاحًا لعرض المعاينة.",
        LocalSuffix = "(محلي)",
        MobileMenu = "القائمة",
        ActionApply = "تطبيق",
        ActionReset = "إعادة",
        ActionSave = "حفظ",
        ActionScan = "فحص",
        ActionRun = "تشغيل",
        WhitelistYes = "مسموح",
        WhitelistFriend = "صديق",
        WhitelistTarget = "هدف",
        SavedToast = "تم الحفظ",
        VehicleChamsEnabled = "إظهار المركبات عبر الجدران",
        VehicleChamsTransparency = "Araç saydamlığı",
        SelectLang = "اختر اللغة",
        Continue = "متابعة",
        KeyTitle = "مفتاح دخول DEMON",
        KeySub = "اختر الخطة وأدخل المفتاح (للتجربة: OWNER / MEMBER)",
        KeyPlaceholder = "أدخل مفتاح ترخيص PANPA أو PNP...",
        KeyVerify = "دخول",
        KeyInvalid = "مفتاح ترخيص غير صالح (PANPA/PNP + 6-24 حرفًا)",
        TierBasic = "BASIC",
        TierPro = "PRO",
        TierGod = "GOD",
        RolePrefix = "الدور: ",
        LoadedMsg = "تم تحميل PROJECT PANPA v2.2",
        Refresh = "تحديث",
        WhitelistHdr = "قائمة اللاعبين والأصدقاء البيضاء",
        FriendTag = "[صديق]",
        CatCombat = "القتال",
        CatVisuals = "المرئيات",
        CatWorld = "العالم",
        CatPlayer = "اللاعب",
        CatThemes = "المظهر والسكين",
        SubAimbot = "إيمبوت وريج",
        SubSilent = "سايلنت والأسلحة",
        SubCrosshair = "المؤشر",
        SubWhitelist = "القائمة البيضاء",
        SubPlayerESP = "كشف اللاعبين",
        SubChams = "تشامز وهيكل",
        SubCamHUD = "الكاميرا والواجهة",
        SubLoot = "النهب والكاميرات",
        SubPerf = "الأشجار والعالم",
        SubSurvival = "الخلود والصحة",
        SubMove = "الحركة والنهب",
        SubSystem = "النظام",
        SubTheme = "الثيمات",
        SubSkin = "مغير السكن",
        Aimbot = "إيمبوت (تثبيت الرأس)",
        RageMode = "ريج إيمبوت (360 فوري)",
        RageAutoFire = "إطلاق تلقائي ريج",
        AimbotMode = "طريقة التصويب",
        AimbotPriority = "أولوية الهدف",
        AimbotSticky = "قفل مستمر",
        AimbotPrediction = "توقع الحركة",
        AutoPingPrediction = "توقع البينج التلقائي",
        PredictionAmount = "التوقع اليدوي",
        SkipTeammates = "تخطي الفريق والأصدقاء",
        SkipDowned = "تخطي المصابين",
        DownedMode = "فحص السقوط",
        WallCheck = "فحص الجدران",
        AimbotPart = "عظم الهدف",
        AimbotKey = "زر التفعيل",
        ShowFOV = "إظهار دائرة FOV",
        AimbotFOV = "نطاق FOV",
        AimbotSmooth = "النعومة (1 = فوري)",
        SilentAim = "سايلنت إيم (مصلح بالكامل)",
        BulletThroughCars = "اختراق الرصاص للسيارات",
        SilentAimFOV = "نطاق سايلنت إيم",
        SilentAimChance = "نسبة إصابة سايلنت %",
        Triggerbot = "تريجر بوت تلقائي",
        TriggerDelayMs = "تأخير الإطلاق",
        HitboxExpander = "تكبير هيتبوكس العدو",
        HitboxPart = "عظم الهيتبوكس",
        HitboxSize = "حجم الهيتبوكس",
        NoRecoil = "إلغاء الارتداد",
        NoSpread = "إلغاء التشتت",
        InstantReload = "تلقيم فوري",
        RapidFire = "إطلاق سريع",
        FullAuto = "تحويل لأوتوماتيك",
        BulletTracer = "مسار رصاص برق",
        AutoReload = "تلقيم تلقائي",
        HitSoundEnabled = "صوت الإصابة",
        HitSoundMode = "نمط صوت الإصابة",
        CrosshairEnabled = "مؤشر تصويب مخصص",
        HideGameCrosshair = "إخفاء مؤشر اللعبة",
        CrosshairStyle = "شكل المؤشر",
        CrosshairDot = "نقطة وسطية",
        CrosshairOutline = "إطار أسود",
        CrosshairSize = "حجم الخط",
        CrosshairGap = "الفجوة الوسطى",
        CrosshairThickness = "السماكة",
        PlayerESP = "كشف اللاعبين 2D",
        BoxESP = "مربع حول اللاعب",
        ShowRole = "إظهار الدور",
        ShowHealthArmor = "شريط الصحة والدرع",
        ShowWeaponIcon = "أيقونة السلاح",
        ShowItemValue = "قيمة عناصر الحقيبة ($)",
        ShowCash = "النقد المحمول ($)",
        Snaplines = "خطوط التتبع",
        SnaplineOrigin = "نقطة البداية",
        OffscreenArrows = "أسهم خارج الشاشة",
        LockerESP = "كشف الاختباء",
        PlayerMaxDist = "أقصى مسافة كشف",
        ChamsEnabled = "تشامز ثلاثي الأبعاد",
        ChamsMode = "نوع التشامز",
        ChamsThroughWalls = "عبر الجدران",
        ChamsRoleColor = "لون الدور",
        ChamsTransparency = "شفافية التشامز",
        SkeletonESP = "هيكل عظمي",
        ShoulderSwapEnabled = "تبديل الكتف [X]",
        ShoulderOffsetDist = "إزاحة الكتف",
        ShoulderSmooth = "سرعة حركة الكتف",
        CameraFOVEnabled = "زاوية رؤية مخصصة",
        CameraFOV = "زاوية الكاميرا",
        AspectRatioEnabled = "نسبة العرض",
        AspectRatio = "قيمة النسبة",
        Fullbright = "إضاءة كاملة وإزالة الضباب",
        HexBars = "مؤشر الصحة والدرع",
        RainbowRing = "حلقة الاسم الملونة",
        LootESP = "كشف النقود والنهب",
        LootMaxDist = "مسافة النهب",
        BagESP = "كشف الحقائب",
        BagMaxDist = "مسافة الحقائب",
        CameraESP = "كاميرات المراقبة",
        CameraMaxDist = "مسافة الكاميرات",
        NoBush = "إزالة الشجيرات + عبور",
        NoTree = "إزالة الأشجار + عبور",
        GodMode = "وضع الخلود الآمن",
        AntiRagdoll = "منع السقوط",
        CustomMaxHealthEnabled = "تعديل أقصى صحة",
        CustomMaxHealth = "أقصى صحة (100-500)",
        ActionHeal = "علاج فوري [H]",
        ActionShield = "درع فوري [G]",
        Fly = "طيران [V]",
        FlySpeed = "سرعة الطيران",
        CtrlClickTP = "Ctrl + نقر انتقال",
        FastLoot = "نهب سريع (حماية الإنعاش)",
        FastLootMode = "وضع النهب السريع",
        FastLootExcludeRevive = "حماية إنعاش الأصدقاء",
        FastLootHold = "مدة الضغط",
        FastStrafe = "ستريف سريع باليمين",
        StrafeSpeed = "سرعة الستريف",
        Noclip = "اختراق الجدران [J]",
        Spinbot = "سبين بوت مطور",
        SpinMode = "طريقة الدوران",
        SpinSpeed = "سرعة الدوران",
        HitboxAI = "هيتبوكس AI (تشتيت الضرب)",
        HitboxAIMode = "وضع تشتيت الهيتبوكس",
        HitboxAIShift = "قوة الإزاحة",
        AntiAFK = "منع الطرد AFK",
        AutoWhitelistFriends = "قائمة بيضاء للأصدقاء",
        AutoReexecute = "إعادة تشغيل تلقائية",
        ActiveTheme = "ثيم الواجهة",
        RainbowTheme = "ألوان قوس قزح",
        HeadHalo = "هالة الملاك فوق الرأس",
        Language = "لغة الواجهة",
        SkinPreset = "سكن الشخصية (تلقائي)",
        ApplySkinNow = "تطبيق السكن الآن",
        ResetSkin = "استعادة الشخصية",
        SkinMorphPlaceholder = "اكتب اسم حساب روبلوكس أو ID...",
        SkinMorphBtn = "تحول",
        SaveCfg = "حفظ الإعدادات",
        RescanWorld = "إعادة مسح الخريطة",
    },
}
local CONFIG = {
    Keys = {
        Toggle = Enum.KeyCode.Insert,
        Unload = Enum.KeyCode.Delete,
        Noclip = Enum.KeyCode.J,
        Fly = Enum.KeyCode.V,
        ShoulderSwap = Enum.KeyCode.X,
        InstantHeal = Enum.KeyCode.H,
        InstantShield = Enum.KeyCode.G,
    },
    Theme = {
        BgMain = THEMES.Angel.BgMain,
        BgSidebar = THEMES.Angel.BgSidebar,
        BgHeader = THEMES.Angel.BgHeader,
        BgCard = THEMES.Angel.BgCard,
        BgCardHover = THEMES.Angel.BgCardHover,
        BgControl = THEMES.Angel.BgControl,
        Accent = THEMES.Angel.Accent,
        AccentGlow = THEMES.Angel.AccentGlow,
        TextMain = THEMES.Angel.TextMain,
        TextDim = THEMES.Angel.TextDim,
        Danger = Color3.fromRGB(255, 72, 92),
        Success = Color3.fromRGB(82, 235, 145),
        Warn = Color3.fromRGB(255, 195, 70),
        TargetGold = Color3.fromRGB(255, 225, 75),
        Border = THEMES.Angel.Border,
        RolePolice = Color3.fromRGB(75, 165, 255),
        RoleRobber = Color3.fromRGB(255, 75, 92),
        RoleCivilian = Color3.fromRGB(95, 235, 135),
        RoleUnknown = Color3.fromRGB(245, 185, 65),
    },
    GameData = {
        Roles = {
            Civilian = { "civilian", "civ", "citizen", "bystander", "hostage", "neutral" },
            Robber   = { "robber", "criminal", "crim", "heister", "thief", "gang", "outlaw", "bandit" },
            Police   = { "police", "cop", "swat", "guard", "security", "sheriff", "fbi", "officer", "law" },
        },
        GenericTeams = { "neutral", "lobby", "players", "playing", "default", "none", "spectator", "spectators", "waiting" },
        BagKeywords = {
            "duffelbag", "duffel", "lootbag", "moneybag", "cashbag", "goldbag", "jewelbag",
            "cash_bag", "money_bag", "loot_bag", "duffel_bag", "droppedbag", "groundbag", "stashbag",
            "bag", "satchel", "briefcase", "pouch", "sack", "backpack", "stash"
        },
        LootKeywords = {
            "loot", "cash", "money", "dollar", "gold", "jewel", "diamond", "ruby", "emerald",
            "treasure", "coin", "cashstack", "moneybundle", "goldbar", "bills", "bill",
            "moneystack", "cashpile", "moneypile", "banknote", "wad", "payout", "tablecash"
        },
        SellPointKeywords = {
            "sell", "sellpoint", "dealer", "pawn", "fence", "buyer", "blackmarket",
            "table", "counter", "register", "desk", "booth", "stand", "shop", "store"
        },
        BagExcludeKeywords = {
            "airbag", "sandbag", "punchbag", "sleepingbag", "garbage", "trash",
            "beanbag", "teabag", "bodybag", "baguette", "bagel",
            "ui", "gui", "hud", "screen", "monitor", "tv", "keyboard",
            "hat", "hair", "shirt", "pants", "wall", "floor", "door", "window",
            "wheel", "tire", "engine", "seat"
        },
        LootExcludeKeywords = {
            "atm", "kiosk", "terminal", "ui", "gui", "hud", "screen", "monitor",
            "tv", "keyboard", "wall", "floor", "door", "window", "car", "vehicle",
            "wheel", "tire", "seat", "engine", "truck", "van", "sedan", "garbage", "trash"
        },
        VehicleKeywords = {
            "car", "vehicle", "van", "truck", "sedan", "suv", "cruiser", "coupe", "moto", "bike", "heli", "boat", "chassis", "drive"
        },
        ReviveKeywords = {
            "revive", "heal", "rescue", "help", "medic", "carry", "drag", "stabilize", "bandag",
            "cuff", "arrest", "uncuff", "pickup", "pick up", "save", "resuscitate", "treat", "aid",
            "downed", "kurtar", "canlandir", "kaldir", "yardim", "tedavi"
        },
        HitSounds = {
            Classic = { SoundId = "rbxassetid://9119713951", BasePitch = 1.0, Step = 0.08 },
            Arcade  = { SoundId = "rbxassetid://6549339780", BasePitch = 0.92, Step = 0.11 },
            Crystal = { SoundId = "rbxassetid://5766898159", BasePitch = 1.05, Step = 0.07 },
        },
        HeartIcon = "rbxassetid://7733956134",
        ShieldIcon = "rbxassetid://7734056608",
        WeaponFallback = "rbxassetid://6034818372",
        ItemFallback = "rbxassetid://6034973115",
    },
}
local STATE = {
    Unloaded = false,
    Unlocked = false,
    MenuOpen = true,
    Language = "TR",
    KeyTier = "GOD",
    KeyInput = "OWNER",
    ActiveTheme = "Angel",
    RainbowTheme = false,
    HeadHalo = false,
    SkinPreset = "Off",
    SkinCustomTarget = "",
    AutoReexecute = true,
    Aimbot = true,
    RageMode = false,
    RageAutoFire = false,
    AimbotKey = "MouseButton2",
    AimbotMode = "Camera",
    AimbotPriority = "Crosshair",
    AimbotSticky = true,
    AimbotSmooth = 1.0,
    AimbotFOV = 180,
    AimbotPrediction = true,
    AutoPingPrediction = true,
    PredictionAmount = 0.13,
    ShowFOV = true,
    AimbotPart = "Head",
    WallCheck = false,
    SkipDowned = true,
    DownedMode = "Relaxed",
    SkipTeammates = true,
    AutoWhitelistFriends = true,
    WhitelistedPlayers = {},
    AutoFriendCache = {},
    Triggerbot = false,
    TriggerDelayMs = 35,
    HitboxExpander = false,
    HitboxPart = "HumanoidRootPart",
    HitboxSize = 6.5,
    HitboxTransparency = 0.75,
    SilentAim = true,
    BulletThroughCars = true,
    VehicleChamsEnabled = true,
    VehicleChamsTransparency = 0.72,
    SilentAimFOV = 220,
    SilentAimChance = 100,
    NoRecoil = false,
    NoSpread = false,
    InstantReload = false,
    RapidFire = false,
    FullAuto = false,
    AutoReload = true,
    BulletTracer = true,
    HitSoundEnabled = true,
    HitSoundMode = "Classic",
    CrosshairEnabled = true,
    HideGameCrosshair = false,
    CrosshairStyle = "Plus",
    CrosshairSize = 10,
    CrosshairGap = 4,
    CrosshairThickness = 2,
    CrosshairDot = true,
    CrosshairOutline = true,
    PlayerESP = true,
    BoxESP = false,
    SkeletonESP = true,
    Snaplines = false,
    SnaplineOrigin = "Bottom",
    OffscreenArrows = false,
    ChamsEnabled = true,
    ChamsMode = "3D Limbs",
    ChamsThroughWalls = true,
    ChamsRoleColor = true,
    ChamsTransparency = 0.45,
    LockerESP = false,
    PlayerMaxDist = 1500,
    ShowHealthArmor = false,
    ShowWeaponIcon = true,
    ShowItemValue = false,
    ShowRole = true,
    ShowCash = false,
    HexBars = false,
    RainbowRing = false,
    Fullbright = false,
    ChristmasNight = false,
    CameraFOVEnabled = false,
    CameraFOV = 85,
    AspectRatioEnabled = false,
    AspectRatio = 1.0,
    ShoulderSide = 1,
    ShoulderSwapEnabled = true,
    ShoulderOffsetDist = 3.2,
    ShoulderSmooth = 14,
    CameraESP = true,
    CameraMaxDist = 160,
    BagESP = true,
    BagMaxDist = 300,
    LootESP = true,
    LootMaxDist = 220,
    NoBush = false,
    NoTree = false,
    NoDoorVisual = false,
    GodMode = false,
    AntiRagdoll = true,
    CustomMaxHealthEnabled = false,
    CustomMaxHealth = 100,
    Fly = false,
    FlySpeed = 65,
    Noclip = false,
    CtrlClickTP = false,
    AntiAFK = true,
    FastLoot = true,
    FastLootMode = "Safe",
    FastLootExcludeRevive = true,
    FastLootHold = 0.14,
    FastStrafe = false,
    StrafeSpeed = 28,
    Spinbot = false,
    SpinMode = "Motor6D",
    SpinSpeed = 40,
    HitboxAI = false,
    HitboxAIMode = "AntiAimLean",
    HitboxAIShift = 1.6,
}
local Runtime = {}
local Caches = {
    Connections = {},
    PlayerESP = {},
    Chams = {},
    LockerVisuals = {},
    Camera = {},
    Bag = {},
    Loot = {},
    VehicleParts = {},
    VehicleModels = {},
    VehicleChams = {},
    FoliageBackup = {},
    CharacterSet = {},
    Role = {},
    Cash = {},
    Loadout = {},
    ItemRegistry = {},
    GameCrosshairs = {},
    NoclipBackup = {},
    NoclipParts = {},
    PromptBackup = {},
    HitboxBackup = {},
    HookedHumanoids = setmetatable({}, { __mode = "k" }),
    DefaultCameraFOV = Camera and Camera.FieldOfView or 70,
    SavedLighting = {
        GlobalShadows = Services.Lighting.GlobalShadows,
        Brightness = Services.Lighting.Brightness,
        Ambient = Services.Lighting.Ambient,
        OutdoorAmbient = Services.Lighting.OutdoorAmbient,
        FogEnd = Services.Lighting.FogEnd,
        ClockTime = Services.Lighting.ClockTime,
    },
    DefaultMaxHealth = nil,
    LockedPlayer = nil,
}
local Utils = {}
local PlayerMod = {}
local SkinMod = {}
local Combat = {}
local ESP = {}
local World = {}
local UI = {
    UIRefreshCallbacks = {},
    NavButtons = {},
    ThemeUpdaters = {},
    SelectedCatIndex = 1,
    SelectedSubIndex = 1,
}
function Utils.T(key)
    local lang = LOCALE[STATE.Language] or LOCALE.TR
    return lang[key] or LOCALE.EN[key] or key
end
function Runtime.CanFile()
    return typeof(writefile) == "function" and typeof(readfile) == "function" and typeof(isfile) == "function"
end
function Runtime.GetGuiParent()
    if typeof(gethui) == "function" then
        local ok, res = pcall(gethui)
        if ok and typeof(res) == "Instance" then return res end
    end
    local ok, core = pcall(function() return GetService("CoreGui") end)
    if ok and core then return core end
    return LocalPlayer:WaitForChild("PlayerGui")
end
function Utils.WrapC(fn)
    return typeof(newcclosure) == "function" and newcclosure(fn) or fn
end
function Utils.RandomTag(len)
    local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    local out = {}
    for i = 1, (len or 10) do
        local idx = math.random(1, #chars)
        out[i] = string.sub(chars, idx, idx)
    end
    return table.concat(out)
end
function Utils.Track(conn)
    table.insert(Caches.Connections, conn)
    return conn
end
function Utils.SaveConfig()
    if not Runtime.CanFile() then return end
    local copy = {}
    for k, v in pairs(STATE) do
        if k ~= "Unloaded" and k ~= "MenuOpen" and k ~= "AutoFriendCache" and k ~= "Fly" and k ~= "Unlocked" and k ~= "KeyTier" and k ~= "KeyInput" then
            copy[k] = v
        end
    end
    pcall(function()
        local userFile = "panpa_settings_user_" .. tostring(LocalPlayer.UserId) .. ".json"
        writefile(userFile, Services.HttpService:JSONEncode(copy))
        writefile(CONFIG_FILE, Services.HttpService:JSONEncode(copy))
    end)
end
function Utils.LoadConfig()
    if not Runtime.CanFile() then return end
    pcall(function()
        local userFile = "panpa_settings_user_" .. tostring(LocalPlayer.UserId) .. ".json"
        local source = isfile(userFile) and userFile or CONFIG_FILE
        if isfile(source) then
            local data = Services.HttpService:JSONDecode(readfile(source))
            if typeof(data) == "table" then
                for k, v in pairs(data) do
                    if k ~= "KeyTier" and k ~= "KeyInput" and k ~= "Unlocked" and STATE[k] ~= nil and typeof(STATE[k]) == typeof(v) then STATE[k] = v end
                end
                if STATE.HitboxAIMode ~= "AntiAimLean" and STATE.HitboxAIMode ~= "MicroDesync" and STATE.HitboxAIMode ~= "Adaptive" then
                    STATE.HitboxAIMode = "AntiAimLean"
                end
                STATE.HitboxAIShift = math.clamp(tonumber(STATE.HitboxAIShift) or 1.6, 0.5, 3.5)
                local limits = {
                    CameraFOV = {40, 120}, CrosshairSize = {2, 40},
                    CrosshairGap = {0, 30}, CrosshairThickness = {1, 8},
                    ShoulderOffsetDist = {0, 8}, ShoulderSmooth = {1, 30},
                    PlayerMaxDist = {25, 5000}, ChamsTransparency = {0, 1},
                    AimbotFOV = {10, 700}, AspectRatio = {0.5, 2.5},
                }
                for key, range in pairs(limits) do
                    STATE[key] = math.clamp(tonumber(STATE[key]) or range[1], range[1], range[2])
                end
                if not THEMES[STATE.ActiveTheme] then STATE.ActiveTheme = "Champagne" end
                if not LOCALE[STATE.Language] then STATE.Language = "TR" end
                STATE.AimbotMode = "Camera" -- discard any saved Mouse mode
                STATE.ActiveTheme = "Champagne" -- Violet palette is defined under legacy key for compatibility
                -- Preserve stored visibility options instead of forcing defaults.
            end
        end
    end)
end
function Utils.MatchKeyword(str, list)
    if not str then return false end
    local low = string.lower(tostring(str))
    for _, kw in ipairs(list) do
        if string.find(low, kw, 1, true) then return true end
    end
    return false
end
function Utils.IsExactGeneric(str)
    if not str then return true end
    local low = string.lower(tostring(str))
    if low == "" then return true end
    for _, g in ipairs(CONFIG.GameData.GenericTeams) do
        if low == g then return true end
    end
    return false
end
function Utils.IsBagName(name)
    if not name then return false end
    local low = string.lower(tostring(name))
    for _, ex in ipairs(CONFIG.GameData.BagExcludeKeywords) do
        if string.find(low, ex, 1, true) then return false end
    end
    return Utils.MatchKeyword(low, CONFIG.GameData.BagKeywords)
end
function Utils.IsLootName(name)
    if not name then return false end
    local low = string.lower(tostring(name))
    for _, ex in ipairs(CONFIG.GameData.LootExcludeKeywords) do
        if string.find(low, ex, 1, true) then return false end
    end
    return Utils.MatchKeyword(low, CONFIG.GameData.LootKeywords)
end
function Utils.GetThemeColor(offset)
    if not STATE.RainbowTheme then return CONFIG.Theme.Accent end
    return Color3.fromHSV(((os.clock() * 0.22) + (offset or 0)) % 1, 0.85, 1)
end
function Utils.FormatMoney(n)
    local s = tostring(math.floor(tonumber(n) or 0))
    local k
    while true do
        s, k = string.gsub(s, "^(-?%d+)(%d%d%d)", "%1,%2")
        if k == 0 then break end
    end
    return "$" .. s
end
function Utils.NormalizeAssetId(val)
    if typeof(val) == "number" and val > 0 then return "rbxassetid://" .. tostring(val)
    elseif typeof(val) == "string" and val ~= "" then
        if string.find(val, "rbxassetid://") or string.find(val, "rbxthumb://") or string.find(val, "http") then return val end
        local num = tonumber(val)
        if num and num > 0 then return "rbxassetid://" .. tostring(num) end
    end
    return nil
end
function Utils.ShowToast(msg, col)
    if UI.ToastCallback then UI.ToastCallback(msg, col) end
end
function Utils.GetPingSeconds()
    if Services.Stats then
        local ok, ms = pcall(function()
            return Services.Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
        end)
        if ok and typeof(ms) == "number" and ms > 0 then
            return math.clamp(ms / 1000, 0.03, 0.35)
        end
    end
    return STATE.PredictionAmount
end
local TIER_RANK = { BASIC = 1, PRO = 2, GOD = 3 }
function Utils.HasTier(minTier)
    return (STATE.Unlocked == true) and (TIER_RANK[STATE.KeyTier] or 0) >= (TIER_RANK[minTier] or 3)
end
function Utils.EnforceTierLimits()
    if not Utils.HasTier("PRO") then
        STATE.SilentAim = false; STATE.Triggerbot = false; STATE.NoRecoil = false; STATE.NoSpread = false
        -- Keep saved settings intact across script restarts.
        -- Only reset session-only movement states that could affect networking.
        STATE.Fly = false
        STATE.Noclip = false
    end
    if not Utils.HasTier("GOD") then
        STATE.RageMode = false; STATE.RageAutoFire = false
        STATE.HitboxExpander = false; STATE.InstantReload = false; STATE.RapidFire = false; STATE.FullAuto = false
        STATE.RainbowRing = false; STATE.GodMode = false; STATE.CustomMaxHealthEnabled = false
        STATE.Spinbot = false; STATE.HitboxAI = false; STATE.CtrlClickTP = false
        STATE.HeadHalo = false; STATE.RainbowTheme = false; STATE.SkinPreset = "Off"
    end
end
Utils.LoadConfig()
do
    local elapsed=0
    Utils.Track(Services.RunService.Heartbeat:Connect(function(dt)
        if STATE.Unloaded then return end
        elapsed=elapsed+dt
        if elapsed>=20 then
            elapsed=0
            if STATE.Unlocked then pcall(Utils.SaveConfig) end
        end
    end))
end
STATE.RageMode = false
STATE.RageAutoFire = false
do
    local t = THEMES[STATE.ActiveTheme] or THEMES.Cat
    for k, v in pairs(t) do
        if CONFIG.Theme[k] ~= nil then CONFIG.Theme[k] = v end
    end
end
do
    local qot = queue_on_teleport or (syn and syn.queue_on_teleport) or (fluxus and fluxus.queue_on_teleport) or queueonteleport
    local queued = false
    if qot then
        LocalPlayer.OnTeleport:Connect(function(tpState)
            if STATE.Unloaded or not STATE.AutoReexecute or queued then return end
            if tpState == Enum.TeleportState.Started or tpState == Enum.TeleportState.InProgress then
                Utils.SaveConfig()
                queued = true
                local payload = nil
                local env = typeof(getgenv) == "function" and getgenv() or _G
                if env and typeof(env.DemonSource) == "string" and #env.DemonSource > 50 then
                    payload = env.DemonSource
                elseif env and typeof(env.DemonURL) == "string" and #env.DemonURL > 8 then
                    payload = string.format('loadstring(game:HttpGet(%q))()', env.DemonURL)
                elseif Runtime.CanFile() and isfile(SCRIPT_CACHE_FILE) then
                    payload = string.format('if isfile(%q) then loadstring(readfile(%q))() end', SCRIPT_CACHE_FILE, SCRIPT_CACHE_FILE)
                end
                if payload then pcall(qot, payload) end
            end
        end)
    end
end
do
    local ItemPriceKeys = { "price", "cost", "value", "worth", "sellprice", "shopprice", "buyprice", "itemvalue", "gunprice", "weaponprice" }
    local QtyKeys = { "qty", "quantity", "count", "stack", "stacks" }
    local BankExclude = { "bank", "balance", "account", "vault", "stored", "lifetime", "earned", "score", "exp", "level", "max", "money", "cash" }
    local CarriedKeys = { "dirty", "stolen", "bagcash", "lootcash", "dropcash", "bagvalue", "lootvalue", "heldcash" }
    function Utils.ExtractItemPrice(inst)
        if not inst then return 0 end
        for k, v in pairs(inst:GetAttributes()) do
            if typeof(v) == "number" and v > 0 and Utils.MatchKeyword(k, ItemPriceKeys) and not Utils.MatchKeyword(k, BankExclude) then
                return v
            end
        end
        for _, ch in ipairs(inst:GetChildren()) do
            if (ch:IsA("IntValue") or ch:IsA("NumberValue")) and ch.Value > 0 and Utils.MatchKeyword(ch.Name, ItemPriceKeys) and not Utils.MatchKeyword(ch.Name, BankExclude) then
                return ch.Value
            end
        end
        return 0
    end
    function Utils.ExtractQty(inst)
        if not inst then return 1 end
        for k, v in pairs(inst:GetAttributes()) do
            if typeof(v) == "number" and v >= 1 and Utils.MatchKeyword(k, QtyKeys) then return math.floor(v) end
        end
        for _, ch in ipairs(inst:GetChildren()) do
            if (ch:IsA("IntValue") or ch:IsA("NumberValue")) and ch.Value >= 1 and Utils.MatchKeyword(ch.Name, QtyKeys) then return math.floor(ch.Value) end
        end
        return 1
    end
    function Utils.ExtractImage(inst)
        if not inst then return nil end
        if inst:IsA("Tool") and inst.TextureId ~= "" then
            local n = Utils.NormalizeAssetId(inst.TextureId)
            if n then return n end
        elseif (inst:IsA("ImageLabel") or inst:IsA("ImageButton")) and inst.Image ~= "" then
            return Utils.NormalizeAssetId(inst.Image) or inst.Image
        end
        for k, v in pairs(inst:GetAttributes()) do
            local lk = string.lower(k)
            if string.find(lk, "icon") or string.find(lk, "image") or string.find(lk, "tex") or string.find(lk, "img") then
                local n = Utils.NormalizeAssetId(v)
                if n then return n end
            end
        end
        local imgObj = inst:FindFirstChildWhichIsA("ImageLabel", true) or inst:FindFirstChildWhichIsA("ImageButton", true)
        if imgObj and imgObj.Image ~= "" then return Utils.NormalizeAssetId(imgObj.Image) or imgObj.Image end
        return nil
    end
    function Utils.IsCarriedCashKey(keyName)
        local lk = string.lower(tostring(keyName))
        if Utils.MatchKeyword(lk, CarriedKeys) then return true end
        return false
    end
    function Utils.BuildItemRegistryAsync()
        task.spawn(function()
            task.wait(0.35)
            local containers = { Services.ReplicatedStorage, Services.StarterPack }
            for _, cont in ipairs(containers) do
                if cont then
                    local desc = cont:GetDescendants()
                    for i = 1, #desc do
                        if STATE.Unloaded then return end
                        local inst = desc[i]
                        if inst:IsA("Tool") or inst:IsA("Model") or inst:IsA("Configuration") then
                            local key = string.lower(inst.Name)
                            if key ~= "" and key ~= "handle" then
                                local img, price = Utils.ExtractImage(inst), Utils.ExtractItemPrice(inst)
                                if img or price > 0 then
                                    local ex = Caches.ItemRegistry[key]
                                    if not ex then
                                        Caches.ItemRegistry[key] = { Image = img, Price = price }
                                    else
                                        if img and not ex.Image then ex.Image = img end
                                        if price > ex.Price then ex.Price = price end
                                    end
                                end
                            end
                        end
                        if i % 150 == 0 then task.wait() end
                    end
                end
            end
            local pg = LocalPlayer:FindFirstChild("PlayerGui")
            if pg then
                local desc = pg:GetDescendants()
                for i = 1, #desc do
                    if STATE.Unloaded then return end
                    local inst = desc[i]
                    if inst:IsA("TextLabel") and inst.Text ~= "" and string.find(inst.Text, "$", 1, true) then
                        local clean = string.gsub(inst.Text, ",", "")
                        local numStr = string.match(clean, "%$(%d+)")
                        local price = numStr and tonumber(numStr) or 0
                        if price > 0 and inst.Parent then
                            local key = string.lower(inst.Parent.Name)
                            if key ~= "" and key ~= "frame" and key ~= "holder" and key ~= "container" then
                                local ex = Caches.ItemRegistry[key]
                                if not ex then Caches.ItemRegistry[key] = { Image = Utils.ExtractImage(inst.Parent), Price = price }
                                elseif price > ex.Price then ex.Price = price end
                            end
                        end
                    end
                    if i % 150 == 0 then task.wait() end
                end
            end
        end)
    end
end
function PlayerMod.CheckFriendAsync(plr)
    if not plr or plr == LocalPlayer or plr.UserId <= 0 then return end
    if STATE.AutoFriendCache[plr.UserId] ~= nil then return end
    STATE.AutoFriendCache[plr.UserId] = false
    task.spawn(function()
        local ok, isFr = pcall(function() return LocalPlayer:IsFriendsWith(plr.UserId) end)
        if ok and isFr then STATE.AutoFriendCache[plr.UserId] = true end
    end)
end
function PlayerMod.IsWhitelisted(plr)
    if not plr or plr == LocalPlayer then return false end
    if STATE.WhitelistedPlayers[tostring(plr.UserId)] == true or STATE.WhitelistedPlayers[plr.Name] == true then return true end
    if STATE.AutoWhitelistFriends and STATE.AutoFriendCache[plr.UserId] == true then return true end
    return false
end
function PlayerMod.GetRole(player)
    if not player then return "UNKNOWN", CONFIG.Theme.RoleUnknown end
    if player ~= LocalPlayer then
        if STATE.AutoFriendCache[player.UserId] == nil then
            PlayerMod.CheckFriendAsync(player)
        end
        if STATE.AutoFriendCache[player.UserId] == true then
            return "FRIEND", Color3.fromRGB(78, 226, 128)
        end
    end
    local now = os.clock()
    local cached = Caches.Role[player]
    if cached and now < cached.Expires then return cached.Role, cached.Color end
    local candidates = {}
    if player.Team and not Utils.IsExactGeneric(player.Team.Name) then table.insert(candidates, player.Team.Name) end
    for _, folderName in ipairs({ "leaderstats", "Data", "Stats", "PlayerData", "Status", "Info" }) do
        local folder = player:FindFirstChild(folderName)
        if folder then
            for _, item in ipairs(folder:GetChildren()) do
                if item:IsA("StringValue") or item:IsA("ObjectValue") then table.insert(candidates, tostring(item.Value))
                elseif item:IsA("BoolValue") and item.Value == true then table.insert(candidates, item.Name) end
            end
        end
    end
    for _, src in ipairs({ player, player.Character }) do
        if src then
            for k, v in pairs(src:GetAttributes()) do
                local lk = string.lower(k)
                if string.find(lk, "role") or string.find(lk, "team") or string.find(lk, "class")
                    or string.find(lk, "job") or string.find(lk, "faction") or string.find(lk, "side") then
                    table.insert(candidates, typeof(v) == "boolean" and k or tostring(v))
                end
            end
        end
    end
    local r, c, found = "UNKNOWN", CONFIG.Theme.RoleUnknown, false
    for _, raw in ipairs(candidates) do
        if Utils.MatchKeyword(raw, CONFIG.GameData.Roles.Police) then r, c, found = "POLICE", CONFIG.Theme.RolePolice, true; break
        elseif Utils.MatchKeyword(raw, CONFIG.GameData.Roles.Robber) then r, c, found = "ROBBER", CONFIG.Theme.RoleRobber, true; break
        elseif Utils.MatchKeyword(raw, CONFIG.GameData.Roles.Civilian) then r, c, found = "CIVILIAN", CONFIG.Theme.RoleCivilian, true; break end
    end
    if not found and player.Team and not Utils.IsExactGeneric(player.Team.Name) then
        r, c = string.upper(player.Team.Name), player.TeamColor.Color
    end
    Caches.Role[player] = { Role = r, Color = c, Expires = now + 0.12 }
    return r, c
end
function PlayerMod.GetCarriedCash(player)
    if not player then return 0 end
    local now = os.clock()
    local cached = Caches.Cash[player]
    if cached and now < cached.Expires then return cached.Value or 0 end
    local found, seen, matched = 0, {}, false
    local function readSource(src)
        if not src or seen[src] then return end
        seen[src] = true
        for k, v in pairs(src:GetAttributes()) do
            if typeof(v) == "number" and v > 0 and Utils.IsCarriedCashKey(k) then
                found += v
                matched = true
            end
        end
        for _, child in ipairs(src:GetChildren()) do
            if (child:IsA("IntValue") or child:IsA("NumberValue"))
                and child.Value > 0 and Utils.IsCarriedCashKey(child.Name) then
                found += child.Value
                matched = true
            end
        end
    end
    readSource(player)
    readSource(player.Character)
    for _, root in ipairs({ player, player.Character }) do
        if root then
            local queue = {{root, 0}}
            local idx = 1
            while idx <= #queue and idx <= 180 do
                local node, depth = queue[idx][1], queue[idx][2]
                idx += 1
                if depth < 4 then
                    for _, child in ipairs(node:GetChildren()) do
                        if child:IsA("Folder") or child:IsA("Configuration") then
                            readSource(child)
                            queue[#queue + 1] = {child, depth + 1}
                        end
                    end
                end
            end
        end
    end
    Caches.Cash[player] = { Value = found, Matched = matched, Expires = now + 1.2 }
    return found
end
function PlayerMod.GetStrictSquadId(plr)
    if not plr then return nil end
    for _, src in ipairs({ plr, plr.Character }) do
        if src then
            for k, v in pairs(src:GetAttributes()) do
                local lk = string.lower(k)
                if lk == "squad" or lk == "party" or lk == "clan" or lk == "crew" or lk == "guild" or lk == "squadid" or lk == "partyid" or lk == "clanid" then
                    local sv = tostring(v)
                    if v ~= nil and v ~= false and not Utils.IsExactGeneric(sv) and sv ~= "0" and sv ~= "nil" then return sv end
                end
            end
        end
    end
    for _, folderName in ipairs({ "Squad", "Party", "Clan", "Crew" }) do
        local f = plr:FindFirstChild(folderName)
        if f then
            for _, item in ipairs(f:GetChildren()) do
                if item:IsA("StringValue") or item:IsA("IntValue") or item:IsA("ObjectValue") then
                    local val = tostring(item.Value)
                    if not Utils.IsExactGeneric(val) and val ~= "0" and val ~= "nil" then return val end
                end
            end
        end
    end
    return nil
end
function PlayerMod.IsTeammate(plr)
    if not plr or plr == LocalPlayer then return false end
    if PlayerMod.IsWhitelisted(plr) then return true end
    if LocalPlayer.Team ~= nil and plr.Team ~= nil then
        if not Utils.IsExactGeneric(LocalPlayer.Team.Name) and LocalPlayer.Team == plr.Team then return true end
    end
    local mySq = PlayerMod.GetStrictSquadId(LocalPlayer)
    return mySq ~= nil and PlayerMod.GetStrictSquadId(plr) == mySq
end
function PlayerMod.IsDowned(plr, char, hum)
    if not char or not hum then return false end
    if hum.Health <= 0 then return true end
    local st = hum:GetState()
    if hum.PlatformStand or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown then return true end
    for _, src in ipairs({ char, hum, plr }) do
        if src then
            for k, v in pairs(src:GetAttributes()) do
                local lk = string.lower(k)
                if (string.find(lk, "down") or string.find(lk, "knock") or string.find(lk, "ragdoll")
                    or string.find(lk, "reviv") or string.find(lk, "bleed") or string.find(lk, "crawl")
                    or string.find(lk, "incap") or string.find(lk, "baygin")) and (v == true or (typeof(v) == "number" and v > 0 and string.find(lk, "bleed"))) then
                    return true
                end
            end
        end
    end
    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("BoolValue") and child.Value == true then
            local ln = string.lower(child.Name)
            if string.find(ln, "down") or string.find(ln, "knock") or string.find(ln, "ragdoll") or string.find(ln, "crawl") or string.find(ln, "incap") then return true end
        end
    end
    if STATE.DownedMode == "Strict" then
        local root, head = char:FindFirstChild("HumanoidRootPart"), char:FindFirstChild("Head")
        if root and head and (head.Position.Y - root.Position.Y) < 0.2 and hum.MoveDirection.Magnitude < 0.05 then return true end
    end
    return false
end
function PlayerMod.GetWeaponAndLoadout(player, char)
    if not player or not char then return nil, nil, 0 end
    local now = os.clock()
    local cached = Caches.Loadout[player]
    if cached and now < cached.Expires then return cached.WeaponImg, cached.WeaponName, cached.TotalValue end
    local tool = char:FindFirstChildOfClass("Tool")
    local nameHint = tool and tool.Name or nil
    if not tool then
        for _, child in ipairs(char:GetChildren()) do
            if child:IsA("Model") then
                local ln = string.lower(child.Name)
                if child:GetAttribute("Equipped") or child:GetAttribute("Held") or child:GetAttribute("IsWeapon")
                    or Utils.MatchKeyword(ln, { "gun", "rifle", "pistol", "shotgun", "smg", "ak", "m4", "mp5", "sniper", "knife", "weapon" }) then
                    tool = child; nameHint = child.Name; break
                end
            end
        end
    end
    if not nameHint then
        for k, v in pairs(player:GetAttributes()) do
            local lk = string.lower(k)
            if (string.find(lk, "weapon") or string.find(lk, "gun") or string.find(lk, "equipped"))
                and typeof(v) == "string" and v ~= "" and string.lower(v) ~= "none" then
                nameHint = v; break
            end
        end
    end
    if not nameHint then
        for _, src in ipairs({char, player}) do
            for _, key in ipairs({"CurrentWeapon", "EquippedWeapon", "WeaponName", "HeldWeapon", "CurrentGun"}) do
                local obj = src:FindFirstChild(key)
                local value = obj and (obj:IsA("StringValue") and obj.Value or nil) or src:GetAttribute(key)
                if typeof(value) == "string" and value ~= "" and value ~= "None" then
                    nameHint = value
                    break
                end
            end
            if nameHint then break end
        end
    end
    local wImg = tool and Utils.ExtractImage(tool) or nil
    if not wImg and nameHint then
        local reg = Caches.ItemRegistry[string.lower(nameHint)]
        if reg and reg.Image then wImg = reg.Image
        else
            local isWep = Utils.MatchKeyword(nameHint, { "gun", "rifle", "pistol", "shotgun", "smg", "ak", "m4", "mp5", "sniper", "knife", "bat", "weapon" })
            wImg = nil -- only display real game-provided weapon assets
        end
    end
    local totalItemVal, seenNames, countedItems = 0, {}, {}
    local currencyIgnore = { "cash", "money", "dollar", "bank", "balance", "wallet", "coin", "coins", "gem", "gems", "gold", "credit", "credits", "bounty", "xp", "exp", "level", "points" }
    local function isCurrencyName(nm)
        local l = string.lower(tostring(nm))
        for _, kw in ipairs(currencyIgnore) do
            if l == kw or string.find(l, "bank") or string.find(l, "balance") or string.find(l, "wallet") then return true end
        end
        return false
    end
    local function addItemPrice(itemInst, itemNameOverride, qtyOverride)
        if itemInst and seenNames[itemInst] then return end
        if itemInst then seenNames[itemInst] = true end
        local nm = itemNameOverride or (itemInst and itemInst.Name) or ""
        if nm == "" or isCurrencyName(nm) then return end
        local identity = string.lower(nm)
        if itemInst and itemInst:IsA("Tool") then countedItems[identity] = (countedItems[identity] or 0) + 1 end
        local p = itemInst and Utils.ExtractItemPrice(itemInst) or 0
        if p <= 0 then
            local reg = Caches.ItemRegistry[string.lower(nm)]
            if reg and reg.Price > 0 then p = reg.Price end
        end
        if p > 0 then
            local q = qtyOverride or (itemInst and Utils.ExtractQty(itemInst) or 1)
            totalItemVal += p * math.max(q, 1)
        end
    end
    for _, ch in ipairs(char:GetChildren()) do
        if ch:IsA("Tool") or (ch:IsA("Model") and (ch:GetAttribute("IsWeapon") or ch:GetAttribute("Equipped"))) then
            addItemPrice(ch)
        end
    end
    local bp = player:FindFirstChild("Backpack")
    if bp then
        for _, item in ipairs(bp:GetChildren()) do
            if item:IsA("Tool") or item:IsA("Folder") or item:IsA("Model") then
                addItemPrice(item)
            elseif (item:IsA("IntValue") or item:IsA("NumberValue")) and item.Value > 0 and not isCurrencyName(item.Name) then
                local reg = Caches.ItemRegistry[string.lower(item.Name)]
                if reg and reg.Price > 0 then totalItemVal += reg.Price * math.max(math.floor(item.Value), 1) end
            end
        end
    end
    for _, folderName in ipairs({ "Inventory", "Loadout", "Gear", "Items", "Hotbar" }) do
        local f = player:FindFirstChild(folderName)
        if f then
            for _, item in ipairs(f:GetChildren()) do
                if item:IsA("IntValue") or item:IsA("NumberValue") then
                    if item.Value > 0 and not isCurrencyName(item.Name) then
                        local reg = Caches.ItemRegistry[string.lower(item.Name)]
                        if reg and reg.Price > 0 then totalItemVal += reg.Price * math.max(math.floor(item.Value), 1) end
                    end
                elseif item:IsA("StringValue") and item.Value ~= "" then
                    addItemPrice(nil, item.Value, 1)
                else
                    addItemPrice(item)
                end
            end
        end
    end
    local scanned = 0
    local function scanInventory(root, depth)
        if not root or depth > 4 or scanned > 160 then return end
        for _, entry in ipairs(root:GetChildren()) do
            scanned += 1
            if scanned > 160 then break end
            if entry:IsA("Tool") or entry:IsA("Model") then
                if depth > 0 then addItemPrice(entry) end
            elseif entry:IsA("Folder") or entry:IsA("Configuration") then
                scanInventory(entry, depth + 1)
            elseif entry:IsA("StringValue") and entry.Value ~= "" then
                if depth > 0 then addItemPrice(nil, entry.Value, 1) end
            elseif (entry:IsA("IntValue") or entry:IsA("NumberValue")) and entry.Value > 0 and not isCurrencyName(entry.Name) then
                local reg = Caches.ItemRegistry[string.lower(entry.Name)]
                if reg and reg.Price > 0 then
                    if depth > 0 then totalItemVal += reg.Price * math.max(math.floor(entry.Value), 1) end
                end
            end
        end
    end
    for _, folderName in ipairs({"Inventory", "Loadout", "Gear", "Items", "Hotbar", "Bag", "BackpackItems"}) do
        local folder = player:FindFirstChild(folderName)
        if folder then scanInventory(folder, 0) end
    end
    Caches.Loadout[player] = { WeaponImg = wImg, WeaponName = nameHint, TotalValue = totalItemVal, Expires = now + 0.25 }
    return wImg, nameHint, totalItemVal
end
function PlayerMod.ReadArmor(player, character, humanoid)
    local armor, maxArmor = 0, 100
    for _, src in ipairs({ character, humanoid, player }) do
        if src then
            for k, v in pairs(src:GetAttributes()) do
                if typeof(v) == "number" then
                    local lk = string.lower(k)
                    if string.find(lk, "maxarmor") or string.find(lk, "maxarmour") or string.find(lk, "maxshield") then maxArmor = math.max(v, 1)
                    elseif string.find(lk, "armor") or string.find(lk, "armour") or string.find(lk, "shield") or string.find(lk, "vest") or string.find(lk, "kevlar") then armor = v end
                end
            end
        end
    end
    for _, folderName in ipairs({ "Data", "Stats", "PlayerData", "Status", "Info" }) do
        local f = player and player:FindFirstChild(folderName)
        if f then
            for _, item in ipairs(f:GetChildren()) do
                if item:IsA("IntValue") or item:IsA("NumberValue") then
                    local ln = string.lower(item.Name)
                    if string.find(ln, "maxarmor") or string.find(ln, "maxarmour") or string.find(ln, "maxshield") then
                        maxArmor = math.max(item.Value, 1)
                    elseif string.find(ln, "armor") or string.find(ln, "armour") or string.find(ln, "shield") or string.find(ln, "vest") then
                        armor = math.max(armor, item.Value)
                    end
                end
            end
        end
    end
    return math.clamp(armor, 0, maxArmor), maxArmor
end
do
    local SavedAutoRotate = nil
    local SavedRootC0 = nil
    local SpinAngle = 0
    local FlyVel, FlyGyro = nil, nil
    local FlySmoothVelocity = Vector3.zero
    local FlyLastPosition, FlyLastTick = nil, nil
    local FlyCorrectionUntil = 0
    local FlyLastNotice = 0
    local AppliedHitboxOffset = Vector3.zero
    local SavedHitboxJoints = {}
    local HitboxPhase = 0
    local function activateToolReliably(char, hum, targetTool)
        local prevTool = char:FindFirstChildOfClass("Tool")
        if prevTool == targetTool then prevTool = nil end
        pcall(function()
            if targetTool.Parent ~= char then hum:EquipTool(targetTool) end
        end)
        task.wait(0.06)
        pcall(function() targetTool:Activate() end)
        for _, desc in ipairs(targetTool:GetDescendants()) do
            if desc:IsA("RemoteEvent") then
                local ln = string.lower(desc.Name)
                if Utils.MatchKeyword(ln, { "use", "apply", "equip", "activate", "heal", "armor", "shield", "plate", "vest" }) then
                    pcall(function() desc:FireServer() end)
                end
            end
        end
        if Services.VirtualInputManager and Camera then
            local cx, cy = Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y * 0.5
            pcall(function()
                Services.VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, true, game, 1)
                task.wait(0.05)
                Services.VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 1)
            end)
        end
        if prevTool and prevTool.Parent == LocalPlayer:FindFirstChild("Backpack") then
            task.delay(0.35, function()
                if hum and hum.Parent and prevTool.Parent then pcall(function() hum:EquipTool(prevTool) end) end
            end)
        end
    end
    function PlayerMod.EnforceHealth(char, hum)
        STATE.GodMode = false
        STATE.CustomMaxHealthEnabled = false
        if STATE.Unloaded or not char or not hum or not hum.Parent then return end
        if Caches.DefaultMaxHealth == nil then Caches.DefaultMaxHealth = math.max(hum.MaxHealth, 100) end
        if STATE.CustomMaxHealthEnabled then
            local targetMax = math.clamp(STATE.CustomMaxHealth, 100, 500)
            pcall(function()
                if math.abs(hum.MaxHealth - targetMax) > 0.01 then
                    local ratio = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
                    hum.MaxHealth = targetMax
                    hum.Health = STATE.GodMode and targetMax or math.clamp(targetMax * ratio, 1, targetMax)
                end
            end)
        elseif Caches.DefaultMaxHealth and hum.MaxHealth ~= Caches.DefaultMaxHealth then
            pcall(function()
                hum.MaxHealth = Caches.DefaultMaxHealth
                if hum.Health > Caches.DefaultMaxHealth then hum.Health = Caches.DefaultMaxHealth end
            end)
        end
        if STATE.GodMode or STATE.AntiRagdoll then
            pcall(function()
                hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
                hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                if hum.PlatformStand and not STATE.Fly then hum.PlatformStand = false end
            end)
        else
            pcall(function()
                hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
                hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
            end)
        end
        if STATE.GodMode then
            pcall(function()
                hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
                hum.BreakJointsOnDeath = false
                hum.RequiresNeck = false
                if hum:GetState() == Enum.HumanoidStateType.Dead then hum:ChangeState(Enum.HumanoidStateType.Running) end
                if hum.Health < hum.MaxHealth then hum.Health = hum.MaxHealth end
            end)
        else
            pcall(function()
                hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
                hum.RequiresNeck = true
            end)
        end
    end
    function PlayerMod.ApplyHealthLimits(char)
        if STATE.Unloaded or not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        if not Caches.HookedHumanoids[hum] then
            Caches.HookedHumanoids[hum] = true
            Utils.Track(hum.HealthChanged:Connect(function(newHp)
                if not STATE.Unloaded and STATE.GodMode and newHp < hum.MaxHealth then
                    pcall(function() hum.Health = hum.MaxHealth end)
                end
            end))
            Utils.Track(hum.StateChanged:Connect(function(_, newState)
                if STATE.Unloaded then return end
                if (STATE.GodMode or STATE.AntiRagdoll) and (newState == Enum.HumanoidStateType.Ragdoll or newState == Enum.HumanoidStateType.FallingDown) then
                    pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
                end
                if STATE.GodMode and newState == Enum.HumanoidStateType.Dead then
                    pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false); hum:ChangeState(Enum.HumanoidStateType.Running); hum.Health = hum.MaxHealth end)
                end
            end))
        end
        PlayerMod.EnforceHealth(char, hum)
    end
    function PlayerMod.InstantHeal()
        task.spawn(function()
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if not char or not hum then return end
            local targetMax = STATE.CustomMaxHealthEnabled and math.clamp(STATE.CustomMaxHealth, 100, 500) or hum.MaxHealth
            pcall(function() hum.MaxHealth = targetMax; hum.Health = targetMax end)
            local medKW = { "med", "heal", "bandag", "firstaid", "kit", "syringe", "painkiller", "stim" }
            local healTool = char:FindFirstChildOfClass("Tool")
            if not (healTool and Utils.MatchKeyword(healTool.Name, medKW)) then
                healTool = nil
                local bp = LocalPlayer:FindFirstChild("Backpack")
                if bp then
                    for _, t in ipairs(bp:GetChildren()) do
                        if t:IsA("Tool") and Utils.MatchKeyword(t.Name, medKW) then healTool = t; break end
                    end
                end
            end
            if healTool then
                activateToolReliably(char, hum, healTool)
                Utils.ShowToast("Heal: " .. healTool.Name, CONFIG.Theme.Success)
            else
                Utils.ShowToast("HP: " .. tostring(math.floor(targetMax)), CONFIG.Theme.Success)
            end
        end)
    end
    function PlayerMod.InstantShield()
        task.spawn(function()
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if not char or not hum then return end
            local shieldKW = { "armor", "armour", "shield", "plate", "vest", "kevlar", "ceramic", "ballistic" }
            local usedServer = false
            local shieldTool = char:FindFirstChildOfClass("Tool")
            if not (shieldTool and Utils.MatchKeyword(shieldTool.Name, shieldKW)) then
                shieldTool = nil
                local bp = LocalPlayer:FindFirstChild("Backpack")
                if bp then
                    for _, t in ipairs(bp:GetChildren()) do
                        if t:IsA("Tool") and Utils.MatchKeyword(t.Name, shieldKW) then shieldTool = t; break end
                    end
                end
            end
            if shieldTool then
                activateToolReliably(char, hum, shieldTool)
                usedServer = true
                Utils.ShowToast("Shield: " .. shieldTool.Name, CONFIG.Theme.Accent)
            end
            if not usedServer then
                Utils.ShowToast("Shield synced (local)", CONFIG.Theme.Warn)
            end
        end)
    end
    function PlayerMod.RebuildNoclipParts()
        table.clear(Caches.NoclipParts)
        local char = LocalPlayer.Character
        if not char then return end
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then table.insert(Caches.NoclipParts, part) end
        end
    end
    function PlayerMod.SetNoclip(enabled)
        STATE.Noclip = enabled
        local char = LocalPlayer.Character
        if enabled then
            PlayerMod.RebuildNoclipParts()
            for _, part in ipairs(Caches.NoclipParts) do
                if part and part.Parent and Caches.NoclipBackup[part] == nil then Caches.NoclipBackup[part] = part.CanCollide end
            end
        else
            if char then
                for _, part in ipairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then
                        local orig = Caches.NoclipBackup[part]
                        if orig ~= nil then part.CanCollide = orig
                        elseif part.Name == "HumanoidRootPart" or part.Name == "Torso" or part.Name == "UpperTorso" or part.Name == "LowerTorso" or part.Name == "Head" then
                            part.CanCollide = true
                        end
                    end
                end
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then hum:ChangeState(Enum.HumanoidStateType.GettingUp) end
            end
            table.clear(Caches.NoclipBackup); table.clear(Caches.NoclipParts)
        end
    end
    function PlayerMod.SetFly(enabled)
        STATE.Fly = enabled
        FlySmoothVelocity = Vector3.zero
        FlyLastPosition, FlyLastTick = nil, nil
        FlyCorrectionUntil = 0
        if not enabled then
            if FlyVel then pcall(function() FlyVel:Destroy() end) FlyVel = nil end
            if FlyGyro then pcall(function() FlyGyro:Destroy() end) FlyGyro = nil end
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum then hum.PlatformStand = false end
        end
    end
    function PlayerMod.StepFly(dt)
        if not STATE.Fly or STATE.Unloaded then return end
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum or hum.Health <= 0 or not Camera then return end
        if not FlyVel or FlyVel.Parent ~= hrp then
            if FlyVel then pcall(function() FlyVel:Destroy() end) end
            if FlyGyro then pcall(function() FlyGyro:Destroy() end) end
            FlyVel = Instance.new("BodyVelocity", hrp); FlyVel.MaxForce = Vector3.new(9e5, 9e5, 9e5); FlyVel.Velocity = Vector3.zero
            FlyGyro = Instance.new("BodyGyro", hrp); FlyGyro.MaxTorque = Vector3.new(9e5, 9e5, 9e5); FlyGyro.P = 9e4; FlyGyro.CFrame = Camera.CFrame
        end
        hum.PlatformStand = true
        local move, uis = Vector3.zero, Services.UserInputService
        if not STATE.MenuOpen then
            if uis:IsKeyDown(Enum.KeyCode.W) then move += Camera.CFrame.LookVector end
            if uis:IsKeyDown(Enum.KeyCode.S) then move -= Camera.CFrame.LookVector end
            if uis:IsKeyDown(Enum.KeyCode.D) then move += Camera.CFrame.RightVector end
            if uis:IsKeyDown(Enum.KeyCode.A) then move -= Camera.CFrame.RightVector end
            if uis:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.new(0, 1, 0) end
            if uis:IsKeyDown(Enum.KeyCode.LeftControl) then move -= Vector3.new(0, 1, 0) end
        end
        if uis.TouchEnabled and move.Magnitude < 0.01 and not STATE.MenuOpen then
            move = hum.MoveDirection
        end
        local now = os.clock()
        if FlyLastPosition and FlyLastTick then
            local elapsed = math.max(now - FlyLastTick, 0.001)
            local observedSpeed = (hrp.Position - FlyLastPosition).Magnitude / elapsed
            if elapsed < 0.35 and observedSpeed > math.max(STATE.FlySpeed * 2.8, 145) then
                FlyCorrectionUntil = now + 0.75
                if now - FlyLastNotice > 8 then
                    FlyLastNotice = now
                    Utils.ShowToast("Server corrected flight position; slowing down.", CONFIG.Theme.Danger)
                end
            end
        end
        FlyLastPosition, FlyLastTick = hrp.Position, now
        local desired = (move.Magnitude > 0.01) and (move.Unit * STATE.FlySpeed) or Vector3.zero
        if now < FlyCorrectionUntil then desired *= 0.3 end
        local step = math.clamp(tonumber(dt) or 1/60, 0, 0.1)
        FlySmoothVelocity = FlySmoothVelocity:Lerp(desired, 1 - math.exp(-7 * step))
        FlyVel.Velocity = FlySmoothVelocity
        FlyGyro.CFrame = Camera.CFrame
    end
    local strafeHumanoid, strafeOriginalSpeed = nil, nil
    local strafeVelocity = Vector3.zero
    local strafeLastPosition, strafeLastTime = nil, nil
    local strafePauseUntil = 0
    local function restoreStrafeSpeed()
        if strafeHumanoid and strafeHumanoid.Parent and strafeOriginalSpeed then
            pcall(function() strafeHumanoid.WalkSpeed = strafeOriginalSpeed end)
        end
        strafeHumanoid, strafeOriginalSpeed = nil, nil
        strafeVelocity = Vector3.zero
        strafeLastPosition, strafeLastTime = nil, nil
    end
    function PlayerMod.StepFastStrafe()
        if not STATE.FastStrafe or STATE.Unloaded or STATE.MenuOpen or STATE.Fly then return end
        if not Services.UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then return end
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum or hum.Health <= 0 or not Camera then return end
        if hum.SeatPart ~= nil or hum.Sit or hum:GetState() == Enum.HumanoidStateType.Seated then return end

        local camCF = Camera.CFrame
        local flatLook = Vector3.new(camCF.LookVector.X, 0, camCF.LookVector.Z)
        local flatRight = Vector3.new(camCF.RightVector.X, 0, camCF.RightVector.Z)
        if flatLook.Magnitude > 0.001 then flatLook = flatLook.Unit end
        if flatRight.Magnitude > 0.001 then flatRight = flatRight.Unit end
        local moveDir, uis = Vector3.zero, Services.UserInputService
        if uis:IsKeyDown(Enum.KeyCode.W) then moveDir += flatLook end
        if uis:IsKeyDown(Enum.KeyCode.S) then moveDir -= flatLook end
        if uis:IsKeyDown(Enum.KeyCode.D) then moveDir += flatRight end
        if uis:IsKeyDown(Enum.KeyCode.A) then moveDir -= flatRight end
        if moveDir.Magnitude > 0.01 then
            local curVel = hrp.AssemblyLinearVelocity
            hrp.AssemblyLinearVelocity = Vector3.new(moveDir.Unit.X * STATE.StrafeSpeed, curVel.Y, moveDir.Unit.Z * STATE.StrafeSpeed)
        end
    end
    local function getRootJoint(char)
        local lt = char:FindFirstChild("LowerTorso")
        if lt and lt:FindFirstChild("Root") and lt.Root:IsA("Motor6D") then return lt.Root end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if hrp then
            local rj = hrp:FindFirstChild("RootJoint") or hrp:FindFirstChild("Root Hip")
            if rj and rj:IsA("Motor6D") then return rj end
        end
        return nil
    end
    function PlayerMod.StepSpinbot(dt)
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local rj = char and getRootJoint(char)
        if not STATE.Spinbot or STATE.Unloaded then
            if SavedRootC0 and rj then pcall(function() rj.C0 = SavedRootC0 end); SavedRootC0 = nil end
            if SavedAutoRotate ~= nil and hum then hum.AutoRotate = SavedAutoRotate; SavedAutoRotate = nil end
            return
        end
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not hrp or not hum or hum.Health <= 0 or hum.SeatPart ~= nil or hum.Sit then return end
        SpinAngle = (SpinAngle + math.rad(STATE.SpinSpeed * 28) * math.clamp(dt, 0.001, 0.05)) % (math.pi * 2)
        if STATE.SpinMode == "Jitter" then
            SpinAngle = SpinAngle + (math.random(-35, 35) * 0.0174)
        end
        if (STATE.SpinMode == "Motor6D" or STATE.SpinMode == "Jitter") and rj then
            if not SavedRootC0 then SavedRootC0 = rj.C0 end
            rj.C0 = SavedRootC0 * CFrame.Angles(0, SpinAngle, 0)
        else
            if SavedAutoRotate == nil then SavedAutoRotate = hum.AutoRotate end
            hum.AutoRotate = false
            local vel = hrp.AssemblyLinearVelocity
            hrp.CFrame = CFrame.new(hrp.Position) * CFrame.Angles(0, SpinAngle, 0)
            hrp.AssemblyLinearVelocity = vel
        end
    end
    local function collectDodgeJoints(char)
        local waist = char:FindFirstChild("UpperTorso") and char.UpperTorso:FindFirstChild("Waist")
        local neck = char:FindFirstChild("Head") and char.Head:FindFirstChild("Neck")
        if not neck and char:FindFirstChild("Torso") then neck = char.Torso:FindFirstChild("Neck") end
        return waist, neck
    end
    function PlayerMod.RestoreHitboxAIMotors()
        for joint, origC0 in pairs(SavedHitboxJoints) do
            if joint and joint.Parent then
                pcall(function() joint.C0 = origC0 end)
            end
            SavedHitboxJoints[joint] = nil
        end
    end
    function PlayerMod.StepHitboxAIHeartbeat(dt)
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if AppliedHitboxOffset.Magnitude > 0.0001 and hrp and hrp.Parent then
            hrp.CFrame = hrp.CFrame - AppliedHitboxOffset
            AppliedHitboxOffset = Vector3.zero
        end
        if not STATE.HitboxAI or STATE.Unloaded or not char or not hrp or not hum or hum.Health <= 0 or hum.SeatPart ~= nil or hum.Sit then
            PlayerMod.RestoreHitboxAIMotors()
            return
        end
        HitboxPhase = (HitboxPhase + math.clamp(dt, 0.001, 0.05) * 16) % (math.pi * 2)
        local amt = STATE.HitboxAIShift
        local waist, neck = collectDodgeJoints(char)
        local leanX = math.sin(HitboxPhase) * math.clamp(amt * 0.65, 0.35, 1.95)
        local leanZ = math.cos(HitboxPhase * 1.35) * math.clamp(amt * 0.32, 0.15, 0.95)
        if waist and waist:IsA("Motor6D") then
            if not SavedHitboxJoints[waist] then SavedHitboxJoints[waist] = waist.C0 end
            waist.C0 = SavedHitboxJoints[waist] * CFrame.new(leanX, 0, leanZ) * CFrame.Angles(leanZ * 0.25, math.sin(HitboxPhase * 1.2) * 0.35, -leanX * 0.35)
        end
        if neck and neck:IsA("Motor6D") then
            if not SavedHitboxJoints[neck] then SavedHitboxJoints[neck] = neck.C0 end
            neck.C0 = SavedHitboxJoints[neck] * CFrame.new(leanX * 0.55, 0, -leanZ * 0.4) * CFrame.Angles(0, math.cos(HitboxPhase) * 0.45, leanX * 0.25)
        end
        if STATE.HitboxAIMode == "MicroDesync" or STATE.HitboxAIMode == "Adaptive" then
            local safeRadius = math.clamp(amt * 0.24, 0.12, 0.78)
            local dirVec = (STATE.HitboxAIMode == "Adaptive" and Camera) and Vector3.new(Camera.CFrame.RightVector.X, 0, Camera.CFrame.RightVector.Z) or Vector3.new(1, 0, 0)
            if dirVec.Magnitude < 0.01 then dirVec = Vector3.new(1, 0, 0) else dirVec = dirVec.Unit end
            local perpVec = Vector3.new(-dirVec.Z, 0, dirVec.X)
            local xzOffset = (dirVec * (math.sin(HitboxPhase) * safeRadius)) + (perpVec * (math.cos(HitboxPhase * 0.85) * safeRadius * 0.55))
            AppliedHitboxOffset = Vector3.new(xzOffset.X, 0, xzOffset.Z)
            hrp.CFrame = hrp.CFrame + AppliedHitboxOffset
        end
    end
    function PlayerMod.RestoreHitboxAIRender()
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if AppliedHitboxOffset.Magnitude > 0.0001 and hrp and hrp.Parent then
            hrp.CFrame = hrp.CFrame - AppliedHitboxOffset
            AppliedHitboxOffset = Vector3.zero
        end
        if not STATE.HitboxAI or STATE.Unloaded then
            PlayerMod.RestoreHitboxAIMotors()
        end
    end
end
do
    local OriginalSkinData = nil
    local CustomSkinTag = "DEMON_SKIN_OBJ"
    local Busy = false
    local SKIN_PRESETS = {
        Juice = {
            Label = "Juice WRLD (inspired)",
            HeadIds = {}, ShirtIds = {}, PantsIds = {}, ExtraIds = {},
            SkinColor = Color3.fromRGB(135, 93, 72),
        },
        TripleT = {
            Label = "Triple T (Tung Tung Sahur)",
            ModelHeadId = 138151705692565,
            HeadIds = { 85581776350390, 131572658278942, 104821361857457, 79326752564684 },
            ShirtIds = { 140571494523987, 127814398863831, 106601821059210 },
            PantsIds = { 127817159018674 },
            ExtraIds = { 114825226757858 },
            FaceId = 7074764,
            SkinColor = Color3.fromRGB(165, 112, 72),
            FallbackUserId = 8083553131,
        },
        Trump = {
            Label = "Donald Trump",
            ModelHeadId = 423544667,
            HeadIds = { 12270145, 376524487 },
            ShirtIds = { 2079832209, 14950833061, 12535925193 },
            PantsIds = { 129459077 },
            ExtraIds = { 6514234647, 4624257829 },
            FaceId = 86487700,
            SkinColor = Color3.fromRGB(242, 180, 128),
        },
    }
    local function clearCustomSkin(char)
        if not char then return end
        for _, d in ipairs(char:GetDescendants()) do
            if d:GetAttribute(CustomSkinTag) then pcall(function() d:Destroy() end) end
        end
    end
    function SkinMod.RestoreOriginal(char)
        char = char or LocalPlayer.Character
        if not char then return end
        clearCustomSkin(char)
        if not OriginalSkinData or OriginalSkinData.Char ~= char then return end
        for _, ch in ipairs(char:GetChildren()) do
            if ch:IsA("Accessory") and OriginalSkinData.HiddenAcc[ch] then
                for _, p in ipairs(ch:GetDescendants()) do
                    if p:IsA("BasePart") then p.Transparency = OriginalSkinData.HiddenAcc[ch][p] or 0 end
                end
            elseif ch:IsA("BasePart") then
                if OriginalSkinData.PartColors[ch.Name] then ch.Color = OriginalSkinData.PartColors[ch.Name] end
                if OriginalSkinData.PartTransp[ch] ~= nil then ch.Transparency = OriginalSkinData.PartTransp[ch] end
            elseif ch:IsA("CharacterMesh") and OriginalSkinData.CharMeshes[ch] then
                ch.MeshId = OriginalSkinData.CharMeshes[ch].MeshId
                ch.OverlayTextureId = OriginalSkinData.CharMeshes[ch].OverlayTextureId
            end
        end
        if OriginalSkinData.ShirtTemplate ~= nil then
            local shirt = char:FindFirstChildOfClass("Shirt")
            if not shirt then shirt = Instance.new("Shirt"); shirt.Parent = char end
            shirt.ShirtTemplate = OriginalSkinData.ShirtTemplate
        end
        if OriginalSkinData.PantsTemplate ~= nil then
            local pants = char:FindFirstChildOfClass("Pants")
            if not pants then pants = Instance.new("Pants"); pants.Parent = char end
            pants.PantsTemplate = OriginalSkinData.PantsTemplate
        end
        if OriginalSkinData.Graphic ~= nil then
            local sg = char:FindFirstChildOfClass("ShirtGraphic")
            if sg then sg.Graphic = OriginalSkinData.Graphic end
        end
        local head = char:FindFirstChild("Head")
        local face = head and head:FindFirstChild("face")
        if face and face:IsA("Decal") and OriginalSkinData.FaceTex ~= nil then
            face.Texture = OriginalSkinData.FaceTex
            face.Transparency = OriginalSkinData.FaceTransp or 0
        end
    end
    local function backupOriginal(char)
        if OriginalSkinData and OriginalSkinData.Char == char then return end
        local data = { Char = char, HiddenAcc = {}, PartColors = {}, PartTransp = {}, CharMeshes = {}, ShirtTemplate = nil, PantsTemplate = nil, Graphic = nil, FaceTex = nil, FaceTransp = 0 }
        for _, ch in ipairs(char:GetChildren()) do
            if ch:IsA("BasePart") then
                data.PartColors[ch.Name] = ch.Color
                data.PartTransp[ch] = ch.Transparency
            elseif ch:IsA("Shirt") then data.ShirtTemplate = ch.ShirtTemplate
            elseif ch:IsA("Pants") then data.PantsTemplate = ch.PantsTemplate
            elseif ch:IsA("ShirtGraphic") then data.Graphic = ch.Graphic
            elseif ch:IsA("CharacterMesh") then data.CharMeshes[ch] = { MeshId = ch.MeshId, OverlayTextureId = ch.OverlayTextureId } end
        end
        local head = char:FindFirstChild("Head")
        local face = head and head:FindFirstChild("face")
        if face and face:IsA("Decal") then data.FaceTex = face.Texture; data.FaceTransp = face.Transparency end
        OriginalSkinData = data
    end
    local function hideOriginalAccessories(char)
        for _, ch in ipairs(char:GetChildren()) do
            if ch:IsA("Accessory") and not ch:GetAttribute(CustomSkinTag) then
                OriginalSkinData.HiddenAcc[ch] = {}
                for _, p in ipairs(ch:GetDescendants()) do
                    if p:IsA("BasePart") then OriginalSkinData.HiddenAcc[ch][p] = p.Transparency; p.Transparency = 1 end
                end
            end
        end
    end
    local function attachAccessoryToChar(char, hum, acc)
        local clone = acc:Clone()
        clone:SetAttribute(CustomSkinTag, true)
        local ok = pcall(function() hum:AddAccessory(clone) end)
        if ok and clone.Parent == char then return true end
        local handle = clone:FindFirstChild("Handle")
        if not handle or not handle:IsA("BasePart") then clone:Destroy(); return false end
        handle.Anchored = false; handle.CanCollide = false; handle.Massless = true
        local accAtt = handle:FindFirstChildWhichIsA("Attachment")
        local targetPart, targetAtt = char:FindFirstChild("Head"), nil
        if accAtt then
            for _, p in ipairs(char:GetChildren()) do
                if p:IsA("BasePart") then
                    local found = p:FindFirstChild(accAtt.Name)
                    if found and found:IsA("Attachment") then targetPart = p; targetAtt = found; break end
                end
            end
        end
        if not targetPart then clone:Destroy(); return false end
        handle.CFrame = (targetAtt and accAtt) and (targetPart.CFrame * targetAtt.CFrame * accAtt.CFrame:Inverse()) or (targetPart.CFrame * CFrame.new(0, 0.4, 0))
        local w = Instance.new("WeldConstraint")
        w.Part0 = targetPart; w.Part1 = handle; w.Parent = handle
        clone.Parent = char
        return true
    end
    local function applySkinColor(char, col)
        if not col then return end
        for _, ch in ipairs(char:GetChildren()) do
            if ch:IsA("BasePart") and ch.Name ~= "HumanoidRootPart" then
                ch.Color = col
            end
        end
    end
    local function getCatalogObj(assetId, className)
        if not assetId then return nil end
        local ok, objs = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(assetId)) end)
        if ok and typeof(objs) == "table" and #objs > 0 then
            for _, o in ipairs(objs) do
                if not className or o:IsA(className) then return o end
                local found = o:FindFirstChildWhichIsA(className, true)
                if found then return found end
            end
        end
        return nil
    end
    local function attachModelHead(char, modelAssetId)
        local head = char:FindFirstChild("Head")
        if not head or not head:IsA("BasePart") then return false end
        local ok, objs = pcall(function()
            return game:GetObjects("rbxassetid://" .. tostring(modelAssetId))
        end)
        if not ok or type(objs) ~= "table" then return false end
        local candidate
        for _, root in ipairs(objs) do
            if root:IsA("BasePart") then candidate = root end
            if not candidate then
                for _, part in ipairs(root:GetDescendants()) do
                    if part:IsA("MeshPart") and (part.Name:lower():find("head") or part.Name:lower():find("face")) then
                        candidate = part; break
                    end
                end
            end
            if not candidate then
                for _, part in ipairs(root:GetDescendants()) do
                    if part:IsA("MeshPart") then candidate = part; break end
                end
            end
            if candidate then break end
        end
        if not candidate then
            for _, root in ipairs(objs) do pcall(function() root:Destroy() end) end
            return false
        end
        local clone = candidate:Clone()
        clone.Name = "PanpaModelHead"
        clone:SetAttribute(CustomSkinTag, true)
        clone.Anchored = false
        clone.CanCollide = false
        clone.CanTouch = false
        clone.CanQuery = false
        clone.Massless = true
        local maxDim = math.max(clone.Size.X, clone.Size.Y, clone.Size.Z)
        if maxDim > 0.01 then clone.Size = clone.Size * (math.min(head.Size.X, head.Size.Y, head.Size.Z) * 1.12 / maxDim) end
        clone.CFrame = head.CFrame
        clone.Parent = char
        local weld = Instance.new("WeldConstraint")
        weld.Part0 = head; weld.Part1 = clone; weld.Parent = clone
        head.Transparency = 1
        for _, face in ipairs(head:GetChildren()) do
            if face:IsA("Decal") then face.Transparency = 1 end
        end
        for _, root in ipairs(objs) do pcall(function() root:Destroy() end) end
        return true
    end
    local function applyClothingByIds(char, hum, rigType, shirtIds, pantsIds)
        local sg = char:FindFirstChildOfClass("ShirtGraphic")
        if sg then sg.Graphic = "" end
        local appliedShirt, appliedPants = false, false
        for _, sid in ipairs(shirtIds or {}) do
            local obj = getCatalogObj(sid, "Shirt")
            if obj and obj.ShirtTemplate ~= "" then
                local s = char:FindFirstChildOfClass("Shirt")
                if not s then s = Instance.new("Shirt"); s:SetAttribute(CustomSkinTag, true); s.Parent = char end
                s.ShirtTemplate = obj.ShirtTemplate
                appliedShirt = true
                break
            end
        end
        if not appliedShirt and shirtIds and #shirtIds > 0 then
            for _, sid in ipairs(shirtIds) do
                local d = Instance.new("HumanoidDescription"); d.Shirt = sid
                local okM, m = pcall(function() return Services.Players:CreateHumanoidModelFromDescription(d, rigType) end)
                local ms = okM and m and m:FindFirstChildOfClass("Shirt")
                if ms and ms.ShirtTemplate ~= "" then
                    local s = char:FindFirstChildOfClass("Shirt")
                    if not s then s = Instance.new("Shirt"); s:SetAttribute(CustomSkinTag, true); s.Parent = char end
                    s.ShirtTemplate = ms.ShirtTemplate; appliedShirt = true
                end
                if m then pcall(function() m:Destroy() end) end
                if appliedShirt then break end
            end
        end
        for _, pid in ipairs(pantsIds or {}) do
            local obj = getCatalogObj(pid, "Pants")
            if obj and obj.PantsTemplate ~= "" then
                local p = char:FindFirstChildOfClass("Pants")
                if not p then p = Instance.new("Pants"); p:SetAttribute(CustomSkinTag, true); p.Parent = char end
                p.PantsTemplate = obj.PantsTemplate
                appliedPants = true
                break
            end
        end
        if not appliedPants and pantsIds and #pantsIds > 0 then
            for _, pid in ipairs(pantsIds) do
                local d = Instance.new("HumanoidDescription"); d.Pants = pid
                local okM, m = pcall(function() return Services.Players:CreateHumanoidModelFromDescription(d, rigType) end)
                local mp = okM and m and m:FindFirstChildOfClass("Pants")
                if mp and mp.PantsTemplate ~= "" then
                    local p = char:FindFirstChildOfClass("Pants")
                    if not p then p = Instance.new("Pants"); p:SetAttribute(CustomSkinTag, true); p.Parent = char end
                    p.PantsTemplate = mp.PantsTemplate; appliedPants = true
                end
                if m then pcall(function() m:Destroy() end) end
                if appliedPants then break end
            end
        end
        return appliedShirt or appliedPants
    end
    local function applyRobloxModelToChar(char, hum, avatarModel)
        if not avatarModel or not char.Parent then return false end
        hideOriginalAccessories(char)
        local mShirt = avatarModel:FindFirstChildOfClass("Shirt")
        if mShirt then
            local s = char:FindFirstChildOfClass("Shirt")
            if not s then s = Instance.new("Shirt"); s:SetAttribute(CustomSkinTag, true); s.Parent = char end
            s.ShirtTemplate = mShirt.ShirtTemplate
        end
        local mPants = avatarModel:FindFirstChildOfClass("Pants")
        if mPants then
            local p = char:FindFirstChildOfClass("Pants")
            if not p then p = Instance.new("Pants"); p:SetAttribute(CustomSkinTag, true); p.Parent = char end
            p.PantsTemplate = mPants.PantsTemplate
        end
        local mGraphic = avatarModel:FindFirstChildOfClass("ShirtGraphic")
        if mGraphic then
            local sg = char:FindFirstChildOfClass("ShirtGraphic")
            if not sg then sg = Instance.new("ShirtGraphic"); sg:SetAttribute(CustomSkinTag, true); sg.Parent = char end
            sg.Graphic = mGraphic.Graphic
        end
        local mBC = avatarModel:FindFirstChildOfClass("BodyColors")
        for _, ch in ipairs(char:GetChildren()) do
            if ch:IsA("BasePart") and ch.Name ~= "HumanoidRootPart" then
                local srcPart = avatarModel:FindFirstChild(ch.Name)
                if srcPart and srcPart:IsA("BasePart") then
                    ch.Color = srcPart.Color
                    if srcPart:IsA("MeshPart") and srcPart.MeshId ~= "" and srcPart.MeshId ~= (ch:IsA("MeshPart") and ch.MeshId or "") then
                        local shell = srcPart:Clone()
                        for _, child in ipairs(shell:GetChildren()) do
                            if child:IsA("Motor6D") or child:IsA("Weld") or child:IsA("Attachment") or child:IsA("WrapTarget") then child:Destroy() end
                        end
                        shell.Name = "SkinShell_" .. ch.Name
                        shell.Anchored = false; shell.CanCollide = false; shell.Massless = true
                        shell:SetAttribute(CustomSkinTag, true)
                        shell.CFrame = ch.CFrame
                        local w = Instance.new("WeldConstraint"); w.Part0 = ch; w.Part1 = shell; w.Parent = shell
                        shell.Parent = char
                        ch.Transparency = 1
                    end
                elseif mBC then
                    if ch.Name == "Head" then ch.Color = mBC.HeadColor3
                    elseif string.find(ch.Name, "Left") and (string.find(ch.Name, "Arm") or string.find(ch.Name, "Hand")) then ch.Color = mBC.LeftArmColor3
                    elseif string.find(ch.Name, "Right") and (string.find(ch.Name, "Arm") or string.find(ch.Name, "Hand")) then ch.Color = mBC.RightArmColor3
                    elseif string.find(ch.Name, "Left") then ch.Color = mBC.LeftLegColor3
                    elseif string.find(ch.Name, "Right") then ch.Color = mBC.RightLegColor3
                    else ch.Color = mBC.TorsoColor3 end
                end
            end
        end
        local mHead, cHead = avatarModel:FindFirstChild("Head"), char:FindFirstChild("Head")
        if mHead and cHead then
            local mFace = mHead:FindFirstChild("face") or mHead:FindFirstChildOfClass("Decal")
            local cFace = cHead:FindFirstChild("face") or cHead:FindFirstChildOfClass("Decal")
            if mFace and mFace:IsA("Decal") and cFace and cFace:IsA("Decal") then
                cFace.Texture = mFace.Texture
                cFace.Transparency = (cHead.Transparency >= 0.99) and 1 or mFace.Transparency
            end
        end
        for _, cm in ipairs(avatarModel:GetChildren()) do
            if cm:IsA("CharacterMesh") then
                local clone = cm:Clone(); clone:SetAttribute(CustomSkinTag, true); clone.Parent = char
            end
        end
        for _, acc in ipairs(avatarModel:GetChildren()) do
            if acc:IsA("Accessory") then
                attachAccessoryToChar(char, hum, acc)
            end
        end
        return true
    end
    function SkinMod.MorphByUsernameOrId(query)
        query = tostring(query or ""):gsub("^%s+", ""):gsub("%s+$", "")
        if query == "" then return end
        STATE.SkinPreset = "Custom"
        STATE.SkinCustomTarget = query
        Utils.SaveConfig()
        SkinMod.Apply("Custom", query)
    end
    function SkinMod.Apply(presetName, customQuery)
        if Busy then return end
        presetName = presetName or STATE.SkinPreset
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not char or not hum then return end
        backupOriginal(char)
        SkinMod.RestoreOriginal(char)
        if presetName == "Off" then return end
        if presetName == "Juice" then
            Utils.ShowToast("Juice skin assetleri tanımlı değil", CONFIG.Theme.Danger)
            return
        end
        Busy = true
        task.spawn(function()
            local okApply = false
            if presetName == "Custom" then
                local q = customQuery or STATE.SkinCustomTarget or ""
                local uid = tonumber(q)
                if not uid and q ~= "" then
                    local okUid, found = pcall(function() return Services.Players:GetUserIdFromNameAsync(q) end)
                    if okUid and found then uid = found end
                end
                if uid and uid > 0 then
                    local okM, model = pcall(function() return Services.Players:CreateHumanoidModelFromUserId(uid) end)
                    if okM and model and char.Parent and not STATE.Unloaded then
                        okApply = applyRobloxModelToChar(char, hum, model)
                        pcall(function() model:Destroy() end)
                    elseif char.Parent and not STATE.Unloaded then
                        local okDesc, desc = pcall(function() return Services.Players:GetHumanoidDescriptionFromUserId(uid) end)
                        if okDesc and desc then
                            hideOriginalAccessories(char)
                            applySkinColor(char, desc.TorsoColor)
                            applyClothingByIds(char, hum, hum.RigType, desc.Shirt > 0 and { desc.Shirt } or {}, desc.Pants > 0 and { desc.Pants } or {})
                            for _, accInfo in ipairs(desc:GetAccessories(true)) do
                                if accInfo.AssetId then
                                    local acc = getCatalogObj(accInfo.AssetId, "Accessory")
                                    if acc then attachAccessoryToChar(char, hum, acc) end
                                end
                            end
                            okApply = true
                        end
                    end
                end
            else
                local cfg = SKIN_PRESETS[presetName]
                if cfg and char.Parent and not STATE.Unloaded and ((#(cfg.HeadIds or {}) + #(cfg.ShirtIds or {}) + #(cfg.PantsIds or {}) + #(cfg.ExtraIds or {})) > 0) then
                    hideOriginalAccessories(char)
                    applySkinColor(char, cfg.SkinColor)
                    local gotHead = cfg.ModelHeadId and attachModelHead(char, cfg.ModelHeadId) or false
                    if not gotHead then for _, hid in ipairs(cfg.HeadIds or {}) do
                        local acc = getCatalogObj(hid, "Accessory")
                        if acc then
                            gotHead = attachAccessoryToChar(char, hum, acc)
                            if gotHead then break end
                        end
                    end end
                    local gotCloth = applyClothingByIds(char, hum, hum.RigType, cfg.ShirtIds, cfg.PantsIds)
                    for _, eid in ipairs(cfg.ExtraIds or {}) do
                        local acc = getCatalogObj(eid, "Accessory")
                        if acc then attachAccessoryToChar(char, hum, acc) end
                    end
                    if cfg.FaceId then
                        local fObj = getCatalogObj(cfg.FaceId, "Decal")
                        local cHead = char:FindFirstChild("Head")
                        local cFace = cHead and (cHead:FindFirstChild("face") or cHead:FindFirstChildOfClass("Decal"))
                        if fObj and cFace then cFace.Texture = fObj.Texture end
                    end
                    if not gotHead and cfg.FallbackUserId then
                        local okM, m = pcall(function() return Services.Players:CreateHumanoidModelFromUserId(cfg.FallbackUserId) end)
                        if okM and m then
                            applyRobloxModelToChar(char, hum, m)
                            pcall(function() m:Destroy() end)
                            gotHead = true
                        end
                    end
                    okApply = gotHead or gotCloth
                end
            end
            Busy = false
            if okApply then
                Utils.ShowToast("Skin: " .. (presetName == "Custom" and tostring(customQuery or STATE.SkinCustomTarget) or presetName), CONFIG.Theme.Accent)
            else
                SkinMod.RestoreOriginal(char)
                Utils.ShowToast("Skin yüklenemedi; orijinal görünüm geri yüklendi", CONFIG.Theme.Danger)
            end
        end)
    end
end
do
    local HitCounter, LastReloadTrigger, LastTriggerTime, LastRageShot = 0, 0, 0, 0
    local LockedTarget, LockedPlayerRef, LastTargetHealth = nil, nil, nil
    local RayParams = RaycastParams.new()
    RayParams.FilterType = Enum.RaycastFilterType.Exclude
    local WeaponGCBusy, LastWeaponGC, HookInstalled = false, 0, false
    local HasHookMeta = (typeof(hookmetamethod) == "function" and typeof(getnamecallmethod) == "function" and typeof(checkcaller) == "function")
    local RecoilKeys = { "Recoil", "CameraRecoil", "RecoilX", "RecoilY", "RecoilZ", "Kick", "KickBack", "RecoilMin", "RecoilMax", "RecoilSpeed", "RecoilRecovery", "AimKick", "HipRecoil", "CamShake", "Shake" }
    local SpreadKeys = { "Spread", "MaxSpread", "MinSpread", "BulletSpread", "Bloom", "HipSpread", "AimSpread", "SpreadIncrease", "MoveSpread", "Inaccuracy", "RecoilSpread" }
    local ReloadTimeKeys = { "ReloadTime", "ReloadDuration", "ReloadDelay", "TacticalReloadTime", "EmptyReloadTime", "ChamberTime", "ReloadCooldown", "LoadTime" }
    local ReloadSpeedKeys = { "ReloadSpeed", "ReloadRate", "ReloadMultiplier" }
    local FireRateKeys = { "FireRate", "ShootDelay", "Cooldown", "AttackCooldown", "Debounce", "Delay", "ShotDelay" }
    local AutoKeys = { "Auto", "Automatic", "FullAuto", "IsAuto" }
    function Combat.PlayHitSound()
        if not STATE.HitSoundEnabled or STATE.Unloaded then return end
        HitCounter += 1
        local cfg = CONFIG.GameData.HitSounds[STATE.HitSoundMode] or CONFIG.GameData.HitSounds.Classic
        local snd = Instance.new("Sound")
        snd.SoundId = cfg.SoundId; snd.Volume = 0.85
        snd.PlaybackSpeed = math.clamp(cfg.BasePitch + (((HitCounter % 5) - 2) * cfg.Step), 0.65, 1.65)
        snd.Parent = Services.SoundService
        pcall(function() Services.SoundService:PlayLocalSound(snd) end)
        task.delay(1.2, function() pcall(function() snd:Destroy() end) end)
    end
    function Combat.SpawnTracer(endPos)
        if not STATE.BulletTracer or STATE.Unloaded or not endPos then return end
        local char = LocalPlayer.Character
        if not char then return end
        local startPos = Camera and Camera.CFrame.Position or nil
        local tool = char:FindFirstChildOfClass("Tool")
        if tool then
            local h = tool:FindFirstChild("Handle") or tool:FindFirstChildWhichIsA("BasePart", true)
            if h then startPos = h.Position end
        elseif char:FindFirstChild("Head") then
            startPos = char.Head.Position
        end
        if not startPos then return end
        local totalVec = endPos - startPos
        local dist = totalVec.Magnitude
        if dist < 2 or dist > 1500 then return end
        local bolt = Instance.new("Part")
        bolt.Anchored, bolt.CanCollide, bolt.CanQuery, bolt.CanTouch, bolt.CastShadow = true, false, false, false, false
        bolt.Material = Enum.Material.Neon
        bolt.Color = CONFIG.Theme.Accent
        bolt.Size = Vector3.new(0.08, 0.08, dist)
        bolt.CFrame = CFrame.lookAt((startPos + endPos) * 0.5, endPos)
        bolt.Transparency = 0.15
        bolt.Parent = Services.Workspace
        task.delay(0.09, function() pcall(function() bolt:Destroy() end) end)
    end
    function Combat.SpeedUpReloadAnimations()
        if not STATE.InstantReload or STATE.Unloaded then return end
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        local animator = hum:FindFirstChildOfClass("Animator") or hum
        for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
            local nm = track.Animation and string.lower(track.Animation.Name) or string.lower(track.Name or "")
            if string.find(nm, "reload") or string.find(nm, "chamber") or string.find(nm, "mag") then
                pcall(function() track:AdjustSpeed(50) end)
            end
        end
    end
    function Combat.PatchTool(tool)
        if not tool then return end
        for _, v in ipairs(tool:GetDescendants()) do
            if v:IsA("NumberValue") or v:IsA("IntValue") then
                if STATE.NoRecoil and Utils.MatchKeyword(v.Name, RecoilKeys) then pcall(function() v.Value = 0 end) end
                if STATE.NoSpread and Utils.MatchKeyword(v.Name, SpreadKeys) then pcall(function() v.Value = 0 end) end
                if STATE.InstantReload then
                    if Utils.MatchKeyword(v.Name, ReloadTimeKeys) then pcall(function() v.Value = 0.01 end)
                    elseif Utils.MatchKeyword(v.Name, ReloadSpeedKeys) then pcall(function() v.Value = 100 end) end
                end
                if STATE.RapidFire and Utils.MatchKeyword(v.Name, FireRateKeys) then pcall(function() v.Value = math.min(v.Value, 0.03) end) end
            elseif STATE.FullAuto and v:IsA("BoolValue") and Utils.MatchKeyword(v.Name, AutoKeys) then
                pcall(function() v.Value = true end)
            elseif STATE.InstantReload and v:IsA("BoolValue") and string.find(string.lower(v.Name), "reloading") then
                pcall(function() v.Value = false end)
            end
        end
        for k, val in pairs(tool:GetAttributes()) do
            if typeof(val) == "number" then
                if STATE.NoRecoil and val ~= 0 and Utils.MatchKeyword(k, RecoilKeys) then pcall(function() tool:SetAttribute(k, 0) end) end
                if STATE.NoSpread and val ~= 0 and Utils.MatchKeyword(k, SpreadKeys) then pcall(function() tool:SetAttribute(k, 0) end) end
                if STATE.InstantReload then
                    if Utils.MatchKeyword(k, ReloadTimeKeys) and val > 0.01 then pcall(function() tool:SetAttribute(k, 0.01) end)
                    elseif Utils.MatchKeyword(k, ReloadSpeedKeys) and val < 100 then pcall(function() tool:SetAttribute(k, 100) end) end
                end
                if STATE.RapidFire and Utils.MatchKeyword(k, FireRateKeys) and val > 0.03 then pcall(function() tool:SetAttribute(k, 0.03) end) end
            elseif STATE.FullAuto and typeof(val) == "boolean" and Utils.MatchKeyword(k, AutoKeys) then
                pcall(function() tool:SetAttribute(k, true) end)
            end
        end
    end
    function Combat.ApplyWeaponModsAsync(force)
        if (not STATE.NoRecoil and not STATE.NoSpread and not STATE.InstantReload and not STATE.RapidFire and not STATE.FullAuto) or STATE.Unloaded then return end
        local char = LocalPlayer.Character
        local tool = char and char:FindFirstChildOfClass("Tool")
        if tool then Combat.PatchTool(tool) end
        if typeof(getgc) ~= "function" or WeaponGCBusy then return end
        local now = os.clock()
        if not force and (now - LastWeaponGC < 8.0) then return end
        LastWeaponGC = now; WeaponGCBusy = true
        task.spawn(function()
            local gc = getgc(true)
            for i = 1, #gc do
                if STATE.Unloaded or (not STATE.NoRecoil and not STATE.NoSpread and not STATE.InstantReload and not STATE.RapidFire and not STATE.FullAuto) then break end
                local v = gc[i]
                if typeof(v) == "table" then
                    if STATE.NoRecoil then
                        for _, k in ipairs(RecoilKeys) do local val = rawget(v, k); if typeof(val) == "number" and val ~= 0 then rawset(v, k, 0) end end
                    end
                    if STATE.NoSpread then
                        for _, k in ipairs(SpreadKeys) do local val = rawget(v, k); if typeof(val) == "number" and val ~= 0 then rawset(v, k, 0) end end
                    end
                    if STATE.InstantReload then
                        for _, k in ipairs(ReloadTimeKeys) do local val = rawget(v, k); if typeof(val) == "number" and val > 0.01 then rawset(v, k, 0.01) end end
                        for _, k in ipairs(ReloadSpeedKeys) do local val = rawget(v, k); if typeof(val) == "number" and val > 0 and val < 100 then rawset(v, k, 100) end end
                        if rawget(v, "Reloading") == true then rawset(v, "Reloading", false) end
                    end
                    if STATE.RapidFire then
                        for _, k in ipairs(FireRateKeys) do local val = rawget(v, k); if typeof(val) == "number" and val > 0.03 and val < 2.0 then rawset(v, k, 0.03) end end
                    end
                    if STATE.FullAuto then
                        for _, k in ipairs(AutoKeys) do if rawget(v, k) == false then rawset(v, k, true) end end
                        if rawget(v, "FireMode") == "Semi" then rawset(v, "FireMode", "Auto") end
                    end
                end
                if i % 1800 == 0 then task.wait() end
            end
            WeaponGCBusy = false
        end)
    end
    function Combat.CheckAutoReload()
        if STATE.Unloaded then return end
        if STATE.InstantReload then Combat.SpeedUpReloadAnimations() end
        if not STATE.AutoReload or STATE.MenuOpen then return end
        local now = os.clock()
        if now - LastReloadTrigger < (STATE.InstantReload and 0.25 or 1.2) then return end
        local char = LocalPlayer.Character
        local tool = char and char:FindFirstChildOfClass("Tool")
        if not tool then return end
        local ammo = nil
        for _, v in ipairs(tool:GetDescendants()) do
            if v:IsA("IntValue") or v:IsA("NumberValue") then
                local ln = string.lower(v.Name)
                if ln == "ammo" or ln == "mag" or ln == "clip" or ln == "currentammo" or ln == "magazine" then ammo = v.Value end
            end
        end
        for k, v in pairs(tool:GetAttributes()) do
            local lk = string.lower(k)
            if typeof(v) == "number" and (lk == "ammo" or lk == "mag" or lk == "clip" or lk == "currentammo") then ammo = v end
        end
        if ammo ~= nil and ammo <= 0 and Services.VirtualInputManager then
            LastReloadTrigger = now
            pcall(function()
                Services.VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.R, false, game)
                task.wait(0.03)
                Services.VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.R, false, game)
            end)
        end
    end
    function Combat.RestoreHitboxes()
        for part, orig in pairs(Caches.HitboxBackup) do
            if part and part.Parent then pcall(function() part.Size = orig.Size; part.Transparency = orig.Transparency; part.CanCollide = orig.CanCollide end) end
        end
        table.clear(Caches.HitboxBackup)
    end
    function Combat.StepHitboxExpander()
        if not STATE.HitboxExpander or STATE.Unloaded then
            if next(Caches.HitboxBackup) ~= nil then Combat.RestoreHitboxes() end
            return
        end
        for _, plr in ipairs(Services.Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character then
                local hum = plr.Character:FindFirstChildOfClass("Humanoid")
                local alive = hum and hum.Health > 0
                local skip = (STATE.SkipTeammates and PlayerMod.IsTeammate(plr)) or (STATE.SkipDowned and PlayerMod.IsDowned(plr, plr.Character, hum))
                local part = plr.Character:FindFirstChild(STATE.HitboxPart) or plr.Character:FindFirstChild("HumanoidRootPart")
                if part and part:IsA("BasePart") then
                    if alive and not skip then
                        if not Caches.HitboxBackup[part] then
                            Caches.HitboxBackup[part] = { Size = part.Size, Transparency = part.Transparency, CanCollide = part.CanCollide }
                        end
                        local targetVec = Vector3.new(STATE.HitboxSize, STATE.HitboxSize, STATE.HitboxSize)
                        if part.Size ~= targetVec then
                            pcall(function() part.Size = targetVec; part.Transparency = STATE.HitboxTransparency; part.CanCollide = false; part.Massless = true end)
                        end
                    elseif Caches.HitboxBackup[part] then
                        local orig = Caches.HitboxBackup[part]
                        pcall(function() part.Size = orig.Size; part.Transparency = orig.Transparency; part.CanCollide = orig.CanCollide end)
                        Caches.HitboxBackup[part] = nil
                    end
                end
            end
        end
    end
    local function buildWallExcludeList()
        local ex = {}
        if LocalPlayer.Character then table.insert(ex, LocalPlayer.Character) end
        if STATE.BulletThroughCars then
            for vehModel in pairs(Caches.VehicleModels) do
                if vehModel and vehModel.Parent then table.insert(ex, vehModel) end
            end
        end
        return ex
    end
    local function getSeatedVehicle(char)
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum then return nil end
        local seat = hum.SeatPart
        if not seat and (hum.Sit or hum:GetState() == Enum.HumanoidStateType.Seated) then
            for _, inst in ipairs(Services.Workspace:GetDescendants()) do
                if (inst:IsA("Seat") or inst:IsA("VehicleSeat")) and inst.Occupant == hum then
                    seat = inst
                    break
                end
            end
        end
        if not seat then return nil end
        local model = seat:FindFirstAncestorOfClass("Model")
        if model and model ~= char and not char:IsDescendantOf(model) then
            return model
        end
        return nil
    end
    local function isVisible(origin, part, char)
        local exclusions = buildWallExcludeList()
        local vehicle = getSeatedVehicle(char)
        if vehicle then table.insert(exclusions, vehicle) end
        RayParams.FilterDescendantsInstances = exclusions
        local res = Services.Workspace:Raycast(origin, part.Position - origin, RayParams)
        return (not res) or res.Instance:IsDescendantOf(char)
    end
    local function getTargetPart(char, origin)
        if not char then return nil end
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if humanoid and (humanoid.SeatPart or getSeatedVehicle(char)) then
            local seatedHead = char:FindFirstChild("Head")
            if seatedHead and seatedHead:IsA("BasePart") and seatedHead:IsDescendantOf(char) then
                return seatedHead
            end
            return nil
        end
        if STATE.AimbotPart == "Head" or STATE.RageMode then
            return char:FindFirstChild("Head") or char:FindFirstChild("UpperTorso") or char:FindFirstChild("HumanoidRootPart")
        elseif STATE.AimbotPart == "Nearest" and Camera then
            local cx, cy = Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y * 0.5
            local bestP, bestMag = nil, math.huge
            for _, pName in ipairs({ "Head", "UpperTorso", "HumanoidRootPart", "Torso" }) do
                local p = char:FindFirstChild(pName)
                if p and (not STATE.WallCheck or not origin or isVisible(origin, p, char)) then
                    local sp, on = Camera:WorldToViewportPoint(p.Position)
                    if on and sp.Z > 0 then
                        local mag = (sp.X - cx)^2 + (sp.Y - cy)^2
                        if mag < bestMag then bestMag = mag; bestP = p end
                    end
                end
            end
            return bestP or char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
        end
        return char:FindFirstChild(STATE.AimbotPart) or char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
    end
    local function isValidPlayerChar(plr)
        if not plr or plr == LocalPlayer or not plr.Character then return false end
        local hum = plr.Character:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead then return false end
        if STATE.SkipTeammates and PlayerMod.IsTeammate(plr) then return false end
        if STATE.SkipDowned and STATE.DownedMode ~= "Fallback" and PlayerMod.IsDowned(plr, plr.Character, hum) then return false end
        return true
    end
    function Combat.GetBestTarget(fovRadius, ignoreFOV)
        if not Camera then return nil end
        local cx, cy = Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y * 0.5
        local camPos = Camera.CFrame.Position
        local maxSq = STATE.PlayerMaxDist * STATE.PlayerMaxDist
        local bestPart, bestScore = nil, math.huge
        local fbPart, fbScore = nil, math.huge
        for _, plr in ipairs(Services.Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character then
                if STATE.SkipTeammates and PlayerMod.IsTeammate(plr) then continue end
                local hum = plr.Character:FindFirstChildOfClass("Humanoid")
                if not hum or hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead then continue end
                local downed = PlayerMod.IsDowned(plr, plr.Character, hum)
                if STATE.SkipDowned and downed and STATE.DownedMode ~= "Fallback" then continue end
                local part = getTargetPart(plr.Character, camPos)
                if part then
                    local d = part.Position - camPos
                    local dSq = d.X * d.X + d.Y * d.Y + d.Z * d.Z
                    if dSq <= maxSq then
                        local sp, on = Camera:WorldToViewportPoint(part.Position)
                        local fovDist = (on and sp.Z > 0) and math.sqrt((sp.X - cx)^2 + (sp.Y - cy)^2) or (dSq * 0.05)
                        if ignoreFOV or (on and sp.Z > 0 and fovDist <= fovRadius) then
                            if (not STATE.WallCheck) or isVisible(camPos, part, plr.Character) then
                                local score = ignoreFOV and dSq or fovDist
                                if STATE.AimbotPriority == "Distance" then score = dSq
                                elseif STATE.AimbotPriority == "LowestHP" then score = hum.Health end
                                if downed and STATE.DownedMode == "Fallback" then
                                    if score < fbScore then fbScore = score; fbPart = part end
                                else
                                    if score < bestScore then bestScore = score; bestPart = part end
                                end
                            end
                        end
                    end
                end
            end
        end
        return bestPart or fbPart
    end
    local function isAimKeyDown()
        if STATE.RageMode then return true end
        if Services.UserInputService.TouchEnabled then return STATE.MobileAimHeld == true end
        local k = STATE.AimbotKey
        if Enum.UserInputType[k] then return Services.UserInputService:IsMouseButtonPressed(Enum.UserInputType[k]) end
        if Enum.KeyCode[k] then return Services.UserInputService:IsKeyDown(Enum.KeyCode[k]) end
        return false
    end
    local function getPredPos(target)
        local pos = target.Position
        local char = target.Parent
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum and (hum.SeatPart or getSeatedVehicle(char)) then return pos end
        if not STATE.AimbotPrediction then return pos end
        local factor = STATE.AutoPingPrediction and Utils.GetPingSeconds() or STATE.PredictionAmount
        factor = math.clamp(tonumber(factor) or 0, 0, 0.22)
        local seat = hum and hum.SeatPart
        local velocity = target.AssemblyLinearVelocity
        if seat and seat:IsA("BasePart") then
            velocity = seat.AssemblyLinearVelocity
        end
        if velocity.Magnitude > 250 then
            velocity = velocity.Unit * 250
        end
        return pos + velocity * factor
    end
    local function fireClick()
        if typeof(mouse1click) == "function" then pcall(mouse1click)
        elseif Services.VirtualInputManager and Camera then
            local cx, cy = Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y * 0.5
            pcall(function()
                Services.VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, true, game, 1)
                task.delay(0.02, function() Services.VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 1) end)
            end)
        end
    end
    function Combat.StepAimbotAndTrigger(dt)
        Caches.LockedPlayer = nil
        if (STATE.Aimbot or STATE.RageMode) and not STATE.MenuOpen and isAimKeyDown() then
            if STATE.AimbotSticky and LockedPlayerRef and isValidPlayerChar(LockedPlayerRef) and not STATE.RageMode then
                LockedTarget = getTargetPart(LockedPlayerRef.Character, Camera.CFrame.Position)
            else
                LockedTarget = Combat.GetBestTarget(STATE.AimbotFOV, STATE.RageMode)
                LockedPlayerRef = LockedTarget and Services.Players:GetPlayerFromCharacter(LockedTarget.Parent) or nil
                LastTargetHealth = nil
            end
            if LockedTarget and LockedTarget.Parent then
                Caches.LockedPlayer = LockedPlayerRef
                local aimPos = LockedTarget.Position
                local direction = aimPos - Camera.CFrame.Position
                if direction.Magnitude > 0.001 then
                    Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, aimPos)
                end
                local tHum = LockedTarget.Parent:FindFirstChildOfClass("Humanoid")
                if tHum then
                    if LastTargetHealth ~= nil and tHum.Health < LastTargetHealth then Combat.PlayHitSound() end
                    LastTargetHealth = tHum.Health
                end
                if STATE.RageMode and STATE.RageAutoFire and isVisible(Camera.CFrame.Position, LockedTarget, LockedTarget.Parent) then
                    local now = os.clock()
                    if (now - LastRageShot) >= 0.06 then LastRageShot = now; fireClick() end
                end
            end
        else
            LockedTarget = nil; LockedPlayerRef = nil; LastTargetHealth = nil
        end
        if STATE.Triggerbot and not STATE.MenuOpen and Camera then
            local now = os.clock()
            if (now - LastTriggerTime) >= (STATE.TriggerDelayMs / 1000) then
                RayParams.FilterDescendantsInstances = buildWallExcludeList()
                local res = Services.Workspace:Raycast(Camera.CFrame.Position, Camera.CFrame.LookVector * STATE.PlayerMaxDist, RayParams)
                if res and res.Instance then
                    local tChar = res.Instance:FindFirstAncestorOfClass("Model")
                    local tPlr = tChar and Services.Players:GetPlayerFromCharacter(tChar)
                    if tPlr and isValidPlayerChar(tPlr) then
                        LastTriggerTime = now; fireClick()
                    end
                end
            end
        end
    end
    local function isWeaponRay(origin, dir)
        if not origin or not dir or not Camera then return false end
        local mag = dir.Magnitude
        if mag < 14 then return false end -- skip short ground/footstep raycasts
        if math.abs(dir.Unit.Y) > 0.97 and mag < 40 then return false end -- skip straight-down floor checks
        local camDist = (origin - Camera.CFrame.Position).Magnitude
        if camDist <= 14 then return true end
        local char = LocalPlayer.Character
        local head = char and char:FindFirstChild("Head")
        if head and (origin - head.Position).Magnitude <= 14 then return true end
        return false
    end
    local function appendVehicleFilter(rp)
        if not STATE.BulletThroughCars or typeof(rp) ~= "RaycastParams" then return rp end
        if rp.FilterType == Enum.RaycastFilterType.Exclude then
            local list = rp.FilterDescendantsInstances
            local cloned = table.clone(list)
            for vehModel in pairs(Caches.VehicleModels) do
                if vehModel and vehModel.Parent then table.insert(cloned, vehModel) end
            end
            local newRp = RaycastParams.new()
            newRp.FilterType = Enum.RaycastFilterType.Exclude
            newRp.FilterDescendantsInstances = cloned
            newRp.IgnoreWater = rp.IgnoreWater
            newRp.RespectCanCollide = rp.RespectCanCollide
            newRp.CollisionGroup = rp.CollisionGroup
            return newRp
        end
        return rp
    end
    function Combat.InstallMetaHooks()
        if HookInstalled or not HasHookMeta then return end
        local ok = pcall(function()
            local oldNamecall
            oldNamecall = hookmetamethod(game, "__namecall", Utils.WrapC(function(self, ...)
                if not STATE.Unloaded and not checkcaller() then
                    local method = getnamecallmethod()
                    if STATE.GodMode then
                        local char = LocalPlayer.Character
                        local hum = char and char:FindFirstChildOfClass("Humanoid")
                        if hum and self == hum then
                            if method == "TakeDamage" then return
                            elseif method == "ChangeState" then
                                local st = ...
                                if st == Enum.HumanoidStateType.Dead or st == Enum.HumanoidStateType.Ragdoll then return end
                            end
                        end
                    end
                    if STATE.SilentAim and self == Camera and (method == "ScreenPointToRay" or method == "ViewportPointToRay") then
                        if math.random(1, 100) <= STATE.SilentAimChance then
                            local target = Combat.GetBestTarget(STATE.SilentAimFOV, STATE.RageMode)
                            if target then
                                local tPos = getPredPos(target)
                                return Ray.new(Camera.CFrame.Position, (tPos - Camera.CFrame.Position).Unit)
                            end
                        end
                    end
                    if self == Services.Workspace and (method == "Raycast" or method == "Spherecast" or method == "Blockcast" or method == "FindPartOnRayWithIgnoreList" or method == "FindPartOnRayWithWhitelist" or method == "FindPartOnRay") then
                        local args = { ... }
                        local origin, dir
                        if method == "Raycast" then origin, dir = args[1], args[2]
                        elseif method == "Spherecast" then origin, dir = args[1], args[3]
                        elseif method == "Blockcast" and typeof(args[1]) == "CFrame" then origin, dir = args[1].Position, args[3]
                        elseif typeof(args[1]) == "Ray" then origin, dir = args[1].Origin, args[1].Direction end
                        if isWeaponRay(origin, dir) then
                            UI.ShotSpreadPulse = 1.0
                            if STATE.BulletThroughCars then
                                if method == "Raycast" then args[3] = appendVehicleFilter(args[3])
                                elseif method == "Spherecast" or method == "Blockcast" then args[4] = appendVehicleFilter(args[4])
                                elseif method == "FindPartOnRayWithIgnoreList" and typeof(args[2]) == "table" then
                                    local ig = table.clone(args[2])
                                    for vehModel in pairs(Caches.VehicleModels) do if vehModel and vehModel.Parent then table.insert(ig, vehModel) end end
                                    args[2] = ig
                                end
                            end
                            local target = (STATE.SilentAim and math.random(1, 100) <= STATE.SilentAimChance) and Combat.GetBestTarget(STATE.SilentAimFOV, STATE.RageMode) or nil
                            if target then
                                local tPos = getPredPos(target)
                                local newDir = (tPos - origin).Unit * math.max(dir.Magnitude, (tPos - origin).Magnitude + 5)
                                if method == "Raycast" then args[2] = newDir
                                elseif method == "Spherecast" or method == "Blockcast" then args[3] = newDir
                                else args[1] = Ray.new(origin, newDir) end
                                Combat.SpawnTracer(tPos)
                                Combat.PlayHitSound()
                            else
                                Combat.SpawnTracer(origin + dir)
                            end
                            return oldNamecall(self, unpack(args))
                        end
                    end
                end
                return oldNamecall(self, ...)
            end))
            local oldIndex
            oldIndex = hookmetamethod(game, "__index", Utils.WrapC(function(self, key)
                if not STATE.Unloaded and STATE.SilentAim and not checkcaller() and self == Mouse then
                    if key == "Hit" or key == "Target" or key == "UnitRay" then
                        if math.random(1, 100) <= STATE.SilentAimChance then
                            local target = Combat.GetBestTarget(STATE.SilentAimFOV, STATE.RageMode)
                            if target then
                                local tPos = getPredPos(target)
                                if key == "Hit" then return CFrame.new(tPos)
                                elseif key == "Target" then return target
                                elseif key == "UnitRay" and Camera then
                                    return Ray.new(Camera.CFrame.Position, (tPos - Camera.CFrame.Position).Unit)
                                end
                            end
                        end
                    end
                end
                return oldIndex(self, key)
            end))
            HookInstalled = true
        end)
        if not ok then HasHookMeta = false end
    end
end
do
    local BushKW = { "bush", "shrub", "foliage", "fern", "grass", "hedge", "vine", "ivy", "weed", "bramble", "thicket", "cali", "ot" }
    local TreeKW = { "tree", "pine", "oak", "palm", "birch", "spruce", "willow", "maple", "cedar", "redwood", "cypress", "canopy", "trunk", "stump", "leaves", "leaf", "branch", "bark", "sapling", "agac" }
    local FoliageFolders = { "trees", "bushes", "foliage", "vegetation", "flora", "nature", "forest", "woods", "plants" }
    local ExcludeEnvKW = { "house", "building", "wall", "floor", "road", "street", "bridge", "door", "window", "car", "vehicle", "gun", "weapon", "loot", "cash", "bag", "spawn", "player" }
    local BagDownRay = RaycastParams.new()
    BagDownRay.FilterType = Enum.RaycastFilterType.Exclude
    function World.ApplyLightingSettings()
        if STATE.Unloaded then return end
        if STATE.Fullbright then
            Services.Lighting.GlobalShadows = false
            Services.Lighting.Brightness = 2.2
            Services.Lighting.Ambient = Color3.fromRGB(165, 165, 165)
            Services.Lighting.OutdoorAmbient = Color3.fromRGB(175, 175, 175)
            Services.Lighting.FogEnd = 9e9
            Services.Lighting.ClockTime = 14
        else
            Services.Lighting.GlobalShadows = STATE.ChristmasNight and true or Caches.SavedLighting.GlobalShadows
            Services.Lighting.Brightness = STATE.ChristmasNight and 1.05 or Caches.SavedLighting.Brightness
            Services.Lighting.Ambient = STATE.ChristmasNight and Color3.fromRGB(47,51,72) or Caches.SavedLighting.Ambient
            Services.Lighting.OutdoorAmbient = STATE.ChristmasNight and Color3.fromRGB(58,62,82) or Caches.SavedLighting.OutdoorAmbient
            Services.Lighting.FogEnd = Caches.SavedLighting.FogEnd
            Services.Lighting.ClockTime = STATE.ChristmasNight and 0.25 or Caches.SavedLighting.ClockTime
        end
    end
    function World.ApplySilentBackgroundOptimization()
        pcall(function()
            local terr = Services.Workspace:FindFirstChildOfClass("Terrain")
            if terr then
                terr.WaterWaveSize = 0
                terr.WaterWaveSpeed = 0
                terr.WaterReflectance = 0
            end
        end)
    end
    local function classifyFoliage(inst)
        if not inst or not inst.Parent then return nil end
        if inst:IsDescendantOf(Services.Players) or Caches.CharacterSet[inst] then return nil end
        local cur, depth = inst, 0
        local isBush, isTree, inNatureFolder = false, false, false
        while cur and cur ~= Services.Workspace and depth < 9 do
            depth += 1
            local ln = string.lower(cur.Name)
            if Caches.CharacterSet[cur] or Caches.VehicleModels[cur] then return nil end
            if Utils.MatchKeyword(ln, ExcludeEnvKW) and not Utils.MatchKeyword(ln, BushKW) and not Utils.MatchKeyword(ln, TreeKW) then
                return nil
            end
            if Utils.MatchKeyword(ln, BushKW) then isBush = true end
            if Utils.MatchKeyword(ln, TreeKW) then isTree = true end
            if Utils.MatchKeyword(ln, FoliageFolders) then inNatureFolder = true end
            if Services.CollectionService then
                for _, tag in ipairs(Services.CollectionService:GetTags(cur)) do
                    local lt = string.lower(tag)
                    if Utils.MatchKeyword(lt, BushKW) then isBush = true end
                    if Utils.MatchKeyword(lt, TreeKW) then isTree = true end
                end
            end
            for k in pairs(cur:GetAttributes()) do
                local lk = string.lower(k)
                if Utils.MatchKeyword(lk, BushKW) then isBush = true end
                if Utils.MatchKeyword(lk, TreeKW) then isTree = true end
            end
            cur = cur.Parent
        end
        if isTree then return "Tree" end
        if isBush then return "Bush" end
        if inNatureFolder and inst:IsA("BasePart") then
            if inst.Material == Enum.Material.Grass or inst.Material == Enum.Material.LeafyGrass then return "Bush" end
            if inst.Material == Enum.Material.Wood or inst.Material == Enum.Material.WoodPlanks then return "Tree" end
        end
        return nil
    end
    function World.ApplyFoliageToInstance(inst)
        if STATE.Unloaded or not inst or not inst.Parent then return end
        if not (STATE.NoBush or STATE.NoTree) then return end
        if not (inst:IsA("BasePart") or inst:IsA("Decal") or inst:IsA("Texture") or inst:IsA("ParticleEmitter") or inst:IsA("SurfaceAppearance")) then
            return
        end
        local kind = classifyFoliage(inst)
        if not kind then return end
        local shouldHide = (kind == "Bush" and STATE.NoBush) or (kind == "Tree" and STATE.NoTree)
        if not shouldHide then return end
        if not Caches.FoliageBackup[inst] then
            if inst:IsA("BasePart") then
                Caches.FoliageBackup[inst] = {
                    Kind = kind,
                    Trans = inst.Transparency,
                    Collide = inst.CanCollide,
                    Query = inst.CanQuery,
                    Touch = inst.CanTouch,
                    Shadow = inst.CastShadow,
                }
            elseif inst:IsA("Decal") or inst:IsA("Texture") then
                Caches.FoliageBackup[inst] = { Kind = kind, Trans = inst.Transparency }
            elseif inst:IsA("ParticleEmitter") then
                Caches.FoliageBackup[inst] = { Kind = kind, Enabled = inst.Enabled }
            elseif inst:IsA("SurfaceAppearance") then
                Caches.FoliageBackup[inst] = { Kind = kind, Parent = inst.Parent }
            end
        end
        pcall(function()
            if inst:IsA("BasePart") then
                inst.Transparency = 1
                inst.LocalTransparencyModifier = 1
                inst.CanCollide = false
                inst.CanQuery = false
                inst.CanTouch = false
                inst.CastShadow = false
            elseif inst:IsA("Decal") or inst:IsA("Texture") then
                inst.Transparency = 1
            elseif inst:IsA("ParticleEmitter") then
                inst.Enabled = false
            elseif inst:IsA("SurfaceAppearance") then
                inst.Parent = nil
            end
        end)
    end
    function World.RestoreFoliage(kindFilter)
        for inst, orig in pairs(Caches.FoliageBackup) do
            if not kindFilter or orig.Kind == kindFilter then
                pcall(function()
                    if inst:IsA("SurfaceAppearance") then
                        if orig.Parent and orig.Parent.Parent then inst.Parent = orig.Parent end
                    elseif inst and inst.Parent then
                        if inst:IsA("BasePart") then
                            inst.Transparency = orig.Trans
                            inst.LocalTransparencyModifier = 0
                            inst.CanCollide = orig.Collide
                            inst.CanQuery = orig.Query
                            inst.CanTouch = orig.Touch
                            inst.CastShadow = orig.Shadow
                        elseif inst:IsA("Decal") or inst:IsA("Texture") then
                            inst.Transparency = orig.Trans
                        elseif inst:IsA("ParticleEmitter") then
                            inst.Enabled = orig.Enabled
                        end
                    end
                end)
                Caches.FoliageBackup[inst] = nil
            end
        end
    end
    local doorVisualBackup = {}
    local function isDoorVisual(inst)
        local current = inst
        for depth = 1, 5 do
            if not current or current == Services.Workspace then break end
            local n = current.Name:lower()
            if n:find("door", 1, true) or n:find("gate", 1, true) or n:find("kapi", 1, true) then
                return true
            end
            current = current.Parent
        end
        return false
    end
    function World.RefreshDoorVisuals()
        if not STATE.NoDoorVisual then
            for inst, value in pairs(doorVisualBackup) do
                if inst and inst.Parent then
                    pcall(function() inst.LocalTransparencyModifier = value end)
                end
                doorVisualBackup[inst] = nil
            end
            return
        end
        task.spawn(function()
            local objects = Services.Workspace:GetDescendants()
            for i, inst in ipairs(objects) do
                if STATE.Unloaded or not STATE.NoDoorVisual then return end
                if inst:IsA("BasePart") and isDoorVisual(inst) then
                    if doorVisualBackup[inst] == nil then
                        doorVisualBackup[inst] = inst.LocalTransparencyModifier
                    end
                    pcall(function() inst.LocalTransparencyModifier = 1 end)
                end
                if i % 350 == 0 then task.wait() end
            end
        end)
    end
    function World.RefreshFoliageAsync()
        if not STATE.NoBush then World.RestoreFoliage("Bush") end
        if not STATE.NoTree then World.RestoreFoliage("Tree") end
        if not (STATE.NoBush or STATE.NoTree) then return end
        task.spawn(function()
            local desc = Services.Workspace:GetDescendants()
            for i = 1, #desc do
                if STATE.Unloaded then return end
                World.ApplyFoliageToInstance(desc[i])
                if i % 300 == 0 then task.wait() end
            end
        end)
    end
    function World.RefreshCharacterSet()
        table.clear(Caches.CharacterSet)
        for _, plr in ipairs(Services.Players:GetPlayers()) do
            if plr.Character then Caches.CharacterSet[plr.Character] = true end
        end
    end
    function World.IsAttachedOrOwned(inst)
        if not inst or not inst.Parent then return true end
        if inst:IsDescendantOf(Services.Players) or inst:IsDescendantOf(Services.StarterPack) or inst:IsDescendantOf(Services.ReplicatedStorage) then return true end
        if LocalPlayer.Character and inst:IsDescendantOf(LocalPlayer.Character) then return true end
        if inst:GetAttribute("Owner") or inst:GetAttribute("Carrier") or inst:GetAttribute("EquippedBy") then return true end
        local depth, anc = 0, inst.Parent
        while anc and anc ~= Services.Workspace and depth < 12 do
            depth += 1
            if Caches.CharacterSet[anc] or Caches.VehicleModels[anc] or anc:IsA("Accessory") or anc:IsA("Tool")
                or anc:FindFirstChildOfClass("Humanoid") or anc:FindFirstChildWhichIsA("VehicleSeat", true) then
                return true
            end
            anc = anc.Parent
        end
        return false
    end
    function World.GetPart(inst)
        if not inst or not inst.Parent then return nil end
        if inst:IsA("BasePart") then return inst end
        if inst:IsA("Model") then return inst.PrimaryPart or inst:FindFirstChildWhichIsA("BasePart", true) end
        return nil
    end
    function World.IsUnderSellPointOrTable(inst)
        local p, depth = inst.Parent, 0
        while p and p ~= Services.Workspace and depth < 6 do
            depth += 1
            if Utils.MatchKeyword(p.Name, CONFIG.GameData.SellPointKeywords) then return true end
            p = p.Parent
        end
        return false
    end
    function World.IsValidSurfaceItem(inst, part, maxSz)
        if not inst or not inst.Parent or not part or not part.Parent or World.IsAttachedOrOwned(inst) then return false end
        local sz = part.Size
        if math.max(sz.X, sz.Y, sz.Z) > (maxSz or 7.5) then return false end
        if part.Transparency >= 0.98 and not inst:FindFirstChildWhichIsA("ProximityPrompt", true) then return false end
        return true
    end
    local function hasCachedAncestor(cacheTbl, inst)
        local p = inst.Parent
        while p and p ~= Services.Workspace do
            if cacheTbl[p] then return true end
            p = p.Parent
        end
        return false
    end
    function World.CreateMarker(cacheTbl, inst, prefix, iconAsset, accentCol, maxDist)
        if cacheTbl[inst] or hasCachedAncestor(cacheTbl, inst) then return end
        local part = World.GetPart(inst)
        if not part then return end
        local bb = Instance.new("BillboardGui", part)
        bb.Adornee, bb.Size = part, UDim2.fromOffset(100, 28)
        bb.StudsOffset = Vector3.new(0, 1.35, 0); bb.AlwaysOnTop, bb.MaxDistance, bb.Enabled = true, maxDist, false
        local icon = Instance.new("ImageLabel", bb)
        icon.Size, icon.Position = UDim2.fromOffset(13, 13), UDim2.new(0.5, -6, 0, 0)
        icon.BackgroundColor3, icon.BackgroundTransparency = Color3.fromRGB(16, 18, 22), 0.25
        icon.Image, icon.ImageColor3, icon.ScaleType = iconAsset, accentCol, Enum.ScaleType.Fit
        local lbl = Instance.new("TextLabel", bb)
        lbl.Size, lbl.Position = UDim2.new(1, 0, 0, 13), UDim2.fromOffset(0, 14)
        lbl.BackgroundTransparency, lbl.Font, lbl.TextSize = 1, Enum.Font.GothamBold, 9
        lbl.TextStrokeTransparency, lbl.TextColor3, lbl.Text = 0.2, accentCol, prefix
        cacheTbl[inst] = {
            Instance = inst, Part = part, Billboard = bb, DistLabel = lbl,
            LastCheck = 0, Valid = true, BasePrefix = prefix, ValueHint = Utils.ExtractItemPrice(inst)
        }
    end
    function World.RemoveMarker(cacheTbl, inst)
        local e = cacheTbl[inst]
        if not e then return end
        if e.Billboard then pcall(function() e.Billboard:Destroy() end) end
        cacheTbl[inst] = nil
    end
    function World.FindVehicleRoot(inst)
        if not inst or not inst.Parent then return nil end
        if inst:IsA("VehicleSeat") then
            local parent = inst.Parent
            if parent and parent:IsA("Model") and not parent:FindFirstChildOfClass("Humanoid") then
                return parent
            end
            return nil
        end
        if inst:IsA("Model") and not inst:FindFirstChildOfClass("Humanoid") then
            local seat = inst:FindFirstChildWhichIsA("VehicleSeat", true)
            if seat then
                local nearest = seat.Parent
                while nearest and nearest ~= inst do
                    if nearest:IsA("Model") and nearest ~= inst and nearest:FindFirstChildWhichIsA("VehicleSeat", true) then
                        return nearest
                    end
                    nearest = nearest.Parent
                end
                return inst
            end
        end
        return nil
    end
    function World.ApplyVehicleBulletPierce(vehModel, enable)
        if not vehModel or not vehModel.Parent then return end
        for _, d in ipairs(vehModel:GetDescendants()) do
            if d:IsA("BasePart") and not d:IsA("VehicleSeat") and not d:IsA("Seat") then
                local isPlr = false
                local p = d.Parent
                while p and p ~= vehModel do
                    if Caches.CharacterSet[p] or p:FindFirstChildOfClass("Humanoid") then isPlr = true; break end
                    p = p.Parent
                end
                if not isPlr then
                    if enable then
                        if Caches.VehicleParts[d] == nil then Caches.VehicleParts[d] = d.CanQuery end
                        pcall(function() d.CanQuery = false end)
                    elseif Caches.VehicleParts[d] ~= nil then
                        local orig = Caches.VehicleParts[d]
                        pcall(function() d.CanQuery = orig end)
                        Caches.VehicleParts[d] = nil
                    end
                end
            end
        end
    end
    function World.RefreshVehicleChams()
        for model in pairs(Caches.VehicleModels) do
            if not model or not model.Parent or not model:IsA("Model") or not model:FindFirstChildWhichIsA("VehicleSeat", true) or model:FindFirstChildOfClass("Humanoid") then
                Caches.VehicleModels[model] = nil
            end
        end
        for model, hl in pairs(Caches.VehicleChams) do
            if not model.Parent or not model:IsA("Model") or not model:FindFirstChildWhichIsA("VehicleSeat", true) or model:FindFirstChildOfClass("Humanoid") or not STATE.VehicleChamsEnabled or STATE.Unloaded then
                pcall(function() hl:Destroy() end)
                Caches.VehicleChams[model] = nil
            else
                hl.FillColor = CONFIG.Theme.Accent
                hl.OutlineColor = CONFIG.Theme.AccentGlow
                hl.FillTransparency = STATE.VehicleChamsTransparency
                hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                hl.Enabled = true
            end
        end
        if not STATE.VehicleChamsEnabled or STATE.Unloaded then return end
        for model in pairs(Caches.VehicleModels) do
            if model and model.Parent and model:IsA("Model") and model:FindFirstChildWhichIsA("VehicleSeat", true) and not model:FindFirstChildOfClass("Humanoid") and not Caches.VehicleChams[model] then
                local hl = Instance.new("Highlight")
                hl.Name = "DEMON_VehicleChams"
                hl.Adornee = model
                hl.FillColor = CONFIG.Theme.Accent
                hl.OutlineColor = CONFIG.Theme.AccentGlow
                hl.FillTransparency = STATE.VehicleChamsTransparency
                hl.OutlineTransparency = 0.08
                hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                hl.Parent = model
                Caches.VehicleChams[model] = hl
            end
        end
    end
    function World.RegisterVehicle(vehInst)
        if not vehInst or not vehInst.Parent or Caches.VehicleModels[vehInst] then return end
        Caches.VehicleModels[vehInst] = true
        if STATE.BulletThroughCars then
            World.ApplyVehicleBulletPierce(vehInst, true)
        end
    end
    function World.TryIndex(inst)
        if STATE.Unloaded or not inst or not inst.Parent then return end
        if STATE.NoBush or STATE.NoTree then World.ApplyFoliageToInstance(inst) end
        if STATE.NoDoorVisual and inst:IsA("BasePart") and isDoorVisual(inst) then
            if doorVisualBackup[inst] == nil then doorVisualBackup[inst] = inst.LocalTransparencyModifier end
            inst.LocalTransparencyModifier = 1
        end
        if not (inst:IsA("Model") or inst:IsA("BasePart")) then return end
        if inst:IsA("VehicleSeat") then
            local veh = World.FindVehicleRoot(inst)
            if veh then World.RegisterVehicle(veh) end
        end
        local pName = inst.Parent and inst.Parent.Name or ""
        local isCam = Utils.MatchKeyword(inst.Name, { "camera", "securitycam", "cctv", "surveillance" })
            or (inst.Parent ~= Services.Workspace and Utils.MatchKeyword(pName, { "cameras", "cctv" }))
        if isCam and not World.IsAttachedOrOwned(inst) then
            World.CreateMarker(Caches.Camera, inst, "CAM", CONFIG.GameData.WeaponFallback, CONFIG.Theme.Warn, STATE.CameraMaxDist)
            return
        end
        local prompt = inst:FindFirstChildWhichIsA("ProximityPrompt")
        local pTxt = prompt and string.lower((prompt.ActionText or "") .. " " .. (prompt.ObjectText or "") .. " " .. (prompt.Name or "")) or ""
        local pBag = prompt and Utils.MatchKeyword(pTxt, { "bag", "duffel", "backpack", "sack", "satchel" })
        local pCash = prompt and Utils.MatchKeyword(pTxt, { "cash", "money", "dollar", "loot", "gold", "steal", "grab", "take", "collect" })
        if Utils.IsBagName(inst.Name) or pBag then
            local part = World.GetPart(inst)
            if part and not World.IsAttachedOrOwned(inst) and math.max(part.Size.X, part.Size.Y, part.Size.Z) <= 7.5 then
                World.CreateMarker(Caches.Bag, inst, "BAG", CONFIG.GameData.ItemFallback, CONFIG.Theme.Accent, STATE.BagMaxDist)
                return
            end
        end
        if Utils.IsLootName(inst.Name) or pCash then
            local part = World.GetPart(inst)
            if part and not World.IsAttachedOrOwned(inst) and math.max(part.Size.X, part.Size.Y, part.Size.Z) <= 6.5 then
                local onTable = World.IsUnderSellPointOrTable(inst)
                if World.IsValidSurfaceItem(inst, part, 6.5) or onTable then
                    World.CreateMarker(
                        Caches.Loot, inst,
                        onTable and "TABLE CASH" or "LOOT",
                        CONFIG.GameData.ItemFallback,
                        onTable and Color3.fromRGB(115, 255, 165) or CONFIG.Theme.Success,
                        STATE.LootMaxDist
                    )
                end
            end
        end
    end
    function World.InitialScan()
        World.RefreshCharacterSet()
        task.spawn(function()
            task.wait(0.25)
            local desc = Services.Workspace:GetDescendants()
            local clock = os.clock
            local sliceStart = clock()
            for i = 1, #desc do
                if STATE.Unloaded then return end
                local inst = desc[i]
                if inst:IsA("VehicleSeat") then
                    local veh = World.FindVehicleRoot(inst)
                    if veh then World.RegisterVehicle(veh) end
                elseif inst:IsA("Model") or inst:IsA("BasePart") then
                    local name = string.lower(inst.Name)
                    if string.find(name, "camera", 1, true) or string.find(name, "cam", 1, true)
                        or string.find(name, "bag", 1, true) or string.find(name, "cash", 1, true)
                        or string.find(name, "loot", 1, true) or string.find(name, "money", 1, true)
                        or string.find(name, "gold", 1, true) or string.find(name, "table", 1, true)
                        or string.find(name, "sack", 1, true) then
                        World.TryIndex(inst)
                    end
                end
                if i % 40 == 0 and clock() - sliceStart > 0.003 then
                    task.wait()
                    sliceStart = clock()
                end
            end
            if not STATE.Unloaded then World.RefreshVehicleChams() end
        end)
    end
    function World.StepMarkers(camPos, now)
        for inst, e in pairs(Caches.Camera) do
            if not inst or not inst.Parent then World.RemoveMarker(Caches.Camera, inst)
            else
                local d = (e.Part.Position - camPos).Magnitude
                local show = STATE.CameraESP and d <= STATE.CameraMaxDist
                e.Billboard.Enabled = show
                if show then e.DistLabel.Text = string.format("CAM %dm", math.floor(d)) end
            end
        end
        for inst, e in pairs(Caches.Bag) do
            if not inst or not inst.Parent then World.RemoveMarker(Caches.Bag, inst)
            else
                local part = (e.Part and e.Part.Parent) and e.Part or World.GetPart(inst)
                if not part then World.RemoveMarker(Caches.Bag, inst)
                else
                    e.Part = part; e.Billboard.Adornee = part
                    local d = (part.Position - camPos).Magnitude
                    local show = STATE.BagESP and d <= STATE.BagMaxDist
                    if show and (now - e.LastCheck > 1.5) then e.LastCheck = now; e.Valid = not World.IsAttachedOrOwned(inst) end
                    show = show and e.Valid; e.Billboard.Enabled = show
                    if show then
                        e.DistLabel.Text = (e.ValueHint > 0) and string.format("BAG %s (%dm)", Utils.FormatMoney(e.ValueHint), math.floor(d)) or string.format("BAG %dm", math.floor(d))
                    end
                end
            end
        end
        for inst, e in pairs(Caches.Loot) do
            if not inst or not inst.Parent then World.RemoveMarker(Caches.Loot, inst)
            else
                local part = (e.Part and e.Part.Parent) and e.Part or World.GetPart(inst)
                if not part then World.RemoveMarker(Caches.Loot, inst)
                else
                    e.Part = part; e.Billboard.Adornee = part
                    local d = (part.Position - camPos).Magnitude
                    local show = STATE.LootESP and d <= STATE.LootMaxDist
                    if show and (now - e.LastCheck > 1.5) then
                        e.LastCheck = now
                        e.Valid = (not World.IsAttachedOrOwned(inst)) and (World.IsUnderSellPointOrTable(inst) or World.IsValidSurfaceItem(inst, part, 6.5))
                    end
                    show = show and e.Valid; e.Billboard.Enabled = show
                    if show then
                        local pref = e.BasePrefix or "LOOT"
                        e.DistLabel.Text = (e.ValueHint > 0) and string.format("%s %s (%dm)", pref, Utils.FormatMoney(e.ValueHint), math.floor(d)) or string.format("%s %dm", pref, math.floor(d))
                    end
                end
            end
        end
    end
    function World.RestorePrompts()
        for prompt, orig in pairs(Caches.PromptBackup) do
            if prompt and prompt.Parent then
                pcall(function()
                    prompt.HoldDuration = orig.Hold
                    prompt.MaxActivationDistance = orig.Dist
                    prompt.RequiresLineOfSight = orig.LOS
                end)
            end
        end
        table.clear(Caches.PromptBackup)
    end
    function World.IsReviveOrPlayerPrompt(prompt)
        if not prompt or not prompt.Parent then return false end
        local anc = prompt.Parent
        while anc and anc ~= Services.Workspace do
            if Caches.CharacterSet[anc] or anc:FindFirstChildOfClass("Humanoid") then return true end
            anc = anc.Parent
        end
        local comb = string.lower((prompt.ActionText or "") .. " " .. (prompt.ObjectText or "") .. " " .. (prompt.Name or "") .. " " .. (prompt.Parent.Name or ""))
        if Utils.MatchKeyword(comb, CONFIG.GameData.ReviveKeywords) then return true end
        local pPos = World.GetPart(prompt.Parent)
        if pPos then
            for _, plr in ipairs(Services.Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character then
                    local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
                    if hrp and (hrp.Position - pPos.Position).Magnitude <= 8.5 then return true end
                    if string.find(comb, string.lower(plr.Name), 1, true) or string.find(comb, string.lower(plr.DisplayName), 1, true) then
                        return true
                    end
                end
            end
        end
        return false
    end
end
do
    local ESPGui = Instance.new("ScreenGui")
    ESPGui.Name = Utils.RandomTag(12); ESPGui.ResetOnSpawn = false; ESPGui.IgnoreGuiInset = true
    ESPGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling; ESPGui.Parent = Runtime.GetGuiParent()
    UI.ESPGui = ESPGui
    local R15_BONES = {
        { "Head", "UpperTorso" }, { "UpperTorso", "LowerTorso" },
        { "UpperTorso", "LeftUpperArm" }, { "LeftUpperArm", "LeftLowerArm" }, { "LeftLowerArm", "LeftHand" },
        { "UpperTorso", "RightUpperArm" }, { "RightUpperArm", "RightLowerArm" }, { "RightLowerArm", "RightHand" },
        { "LowerTorso", "LeftUpperLeg" }, { "LeftUpperLeg", "LeftLowerLeg" }, { "LeftLowerLeg", "LeftFoot" },
        { "LowerTorso", "RightUpperLeg" }, { "RightUpperLeg", "RightLowerLeg" }, { "RightLowerLeg", "RightFoot" },
    }
    local R6_BONES = {
        { "Head", "Torso" }, { "Torso", "Left Arm" }, { "Torso", "Right Arm" },
        { "Torso", "Left Leg" }, { "Torso", "Right Leg" },
    }
    local OrbitFolder, OrbitAttachments, OrbitPhase = nil, {}, 0
    local HaloFolder, HaloSegments, HaloPhase = nil, {}, 0
    function ESP.RebuildHeadHalo()
        if HaloFolder then pcall(function() HaloFolder:Destroy() end) HaloFolder = nil end
        table.clear(HaloSegments)
        if not STATE.HeadHalo or STATE.Unloaded then return end
        local char = LocalPlayer.Character
        local head = char and char:FindFirstChild("Head")
        if not head then return end
        HaloFolder = Instance.new("Folder", head); HaloFolder.Name = Utils.RandomTag(8)
        local segCount = 16
        local radius = 1.15
        for i = 1, segCount do
            local a1 = ((i - 1) / segCount) * math.pi * 2
            local a2 = (i / segCount) * math.pi * 2
            local p1 = Vector3.new(math.cos(a1) * radius, 0, math.sin(a1) * radius)
            local p2 = Vector3.new(math.cos(a2) * radius, 0, math.sin(a2) * radius)
            local seg = Instance.new("Part")
            seg.Anchored = true; seg.CanCollide = false; seg.CanQuery = false; seg.CanTouch = false; seg.CastShadow = false
            seg.Material = Enum.Material.Neon
            seg.Color = Color3.fromRGB(255, 224, 120)
            seg.Size = Vector3.new(0.11, 0.11, (p2 - p1).Magnitude + 0.05)
            seg.Parent = HaloFolder
            table.insert(HaloSegments, { Part = seg, Mid = (p1 + p2) * 0.5, Look = p2 })
        end
    end
    function ESP.UpdateHeadHalo(dt)
        if not STATE.HeadHalo or STATE.Unloaded then
            if HaloFolder then pcall(function() HaloFolder:Destroy() end) HaloFolder = nil end
            return
        end
        local char = LocalPlayer.Character
        local head = char and char:FindFirstChild("Head")
        if not head then return end
        if not HaloFolder or not HaloFolder.Parent or #HaloSegments == 0 then ESP.RebuildHeadHalo() return end
        HaloPhase = (HaloPhase + dt * 2.5) % (math.pi * 2)
        local bob = math.sin(HaloPhase) * 0.08
        local basePos = head.Position + Vector3.new(0, 1.35 + bob, 0)
        local rotCF = CFrame.new(basePos) * CFrame.Angles(0, HaloPhase * 0.5, 0)
        for _, item in ipairs(HaloSegments) do
            if item.Part and item.Part.Parent then
                item.Part.CFrame = CFrame.lookAt(rotCF:PointToWorldSpace(item.Mid), rotCF:PointToWorldSpace(item.Look))
                item.Part.Color = Color3.fromRGB(255, 222, 115):Lerp(Color3.fromRGB(255, 250, 210), 0.5 + 0.5 * math.sin(HaloPhase))
            end
        end
    end
    function ESP.RebuildRainbowRing()
        if OrbitFolder then pcall(function() OrbitFolder:Destroy() end) OrbitFolder = nil end
        table.clear(OrbitAttachments)
        if not STATE.RainbowRing or STATE.Unloaded then return end
        local char = LocalPlayer.Character
        local root = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso"))
        if not root then return end
        OrbitFolder = Instance.new("Folder", root); OrbitFolder.Name = Utils.RandomTag(8)
        local username = string.upper(LocalPlayer.Name)
        for i = 1, 16 do
            local angle = ((i - 1) / 16) * math.pi * 2
            local att = Instance.new("Attachment", root); att.Position = Vector3.new(math.cos(angle) * 1.85, -0.45, math.sin(angle) * 1.85)
            local bb = Instance.new("BillboardGui", OrbitFolder); bb.Adornee = att; bb.Size = UDim2.fromOffset(18, 18); bb.AlwaysOnTop = true
            local lbl = Instance.new("TextLabel", bb)
            lbl.Size = UDim2.fromScale(1, 1); lbl.BackgroundTransparency = 1; lbl.Font = Enum.Font.GothamBlack; lbl.TextSize = 13; lbl.TextStrokeTransparency = 0.1
            local chIdx = ((i - 1) % #username) + 1; lbl.Text = string.sub(username, chIdx, chIdx)
            table.insert(OrbitAttachments, { Att = att, Label = lbl, BaseAngle = angle })
        end
    end
    function ESP.UpdateRainbowRing(dt)
        if not STATE.RainbowRing or STATE.Unloaded then
            if OrbitFolder then pcall(function() OrbitFolder:Destroy() end) OrbitFolder = nil end
            return
        end
        local char = LocalPlayer.Character
        local root = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso"))
        if not root then return end
        if not OrbitFolder or not OrbitFolder.Parent or #OrbitAttachments == 0 then ESP.RebuildRainbowRing() return end
        OrbitPhase = (OrbitPhase + dt * 2.6) % (math.pi * 2)
        for _, item in ipairs(OrbitAttachments) do
            local a = item.BaseAngle + OrbitPhase
            item.Att.Position = Vector3.new(math.cos(a) * 1.85, -0.45 + math.sin(a * 2) * 0.1, math.sin(a) * 1.85)
            item.Label.TextColor3 = Color3.fromHSV(((a / (math.pi * 2)) + 0.58) % 1, 0.9, 1.0)
        end
    end
    function ESP.CreatePlayer(plr)
        if plr == LocalPlayer or Caches.PlayerESP[plr] or STATE.Unloaded then return end
        local container = Instance.new("Frame", ESPGui); container.BackgroundTransparency = 1; container.Visible = false
        local boxFrame = Instance.new("Frame", container); boxFrame.BackgroundTransparency = 1; boxFrame.Visible = false
        local boxStroke = Instance.new("UIStroke", boxFrame); boxStroke.Thickness = 1.4
        local inventoryTop = Instance.new("TextLabel", container)
        inventoryTop.Name = "PANPA_InventoryValue"
        inventoryTop.AnchorPoint = Vector2.new(0.5, 1)
        inventoryTop.BackgroundTransparency = 1
        inventoryTop.Size = UDim2.fromOffset(180, 14)
        inventoryTop.Font = Enum.Font.GothamBold
        inventoryTop.TextColor3 = Color3.fromRGB(255, 182, 239)
        inventoryTop.TextStrokeTransparency = 0.3
        inventoryTop.TextXAlignment = Enum.TextXAlignment.Center
        inventoryTop.Visible = false
        local topHolder = Instance.new("Frame", container)
        topHolder.AnchorPoint = Vector2.new(0.5, 1); topHolder.Size = UDim2.fromOffset(180, 32); topHolder.BackgroundTransparency = 1
        local roleLbl = Instance.new("TextLabel", topHolder)
        roleLbl.Size = UDim2.new(1, 0, 0, 13); roleLbl.BackgroundTransparency = 1; roleLbl.Font = Enum.Font.GothamBlack; roleLbl.TextSize = 10; roleLbl.TextStrokeTransparency = 0.25
        local nameLbl = Instance.new("TextLabel", topHolder)
        nameLbl.Position = UDim2.fromOffset(0, 14); nameLbl.Size = UDim2.new(1, 0, 0, 15); nameLbl.BackgroundTransparency = 1; nameLbl.Font = Enum.Font.GothamBold; nameLbl.TextSize = 11; nameLbl.TextColor3 = CONFIG.Theme.TextMain; nameLbl.TextStrokeTransparency = 0.2
        local hpBg = Instance.new("Frame", container)
        hpBg.AnchorPoint = Vector2.new(1, 0); hpBg.BackgroundColor3 = Color3.fromRGB(10, 12, 18); hpBg.BackgroundTransparency = 0.15; hpBg.BorderSizePixel = 0
        Instance.new("UICorner", hpBg).CornerRadius = UDim.new(0, 2)
        local hpSt = Instance.new("UIStroke", hpBg); hpSt.Color = Color3.new(0, 0, 0); hpSt.Thickness = 1.1
        local hpFill = Instance.new("Frame", hpBg)
        Instance.new("UICorner", hpFill).CornerRadius = UDim.new(0, 2)
        hpFill.AnchorPoint = Vector2.new(0, 1); hpFill.Position = UDim2.fromScale(0, 1); hpFill.Size = UDim2.fromScale(1, 1); hpFill.BackgroundColor3 = CONFIG.Theme.Success; hpFill.BorderSizePixel = 0
        local armBg = Instance.new("Frame", container)
        armBg.AnchorPoint = Vector2.new(1, 0); armBg.BackgroundColor3 = Color3.fromRGB(10, 12, 18); armBg.BackgroundTransparency = 0.15; armBg.BorderSizePixel = 0
        Instance.new("UICorner", armBg).CornerRadius = UDim.new(0, 2)
        local armSt = Instance.new("UIStroke", armBg); armSt.Color = Color3.new(0, 0, 0); armSt.Thickness = 1.1
        local armFill = Instance.new("Frame", armBg)
        Instance.new("UICorner", armFill).CornerRadius = UDim.new(0, 2)
        armFill.AnchorPoint = Vector2.new(0, 1); armFill.Position = UDim2.fromScale(0, 1); armFill.Size = UDim2.fromScale(1, 0); armFill.BackgroundColor3 = Color3.fromRGB(45, 130, 255); armFill.BorderSizePixel = 0
        local botHolder = Instance.new("Frame", container)
        botHolder.AnchorPoint = Vector2.new(0.5, 0); botHolder.Size = UDim2.fromOffset(180, 56); botHolder.BackgroundTransparency = 1
        local wepRow = Instance.new("Frame", botHolder)
        wepRow.AnchorPoint = Vector2.new(0.5, 0); wepRow.Position = UDim2.new(0.5, 0, 0, 0); wepRow.Size = UDim2.fromOffset(170, 24); wepRow.BackgroundTransparency = 1
        local iconBox = Instance.new("Frame", wepRow)
        iconBox.Size = UDim2.fromOffset(22, 22); iconBox.Position = UDim2.fromOffset(0, 1); iconBox.BackgroundColor3 = CONFIG.Theme.BgMain; iconBox.BackgroundTransparency = 0.2; iconBox.BorderSizePixel = 0
        local iconStroke = Instance.new("UIStroke", iconBox); iconStroke.Color = CONFIG.Theme.Border; iconStroke.Thickness = 1
        local wepIcon = Instance.new("ImageLabel", iconBox)
        wepIcon.Position = UDim2.fromOffset(0, 0); wepIcon.Size = UDim2.fromOffset(34, 22); wepIcon.BackgroundTransparency = 1; wepIcon.ScaleType = Enum.ScaleType.Fit; wepIcon.Parent = botHolder; wepIcon.AnchorPoint = Vector2.new(0.5, 0); wepIcon.Position = UDim2.new(0.5, 0, 0, 17); wepIcon.Visible = false
        local wepNameLbl = Instance.new("TextLabel", wepRow)
        iconBox.Visible = false -- PANPA weapon image appears below the name only when a real asset is available
        wepRow.Size = UDim2.fromOffset(220, 20)
        wepNameLbl.Position = UDim2.fromOffset(0, 0); wepNameLbl.Size = UDim2.fromScale(1, 1); wepNameLbl.BackgroundTransparency = 1; wepNameLbl.Font = Enum.Font.GothamBold; wepNameLbl.TextSize = 11; wepNameLbl.TextXAlignment = Enum.TextXAlignment.Center; wepNameLbl.TextColor3 = CONFIG.Theme.TextMain; wepNameLbl.TextStrokeTransparency = 0
        local itemValLbl = Instance.new("TextLabel", botHolder)
        itemValLbl.Position = UDim2.fromOffset(0, 25); itemValLbl.Size = UDim2.new(1, 0, 0, 13); itemValLbl.BackgroundTransparency = 1; itemValLbl.Font = Enum.Font.GothamBold; itemValLbl.TextSize = 10; itemValLbl.TextColor3 = CONFIG.Theme.Warn; itemValLbl.TextStrokeTransparency = 0.25
        local cashLbl = Instance.new("TextLabel", botHolder)
        cashLbl.Position = UDim2.fromOffset(0, 39); cashLbl.Size = UDim2.new(1, 0, 0, 13); cashLbl.BackgroundTransparency = 1; cashLbl.Font = Enum.Font.GothamBold; cashLbl.TextSize = 10; cashLbl.TextColor3 = CONFIG.Theme.Success; cashLbl.TextStrokeTransparency = 0.25
        local skelLines = {}
        for i = 1, 14 do
            local f = Instance.new("Frame", container); f.AnchorPoint = Vector2.new(0.5, 0.5); f.BorderSizePixel = 0; f.Visible = false; skelLines[i] = f
        end
        local snapLine = Instance.new("Frame", ESPGui); snapLine.AnchorPoint = Vector2.new(0.5, 0.5); snapLine.BorderSizePixel = 0; snapLine.Visible = false
        local arrowDot = Instance.new("Frame", ESPGui); arrowDot.AnchorPoint = Vector2.new(0.5, 0.5); arrowDot.Size = UDim2.fromOffset(12, 12); arrowDot.BorderSizePixel = 0; arrowDot.Visible = false
        Instance.new("UICorner", arrowDot).CornerRadius = UDim.new(1, 0)
        local arrowStroke = Instance.new("UIStroke", arrowDot); arrowStroke.Color = Color3.new(0, 0, 0); arrowStroke.Thickness = 1.4
        Caches.PlayerESP[plr] = { InventoryTop = inventoryTop,
            Container = container, BoxFrame = boxFrame, BoxStroke = boxStroke,
            TopHolder = topHolder, RoleLbl = roleLbl, NameLbl = nameLbl,
            HpBg = hpBg, HpFill = hpFill, ArmBg = armBg, ArmFill = armFill,
            BotHolder = botHolder, WepRow = wepRow, IconStroke = iconStroke, WepIcon = wepIcon, WepNameLbl = wepNameLbl,
            ItemValLbl = itemValLbl, CashLbl = cashLbl, SkelLines = skelLines, SnapLine = snapLine, ArrowDot = arrowDot,
            NextMetaUpdate = 0, CachedRole = "UNKNOWN", CachedRoleCol = CONFIG.Theme.RoleUnknown,
            CachedCash = 0, CachedWepImg = nil, CachedWepName = nil, CachedGearVal = 0,
            CachedChar = nil, CachedBones = {}, CachedBonePairs = R15_BONES,
        }
    end
    function ESP.ClearChams(plr)
        local e = Caches.Chams[plr]
        if not e then return end
        if e.Highlight then pcall(function() e.Highlight:Destroy() end) end
        if e.Folder then pcall(function() e.Folder:Destroy() end) end
        Caches.Chams[plr] = nil
    end
    function ESP.UpdateChams(plr, char, col, visible)
        if not visible or not char or not char.Parent then
            local e = Caches.Chams[plr]
            if e then
                if e.Highlight then e.Highlight.Enabled = false end
                if e.Adornments then for _, ad in ipairs(e.Adornments) do ad.Visible = false end end
            end
            return
        end
        local e = Caches.Chams[plr]
        local mode = STATE.ChamsMode
        if not e or e.Char ~= char or e.Mode ~= mode then
            ESP.ClearChams(plr); e = { Char = char, Mode = mode, Adornments = {} }
            if mode == "Highlight" then
                local hl = Instance.new("Highlight", char); hl.Name = Utils.RandomTag(8); hl.Adornee = char; hl.OutlineTransparency = 0.1; e.Highlight = hl
            else
                local folder = Instance.new("Folder", char); folder.Name = Utils.RandomTag(8); e.Folder = folder
                for _, p in ipairs(char:GetChildren()) do
                    if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
                        local box = Instance.new("BoxHandleAdornment", folder)
                        box.Adornee = p; box.Size = p.Size + Vector3.new(0.05, 0.05, 0.05); box.ZIndex = 5; table.insert(e.Adornments, box)
                    end
                end
            end
            Caches.Chams[plr] = e
        end
        if e.Highlight then
            e.Highlight.Enabled = true; e.Highlight.FillColor = col; e.Highlight.OutlineColor = Color3.new(1, 1, 1)
            e.Highlight.FillTransparency = STATE.ChamsTransparency
            e.Highlight.DepthMode = STATE.ChamsThroughWalls and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded
        elseif e.Adornments then
            for _, ad in ipairs(e.Adornments) do
                if ad.Adornee and ad.Adornee.Parent then
                    ad.Visible = true; ad.Color3 = col; ad.Transparency = STATE.ChamsTransparency; ad.AlwaysOnTop = STATE.ChamsThroughWalls
                end
            end
        end
    end
    function ESP.UpdateLocker(plr, char, root, show, tagText)
        local e = Caches.LockerVisuals[plr]
        if not show then if e then e.Highlight.Enabled = false; e.Billboard.Enabled = false end; return end
        if not e or e.Char ~= char then
            if e then pcall(function() e.Highlight:Destroy() end); pcall(function() e.Billboard:Destroy() end) end
            local hl = Instance.new("Highlight", char); hl.Adornee = char; hl.FillColor = Color3.fromRGB(255, 130, 35); hl.OutlineColor = Color3.fromRGB(255, 235, 120)
            hl.FillTransparency = 0.45; hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            local bb = Instance.new("BillboardGui", root); bb.Adornee = root; bb.Size = UDim2.fromOffset(92, 16); bb.StudsOffset = Vector3.new(0, 3.1, 0); bb.AlwaysOnTop = true
            local lbl = Instance.new("TextLabel", bb); lbl.Size = UDim2.fromScale(1, 1); lbl.BackgroundColor3 = Color3.fromRGB(25, 15, 10); lbl.BackgroundTransparency = 0.25
            lbl.BorderSizePixel = 0; lbl.Font = Enum.Font.GothamBold; lbl.TextSize = 8; lbl.TextColor3 = Color3.fromRGB(255, 185, 55)
            e = { Char = char, Highlight = hl, Billboard = bb, Label = lbl }; Caches.LockerVisuals[plr] = e
        end
        e.Highlight.Enabled = true; e.Billboard.Enabled = true; e.Label.Text = "HIDING: " .. tostring(tagText or "ACTIVE")
    end
    function ESP.RemovePlayer(plr)
        Caches.Role[plr] = nil; Caches.Cash[plr] = nil; Caches.Loadout[plr] = nil; ESP.ClearChams(plr)
        local esp = Caches.PlayerESP[plr]
        if esp then
            if esp.Container then pcall(function() esp.Container:Destroy() end) end
            if esp.SnapLine then pcall(function() esp.SnapLine:Destroy() end) end
            if esp.ArrowDot then pcall(function() esp.ArrowDot:Destroy() end) end
        end
        Caches.PlayerESP[plr] = nil
    end
    local function getHealthColor(ratio)
        if ratio >= 0.5 then return Color3.fromRGB(255, 215, 65):Lerp(CONFIG.Theme.Success, (ratio - 0.5) * 2) end
        return CONFIG.Theme.Danger:Lerp(Color3.fromRGB(255, 215, 65), ratio * 2)
    end
    local function drawSkeleton(esp, char, col, visible)
        local lines = esp.SkelLines
        if not visible or not char then
            for i = 1, 14 do if lines[i].Visible then lines[i].Visible = false end end; return
        end
        if esp.CachedChar ~= char then
            esp.CachedChar = char
            esp.CachedBonePairs = char:FindFirstChild("UpperTorso") and R15_BONES or R6_BONES
            table.clear(esp.CachedBones)
            for _, bone in ipairs(esp.CachedBonePairs) do
                esp.CachedBones[bone[1]] = char:FindFirstChild(bone[1])
                esp.CachedBones[bone[2]] = char:FindFirstChild(bone[2])
            end
        end
        local bones = esp.CachedBonePairs
        for idx = 1, 14 do
            local line, bone = lines[idx], bones[idx]
            if bone then
                local pA, pB = esp.CachedBones[bone[1]], esp.CachedBones[bone[2]]
                if pA and pB and pA.Parent and pB.Parent then
                    local spA, onA = Camera:WorldToViewportPoint(pA.Position)
                    local spB, onB = Camera:WorldToViewportPoint(pB.Position)
                    if onA and onB and spA.Z > 0 and spB.Z > 0 then
                        local dx, dy = spB.X - spA.X, spB.Y - spA.Y
                        line.Size = UDim2.fromOffset(math.max(math.sqrt(dx * dx + dy * dy), 1), 1.6)
                        line.Position = UDim2.fromOffset((spA.X + spB.X) * 0.5, (spA.Y + spB.Y) * 0.5)
                        line.Rotation = math.deg(math.atan2(dy, dx)); line.BackgroundColor3 = col; line.Visible = true
                    else line.Visible = false end
                else line.Visible = false end
            else line.Visible = false end
        end
    end
    function ESP.StepPlayers(camPos, now, themeCol)
        local vp = Camera.ViewportSize
        local originX = vp.X * 0.5
        local originY = (STATE.SnaplineOrigin == "Top" and 0) or (STATE.SnaplineOrigin == "Center" and vp.Y * 0.5) or vp.Y
        for plr, esp in pairs(Caches.PlayerESP) do
            local char = plr.Character
            local root = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso"))
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if not char or not char.Parent or not root or not hum or hum.Health <= 0 then
                esp.Container.Visible = false; esp.SnapLine.Visible = false; esp.ArrowDot.Visible = false
                ESP.UpdateChams(plr, nil, nil, false); ESP.UpdateLocker(plr, char, root, false)
            else
                local dist = (root.Position - camPos).Magnitude
                local inRange = dist <= STATE.PlayerMaxDist
                local isLocked = (Caches.LockedPlayer == plr)
                if inRange and now >= esp.NextMetaUpdate then
                    esp.NextMetaUpdate = now + 0.12
                    esp.CachedRole, esp.CachedRoleCol = PlayerMod.GetRole(plr)
                    esp.CachedCash = 0 -- CASH disabled
                    esp.CachedCashKnown = Caches.Cash[plr] and Caches.Cash[plr].Matched or false
                    if STATE.ShowWeaponIcon then
                        esp.CachedWepImg, esp.CachedWepName, esp.CachedGearVal = PlayerMod.GetWeaponAndLoadout(plr, char)
                    end
                    if STATE.LockerESP and inRange then
                        local hiding, tag = false, nil
                        for _, src in ipairs({ plr, char }) do
                            for k, v in pairs(src:GetAttributes()) do
                                local lk = string.lower(k)
                                if (string.find(lk, "hiding") or string.find(lk, "inlocker") or string.find(lk, "concealed"))
                                    and (v == true or (typeof(v) == "string" and v ~= "" and string.lower(v) ~= "none" and string.lower(v) ~= "false")) then
                                    hiding, tag = true, tostring(v); break
                                end
                            end
                            if hiding then break end
                        end
                        ESP.UpdateLocker(plr, char, root, hiding, tag)
                    else ESP.UpdateLocker(plr, char, root, false) end
                end
                local drawCol = isLocked and CONFIG.Theme.TargetGold or esp.CachedRoleCol
                ESP.UpdateChams(plr, char, STATE.ChamsRoleColor and drawCol or themeCol, STATE.ChamsEnabled and inRange)
                if not STATE.PlayerESP or not inRange then
                    esp.Container.Visible = false; esp.SnapLine.Visible = false; esp.ArrowDot.Visible = false
                else
                    local rootSP, onScreen = Camera:WorldToViewportPoint(root.Position)
                    if not onScreen or rootSP.Z <= 0 then
                        esp.Container.Visible = false; esp.SnapLine.Visible = false
                        if STATE.OffscreenArrows then
                            local rel = Camera.CFrame:PointToObjectSpace(root.Position)
                            local ang = math.atan2(rel.Y, rel.X)
                            local rad = math.min(vp.X, vp.Y) * 0.42
                            esp.ArrowDot.Position = UDim2.fromOffset((vp.X * 0.5) + math.cos(ang) * rad, (vp.Y * 0.5) - math.sin(ang) * rad)
                            esp.ArrowDot.BackgroundColor3 = drawCol; esp.ArrowDot.Visible = true
                        else esp.ArrowDot.Visible = false end
                    else
                        esp.ArrowDot.Visible = false; esp.Container.Visible = true
                        local topSP = Camera:WorldToViewportPoint(root.Position + Vector3.new(0, 2.85, 0))
                        local botSP = Camera:WorldToViewportPoint(root.Position - Vector3.new(0, 3.05, 0))
                        local boxH = math.clamp(math.abs(botSP.Y - topSP.Y), 8, 420)
                        local boxW = math.clamp(boxH * 0.54, 6, 240)
                        local detailScale = math.clamp(boxH / 100, 0.48, 1)
                        local barWidth = boxH < 24 and 2 or (boxH < 65 and 3 or 5)
                        local topY = math.min(topSP.Y, botSP.Y)
                        local botY = math.max(topSP.Y, botSP.Y)
                        local cx = rootSP.X
                        local leftX = cx - (boxW * 0.5)
                        esp.BoxFrame.Visible = STATE.BoxESP or isLocked
                        if esp.BoxFrame.Visible then
                            esp.BoxFrame.Position = UDim2.fromOffset(leftX, topY); esp.BoxFrame.Size = UDim2.fromOffset(boxW, boxH)
                            esp.BoxStroke.Color = drawCol; esp.BoxStroke.Thickness = isLocked and 2.0 or 1.4
                        end
                        esp.TopHolder.Position = UDim2.fromOffset(cx, topY - 4)
                        esp.InventoryTop.Position = UDim2.fromOffset(cx, topY - 37)
                        esp.InventoryTop.TextSize = math.max(8, math.floor(10 * detailScale))
                        esp.InventoryTop.Visible = false -- INV removed
                        if esp.InventoryTop.Visible then esp.InventoryTop.Text = esp.CachedGearVal > 0 and ("INV " .. Utils.FormatMoney(esp.CachedGearVal)) or "INV: N/A" end
                        esp.RoleLbl.TextSize = math.max(9, math.floor(10 * detailScale))
                        esp.NameLbl.TextSize = math.floor(11 * detailScale)
                        esp.WepNameLbl.TextSize = math.clamp(math.floor(10 * detailScale), 9, 11)
                        esp.WepNameLbl.TextStrokeTransparency = 0.22
                        esp.WepNameLbl.TextColor3 = Color3.fromRGB(245, 245, 255)
                        esp.ItemValLbl.TextSize = math.floor(10 * detailScale)
                        esp.CashLbl.TextSize = math.clamp(math.floor(10 * detailScale), 9, 11)
                        esp.CashLbl.TextColor3 = Color3.fromRGB(70, 255, 110)
                        esp.CashLbl.TextStrokeTransparency = 0.22
                        esp.RoleLbl.Visible = STATE.ShowRole and boxH >= 8
                        if STATE.ShowRole then
                            local friendRole = STATE.AutoFriendCache[plr.UserId] == true
                            esp.RoleLbl.Text = friendRole and "FRIEND" or (isLocked and ("LOCKED | " .. esp.CachedRole) or esp.CachedRole)
                            esp.RoleLbl.TextColor3 = friendRole and Color3.fromRGB(78,226,128) or drawCol
                        end
                        local frTag = (STATE.AutoWhitelistFriends and STATE.AutoFriendCache[plr.UserId]) and " [FR]" or ""
                        esp.NameLbl.Text = string.format("%s%s [%dm]", plr.Name, frTag, math.floor(dist))
                        esp.NameLbl.TextColor3 = isLocked and CONFIG.Theme.TargetGold or CONFIG.Theme.TextMain
                        esp.HpBg.Visible = STATE.ShowHealthArmor; esp.ArmBg.Visible = STATE.ShowHealthArmor
                        if STATE.ShowHealthArmor then
                            local hpRatio = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
                            local arm, maxArm = PlayerMod.ReadArmor(plr, char, hum)
                            esp.HpBg.Position = UDim2.fromOffset(leftX - (barWidth + 3), topY); esp.HpBg.Size = UDim2.fromOffset(barWidth, boxH)
                            esp.HpFill.Size = UDim2.fromScale(1, hpRatio); esp.HpFill.BackgroundColor3 = getHealthColor(hpRatio)
                            esp.ArmBg.Position = UDim2.fromOffset(leftX - (barWidth * 2 + 6), topY); esp.ArmBg.Size = UDim2.fromOffset(barWidth, boxH)
                            esp.ArmFill.Size = UDim2.fromScale(1, math.clamp(arm / math.max(maxArm, 1), 0, 1))
                            esp.ArmFill.BackgroundColor3 = Color3.fromRGB(48, 153, 255)
                        end
                        esp.BotHolder.Position = UDim2.fromOffset(cx, botY + 4)
                        esp.BotHolder.Visible = STATE.ShowWeaponIcon and ((type(esp.CachedWepName) == "string" and esp.CachedWepName ~= "") or esp.CachedWepImg ~= nil)
                        local hasWep = STATE.ShowWeaponIcon and (type(esp.CachedWepImg) == "string")
                            and esp.CachedWepImg ~= "" and esp.CachedWepImg ~= CONFIG.GameData.WeaponFallback
                            and esp.CachedWepImg ~= CONFIG.GameData.ItemFallback
                        esp.WepRow.Visible = STATE.ShowWeaponIcon and type(esp.CachedWepName) == "string" and esp.CachedWepName ~= ""
                        esp.WepNameLbl.Visible = esp.WepRow.Visible
                        if esp.WepNameLbl.Visible then esp.WepNameLbl.Text = esp.CachedWepName end
                        esp.WepIcon.Visible = hasWep
                        if hasWep then
                            esp.WepIcon.Image = esp.CachedWepImg
                            esp.IconStroke.Color = drawCol
                        end
                        local showInv = STATE.ShowItemValue
                        esp.ItemValLbl.Visible = false -- Inventory is now displayed ABOVE player name
                        if showInv then
                            esp.ItemValLbl.Text = esp.CachedGearVal > 0 and ("INV: " .. Utils.FormatMoney(esp.CachedGearVal)) or "INV: N/A"
                            esp.ItemValLbl.Position = UDim2.fromOffset(0, (hasWep and esp.WepIcon.Visible) and 42 or (hasWep and 19 or 2))
                        end
                        local showBagCash = STATE.ShowCash
                        esp.CashLbl.Visible = false -- CASH removed
                        if showBagCash then
                            local visibleTotal = (esp.CachedCash or 0) + (esp.CachedGearVal or 0)
                            if visibleTotal > 0 then
                                esp.CashLbl.Text = "CASH: " .. Utils.FormatMoney(visibleTotal) .. "+"
                            else
                                esp.CashLbl.Text = "CASH: ?"
                            end
                            local cashY = hasWep and (esp.WepIcon.Visible and 40 or 17) or 0
                            esp.CashLbl.Position = UDim2.fromOffset(0, cashY)
                        end
                        if STATE.Snaplines then
                            local dx, dy = cx - originX, botY - originY
                            esp.SnapLine.Size = UDim2.fromOffset(math.max(math.sqrt(dx * dx + dy * dy), 1), 1.3)
                            esp.SnapLine.Position = UDim2.fromOffset((originX + cx) * 0.5, (originY + botY) * 0.5)
                            esp.SnapLine.Rotation = math.deg(math.atan2(dy, dx)); esp.SnapLine.BackgroundColor3 = drawCol; esp.SnapLine.Visible = true
                        else esp.SnapLine.Visible = false end
                        drawSkeleton(esp, char, drawCol, STATE.SkeletonESP)
                    end
                end
            end
        end
    end
end
local function getCategories()
    local isPro = Utils.HasTier("PRO")
    local isGod = Utils.HasTier("GOD")
    local aimbotItems = {
        { Type = "Toggle", Key = "Aimbot", NameKey = "Aimbot" },
    }
    STATE.RageMode = false
    STATE.RageAutoFire = false
    for _, it in ipairs({
        { Type = "Cycle", Key = "AimbotPart", NameKey = "AimbotPart", Options = { "Head", "Nearest", "UpperTorso", "HumanoidRootPart" } },
        { Type = "Cycle", Key = "AimbotPriority", NameKey = "AimbotPriority", Options = { "Crosshair", "Distance", "LowestHP" } },
        { Type = "Toggle", Key = "AimbotSticky", NameKey = "AimbotSticky" },
        { Type = "Toggle", Key = "AimbotPrediction", NameKey = "AimbotPrediction" },
        { Type = "Toggle", Key = "AutoPingPrediction", NameKey = "AutoPingPrediction" },
        { Type = "Slider", Key = "PredictionAmount", NameKey = "PredictionAmount", Min = 0.02, Max = 0.35, Step = 0.01, Suffix = "s" },
        { Type = "Toggle", Key = "SkipTeammates", NameKey = "SkipTeammates" },
        { Type = "Toggle", Key = "SkipDowned", NameKey = "SkipDowned" },
        { Type = "Cycle", Key = "DownedMode", NameKey = "DownedMode", Options = { "Relaxed", "Strict", "Fallback" } },
        { Type = "Toggle", Key = "WallCheck", NameKey = "WallCheck" },
        { Type = "Cycle", Key = "AimbotKey", NameKey = "AimbotKey", Options = { "MouseButton2", "E", "Q", "LeftShift" } },
        { Type = "Toggle", Key = "ShowFOV", NameKey = "ShowFOV" },
        { Type = "Slider", Key = "AimbotFOV", NameKey = "AimbotFOV", Min = 30, Max = 900, Step = 10, Suffix = " px" },
        { Type = "Slider", Key = "AimbotSmooth", NameKey = "AimbotSmooth", Min = 0.05, Max = 1.0, Step = 0.05, Suffix = "" },
    }) do
        table.insert(aimbotItems, it)
    end
    local combatSubTabs = {
        { NameKey = "SubAimbot", Items = aimbotItems },
    }
    if isPro then
        local silentItems = {
            { Type = "Toggle", Key = "SilentAim", NameKey = "SilentAim" },
            { Type = "Toggle", Key = "BulletThroughCars", NameKey = "BulletThroughCars", OnToggle = function(v)
                STATE.BulletThroughCars = v
                for veh in pairs(Caches.VehicleModels) do World.ApplyVehicleBulletPierce(veh, v) end
            end },
            { Type = "Slider", Key = "SilentAimFOV", NameKey = "SilentAimFOV", Min = 30, Max = 900, Step = 10, Suffix = " px" },
            { Type = "Slider", Key = "SilentAimChance", NameKey = "SilentAimChance", Min = 10, Max = 100, Step = 5, Suffix = "%" },
            { Type = "Toggle", Key = "Triggerbot", NameKey = "Triggerbot" },
            { Type = "Slider", Key = "TriggerDelayMs", NameKey = "TriggerDelayMs", Min = 10, Max = 250, Step = 5, Suffix = " ms" },
        }
        if isGod then
            table.insert(silentItems, { Type = "Toggle", Key = "HitboxExpander", NameKey = "HitboxExpander", OnToggle = function(v) STATE.HitboxExpander = v; if not v then Combat.RestoreHitboxes() end end })
            table.insert(silentItems, { Type = "Cycle", Key = "HitboxPart", NameKey = "HitboxPart", Options = { "HumanoidRootPart", "Head" } })
            table.insert(silentItems, { Type = "Slider", Key = "HitboxSize", NameKey = "HitboxSize", Min = 2.0, Max = 20.0, Step = 0.5, Suffix = "" })
        end
        table.insert(silentItems, { Type = "Toggle", Key = "NoRecoil", NameKey = "NoRecoil", OnToggle = function(v) STATE.NoRecoil = v; if v then Combat.ApplyWeaponModsAsync(true) end end })
        table.insert(silentItems, { Type = "Toggle", Key = "NoSpread", NameKey = "NoSpread", OnToggle = function(v) STATE.NoSpread = v; if v then Combat.ApplyWeaponModsAsync(true) end end })
        if isGod then
            table.insert(silentItems, { Type = "Toggle", Key = "InstantReload", NameKey = "InstantReload", OnToggle = function(v) STATE.InstantReload = v; if v then Combat.ApplyWeaponModsAsync(true); Combat.SpeedUpReloadAnimations() end end })
            table.insert(silentItems, { Type = "Toggle", Key = "RapidFire", NameKey = "RapidFire", OnToggle = function(v) STATE.RapidFire = v; if v then Combat.ApplyWeaponModsAsync(true) end end })
            table.insert(silentItems, { Type = "Toggle", Key = "FullAuto", NameKey = "FullAuto", OnToggle = function(v) STATE.FullAuto = v; if v then Combat.ApplyWeaponModsAsync(true) end end })
        end
        table.insert(silentItems, { Type = "Toggle", Key = "BulletTracer", NameKey = "BulletTracer" })
        table.insert(silentItems, { Type = "Toggle", Key = "AutoReload", NameKey = "AutoReload" })
        table.insert(silentItems, { Type = "Toggle", Key = "HitSoundEnabled", NameKey = "HitSoundEnabled" })
        table.insert(silentItems, { Type = "Cycle", Key = "HitSoundMode", NameKey = "HitSoundMode", Options = { "Classic", "Arcade", "Crystal" } })
        table.insert(combatSubTabs, { NameKey = "SubSilent", Items = silentItems })
        table.insert(combatSubTabs, {
            NameKey = "SubCrosshair",
            IsCrosshairTab = true,
            Items = {
                { Type = "Toggle", Key = "CrosshairEnabled", NameKey = "CrosshairEnabled" },
                { Type = "Toggle", Key = "HideGameCrosshair", NameKey = "HideGameCrosshair" },
                { Type = "Toggle", Key = "CrosshairDot", NameKey = "CrosshairDot" },
                { Type = "Toggle", Key = "CrosshairOutline", NameKey = "CrosshairOutline" },
                { Type = "Slider", Key = "CrosshairSize", NameKey = "CrosshairSize", Min = 4, Max = 30, Step = 1, Suffix = " px" },
                { Type = "Slider", Key = "CrosshairGap", NameKey = "CrosshairGap", Min = 1, Max = 18, Step = 1, Suffix = " px" },
                { Type = "Slider", Key = "CrosshairThickness", NameKey = "CrosshairThickness", Min = 1, Max = 5, Step = 1, Suffix = " px" },
            }
        })
    end
    table.insert(combatSubTabs, { NameKey = "SubWhitelist", IsWhitelistTab = true, Items = {} })
    local visualSubTabs = {
        {
            NameKey = "SubPlayerESP",
            Items = {
                { Type = "Toggle", Key = "PlayerESP", NameKey = "PlayerESP" },
                { Type = "Toggle", Key = "BoxESP", NameKey = "BoxESP" },
                { Type = "Toggle", Key = "ShowRole", NameKey = "ShowRole" },
                { Type = "Toggle", Key = "ShowWeaponIcon", NameKey = "ShowWeaponIcon" },
                { Type = "Toggle", Key = "Snaplines", NameKey = "Snaplines" },
                { Type = "Cycle", Key = "SnaplineOrigin", NameKey = "SnaplineOrigin", Options = { "Bottom", "Center", "Top" } },
                { Type = "Toggle", Key = "OffscreenArrows", NameKey = "OffscreenArrows" },
                { Type = "Toggle", Key = "LockerESP", NameKey = "LockerESP" },
                { Type = "Slider", Key = "PlayerMaxDist", NameKey = "PlayerMaxDist", Min = 100, Max = 5000, Step = 50, Suffix = "m" },
            }
        }
    }
    if isPro then
        table.insert(visualSubTabs, {
            NameKey = "SubChams",
            Items = {
                { Type = "Toggle", Key = "ChamsEnabled", NameKey = "ChamsEnabled" },
                { Type = "Cycle", Key = "ChamsMode", NameKey = "ChamsMode", Options = { "3D Limbs", "Highlight" } },
                { Type = "Toggle", Key = "ChamsThroughWalls", NameKey = "ChamsThroughWalls" },
                { Type = "Toggle", Key = "ChamsRoleColor", NameKey = "ChamsRoleColor" },
                { Type = "Slider", Key = "ChamsTransparency", NameKey = "ChamsTransparency", Min = 0.0, Max = 0.9, Step = 0.05, Suffix = "" },
                { Type = "Toggle", Key = "SkeletonESP", NameKey = "SkeletonESP" },
            }
        })
        local camHudItems = {
            { Type = "Toggle", Key = "ShoulderSwapEnabled", NameKey = "ShoulderSwapEnabled" },
            { Type = "Slider", Key = "ShoulderOffsetDist", NameKey = "ShoulderOffsetDist", Min = 1.5, Max = 5.5, Step = 0.25, Suffix = "" },
            { Type = "Slider", Key = "ShoulderSmooth", NameKey = "ShoulderSmooth", Min = 4, Max = 28, Step = 2, Suffix = "" },
            { Type = "Toggle", Key = "CameraFOVEnabled", NameKey = "CameraFOVEnabled" },
            { Type = "Slider", Key = "CameraFOV", NameKey = "CameraFOV", Min = 50, Max = 120, Step = 1, Suffix = "°" },
            { Type = "Toggle", Key = "AspectRatioEnabled", NameKey = "AspectRatioEnabled" },
            { Type = "Slider", Key = "AspectRatio", NameKey = "AspectRatio", Min = 0.60, Max = 1.60, Step = 0.05, Suffix = "" },
            { Type = "Toggle", Key = "Fullbright", NameKey = "Fullbright", OnToggle = function(v) STATE.Fullbright = v; World.ApplyLightingSettings() end },
        }
        if isGod then
            table.insert(camHudItems, { Type = "Toggle", Key = "RainbowRing", NameKey = "RainbowRing", OnToggle = function(v) STATE.RainbowRing = v; ESP.RebuildRainbowRing() end })
        end
        table.insert(visualSubTabs, { NameKey = "SubCamHUD", Items = camHudItems })
    end
    local cats = {
        { NameKey = "CatCombat", SubTabs = combatSubTabs },
        { NameKey = "CatVisuals", SubTabs = visualSubTabs },
    }
    if isPro then
        table.insert(cats, {
            NameKey = "CatWorld",
            SubTabs = {
                {
                    NameKey = "SubLoot",
                    Items = {
                        { Type = "Toggle", Key = "LootESP", NameKey = "LootESP" },
                        { Type = "Slider", Key = "LootMaxDist", NameKey = "LootMaxDist", Min = 50, Max = 500, Step = 25, Suffix = "m" },
                        { Type = "Toggle", Key = "VehicleChamsEnabled", NameKey = "VehicleChamsEnabled", OnToggle = function(v) STATE.VehicleChamsEnabled = v; World.RefreshVehicleChams() end },
                        { Type = "Slider", Key = "VehicleChamsTransparency", NameKey = "VehicleChamsTransparency", Min = 0.1, Max = 0.95, Step = 0.05, OnChange = function(v) STATE.VehicleChamsTransparency = v; World.RefreshVehicleChams() end },
                        { Type = "Toggle", Key = "BagESP", NameKey = "BagESP" },
                        { Type = "Slider", Key = "BagMaxDist", NameKey = "BagMaxDist", Min = 50, Max = 600, Step = 25, Suffix = "m" },
                        { Type = "Toggle", Key = "CameraESP", NameKey = "CameraESP" },
                        { Type = "Slider", Key = "CameraMaxDist", NameKey = "CameraMaxDist", Min = 50, Max = 500, Step = 25, Suffix = "m" },
                    }
                },
                {
                    NameKey = "SubPerf",
                    Items = {
                        { Type = "Toggle", Key = "NoBush", NameKey = "NoBush", OnToggle = function(v) STATE.NoBush = v; World.RefreshFoliageAsync() end },
                        { Type = "Toggle", Key = "NoTree", NameKey = "NoTree", OnToggle = function(v) STATE.NoTree = v; World.RefreshFoliageAsync() end },
                        { Type = "Toggle", Key = "NoDoorVisual", NameKey = "NoDoorVisual", OnToggle = function(v) STATE.NoDoorVisual = v; World.RefreshDoorVisuals() end },
                    }
                }
            }
        })
        local moveItems = {
            { Type = "Toggle", Key = "FastStrafe", NameKey = "FastStrafe" },
            { Type = "Slider", Key = "StrafeSpeed", NameKey = "StrafeSpeed", Min = 6, Max = 60, Step = 1, Suffix = "" },
        }
        if isGod then
            table.insert(moveItems, { Type = "Toggle", Key = "Spinbot", NameKey = "Spinbot" })
            table.insert(moveItems, { Type = "Cycle", Key = "SpinMode", NameKey = "SpinMode", Options = { "Motor6D", "Jitter", "CFrame" } })
            table.insert(moveItems, { Type = "Slider", Key = "SpinSpeed", NameKey = "SpinSpeed", Min = 5, Max = 100, Step = 5, Suffix = "" })
            table.insert(moveItems, { Type = "Toggle", Key = "HitboxAI", NameKey = "HitboxAI" })
            table.insert(moveItems, { Type = "Cycle", Key = "HitboxAIMode", NameKey = "HitboxAIMode", Options = { "AntiAimLean", "MicroDesync", "Adaptive" } })
            table.insert(moveItems, { Type = "Slider", Key = "HitboxAIShift", NameKey = "HitboxAIShift", Min = 0.5, Max = 3.5, Step = 0.25, Suffix = "" })
        end
        table.insert(moveItems, { Type = "Toggle", Key = "FastLoot", NameKey = "FastLoot", OnToggle = function(v) STATE.FastLoot = v; if not v then World.RestorePrompts() end end })
        table.insert(moveItems, { Type = "Cycle", Key = "FastLootMode", NameKey = "FastLootMode", Options = { "Safe", "Instant" } })
        table.insert(moveItems, { Type = "Toggle", Key = "FastLootExcludeRevive", NameKey = "FastLootExcludeRevive" })
        table.insert(moveItems, { Type = "Slider", Key = "FastLootHold", NameKey = "FastLootHold", Min = 0.05, Max = 0.35, Step = 0.05, Suffix = "s" })
        table.insert(moveItems, { Type = "Toggle", Key = "Fly", NameKey = "Fly", OnToggle = PlayerMod.SetFly })
        table.insert(moveItems, { Type = "Slider", Key = "FlySpeed", NameKey = "FlySpeed", Min = 20, Max = 140, Step = 5, Suffix = "" })
        table.insert(moveItems, { Type = "Toggle", Key = "Noclip", NameKey = "Noclip", OnToggle = PlayerMod.SetNoclip })
        if isGod then
            table.insert(moveItems, { Type = "Toggle", Key = "CtrlClickTP", NameKey = "CtrlClickTP" })
        end
        table.insert(cats, {
            NameKey = "CatPlayer",
            SubTabs = {
                { NameKey = "SubMove", Items = moveItems },
                {
                    NameKey = "SubSystem",
                    Items = {
                        { Type = "Toggle", Key = "AntiAFK", NameKey = "AntiAFK" },
                        { Type = "Toggle", Key = "AutoWhitelistFriends", NameKey = "AutoWhitelistFriends" },
                        { Type = "Toggle", Key = "AutoReexecute", NameKey = "AutoReexecute" },
                        { Type = "Action", NameKey = "SaveCfg", ActionText = "ActionSave", Callback = function() Utils.SaveConfig(); Utils.ShowToast(Utils.T("SavedToast"), CONFIG.Theme.Success) end },
                        { Type = "Action", NameKey = "RescanWorld", ActionText = "ActionScan", Callback = function()
                            table.clear(Caches.Loadout); table.clear(Caches.Cash)
                            Utils.BuildItemRegistryAsync(); World.InitialScan()
                            Utils.ShowToast("Scan started", CONFIG.Theme.Accent)
                        end },
                    }
                }
            }
        })
    end
    local themeItems = {}
    if isGod then
        table.insert(themeItems, { Type = "Toggle", Key = "HeadHalo", NameKey = "HeadHalo", OnToggle = function(v) STATE.HeadHalo = v; ESP.RebuildHeadHalo() end })
        table.insert(themeItems, { Type = "Toggle", Key = "RainbowTheme", NameKey = "RainbowTheme" })
    end
    table.insert(themeItems, { Type = "Cycle", Key = "Language", NameKey = "Language", Options = { "TR", "EN", "AR" }, OnCycle = function()
        UI.RefreshFullLanguage()
    end })
    local themeSubTabs = {
        { NameKey = "SubTheme", IsThemeTab = true, Items = themeItems },
    }
    if isGod then
        table.insert(themeSubTabs, {
            NameKey = "SubSkin",
            IsSkinTab = true,
            Items = {
                { Type = "Action", NameKey = "ApplySkinNow", ActionText = "ActionApply", Callback = function() SkinMod.Apply(STATE.SkinPreset) end },
                { Type = "Action", NameKey = "ResetSkin", ActionText = "ActionReset", Callback = function() STATE.SkinPreset = "Off"; SkinMod.RestoreOriginal(); Utils.SaveConfig(); UI.RenderContent() end },
            }
        })
    end
    table.insert(cats, { NameKey = "CatThemes", SubTabs = themeSubTabs })
    return cats
end
function UI.PlayTween(inst, duration, props, style, dir)
    local t = Services.TweenService:Create(inst, TweenInfo.new(duration, style or Enum.EasingStyle.Quart, dir or Enum.EasingDirection.Out), props)
    t:Play(); return t
end
function UI.AddSharpPanel(frame, bgCol, borderCol, strokeThickness, bgAlpha)
    frame.BackgroundColor3 = bgCol or CONFIG.Theme.BgCard
    frame.BackgroundTransparency = 0
    frame.BorderSizePixel = 0
    for _, child in ipairs(frame:GetChildren()) do
        if child:IsA("UIGradient") and (child.Name == "DemonGlassGradient" or child.Name == "PANPA_PearlGradient") then child:Destroy() end
    end
    local corner = frame:FindFirstChild("DemonGlassCorner") or Instance.new("UICorner")
    corner.Name = "DemonGlassCorner"
    corner.CornerRadius = UDim.new(0, 14)
    corner.Parent = frame
    local gradient = frame:FindFirstChild("PANPA_AmberSurface") or Instance.new("UIGradient")
    gradient.Name = "PANPA_AmberSurface"
    gradient.Rotation = 24
    gradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.62, Color3.fromRGB(238,198,202)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(195,133,139)),
    })
    gradient.Parent = frame
    local stroke = frame:FindFirstChild("DemonGlassStroke") or Instance.new("UIStroke")
    stroke.Name = "DemonGlassStroke"
    stroke.Parent = frame
    stroke.Color = borderCol or CONFIG.Theme.Border
    stroke.Thickness = strokeThickness or 1
    stroke.Transparency = 0.46
    return stroke
end
function UI.ApplyTheme(themeKey)
    themeKey = "Champagne"
    local t = THEMES[themeKey] or THEMES.Champagne
    STATE.ActiveTheme = themeKey
    for k, v in pairs(t) do
        if CONFIG.Theme[k] ~= nil then CONFIG.Theme[k] = v end
    end
    STATE.HeadHalo = Utils.HasTier("GOD") and t.Halo or false
    ESP.RebuildHeadHalo()
    if UI.MainWindow then
        UI.MainWindow.BackgroundColor3 = t.BgMain
        if UI.MainStroke then UI.MainStroke.Color = t.Border end
        if UI.HeaderBar then UI.HeaderBar.BackgroundColor3 = t.BgHeader end
        if UI.BrandStripe then UI.BrandStripe.BackgroundColor3 = t.Accent end
        if UI.HeaderAccentLine then UI.HeaderAccentLine.BackgroundTransparency = 1 end
        if UI.HeaderDiv then UI.HeaderDiv.BackgroundColor3 = t.Border end
        if UI.LeftNav then UI.LeftNav.BackgroundColor3 = t.BgSidebar end
        if UI.SideDiv then UI.SideDiv.BackgroundColor3 = t.Border end
        if UI.SubTabStrip then UI.SubTabStrip.BackgroundColor3 = t.BgHeader end
        if UI.SubTabDiv then UI.SubTabDiv.BackgroundColor3 = t.Border end
        if UI.ProfileCard then UI.ProfileCard.BackgroundColor3 = t.BgCard end
        if UI.ProfileCardStroke then UI.ProfileCardStroke.Color = t.Border end
        if UI.ProfilePPStroke then UI.ProfilePPStroke.Color = t.Accent end
        if UI.ProfileSub then UI.ProfileSub.TextColor3 = t.AccentGlow end
        if UI.TierBadge then UI.TierBadge.BackgroundColor3 = t.BgControl; UI.TierBadge.TextColor3 = t.AccentGlow end
        if UI.TierBadgeStroke then UI.TierBadgeStroke.Color = t.Accent end
        if UI.CloseBtn then UI.CloseBtn.BackgroundColor3 = t.BgControl end
        if UI.CloseBtnStroke then UI.CloseBtnStroke.Color = t.Border end
        if UI.UIHaloHolder then UI.UIHaloHolder.Visible = t.Halo end
        if UI.HaloBar then UI.HaloBar.BackgroundColor3 = Color3.fromRGB(255, 232, 138) end
        if UI.FpsBadge then UI.FpsBadge.BackgroundColor3 = t.BgMain end
        if UI.FpsBadgeStroke then UI.FpsBadgeStroke.Color = Color3.fromRGB(174,48,60) end
            if UI.FpsHudAccent then UI.FpsHudAccent.TextColor3 = Color3.fromRGB(255,104,112) end
        if UI.FpsAccentStripe then UI.FpsAccentStripe.BackgroundColor3 = t.Accent end
    end
    Utils.SaveConfig()
    if UI.RenderNavAndSubTabs then UI.RenderNavAndSubTabs() end
    if UI.RenderContent then UI.RenderContent() end
    if UI.PanpaRefreshGlass then task.defer(function() UI.PanpaRefreshGlass(UI.MainWindow) end) end
end
function UI.RefreshFullLanguage()
    if UI.RenderNavAndSubTabs then UI.RenderNavAndSubTabs() end
    if UI.RenderContent then UI.RenderContent() end
end
local LICENSE_URL = "https://iqwufjijbbvwktwefcrc.supabase.co/functions/v1/verify-roblox-license"
local LICENSE_FILE = "project_panpa_rob_rush_" .. tostring(LocalPlayer.UserId) .. ".key"
local License = { session = nil, generation = 0 }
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
    elseif type(writefile) == "function" then pcall(writefile, LICENSE_FILE, "") end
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
    if not key then return nil, "Key format: PANPA/PNP + 6-24 characters (A-Z, 0-9, -)." end
    if LICENSE_URL:find("<PROJE_REF>", 1, true) then return nil, "Supabase project ref is not configured." end
    local uid = tostring(LocalPlayer.UserId)
    if not uid:match("^%d+$") then return nil, "Invalid Roblox user ID." end
    local requestFn = (syn and syn.request) or http_request or request
    if type(requestFn) ~= "function" then return nil, "HTTPS POST is unavailable in this client." end
    local payload = { redeem_key = key, roblox_user_id = uid, timestamp = os.time(), nonce = Services.HttpService:GenerateGUID(false), game = "rob_rush", place_id = game.PlaceId }
    local ok, response = pcall(requestFn, { Url = LICENSE_URL, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = Services.HttpService:JSONEncode(payload) })
    if not ok or type(response) ~= "table" then return nil, "Could not reach license server." end
    local status = tonumber(response.StatusCode or response.Status) or 0
    local parsedOk, data = pcall(function() return Services.HttpService:JSONDecode(response.Body or "") end)
    if not parsedOk or type(data) ~= "table" then return nil, "Invalid license server response." end
    if status ~= 200 or data.valid ~= true then
        local serverError = tostring(data.error or "")
        local lowerError = serverError:lower()
        if (status == 400 or status == 401 or status == 404) and (lowerError:find("invalid key", 1, true) or lowerError:find("invalid license", 1, true) or lowerError:find("not found", 1, true) or lowerError:find("unknown key", 1, true)) then
            if STATE.Language == "TR" then return nil, "Kod yanlış." end
            if STATE.Language == "AR" then return nil, "رمز الترخيص غير صحيح." end
            return nil, "Invalid license key."
        end
        if status == 429 then return nil, "Rate limit reached. Please wait and retry." end
        if status == 403 and tostring(data.error or ""):lower():find("bound") then return nil, "This key is bound to another Roblox account." end
        return nil, tostring(data.error or data.status or ("Verification failed (HTTP " .. status .. ")"))
    end
    if data.valid ~= false and data.game ~= "rob_rush" then
        return nil, "License server did not confirm the correct game."
    end
    if data.roblox_user_id ~= uid or (data.plan ~= "BASIC" and data.plan ~= "PRO" and data.plan ~= "GOD") or data.status ~= "Active" or type(data.account_id) ~= "string" then
        return nil, "License response failed validation."
    end
    if data.lifetime ~= true then
        if type(data.expires_at) ~= "string" then return nil, "Missing expiry date." end
        local y,m,d,h,mi,se = data.expires_at:match("^(%d%d%d%d)%-(%d%d)%-(%d%d)T(%d%d):(%d%d):(%d%d)")
        if not y then return nil, "Invalid expiry date." end
    end
    return { key = key, data = data }
end
local function acceptLicense(result)
    License.session = result
    License.generation += 1
    STATE.KeyTier = result.data.plan
    STATE.Unlocked = true
    STATE.KeyInput = "" -- Never persist the license in the general settings file.
    Utils.EnforceTierLimits()
    saveVerifiedKey(result.key)
end
local requestFullUnload
local activeSetupGui
function UI.RunStartupFlow(onUnlocked)
    local gateGui = Instance.new("ScreenGui")
    gateGui.Name = Utils.RandomTag(12); gateGui.ResetOnSpawn = false; gateGui.IgnoreGuiInset = true
    gateGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling; gateGui.Parent = Runtime.GetGuiParent()
    activeSetupGui = gateGui
    local gateUnlock = Instance.new("TextButton", gateGui)
    gateUnlock.Size = UDim2.fromScale(1, 1); gateUnlock.BackgroundTransparency = 1
    gateUnlock.Text = ""; gateUnlock.AutoButtonColor = false
    gateUnlock.Modal = true; gateUnlock.Active = true; gateUnlock.ZIndex = 0
    local setupActionName = "ProjectPANPA_SetupDelete"
    local setupCAS = game:GetService("ContextActionService")
    local function onSetupDelete(_, inputState)
        if inputState ~= Enum.UserInputState.Begin then return Enum.ContextActionResult.Sink end
        if STATE.Unloaded or not gateGui.Parent then return Enum.ContextActionResult.Pass end
        if Services.UserInputService:GetFocusedTextBox() then return Enum.ContextActionResult.Pass end
        if requestFullUnload then requestFullUnload() end
        return Enum.ContextActionResult.Sink
    end
    setupCAS:BindActionAtPriority(setupActionName, onSetupDelete, false, 10000, Enum.KeyCode.Delete)
    local gateInputConnection -- No Insert binding during setup.
    gateGui.Destroying:Connect(function()
        if gateInputConnection then gateInputConnection:Disconnect(); gateInputConnection = nil end
        pcall(function() setupCAS:UnbindAction(setupActionName) end)
    end)
    local function stopGateMouseUnlock()
        pcall(function() Services.RunService:UnbindFromRenderStep("Demon_MouseGate") end)
    end
    stopGateMouseUnlock()
    Services.RunService:BindToRenderStep("Demon_MouseGate", Enum.RenderPriority.Last.Value + 10, function()
        if STATE.Unloaded or not gateGui.Parent then
            stopGateMouseUnlock()
            return
        end
        if not gateGui.Enabled then return end
        gateUnlock.Modal = true
        pcall(function()
            if Services.UserInputService.MouseBehavior ~= Enum.MouseBehavior.Default then
                Services.UserInputService.MouseBehavior = Enum.MouseBehavior.Default
            end
            if not Services.UserInputService.MouseIconEnabled and not (UI.NoirRoot and UI.NoirRoot.Visible) then
                Services.UserInputService.MouseIconEnabled = true
            end
        end)
    end)
    local modal = Instance.new("Frame", gateGui)
    modal.AnchorPoint = Vector2.new(0.5, 0.5); modal.Position = UDim2.fromScale(0.5, 0.5)
    modal.Size = UDim2.fromOffset(460, 260); modal.ClipsDescendants = true; modal.ZIndex = 2; modal.Active = true
    UI.AddSharpPanel(modal, Color3.fromRGB(38,22,23), Color3.fromRGB(232,141,190), 1.5, 0.04)
    local startupCorner=Instance.new("UICorner",modal)
    startupCorner.CornerRadius=UDim.new(0,26)
    local startupGradient=Instance.new("UIGradient",modal)
    startupGradient.Color=ColorSequence.new(Color3.fromRGB(65,38,40),Color3.fromRGB(26,23,39))
    startupGradient.Rotation=32
    local startupStroke=modal:FindFirstChildOfClass("UIStroke")
    if not startupStroke then startupStroke=Instance.new("UIStroke",modal) end
    startupStroke.Color=Color3.fromRGB(244,171,211)
    startupStroke.Thickness=1.25
    startupStroke.Transparency=.28
    local mScale = Instance.new("UIScale", modal); mScale.Scale = 0.9
    local topStrip = Instance.new("Frame", modal)
    topStrip.Size = UDim2.new(1, 0, 0, 3); topStrip.BackgroundTransparency = 1; topStrip.BorderSizePixel = 0; topStrip.ZIndex = 5
    local introFrame = Instance.new("Frame", modal); introFrame.Size = UDim2.fromScale(1, 1); introFrame.BackgroundTransparency = 1
    local introTitle = Instance.new("TextLabel", introFrame)
    introTitle.AnchorPoint = Vector2.new(0.5, 0.5); introTitle.Position = UDim2.new(0.5, 0, 0.42, 0); introTitle.Size = UDim2.fromOffset(380, 56)
    introTitle.BackgroundTransparency = 1; introTitle.Font = Enum.Font.GothamBlack; introTitle.TextSize = 36
    introTitle.TextColor3 = CONFIG.Theme.Accent; introTitle.Text = "PROJECT PANPA"; introTitle.TextTransparency = 1
    local introSub = Instance.new("TextLabel", introFrame)
    introSub.AnchorPoint = Vector2.new(0.5, 0.5); introSub.Position = UDim2.new(0.5, 0, 0.58, 0); introSub.Size = UDim2.fromOffset(320, 24)
    introSub.BackgroundTransparency = 1; introSub.Font = Enum.Font.GothamBold; introSub.TextSize = 12
    introSub.TextColor3 = CONFIG.Theme.TextDim; introSub.Text = "ROB RUSH 1.2"; introSub.TextTransparency = 1
    local barBg = Instance.new("Frame", introFrame)
    barBg.AnchorPoint = Vector2.new(0.5, 0.5); barBg.Position = UDim2.new(0.5, 0, 0.75, 0); barBg.Size = UDim2.fromOffset(260, 6)
    UI.AddSharpPanel(barBg, CONFIG.Theme.BgCard, CONFIG.Theme.Border, 1, 0)
    local barFill = Instance.new("Frame", barBg); barFill.Size = UDim2.fromScale(0, 1); barFill.BackgroundColor3 = CONFIG.Theme.Accent; barFill.BorderSizePixel = 0
    -- No loading animation: show the original language/license flow immediately.
    introFrame.Visible = false
    task.spawn(function()
        if STATE.Unloaded then stopGateMouseUnlock(); gateGui:Destroy(); return end
        local langFrame = Instance.new("Frame", modal); langFrame.Size = UDim2.fromScale(1, 1); langFrame.BackgroundTransparency = 1
        local langTitle = Instance.new("TextLabel", langFrame)
        langTitle.Position = UDim2.fromOffset(0, 18); langTitle.Size = UDim2.new(1, 0, 0, 30)
        langTitle.BackgroundTransparency = 1; langTitle.Font = Enum.Font.GothamBlack; langTitle.TextSize = 18
        langTitle.TextColor3 = CONFIG.Theme.TextMain; langTitle.Text = "PROJECT PANPA — LANGUAGE"
        local langs = {
            { Code = "TR", Flag = "🇹🇷", Title = "TÜRKÇE", Sub = "Tam Türkçe Arayüz" },
            { Code = "EN", Flag = "🇬🇧", Title = "ENGLISH", Sub = "Full English Interface" },
            { Code = "AR", Flag = "🇸🇦", Title = "العربية", Sub = "واجهة عربية كاملة" },
        }
        local function showKeyStep()
            langFrame.Visible = false
            UI.PlayTween(modal, 0.22, { Size = UDim2.fromOffset(490, 336) })
            local keyFrame = Instance.new("Frame", modal); keyFrame.Size = UDim2.fromScale(1, 1); keyFrame.BackgroundTransparency = 1
            local keyCopy = ({
                TR = {title = "PROJECT PANPA — Anahtar Doğrulama", subtitle = "Üyeliğinizi doğrulamak için lisans anahtarınızı girin", info = "BASIC / PRO / GOD — plan sunucu tarafından belirlenir.", action = "Anahtarı Doğrula / Etkinleştir", working = "Kontrol ediliyor...", failure = "Lisans doğrulanamadı."},
                EN = {title = "PROJECT PANPA — Key Verification", subtitle = "Enter your license key to verify your membership", info = "BASIC / PRO / GOD — your plan is assigned by the server.", action = "Activate / Verify Key", working = "Checking...", failure = "License verification failed."},
                AR = {title = "PROJECT PANPA — التحقق من المفتاح", subtitle = "أدخل مفتاح الترخيص للتحقق من عضويتك", info = "BASIC / PRO / GOD — الخطة يحددها الخادم.", action = "تفعيل / التحقق من المفتاح", working = "جارٍ التحقق...", failure = "فشل التحقق من الترخيص."},
            })[STATE.Language] or nil
            keyCopy = keyCopy or {title = "PROJECT PANPA — Key Verification", subtitle = "Enter your license key", info = "Plan assigned by server", action = "Verify Key", working = "Checking...", failure = "Verification failed."}
            local kTitle = Instance.new("TextLabel", keyFrame)
            kTitle.Position = UDim2.fromOffset(0, 18); kTitle.Size = UDim2.new(1, 0, 0, 26)
            kTitle.BackgroundTransparency = 1; kTitle.Font = Enum.Font.GothamBlack; kTitle.TextSize = 18
            kTitle.TextColor3 = CONFIG.Theme.TextMain; kTitle.Text = keyCopy.title
            kTitle.TextWrapped = true
            if STATE.Language == "AR" then kTitle.TextSize = 16 end
            local kSub = Instance.new("TextLabel", keyFrame)
            kSub.Position = UDim2.fromOffset(24, 46); kSub.Size = UDim2.new(1, -48, 0, 18)
            kSub.BackgroundTransparency = 1; kSub.Font = Enum.Font.GothamMedium; kSub.TextSize = 11
            kSub.TextColor3 = CONFIG.Theme.TextDim; kSub.Text = keyCopy.subtitle
            kSub.TextWrapped = true
            if STATE.Language == "AR" then
                kSub.TextXAlignment = Enum.TextXAlignment.Center
                kSub.TextSize = 12
                kSub.Size = UDim2.new(1, -48, 0, 26)
            end
            local tierInfo = Instance.new("TextLabel", keyFrame)
            tierInfo.Position = UDim2.fromOffset(24, 78); tierInfo.Size = UDim2.new(1, -48, 0, 56)
            tierInfo.BackgroundTransparency = 1; tierInfo.Font = Enum.Font.GothamMedium
            tierInfo.TextSize = 13; tierInfo.TextWrapped = true
            tierInfo.TextColor3 = Color3.fromRGB(245,225,171)
            tierInfo.Text = keyCopy.info
            local keyBox = Instance.new("TextBox", keyFrame)
            keyBox.Position = UDim2.fromOffset(24, 152); keyBox.Size = UDim2.new(1, -48, 0, 42)
            keyBox.Font = Enum.Font.GothamBold; keyBox.TextSize = 14; keyBox.TextColor3 = CONFIG.Theme.TextMain
            keyBox.PlaceholderText = Utils.T("KeyPlaceholder"); keyBox.PlaceholderColor3 = CONFIG.Theme.TextDim
            if STATE.Language == "AR" then
                keyBox.TextXAlignment = Enum.TextXAlignment.Center
                keyBox.PlaceholderText = "PANPA / PNP — أدخل مفتاح الترخيص"
            end
            keyBox.Text = ""; keyBox.ClearTextOnFocus = false
            UI.AddSharpPanel(keyBox, CONFIG.Theme.BgCard, CONFIG.Theme.Border, 1.2, 0)
            local errLbl = Instance.new("TextLabel", keyFrame)
            errLbl.Position = UDim2.fromOffset(24, 200); errLbl.Size = UDim2.new(1, -48, 0, 20)
            errLbl.BackgroundTransparency = 1; errLbl.Font = Enum.Font.GothamBold; errLbl.TextSize = 11
            errLbl.TextColor3 = CONFIG.Theme.Danger; errLbl.Text = ""
            local loginBtn = Instance.new("TextButton", keyFrame)
            loginBtn.Position = UDim2.fromOffset(24, 232); loginBtn.Size = UDim2.new(1, -48, 0, 44)
            loginBtn.Font = Enum.Font.GothamBlack; loginBtn.TextSize = 15; loginBtn.TextColor3 = Color3.new(1, 1, 1)
            loginBtn.Text = keyCopy.action; loginBtn.AutoButtonColor = false
            loginBtn.TextWrapped = true
            if STATE.Language == "AR" then loginBtn.TextSize = 14 end
            UI.AddSharpPanel(loginBtn, CONFIG.Theme.Accent, CONFIG.Theme.AccentGlow, 1, 0)
            local busy = false
            local function submitKey(value)
                if busy then return end
                busy = true; loginBtn.Text = keyCopy.working; errLbl.Text = keyCopy.working; loginBtn.Active = false
                task.spawn(function()
                    local result, err = verifyLicense(value)
                    if not gateGui.Parent or STATE.Unloaded then return end
                    busy = false; loginBtn.Text = keyCopy.action; loginBtn.Active = true; errLbl.Text = ""
                    if not result then
                        errLbl.Text = err or keyCopy.failure
                        if value == readSavedKey() then
                            local msg = tostring(err or ""):lower()
                            if msg:find("invalid license") or msg:find("invalid key") or msg:find("kod yanlış") or msg:find("expired") or msg:find("bound") or msg:find("locked") then
                                removeSavedKey()
                            end
                        end
                        return
                    end
                    acceptLicense(result)
                    UI.PlayTween(mScale, 0.06, { Scale = 0.9 })
                    task.delay(0.02, function()
                        stopGateMouseUnlock()
                        if gateGui.Parent then gateGui:Destroy() end
                        onUnlocked()
                    end)
                end)
            end
            loginBtn.MouseButton1Click:Connect(function() submitKey(keyBox.Text) end)
            local cachedKey = readSavedKey()
            if cachedKey then
                keyBox.Text = "" -- Do not expose the cached secret in the visible input.
                submitKey(cachedKey)
            end
        end
        for idx, l in ipairs(langs) do
            local btn = Instance.new("TextButton", langFrame)
            btn.Position = UDim2.fromOffset(24, 60 + (idx - 1) * 58); btn.Size = UDim2.new(1, -48, 0, 50)
            btn.AutoButtonColor = false; btn.Text = ""
            local bst = UI.AddSharpPanel(btn, CONFIG.Theme.BgCard, CONFIG.Theme.Border, 1, 0)
            local flagLbl = Instance.new("TextLabel", btn)
            flagLbl.Position = UDim2.fromOffset(14, 7)
            flagLbl.Size = UDim2.fromOffset(38, 36)
            flagLbl.BackgroundTransparency = 1
            flagLbl.Font = Enum.Font.GothamBold
            flagLbl.TextSize = 27
            flagLbl.Text = l.Flag
            local tLbl = Instance.new("TextLabel", btn)
            tLbl.Position = UDim2.fromOffset(60, 4); tLbl.Size = UDim2.new(1, -76, 0, 24); tLbl.BackgroundTransparency = 1
            tLbl.Font = Enum.Font.GothamBlack; tLbl.TextSize = 15; tLbl.TextXAlignment = Enum.TextXAlignment.Left; tLbl.TextColor3 = CONFIG.Theme.TextMain; tLbl.Text = l.Title
            if l.Code == "AR" then
                tLbl.TextWrapped = true
                tLbl.TextSize = 14
            end
            local sLbl = Instance.new("TextLabel", btn)
            sLbl.Position = UDim2.fromOffset(60, 26); sLbl.Size = UDim2.new(1, -76, 0, 18); sLbl.BackgroundTransparency = 1
            sLbl.Font = Enum.Font.GothamMedium; sLbl.TextSize = 11; sLbl.TextXAlignment = Enum.TextXAlignment.Left; sLbl.TextColor3 = CONFIG.Theme.TextDim; sLbl.Text = l.Sub
            sLbl.TextWrapped = true
            btn.MouseEnter:Connect(function() btn.BackgroundColor3 = CONFIG.Theme.BgCardHover; bst.Color = CONFIG.Theme.Accent end)
            btn.MouseLeave:Connect(function() btn.BackgroundColor3 = CONFIG.Theme.BgCard; bst.Color = CONFIG.Theme.Border end)
            btn.MouseButton1Click:Connect(function()
                if langFrame.Visible == false then return end
                STATE.Language = l.Code
                Utils.SaveConfig()
                showKeyStep()
            end)
        end
    end)
end
function UI.Build()
    STATE.ActiveTheme = "Champagne"
    for key, value in pairs(THEMES.Champagne) do
        CONFIG.Theme[key] = value
    end
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = Utils.RandomTag(12); ScreenGui.ResetOnSpawn = false; ScreenGui.IgnoreGuiInset = true
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling; ScreenGui.Parent = Runtime.GetGuiParent()
    UI.ScreenGui = ScreenGui; UI.ShotSpreadPulse = 0
    local sessionBar = Instance.new("TextLabel", ScreenGui)
    sessionBar.Name = "LicenseSession"
    sessionBar.Visible = false -- V32: legacy bottom-right status removed; center footer remains.
    sessionBar.AnchorPoint = Vector2.new(1, 1); sessionBar.Position = UDim2.new(1, -20, 1, -12)
    sessionBar.Size = UDim2.fromOffset(430, 26); sessionBar.BackgroundColor3 = Color3.fromRGB(7,7,9)
    sessionBar.BackgroundTransparency = 0.18; sessionBar.TextColor3 = Color3.fromRGB(245,225,171)
    sessionBar.Font = Enum.Font.GothamMedium; sessionBar.TextSize = 12
    Instance.new("UICorner", sessionBar).CornerRadius = UDim.new(0, 9)
    -- Keep the legacy label hidden on every device.
    sessionBar.Visible = false
    local function parseExpiryUTC(value)
        if type(value) ~= "string" then return nil end
        local y, mo, d, h, mi, sec = value:match("^(%d%d%d%d)%-(%d%d)%-(%d%d)T(%d%d):(%d%d):(%d%d)")
        if not y then return nil end
        local ok, unix = pcall(DateTime.fromUniversalTime, tonumber(y), tonumber(mo), tonumber(d), tonumber(h), tonumber(mi), tonumber(sec))
        return ok and unix.UnixTimestamp or nil
    end
    local function remainingText(d)
        if d.lifetime == true then return "Lifetime" end
        local expiry = parseExpiryUTC(d.expires_at)
        if not expiry then return "--g --s --sn" end
        local left = math.max(0, expiry - os.time())
        local days = math.floor(left / 86400)
        local hours = math.floor((left % 86400) / 3600)
        local seconds = left % 60
        local minutes = math.floor((left % 3600) / 60)
        return string.format("%dg %02ds %02dd %02dsn", days, hours, minutes, seconds)
    end
    local function updateSessionText()
        local d = License.session and License.session.data
        if not d then return end
        sessionBar.Text = tostring(d.account_id) .. "  •  " .. tostring(d.plan) .. "  •  " .. remainingText(d)
        if UI.ProfileSub then
            UI.ProfileSub.Text = tostring(d.plan) .. "  •  " .. remainingText(d)
        end
    end
    updateSessionText()
    task.spawn(function()
        while not STATE.Unloaded and sessionBar.Parent do
            updateSessionText()
            task.wait(1)
        end
    end)
    do
        -- PROJECT PANPA / VIOLET HUD: compact, rounded, draggable.
        local badge = Instance.new("TextButton")
        badge.Name = "PanpaVioletPerformanceHUD"
        badge.Parent = ScreenGui
        badge.AnchorPoint = Vector2.new(.5, 0)
        badge.Position = UDim2.new(.5, 0, 0, 84)
        badge.Size = UDim2.fromOffset(294, 48)
        badge.BackgroundColor3 = Color3.fromRGB(43, 28, 32)
        badge.BorderSizePixel = 0
        badge.Text = ""
        badge.AutoButtonColor = false
        badge.Active = true
        UI.FpsBadge = badge
        local rounding = Instance.new("UICorner", badge)
        rounding.CornerRadius = UDim.new(0, 17)
        local outline = Instance.new("UIStroke", badge)
        outline.Color = Color3.fromRGB(148, 54, 66)
        outline.Thickness = 1.3
        outline.Transparency = .23
        UI.FpsBadgeStroke = outline
        local gradient = Instance.new("UIGradient", badge)
        gradient.Rotation = 12
        gradient.Color = ColorSequence.new(Color3.fromRGB(58, 30, 36), Color3.fromRGB(30, 23, 26))
        UI.FpsHudGradient = gradient
        local function lbl(name,value,pos,size,fontSize,color)
            local x = Instance.new("TextLabel",badge)
            x.Name=name; x.Text=value; x.Position=pos; x.Size=size
            x.BackgroundTransparency=1; x.BorderSizePixel=0
            x.TextColor3=color; x.Font=Enum.Font.GothamBold
            x.TextSize=fontSize; x.TextXAlignment=Enum.TextXAlignment.Left
            return x
        end
        local paw = Instance.new("Frame",badge)
        paw.Name="PawMark";paw.BackgroundTransparency=1
        paw.Position=UDim2.fromOffset(13,9);paw.Size=UDim2.fromOffset(30,30)
        for _,v in ipairs({{9,13,14,13},{1,8,7,8},{8,1,7,8},{17,1,7,8},{24,8,7,8}}) do
            local dot=Instance.new("Frame",paw)
            dot.Position=UDim2.fromOffset(v[1],v[2]);dot.Size=UDim2.fromOffset(v[3],v[4])
            dot.BackgroundColor3=Color3.fromRGB(255,242,238);dot.BorderSizePixel=0
            local cr=Instance.new("UICorner",dot);cr.CornerRadius=UDim.new(1,0)
        end
        -- The FPS paw uses the same hat geometry as the main logo.
        local hatSize=25
        local hatGroup=Instance.new("Frame",paw)
        hatGroup.Name="ChristmasHat"
        hatGroup.Position=UDim2.fromOffset(1,-7)
        hatGroup.Size=UDim2.fromOffset(hatSize,hatSize*.65)
        hatGroup.BackgroundTransparency=1
        hatGroup.Rotation=-16
        local function hatPiece(name,pos,size,color,round,rotation)
            local part=Instance.new("Frame",hatGroup)
            part.Name=name;part.Position=pos;part.Size=size
            part.BackgroundColor3=color;part.BorderSizePixel=0
            part.Rotation=rotation or 0
            local c=Instance.new("UICorner",part)
            c.CornerRadius=UDim.new(0,round)
            return part
        end
        local hatRed=Color3.fromRGB(204,31,44)
        local hatWhite=Color3.fromRGB(255,250,246)
        hatPiece("HatBody",UDim2.fromScale(.18,.24),UDim2.fromScale(.65,.53),hatRed,hatSize*.18)
        hatPiece("FoldedTip",UDim2.fromScale(.57,.09),UDim2.fromScale(.32,.34),hatRed,hatSize*.13,34)
        hatPiece("WhiteTrim",UDim2.fromScale(.12,.68),UDim2.fromScale(.75,.22),hatWhite,hatSize*.12)
        hatPiece("Pompom",UDim2.fromScale(.80,-.03),UDim2.fromScale(.22,.34),hatWhite,hatSize*.18)
        UI.FpsHudPaw = paw
        local brand = lbl("Brand","PROJECT PANPA",UDim2.fromOffset(48,7),UDim2.fromOffset(157,19),12,Color3.fromRGB(255,245,242))
        UI.ActiveBadge = brand
        local sub = lbl("Status","ROB RUSH 1.2",UDim2.fromOffset(48,25),UDim2.fromOffset(170,15),9,Color3.fromRGB(205,161,162))
        local sep=Instance.new("Frame",badge)
        sep.Position=UDim2.fromOffset(213,10);sep.Size=UDim2.fromOffset(1,28)
        sep.BackgroundColor3=Color3.fromRGB(146,77,81);sep.BackgroundTransparency=.35;sep.BorderSizePixel=0
        local fps=lbl("FPS","60",UDim2.fromOffset(225,5),UDim2.fromOffset(57,26),21,Color3.fromRGB(255,104,112))
        fps.TextXAlignment=Enum.TextXAlignment.Right
        UI.FpsLabel=fps
        local fpsCaption=lbl("FPSCaption","FPS",UDim2.fromOffset(247,31),UDim2.fromOffset(35,12),9,Color3.fromRGB(214,171,172))
        fpsCaption.TextXAlignment=Enum.TextXAlignment.Right
        UI.FpsHudAccent = brand
        if Services.UserInputService.TouchEnabled then
            badge.AnchorPoint=Vector2.new(0,0)
            badge.Position=UDim2.fromOffset(8,125)
            local mobileScale=Instance.new("UIScale",badge)
            mobileScale.Scale=.72
            UI.MobileBadgeScale=mobileScale
        end
        local drag, dragStart, startPos = false, nil, nil
        badge.InputBegan:Connect(function(input)
            if input.UserInputType==Enum.UserInputType.MouseButton1 then
                drag=true;dragStart=input.Position;startPos=badge.Position
            end
        end)
        Utils.Track(Services.UserInputService.InputChanged:Connect(function(input)
            if drag and input.UserInputType==Enum.UserInputType.MouseMovement then
                local delta=input.Position-dragStart
                badge.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+delta.X,startPos.Y.Scale,startPos.Y.Offset+delta.Y)
            end
        end))
        Utils.Track(Services.UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType==Enum.UserInputType.MouseButton1 then drag=false end
        end))
    end
    do
        local toastHolder = Instance.new("Frame", ScreenGui)
        toastHolder.AnchorPoint = Vector2.new(1, 1); toastHolder.Position = UDim2.new(1, -18, 1, -18)
        toastHolder.Size = UDim2.fromOffset(315, 260); toastHolder.BackgroundTransparency = 1
        local tl = Instance.new("UIListLayout", toastHolder)
        tl.VerticalAlignment = Enum.VerticalAlignment.Bottom; tl.HorizontalAlignment = Enum.HorizontalAlignment.Right; tl.Padding = UDim.new(0, 6)
        UI.ToastCallback = function(msg, col)
            if STATE.Unloaded then return end
            local accent = col or CONFIG.Theme.Accent
            local card = Instance.new("Frame", toastHolder)
            card.Size = UDim2.fromOffset(300, 44); card.ClipsDescendants = true
            UI.AddSharpPanel(card, CONFIG.Theme.BgMain, CONFIG.Theme.Border, 1, 0.05)
            local scale = Instance.new("UIScale", card); scale.Scale = 0.9
            local leftStripe = Instance.new("Frame", card)
            leftStripe.Size = UDim2.new(0, 3, 1, 0); leftStripe.BackgroundColor3 = accent; leftStripe.BorderSizePixel = 0
            local hdr = Instance.new("TextLabel", card)
            hdr.Position = UDim2.fromOffset(12, 5); hdr.Size = UDim2.new(1, -20, 0, 14); hdr.BackgroundTransparency = 1
            hdr.Font = Enum.Font.GothamBlack; hdr.TextSize = 9; hdr.TextXAlignment = Enum.TextXAlignment.Left
            hdr.TextColor3 = accent; hdr.Text = "PROJECT PANPA"
            local lbl = Instance.new("TextLabel", card)
            lbl.Position = UDim2.fromOffset(12, 19); lbl.Size = UDim2.new(1, -20, 0, 18); lbl.BackgroundTransparency = 1
            lbl.Font = Enum.Font.GothamSemibold; lbl.TextSize = 11; lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.TextColor3 = CONFIG.Theme.TextMain; lbl.Text = msg; lbl.TextTruncate = Enum.TextTruncate.AtEnd
            local prog = Instance.new("Frame", card)
            prog.AnchorPoint = Vector2.new(0, 1); prog.Position = UDim2.fromScale(0, 1); prog.Size = UDim2.new(1, 0, 0, 2)
            prog.BackgroundColor3 = accent; prog.BorderSizePixel = 0
            UI.PlayTween(scale, 0.18, { Scale = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
            UI.PlayTween(prog, 2.4, { Size = UDim2.new(0, 0, 0, 2) }, Enum.EasingStyle.Linear)
            task.delay(2.4, function()
                if not card.Parent then return end
                local tw = UI.PlayTween(scale, 0.16, { Scale = 0.88 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                UI.PlayTween(card, 0.16, { BackgroundTransparency = 1 })
                tw.Completed:Wait()
                pcall(function() card:Destroy() end)
            end)
        end
    end
    do
        local panel = Instance.new("Frame", ScreenGui)
        panel.AnchorPoint = Vector2.new(0.5, 1)
        panel.Position = UDim2.new(0.5, 0, 1, -84)
        panel.Size = UDim2.fromOffset(148, 64)
        panel.BackgroundTransparency = 1
        panel.BorderSizePixel = 0
        panel.ClipsDescendants = true
        UI.HexBarPanel = panel
        local function makeTank(offset, iconAsset, bg, border)
            local box = Instance.new("Frame", panel)
            box.Position = UDim2.fromOffset(offset, 0)
            box.Size = UDim2.fromOffset(64, 64)
            box.BackgroundColor3 = bg
            box.BackgroundTransparency = 0.04
            box.BorderSizePixel = 0
            box.ClipsDescendants = true
            box.ZIndex = 2
            local corner = Instance.new("UICorner", box)
            corner.CornerRadius = UDim.new(0, 10)
            local stroke = Instance.new("UIStroke", box)
            stroke.Color = border
            stroke.Thickness = 1.5
            stroke.Transparency = 0.18
            local icon = Instance.new("ImageLabel", box)
            icon.AnchorPoint = Vector2.new(0.5, 0)
            icon.Position = UDim2.new(0.5, 0, 0, 10)
            icon.Size = UDim2.fromOffset(19, 19)
            icon.BackgroundTransparency = 1
            icon.Image = iconAsset
            icon.ImageColor3 = Color3.new(1, 1, 1)
            icon.ScaleType = Enum.ScaleType.Fit
            icon.ZIndex = 4
            local value = Instance.new("TextLabel", box)
            value.AnchorPoint = Vector2.new(0.5, 0)
            value.Position = UDim2.new(0.5, 0, 0, 34)
            value.Size = UDim2.fromOffset(54, 21)
            value.BackgroundTransparency = 1
            value.Font = Enum.Font.GothamBold
            value.TextSize = 15
            value.TextColor3 = Color3.new(1, 1, 1)
            value.Text = "0"
            value.ZIndex = 4
            return {Box = box, ValLabel = value, Ratio = 1, Columns = {}, WaveSegments = {}}
        end
        UI.HpTank = makeTank(4, CONFIG.GameData.HeartIcon, Color3.fromRGB(180, 22, 39), Color3.fromRGB(255, 103, 115))
        UI.ArmTank = makeTank(80, CONFIG.GameData.ShieldIcon, Color3.fromRGB(31, 43, 70), Color3.fromRGB(90, 142, 236))
    end
    do
        local ch = Instance.new("Frame", ScreenGui)
        ch.AnchorPoint = Vector2.new(0.5, 0.5); ch.Position = UDim2.fromScale(0.5, 0.5); ch.Size = UDim2.fromOffset(110, 110); ch.BackgroundTransparency = 1; ch.ZIndex = 12
        UI.CrosshairFrame = ch
        UI.CH_Dot = Instance.new("Frame", ch); UI.CH_Dot.AnchorPoint = Vector2.new(0.5, 0.5); UI.CH_Dot.Position = UDim2.fromScale(0.5, 0.5); UI.CH_Dot.BorderSizePixel = 0
        Instance.new("UICorner", UI.CH_Dot).CornerRadius = UDim.new(1, 0)
        UI.CH_DotStroke = Instance.new("UIStroke", UI.CH_Dot); UI.CH_DotStroke.Color = Color3.new(0, 0, 0); UI.CH_DotStroke.Thickness = 1
        UI.CH_Circle = Instance.new("Frame", ch); UI.CH_Circle.AnchorPoint = Vector2.new(0.5, 0.5); UI.CH_Circle.Position = UDim2.fromScale(0.5, 0.5); UI.CH_Circle.BackgroundTransparency = 1
        Instance.new("UICorner", UI.CH_Circle).CornerRadius = UDim.new(1, 0)
        UI.CH_CircleStroke = Instance.new("UIStroke", UI.CH_Circle)
        UI.CH_Lines, UI.CH_Outlines = {}, {}
        for i = 1, 4 do
            local l = Instance.new("Frame", ch); l.AnchorPoint = Vector2.new(0.5, 0.5); l.Position = UDim2.fromScale(0.5, 0.5); l.BorderSizePixel = 0
            local st = Instance.new("UIStroke", l); st.Color = Color3.new(0, 0, 0); st.Thickness = 1
            UI.CH_Lines[i] = l; UI.CH_Outlines[i] = st
        end
        local fov = Instance.new("Frame", ScreenGui); fov.AnchorPoint = Vector2.new(0.5, 0.5); fov.Position = UDim2.fromScale(0.5, 0.5); fov.BackgroundTransparency = 1; fov.Visible = false
        Instance.new("UICorner", fov).CornerRadius = UDim.new(1, 0)
        UI.FOVCircle = fov
        UI.MobileFOVScale = Services.UserInputService.TouchEnabled and 0.58 or 1
        UI.FOVStroke = Instance.new("UIStroke", fov); UI.FOVStroke.Color = CONFIG.Theme.Accent; UI.FOVStroke.Thickness = 1.3; UI.FOVStroke.Transparency = 0.25
    end
    do
        local wrapper = Instance.new("Frame", ScreenGui)
        wrapper.Name = Utils.RandomTag(10); wrapper.Size = UDim2.fromOffset(836, 520); wrapper.Position = UDim2.new(0.5, -418, 0.5, -260)
        wrapper.BackgroundTransparency = 1; wrapper.ClipsDescendants = false; wrapper.Active = true
        UI.Wrapper = wrapper; UI.WindowScale = Instance.new("UIScale", wrapper); UI.WindowScale.Scale = 1
        local mobileTouch = Services.UserInputService.TouchEnabled
        local function applyResponsiveLayout()
            local cam = workspace.CurrentCamera
            local view = cam and cam.ViewportSize or Vector2.new(1280, 720)
            local availableW = math.max(180, view.X - (mobileTouch and 16 or 36))
            local availableH = math.max(160, view.Y - (mobileTouch and 16 or 36))
            local scale = math.min(1, availableW / 836, availableH / 520)
            if mobileTouch then scale = math.min(scale, 0.68) end
            UI.MobileBaseScale = math.clamp(scale, 0.24, 1)
            if UI.WindowScale then UI.WindowScale.Scale = UI.MobileBaseScale end
            wrapper.Position = UDim2.new(0.5, -418 * UI.MobileBaseScale, 0.5, -260 * UI.MobileBaseScale)
        end
        applyResponsiveLayout()
        task.spawn(function()
            local lastView = Vector2.zero
            while not STATE.Unloaded and wrapper.Parent do
                if mobileTouch then
                    local cam = workspace.CurrentCamera
                    local v = cam and cam.ViewportSize
                    if v and v ~= lastView then
                        lastView = v
                        applyResponsiveLayout()
                    end
                end
                task.wait(0.4)
            end
        end)
        local haloHolder = Instance.new("Frame", wrapper)
        haloHolder.AnchorPoint = Vector2.new(0.5, 0); haloHolder.Position = UDim2.new(0.5, 0, 0, -14)
        haloHolder.Size = UDim2.fromOffset(180, 6); haloHolder.BackgroundTransparency = 1; haloHolder.ZIndex = 10
        haloHolder.Visible = (THEMES[STATE.ActiveTheme] and THEMES[STATE.ActiveTheme].Halo) or false
        UI.UIHaloHolder = haloHolder
        local haloBar = Instance.new("Frame", haloHolder)
        haloBar.Size = UDim2.fromScale(1, 1); haloBar.BackgroundColor3 = Color3.fromRGB(255, 234, 145); haloBar.BorderSizePixel = 0
        local hSt = Instance.new("UIStroke", haloBar); hSt.Color = Color3.fromRGB(255, 245, 200); hSt.Thickness = 1; hSt.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UI.HaloBar = haloBar
        local mw = Instance.new("Frame", wrapper)
        mw.Size = UDim2.fromScale(1, 1); mw.ClipsDescendants = true; mw.Active = true; mw.ZIndex = 2
        UI.MainStroke = UI.AddSharpPanel(mw, CONFIG.Theme.BgMain, CONFIG.Theme.Border, 1.5, 0.03)
        UI.MainWindow = mw
        if mobileTouch then
            local mobileBtn = Instance.new("TextButton", ScreenGui)
            mobileBtn.Name = "PanpaMobileMenu"
            mobileBtn.AnchorPoint = Vector2.new(1, 0.5)
            mobileBtn.Position = UDim2.new(1, -10, 0.38, 0)
            mobileBtn.Size = UDim2.fromOffset(48, 34)
            mobileBtn.BackgroundColor3 = Color3.fromRGB(168, 127, 56)
            mobileBtn.TextColor3 = Color3.new(1, 1, 1)
            mobileBtn.Font = Enum.Font.GothamBold
            mobileBtn.TextSize = 10
            mobileBtn.Text = Utils.T("MobileMenu")
            mobileBtn.ZIndex = 80
            Instance.new("UICorner", mobileBtn).CornerRadius = UDim.new(0, 12)
            mobileBtn.MouseButton1Click:Connect(function()
                if UI.SetMenuOpen then UI.SetMenuOpen(not STATE.MenuOpen, false) end
            end)
            UI.MobileToggle = mobileBtn
            STATE.MobileAimHeld = false
            local aimBtn = Instance.new("TextButton", ScreenGui)
            aimBtn.Name = "PanpaMobileAim"
            aimBtn.AnchorPoint = Vector2.new(1, 0.5)
            aimBtn.Position = UDim2.new(1, -10, 0.57, 0)
            aimBtn.Size = UDim2.fromOffset(58, 42)
            aimBtn.BackgroundColor3 = Color3.fromRGB(138, 107, 54)
            aimBtn.BackgroundTransparency = 0.12
            aimBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            aimBtn.Text = "AIM"
            aimBtn.Font = Enum.Font.GothamBold
            aimBtn.TextSize = 14
            aimBtn.ZIndex = 80
            aimBtn.Active = true
            Instance.new("UICorner", aimBtn).CornerRadius = UDim.new(0, 10)
            local aimStroke = Instance.new("UIStroke", aimBtn)
            aimStroke.Color = Color3.fromRGB(241, 206, 135)
            aimStroke.Thickness = 1.5
            local aimTouch = nil
            local function setMobileAim(held)
                STATE.MobileAimHeld = held and not STATE.MenuOpen and (STATE.Aimbot or STATE.RageMode) or false
                aimBtn.BackgroundColor3 = STATE.MobileAimHeld
                    and Color3.fromRGB(30, 166, 116)
                    or Color3.fromRGB(138, 107, 54)
            end
            aimBtn.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.Touch then
                    aimTouch = input
                    setMobileAim(true)
                elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
                    setMobileAim(true)
                end
            end)
            aimBtn.InputEnded:Connect(function(input)
                if input == aimTouch or input.UserInputType == Enum.UserInputType.MouseButton1 then
                    aimTouch = nil
                    setMobileAim(false)
                end
            end)
            Services.UserInputService.InputEnded:Connect(function(input)
                if input == aimTouch then
                    aimTouch = nil
                    setMobileAim(false)
                end
            end)
            LocalPlayer.CharacterRemoving:Connect(function()
                aimTouch = nil
                setMobileAim(false)
            end)
            UI.MobileAimButton = aimBtn
            UI.SetMobileAim = setMobileAim
        end
        local ib = Instance.new("TextButton", mw); ib.Size = UDim2.fromScale(1, 1); ib.BackgroundTransparency = 1; ib.Text = ""; ib.AutoButtonColor = false; ib.Modal = true; ib.Active = true; ib.ZIndex = 1
        UI.InputBlocker = ib
        local topBar = Instance.new("TextButton", mw)
        topBar.Size = UDim2.new(1, 0, 0, 46); topBar.Text = ""; topBar.AutoButtonColor = false; topBar.Active = true; topBar.ZIndex = 4
        topBar.BackgroundColor3 = CONFIG.Theme.BgHeader; topBar.BorderSizePixel = 0
        UI.TopBar = topBar; UI.HeaderBar = topBar
        local topAccent = Instance.new("Frame", mw)
        topAccent.Size = UDim2.new(1, 0, 0, 2); topAccent.BackgroundTransparency = 1; topAccent.BorderSizePixel = 0; topAccent.ZIndex = 6
        UI.HeaderAccentLine = topAccent
        local topDiv = Instance.new("Frame", mw)
        topDiv.Position = UDim2.fromOffset(0, 46); topDiv.Size = UDim2.new(1, 0, 0, 1)
        topDiv.BackgroundColor3 = CONFIG.Theme.Border; topDiv.BorderSizePixel = 0; topDiv.ZIndex = 5
        UI.HeaderDiv = topDiv
        local brandStripe = Instance.new("Frame", topBar)
        brandStripe.Position = UDim2.fromOffset(14, 13); brandStripe.Size = UDim2.fromOffset(4, 20)
        brandStripe.BackgroundColor3 = CONFIG.Theme.Accent; brandStripe.BorderSizePixel = 0; brandStripe.ZIndex = 5
        UI.BrandStripe = brandStripe
        local title = Instance.new("TextLabel", topBar)
        title.Position = UDim2.fromOffset(26, 0); title.Size = UDim2.fromOffset(174, 46); title.BackgroundTransparency = 1
        title.Font = Enum.Font.GothamBlack; title.TextSize = 17; title.TextXAlignment = Enum.TextXAlignment.Left
        title.TextColor3 = CONFIG.Theme.TextMain; title.Text = "PROJECT PANPA / LICENSE"; title.TextSize = 13; title.Size = UDim2.fromOffset(235, 46); title.ZIndex = 5
        local tierTag = Instance.new("TextLabel", topBar)
        tierTag.Position = UDim2.fromOffset(265, 13); tierTag.Size = UDim2.fromOffset(56, 20)
        tierTag.Font = Enum.Font.GothamBlack; tierTag.TextSize = 10; tierTag.Text = STATE.KeyTier
        tierTag.TextColor3 = CONFIG.Theme.AccentGlow; tierTag.ZIndex = 5
        UI.TierBadgeStroke = UI.AddSharpPanel(tierTag, CONFIG.Theme.BgControl, CONFIG.Theme.Accent, 1, 0)
        UI.TierBadge = tierTag
        UI.StatusLabel = Instance.new("TextLabel", topBar)
        UI.StatusLabel.Position = UDim2.new(1, -245, 0, 0); UI.StatusLabel.Size = UDim2.fromOffset(195, 46); UI.StatusLabel.BackgroundTransparency = 1
        UI.StatusLabel.Font = Enum.Font.GothamBold; UI.StatusLabel.TextSize = 11; UI.StatusLabel.TextXAlignment = Enum.TextXAlignment.Right
        UI.StatusLabel.TextColor3 = CONFIG.Theme.Accent; UI.StatusLabel.Text = "SYSTEM ONLINE"; UI.StatusLabel.ZIndex = 5
        local closeBtn = Instance.new("TextButton", topBar)
        closeBtn.Position = UDim2.new(1, -40, 0, 9); closeBtn.Size = UDim2.fromOffset(28, 28)
        closeBtn.Font = Enum.Font.GothamBlack; closeBtn.TextSize = 13; closeBtn.TextColor3 = CONFIG.Theme.TextMain; closeBtn.Text = "X"; closeBtn.AutoButtonColor = false; closeBtn.ZIndex = 6
        UI.CloseBtnStroke = UI.AddSharpPanel(closeBtn, CONFIG.Theme.BgControl, CONFIG.Theme.Border, 1, 0)
        UI.CloseBtn = closeBtn
        closeBtn.MouseButton1Click:Connect(function() UI.SetMenuOpen(false, false) end)
        local dragging, dragStart, startPos
        topBar.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true; dragStart = input.Position; startPos = wrapper.Position
            end
        end)
        Utils.Track(Services.UserInputService.InputChanged:Connect(function(input)
            if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                local delta = input.Position - dragStart
                wrapper.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
            end
        end))
        Utils.Track(Services.UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
        end))
        local leftNav = Instance.new("Frame", mw)
        leftNav.Position = UDim2.fromOffset(0, 47); leftNav.Size = UDim2.new(0, 192, 1, -47)
        leftNav.BackgroundColor3 = CONFIG.Theme.BgSidebar; leftNav.BorderSizePixel = 0; leftNav.ZIndex = 3
        UI.LeftNav = leftNav
        local sideDiv = Instance.new("Frame", mw)
        sideDiv.Position = UDim2.fromOffset(192, 47); sideDiv.Size = UDim2.new(0, 1, 1, -47)
        sideDiv.BackgroundColor3 = CONFIG.Theme.Border; sideDiv.BorderSizePixel = 0; sideDiv.ZIndex = 5
        UI.SideDiv = sideDiv
        UI.NavIndicator = Instance.new("Frame", leftNav)
        UI.NavIndicator.Size = UDim2.fromOffset(3, 38); UI.NavIndicator.Position = UDim2.fromOffset(0, 10)
        UI.NavIndicator.BackgroundColor3 = CONFIG.Theme.Accent; UI.NavIndicator.BorderSizePixel = 0; UI.NavIndicator.ZIndex = 6
        local navGold = Instance.new("UIGradient", UI.NavIndicator)
        navGold.Rotation = 90
        navGold.Color = ColorSequence.new(Color3.fromRGB(255, 239, 128), Color3.fromRGB(218, 139, 37))
        UI.NavButtonsContainer = Instance.new("Frame", leftNav)
        UI.NavButtonsContainer.Size = UDim2.new(1, 0, 1, -74); UI.NavButtonsContainer.BackgroundTransparency = 1; UI.NavButtonsContainer.ZIndex = 4
        local nl = Instance.new("UIListLayout", UI.NavButtonsContainer); nl.Padding = UDim.new(0, 4); nl.SortOrder = Enum.SortOrder.LayoutOrder
        local np = Instance.new("UIPadding", UI.NavButtonsContainer); np.PaddingTop = UDim.new(0, 10); np.PaddingLeft = UDim.new(0, 8); np.PaddingRight = UDim.new(0, 8)
        local profCard = Instance.new("Frame", leftNav)
        profCard.Position = UDim2.new(0, 8, 1, -64); profCard.Size = UDim2.new(1, -16, 0, 56); profCard.ZIndex = 5
        UI.ProfileCardStroke = UI.AddSharpPanel(profCard, CONFIG.Theme.BgCard, CONFIG.Theme.Border, 1, 0)
        UI.ProfileCard = profCard
        profCard.Visible=false
        local pp = Instance.new("ImageLabel", profCard)
        pp.Position = UDim2.fromOffset(8, 9); pp.Size = UDim2.fromOffset(38, 38)
        pp.BackgroundColor3 = CONFIG.Theme.BgControl; pp.BorderSizePixel = 0; pp.ScaleType = Enum.ScaleType.Fit
        pp.Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", math.max(LocalPlayer.UserId, 1))
        local ppSt = Instance.new("UIStroke", pp); ppSt.Color = CONFIG.Theme.Accent; ppSt.Thickness = 1.2; ppSt.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UI.ProfilePPStroke = ppSt
        task.spawn(function()
            local ok, url = pcall(function() return Services.Players:GetUserThumbnailAsync(math.max(LocalPlayer.UserId, 1), Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150) end)
            if ok and url and url ~= "" and pp.Parent then pp.Image = url end
        end)
        local uDisp = Instance.new("TextLabel", profCard)
        uDisp.Position = UDim2.fromOffset(54, 9); uDisp.Size = UDim2.new(1, -60, 0, 18); uDisp.BackgroundTransparency = 1
        uDisp.Font = Enum.Font.GothamBlack; uDisp.TextSize = 12; uDisp.TextXAlignment = Enum.TextXAlignment.Left
        uDisp.TextColor3 = CONFIG.Theme.TextMain; uDisp.Text = LocalPlayer.DisplayName; uDisp.TextTruncate = Enum.TextTruncate.AtEnd
        local uSub = Instance.new("TextLabel", profCard)
        uSub.Position = UDim2.fromOffset(54, 28); uSub.Size = UDim2.new(1, -60, 0, 16); uSub.BackgroundTransparency = 1
        uSub.Font = Enum.Font.GothamBold; uSub.TextSize = 10; uSub.TextXAlignment = Enum.TextXAlignment.Left
        uSub.TextColor3 = CONFIG.Theme.AccentGlow; uSub.Text = "@" .. LocalPlayer.Name .. " [" .. STATE.KeyTier .. "]"; uSub.TextTruncate = Enum.TextTruncate.AtEnd
        UI.ProfileSub = uSub
        updateSessionText()
        local rightArea = Instance.new("Frame", mw)
        rightArea.Position = UDim2.fromOffset(193, 47); rightArea.Size = UDim2.new(1, -193, 1, -47)
        rightArea.BackgroundTransparency = 1; rightArea.ZIndex = 3
        local subStrip = Instance.new("Frame", rightArea)
        subStrip.Size = UDim2.new(1, 0, 0, 40); subStrip.BackgroundColor3 = CONFIG.Theme.BgHeader; subStrip.BorderSizePixel = 0; subStrip.ZIndex = 4
        UI.SubTabStrip = subStrip
        local subDiv = Instance.new("Frame", rightArea)
        subDiv.Position = UDim2.fromOffset(0, 40); subDiv.Size = UDim2.new(1, 0, 0, 1)
        subDiv.BackgroundColor3 = CONFIG.Theme.Border; subDiv.BorderSizePixel = 0; subDiv.ZIndex = 5
        UI.SubTabDiv = subDiv
        UI.SubTabBar = Instance.new("Frame", subStrip)
        UI.SubTabBar.Position = UDim2.fromOffset(0, 0); UI.SubTabBar.Size = UDim2.fromScale(1, 1); UI.SubTabBar.BackgroundTransparency = 1
        local sl = Instance.new("UIListLayout", UI.SubTabBar); sl.FillDirection = Enum.FillDirection.Horizontal; sl.Padding = UDim.new(0, 0); sl.SortOrder = Enum.SortOrder.LayoutOrder
        UI.ContentScroll = Instance.new("ScrollingFrame", rightArea)
        UI.ContentScroll.Position = UDim2.fromOffset(0, 41); UI.ContentScroll.Size = UDim2.new(1, 0, 1, -41)
        UI.ContentScroll.BackgroundTransparency = 1; UI.ContentScroll.BorderSizePixel = 0; UI.ContentScroll.ScrollBarThickness = 4
        UI.ContentScroll.ScrollBarImageColor3 = CONFIG.Theme.Accent
        UI.ContentScroll.CanvasSize = UDim2.fromOffset(0, 0); UI.ContentScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
        local cl = Instance.new("UIListLayout", UI.ContentScroll); cl.Padding = UDim.new(0, 6); cl.SortOrder = Enum.SortOrder.LayoutOrder
        local cp = Instance.new("UIPadding", UI.ContentScroll)
        cp.PaddingTop = UDim.new(0, 10); cp.PaddingBottom = UDim.new(0, 12); cp.PaddingLeft = UDim.new(0, 10); cp.PaddingRight = UDim.new(0, 12)
    end
end
local function quantizeValue(val, minV, maxV, step)
    local clamped = math.clamp(val, minV, maxV)
    local steps = math.floor(((clamped - minV) / step) + 0.5)
    return math.clamp(math.floor((minV + steps * step) * 100 + 0.5) / 100, minV, maxV)
end
local function drawCrosshairPreviewIcon(holder, styleName, col)
    if styleName == "Dot" or styleName == "Plus" or styleName == "T-Cross" or styleName == "Dynamic" or styleName == "AngelStar" then
        local d = Instance.new("Frame", holder); d.AnchorPoint = Vector2.new(0.5, 0.5); d.Position = UDim2.fromScale(0.5, 0.5); d.Size = UDim2.fromOffset(4, 4)
        d.BackgroundColor3 = col; d.BorderSizePixel = 0
    end
    if styleName == "Circle" or styleName == "AngelStar" then
        local c = Instance.new("Frame", holder); c.AnchorPoint = Vector2.new(0.5, 0.5); c.Position = UDim2.fromScale(0.5, 0.5); c.Size = UDim2.fromOffset(18, 18)
        c.BackgroundTransparency = 1; Instance.new("UICorner", c).CornerRadius = UDim.new(1, 0)
        local st = Instance.new("UIStroke", c); st.Color = col; st.Thickness = 1.6
    end
    if styleName == "Plus" or styleName == "T-Cross" or styleName == "Dynamic" or styleName == "AngelStar" then
        local dirs = { {0, -8, 2, 7}, {0, 8, 2, 7}, {-8, 0, 7, 2}, {8, 0, 7, 2} }
        for i, d in ipairs(dirs) do
            if not (styleName == "T-Cross" and i == 1) then
                local l = Instance.new("Frame", holder); l.AnchorPoint = Vector2.new(0.5, 0.5); l.Position = UDim2.new(0.5, d[1], 0.5, d[2])
                l.Size = UDim2.fromOffset(d[3], d[4]); l.BackgroundColor3 = col; l.BorderSizePixel = 0
            end
        end
    elseif styleName == "Cross" or styleName == "DemonX" then
        for _, rot in ipairs({ 45, -45 }) do
            local l = Instance.new("Frame", holder); l.AnchorPoint = Vector2.new(0.5, 0.5); l.Position = UDim2.fromScale(0.5, 0.5)
            l.Size = UDim2.fromOffset(2, styleName == "DemonX" and 20 or 16); l.Rotation = rot; l.BackgroundColor3 = col; l.BorderSizePixel = 0
        end
    end
end
function UI.RenderContent()
    table.clear(UI.UIRefreshCallbacks); UI.ActiveDraggingSlider = nil
    for _, ch in ipairs(UI.ContentScroll:GetChildren()) do if ch:IsA("GuiObject") then ch:Destroy() end end
    local cats = getCategories()
    if UI.SelectedCatIndex > #cats then UI.SelectedCatIndex = 1 end
    local cat = cats[UI.SelectedCatIndex]
    if not cat then return end
    if UI.SelectedSubIndex > #cat.SubTabs then UI.SelectedSubIndex = 1 end
    local sub = cat.SubTabs[UI.SelectedSubIndex]
    if not sub then return end
    if sub.IsWhitelistTab then
        local hdr = Instance.new("Frame", UI.ContentScroll); hdr.LayoutOrder = 0; hdr.Size = UDim2.new(1, 0, 0, 42)
        UI.AddSharpPanel(hdr, CONFIG.Theme.BgCard, CONFIG.Theme.Border, 1, 0)
        local il = Instance.new("TextLabel", hdr); il.Position = UDim2.fromOffset(14, 0); il.Size = UDim2.new(0.65, -14, 1, 0); il.BackgroundTransparency = 1; il.Font = Enum.Font.GothamBold; il.TextSize = 12; il.TextXAlignment = Enum.TextXAlignment.Left; il.TextColor3 = CONFIG.Theme.TextMain; il.Text = Utils.T("WhitelistHdr")
        local rb = Instance.new("TextButton", hdr); rb.AnchorPoint = Vector2.new(1, 0.5); rb.Position = UDim2.new(1, -10, 0.5, 0); rb.Size = UDim2.fromOffset(105, 26)
        rb.Font = Enum.Font.GothamBlack; rb.TextSize = 10; rb.TextColor3 = CONFIG.Theme.TextMain; rb.Text = Utils.T("Refresh"); rb.AutoButtonColor = false
        UI.AddSharpPanel(rb, CONFIG.Theme.BgControl, CONFIG.Theme.Accent, 1, 0)
        rb.MouseButton1Click:Connect(UI.RenderContent)
        local order = 1
        for _, plr in ipairs(Services.Players:GetPlayers()) do
            if plr ~= LocalPlayer then
                PlayerMod.CheckFriendAsync(plr); order += 1
                local pRow = Instance.new("Frame", UI.ContentScroll); pRow.LayoutOrder = order; pRow.Size = UDim2.new(1, 0, 0, 40)
                UI.AddSharpPanel(pRow, CONFIG.Theme.BgCard, CONFIG.Theme.Border, 1, 0)
                local isFr = STATE.AutoFriendCache[plr.UserId] == true
                local pLbl = Instance.new("TextLabel", pRow); pLbl.Position = UDim2.fromOffset(14, 0); pLbl.Size = UDim2.new(0.62, -14, 1, 0); pLbl.BackgroundTransparency = 1; pLbl.Font = Enum.Font.GothamSemibold; pLbl.TextSize = 12; pLbl.TextXAlignment = Enum.TextXAlignment.Left
                pLbl.TextColor3 = isFr and CONFIG.Theme.Success or CONFIG.Theme.TextMain; pLbl.Text = isFr and (plr.Name .. "  " .. Utils.T("FriendTag")) or plr.Name
                local pBtn = Instance.new("TextButton", pRow); pBtn.AnchorPoint = Vector2.new(1, 0.5); pBtn.Position = UDim2.new(1, -10, 0.5, 0); pBtn.Size = UDim2.fromOffset(115, 26); pBtn.Font = Enum.Font.GothamBold; pBtn.TextSize = 10; pBtn.AutoButtonColor = false
                local pBtnSt = UI.AddSharpPanel(pBtn, CONFIG.Theme.BgControl, CONFIG.Theme.Border, 1, 0)
                local function syncBtn()
                    local uidKey = tostring(plr.UserId)
                    if STATE.WhitelistedPlayers[uidKey] == true then pBtn.Text = Utils.T("WhitelistYes"); pBtn.TextColor3 = CONFIG.Theme.Success; pBtnSt.Color = CONFIG.Theme.Success
                    elseif STATE.AutoWhitelistFriends and (STATE.AutoFriendCache[plr.UserId] == true) then pBtn.Text = Utils.T("WhitelistFriend"); pBtn.TextColor3 = CONFIG.Theme.Accent; pBtnSt.Color = CONFIG.Theme.Accent
                    else pBtn.Text = Utils.T("WhitelistTarget"); pBtn.TextColor3 = CONFIG.Theme.Danger; pBtnSt.Color = CONFIG.Theme.Danger end
                end
                syncBtn()
                pBtn.MouseButton1Click:Connect(function()
                    local uidKey = tostring(plr.UserId)
                    STATE.WhitelistedPlayers[uidKey] = not STATE.WhitelistedPlayers[uidKey]; syncBtn(); Utils.SaveConfig()
                end)
            end
        end
        return
    end
    if sub.IsCrosshairTab then
        local gridCard = Instance.new("Frame", UI.ContentScroll)
        gridCard.LayoutOrder = 0; gridCard.Size = UDim2.new(1, 0, 0, 0); gridCard.AutomaticSize = Enum.AutomaticSize.Y
        UI.AddSharpPanel(gridCard, CONFIG.Theme.BgCard, CONFIG.Theme.Border, 1, 0)
        local gLay = Instance.new("UIGridLayout", gridCard); gLay.CellSize = UDim2.fromOffset(142, 46); gLay.CellPadding = UDim2.fromOffset(8, 8); gLay.SortOrder = Enum.SortOrder.LayoutOrder
        local gPad = Instance.new("UIPadding", gridCard)
        gPad.PaddingTop = UDim.new(0, 8); gPad.PaddingBottom = UDim.new(0, 8); gPad.PaddingLeft = UDim.new(0, 8); gPad.PaddingRight = UDim.new(0, 8)
        local styles = { "Plus", "Cross", "T-Cross", "Dynamic", "Dot", "Circle", "DemonX", "AngelStar" }
        for i, stName in ipairs(styles) do
            local sel = (STATE.CrosshairStyle == stName)
            local card = Instance.new("TextButton", gridCard)
            card.LayoutOrder = i; card.Text = ""; card.AutoButtonColor = false
            UI.AddSharpPanel(card, sel and CONFIG.Theme.BgControl or CONFIG.Theme.BgMain, sel and CONFIG.Theme.Accent or CONFIG.Theme.Border, sel and 1.5 or 1, 0)
            local prev = Instance.new("Frame", card); prev.Position = UDim2.fromOffset(8, 7); prev.Size = UDim2.fromOffset(32, 32); prev.BackgroundTransparency = 1
            drawCrosshairPreviewIcon(prev, stName, sel and CONFIG.Theme.AccentGlow or CONFIG.Theme.TextMain)
            local nm = Instance.new("TextLabel", card); nm.Position = UDim2.fromOffset(44, 0); nm.Size = UDim2.new(1, -48, 1, 0); nm.BackgroundTransparency = 1
            nm.Font = Enum.Font.GothamBold; nm.TextSize = 11; nm.TextXAlignment = Enum.TextXAlignment.Left
            nm.TextColor3 = sel and CONFIG.Theme.TextMain or CONFIG.Theme.TextDim; nm.Text = stName
            card.MouseButton1Click:Connect(function()
                STATE.CrosshairStyle = stName; Utils.SaveConfig(); UI.RenderContent()
            end)
        end
    end
    if sub.IsThemeTab then
        local gridCard = Instance.new("Frame", UI.ContentScroll)
        gridCard.LayoutOrder = 0; gridCard.Size = UDim2.new(1, 0, 0, 0); gridCard.AutomaticSize = Enum.AutomaticSize.Y
        UI.AddSharpPanel(gridCard, CONFIG.Theme.BgCard, CONFIG.Theme.Border, 1, 0)
        local gLay = Instance.new("UIGridLayout", gridCard); gLay.CellSize = UDim2.fromOffset(192, 54); gLay.CellPadding = UDim2.fromOffset(8, 8); gLay.SortOrder = Enum.SortOrder.LayoutOrder
        local gPad = Instance.new("UIPadding", gridCard)
        gPad.PaddingTop = UDim.new(0, 8); gPad.PaddingBottom = UDim.new(0, 8); gPad.PaddingLeft = UDim.new(0, 8); gPad.PaddingRight = UDim.new(0, 8)
        local orderKeys = { "Champagne" }
        for i, tk in ipairs(orderKeys) do
            local td = THEMES[tk]
            local sel = (STATE.ActiveTheme == tk)
            local card = Instance.new("TextButton", gridCard)
            card.LayoutOrder = i; card.Text = ""; card.AutoButtonColor = false
            UI.AddSharpPanel(card, sel and td.BgControl or td.BgMain, sel and td.Accent or td.Border, sel and 1.6 or 1, 0)
            local swatch = Instance.new("Frame", card); swatch.Position = UDim2.fromOffset(10, 16); swatch.Size = UDim2.fromOffset(18, 22)
            swatch.BackgroundColor3 = td.Accent; swatch.BorderSizePixel = 0
            local nm = Instance.new("TextLabel", card); nm.Position = UDim2.fromOffset(38, 8); nm.Size = UDim2.new(1, -44, 0, 18); nm.BackgroundTransparency = 1
            nm.Font = Enum.Font.GothamBlack; nm.TextSize = 12; nm.TextXAlignment = Enum.TextXAlignment.Left; nm.TextColor3 = td.TextMain; nm.Text = td.Name
            local tag = Instance.new("TextLabel", card); tag.Position = UDim2.fromOffset(38, 28); tag.Size = UDim2.new(1, -44, 0, 16); tag.BackgroundTransparency = 1
            tag.Font = Enum.Font.GothamBold; tag.TextSize = 10; tag.TextXAlignment = Enum.TextXAlignment.Left; tag.TextColor3 = td.AccentGlow
            tag.Text = td.Halo and "HALO THEME" or "TACTICAL THEME"
            card.MouseButton1Click:Connect(function() UI.ApplyTheme(tk) end)
        end
    end
    if sub.IsSkinTab then
        local gridCard = Instance.new("Frame", UI.ContentScroll)
        gridCard.LayoutOrder = -2; gridCard.Size = UDim2.new(1, 0, 0, 0); gridCard.AutomaticSize = Enum.AutomaticSize.Y
        UI.AddSharpPanel(gridCard, CONFIG.Theme.BgCard, CONFIG.Theme.Border, 1, 0)
        local gLay = Instance.new("UIGridLayout", gridCard); gLay.CellSize = UDim2.fromOffset(192, 56); gLay.CellPadding = UDim2.fromOffset(8, 8); gLay.SortOrder = Enum.SortOrder.LayoutOrder
        local gPad = Instance.new("UIPadding", gridCard)
        gPad.PaddingTop = UDim.new(0, 8); gPad.PaddingBottom = UDim.new(0, 8); gPad.PaddingLeft = UDim.new(0, 8); gPad.PaddingRight = UDim.new(0, 8)
        local skins = {
            { Id = "Off", Title = "Original", Sub = "Default Avatar", Col = CONFIG.Theme.TextDim },
            { Id = "TripleT", Title = "Triple T", Sub = "Tung Tung Sahur", Col = Color3.fromRGB(190, 132, 82) },
            { Id = "Trump", Title = "Donald Trump", Sub = "Classic Tux + Hair", Col = Color3.fromRGB(245, 190, 110) },
        }
        for i, sk in ipairs(skins) do
            local sel = (STATE.SkinPreset == sk.Id)
            local card = Instance.new("TextButton", gridCard)
            card.LayoutOrder = i; card.Text = ""; card.AutoButtonColor = false
            UI.AddSharpPanel(card, sel and CONFIG.Theme.BgControl or CONFIG.Theme.BgMain, sel and CONFIG.Theme.Accent or CONFIG.Theme.Border, sel and 1.6 or 1, 0)
            local sw = Instance.new("Frame", card); sw.Position = UDim2.fromOffset(10, 17); sw.Size = UDim2.fromOffset(18, 22)
            sw.BackgroundColor3 = sk.Col; sw.BorderSizePixel = 0
            local nm = Instance.new("TextLabel", card); nm.Position = UDim2.fromOffset(38, 9); nm.Size = UDim2.new(1, -44, 0, 18); nm.BackgroundTransparency = 1
            nm.Font = Enum.Font.GothamBlack; nm.TextSize = 12; nm.TextXAlignment = Enum.TextXAlignment.Left; nm.TextColor3 = CONFIG.Theme.TextMain; nm.Text = sk.Title
            local sb = Instance.new("TextLabel", card); sb.Position = UDim2.fromOffset(38, 29); sb.Size = UDim2.new(1, -44, 0, 16); sb.BackgroundTransparency = 1
            sb.Font = Enum.Font.GothamMedium; sb.TextSize = 10; sb.TextXAlignment = Enum.TextXAlignment.Left; sb.TextColor3 = CONFIG.Theme.AccentGlow; sb.Text = sk.Sub
            card.MouseButton1Click:Connect(function()
                STATE.SkinPreset = sk.Id
                SkinMod.Apply(sk.Id)
                Utils.SaveConfig()
                UI.RenderContent()
            end)
        end
        local morphRow = Instance.new("Frame", UI.ContentScroll); morphRow.LayoutOrder = -1; morphRow.Size = UDim2.new(1, 0, 0, 46)
        UI.AddSharpPanel(morphRow, CONFIG.Theme.BgCard, CONFIG.Theme.Border, 1, 0)
        local morphBox = Instance.new("TextBox", morphRow)
        morphBox.Position = UDim2.fromOffset(10, 7); morphBox.Size = UDim2.new(1, -132, 0, 32)
        morphBox.Font = Enum.Font.GothamSemibold; morphBox.TextSize = 12; morphBox.TextColor3 = CONFIG.Theme.TextMain
        morphBox.PlaceholderText = Utils.T("SkinMorphPlaceholder"); morphBox.PlaceholderColor3 = CONFIG.Theme.TextDim
        morphBox.Text = STATE.SkinCustomTarget or ""; morphBox.ClearTextOnFocus = false
        morphBox.TextXAlignment = Enum.TextXAlignment.Left
        UI.AddSharpPanel(morphBox, CONFIG.Theme.BgMain, CONFIG.Theme.Border, 1, 0)
        Instance.new("UIPadding", morphBox).PaddingLeft = UDim.new(0, 10)
        local morphBtn = Instance.new("TextButton", morphRow)
        morphBtn.AnchorPoint = Vector2.new(1, 0.5); morphBtn.Position = UDim2.new(1, -10, 0.5, 0); morphBtn.Size = UDim2.fromOffset(104, 32)
        morphBtn.Font = Enum.Font.GothamBlack; morphBtn.TextSize = 11; morphBtn.TextColor3 = Color3.new(1, 1, 1); morphBtn.Text = Utils.T("SkinMorphBtn"); morphBtn.AutoButtonColor = false
        UI.AddSharpPanel(morphBtn, CONFIG.Theme.Accent, CONFIG.Theme.AccentGlow, 1, 0)
        morphBtn.MouseButton1Click:Connect(function()
            SkinMod.MorphByUsernameOrId(morphBox.Text)
            UI.RenderContent()
        end)
    end
    for idx, item in ipairs(sub.Items) do
        local row = Instance.new("Frame", UI.ContentScroll)
        row.LayoutOrder = idx; row.Size = UDim2.new(1, 0, 0, item.Type == "Slider" and 58 or 42)
        UI.AddSharpPanel(row, CONFIG.Theme.BgCard, CONFIG.Theme.Border, 1, 0)
        local titleLbl = Instance.new("TextLabel", row)
        titleLbl.Position = UDim2.fromOffset(14, 0); titleLbl.Size = UDim2.new(0.62, -14, 0, 40); titleLbl.BackgroundTransparency = 1
        titleLbl.Font = Enum.Font.GothamSemibold; titleLbl.TextSize = 12; titleLbl.TextXAlignment = Enum.TextXAlignment.Left
        titleLbl.TextColor3 = CONFIG.Theme.TextMain; titleLbl.Text = Utils.T(item.NameKey)
        local rightCtrl, switchTrack, switchKnob, rightTextBtn, barBg, barFill
        if item.Type == "Toggle" then
            switchTrack = Instance.new("TextButton", row)
            switchTrack.AnchorPoint = Vector2.new(1, 0.5); switchTrack.Position = UDim2.new(1, -12, 0.5, 0); switchTrack.Size = UDim2.fromOffset(46, 22)
            switchTrack.Text = ""; switchTrack.AutoButtonColor = false
            UI.AddSharpPanel(switchTrack, CONFIG.Theme.BgControl, CONFIG.Theme.Border, 1, 0)
            switchKnob = Instance.new("Frame", switchTrack)
            switchKnob.AnchorPoint = Vector2.new(0, 0.5); switchKnob.Position = UDim2.new(0, 3, 0.5, 0); switchKnob.Size = UDim2.fromOffset(16, 16)
            switchKnob.BackgroundColor3 = CONFIG.Theme.TextMain; switchKnob.BorderSizePixel = 0
            rightCtrl = switchTrack
        else
            rightTextBtn = Instance.new("TextButton", row)
            rightTextBtn.AnchorPoint = Vector2.new(1, 0); rightTextBtn.Position = UDim2.new(1, -12, 0, 8); rightTextBtn.Size = UDim2.fromOffset(118, 26)
            rightTextBtn.Font = Enum.Font.GothamBold; rightTextBtn.TextSize = 11; rightTextBtn.TextColor3 = CONFIG.Theme.TextMain; rightTextBtn.AutoButtonColor = false
            UI.AddSharpPanel(rightTextBtn, CONFIG.Theme.BgControl, CONFIG.Theme.Border, 1, 0)
            rightCtrl = rightTextBtn
        end
        if item.Type == "Slider" then
            barBg = Instance.new("TextButton", row)
            barBg.Position = UDim2.new(0, 14, 1, -14); barBg.Size = UDim2.new(1, -28, 0, 6); barBg.Text = ""; barBg.AutoButtonColor = false
            UI.AddSharpPanel(barBg, CONFIG.Theme.BgMain, CONFIG.Theme.Border, 1, 0)
            barFill = Instance.new("Frame", barBg); barFill.Size = UDim2.fromScale(0.5, 1); barFill.BackgroundColor3 = CONFIG.Theme.Accent; barFill.BorderSizePixel = 0
            local knob = Instance.new("Frame", barFill); knob.AnchorPoint = Vector2.new(0.5, 0.5); knob.Position = UDim2.fromScale(1, 0.5); knob.Size = UDim2.fromOffset(8, 12)
            knob.BackgroundColor3 = CONFIG.Theme.TextMain; knob.BorderSizePixel = 0
        end
        local function refreshRow(animate)
            local acc = Utils.GetThemeColor(idx * 0.04)
            if item.Type == "Toggle" then
                local on = STATE[item.Key] == true
                local tCol = on and acc or CONFIG.Theme.BgControl
                local tPos = on and UDim2.new(1, -19, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
                if animate then UI.PlayTween(switchTrack, 0.14, { BackgroundColor3 = tCol }); UI.PlayTween(switchKnob, 0.14, { Position = tPos })
                else switchTrack.BackgroundColor3 = tCol; switchKnob.Position = tPos end
            elseif item.Type == "Slider" then
                local val = STATE[item.Key]
                rightTextBtn.Text = (item.Step < 1) and string.format("%.2f%s", val, item.Suffix or "") or (tostring(val) .. (item.Suffix or ""))
                rightTextBtn.TextColor3 = CONFIG.Theme.TextMain
                if barFill then
                    barFill.BackgroundColor3 = acc
                    barFill.Size = UDim2.fromScale(math.clamp((val - item.Min) / math.max(item.Max - item.Min, 0.0001), 0, 1), 1)
                end
            elseif item.Type == "Cycle" then
                rightTextBtn.Text = tostring(STATE[item.Key]); rightTextBtn.TextColor3 = CONFIG.Theme.TextMain
            elseif item.Type == "Action" then
                rightTextBtn.Text = Utils.T(item.ActionText or "ActionRun"); rightTextBtn.TextColor3 = CONFIG.Theme.AccentGlow
            end
        end
        refreshRow(false)
        table.insert(UI.UIRefreshCallbacks, function() refreshRow(false) end)
        row.MouseEnter:Connect(function() row.BackgroundColor3 = CONFIG.Theme.BgCardHover end)
        row.MouseLeave:Connect(function() row.BackgroundColor3 = CONFIG.Theme.BgCard end)
        rightCtrl.MouseButton1Click:Connect(function()
            if item.Type == "Toggle" then
                local nextVal = not STATE[item.Key]
                if item.OnToggle then item.OnToggle(nextVal) else STATE[item.Key] = nextVal end
                if item.Key == "SilentAim" and STATE.SilentAim then Combat.InstallMetaHooks() end
            elseif item.Type == "Slider" then
                local nextVal = STATE[item.Key] + item.Step
                if nextVal > item.Max + 0.0001 then nextVal = item.Min end
                STATE[item.Key] = quantizeValue(nextVal, item.Min, item.Max, item.Step)
                if item.Key == "CustomMaxHealth" then PlayerMod.ApplyHealthLimits(LocalPlayer.Character) end
            elseif item.Type == "Cycle" then
                local i = table.find(item.Options, STATE[item.Key]) or 1
                STATE[item.Key] = item.Options[(i % #item.Options) + 1]
                if item.OnCycle then item.OnCycle(STATE[item.Key]) end
            elseif item.Type == "Action" and item.Callback then
                item.Callback()
            end
            refreshRow(true); Utils.SaveConfig()
        end)
        if item.Type == "Slider" and barBg then
            local function applyAtX(px)
                local ratio = math.clamp((px - barBg.AbsolutePosition.X) / math.max(barBg.AbsoluteSize.X, 1), 0, 1)
                STATE[item.Key] = quantizeValue(item.Min + ratio * (item.Max - item.Min), item.Min, item.Max, item.Step)
                if item.Key == "CustomMaxHealth" then PlayerMod.ApplyHealthLimits(LocalPlayer.Character) end
                refreshRow(false)
            end
            barBg.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    UI.ActiveDraggingSlider = { Apply = applyAtX }; applyAtX(input.Position.X); Utils.SaveConfig()
                end
            end)
        end
    end
end
function UI.RenderNavAndSubTabs()
    table.clear(UI.NavButtons)
    for _, c in ipairs(UI.NavButtonsContainer:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
    for _, c in ipairs(UI.SubTabBar:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
    local cats = getCategories()
    if UI.SelectedCatIndex > #cats then UI.SelectedCatIndex = 1 end
    for idx, cat in ipairs(cats) do
        local isSel = (idx == UI.SelectedCatIndex)
        local btn = Instance.new("TextButton", UI.NavButtonsContainer)
        btn.LayoutOrder = idx; btn.Size = UDim2.new(1, 0, 0, 38)
        btn.Font = Enum.Font.GothamBold; btn.TextSize = 13; btn.TextXAlignment = Enum.TextXAlignment.Left
        btn.TextColor3 = isSel and CONFIG.Theme.TextMain or CONFIG.Theme.TextDim; btn.Text = "   " .. Utils.T(cat.NameKey)
        btn.AutoButtonColor = false; btn.ZIndex = 4
        UI.AddSharpPanel(btn, isSel and CONFIG.Theme.BgCard or CONFIG.Theme.BgSidebar, isSel and CONFIG.Theme.Border or CONFIG.Theme.BgSidebar, 1, 0)
        if isSel then UI.PlayTween(UI.NavIndicator, 0.16, { Position = UDim2.fromOffset(0, 10 + ((idx - 1) * 42)) }) end
        btn.MouseButton1Click:Connect(function()
            if UI.SelectedCatIndex == idx then return end
            UI.SelectedCatIndex = idx; UI.SelectedSubIndex = 1; UI.RenderNavAndSubTabs(); UI.RenderContent()
        end)
        table.insert(UI.NavButtons, { Btn = btn, Index = idx })
    end
    local curCat = cats[UI.SelectedCatIndex]
    if not curCat then return end
    if UI.SelectedSubIndex > #curCat.SubTabs then UI.SelectedSubIndex = 1 end
    local subCount = math.max(#curCat.SubTabs, 1)
    for idx, sub in ipairs(curCat.SubTabs) do
        local isSel = (idx == UI.SelectedSubIndex)
        local btn = Instance.new("TextButton", UI.SubTabBar)
        btn.LayoutOrder = idx; btn.Size = UDim2.new(1 / subCount, 0, 1, 0)
        btn.Font = Enum.Font.GothamBold; btn.TextSize = 11
        btn.TextColor3 = isSel and CONFIG.Theme.TextMain or CONFIG.Theme.TextDim; btn.Text = Utils.T(sub.NameKey); btn.AutoButtonColor = false
        btn.BackgroundColor3 = isSel and CONFIG.Theme.BgCard or CONFIG.Theme.BgHeader; btn.BorderSizePixel = 0
        if isSel then
            local uLine = Instance.new("Frame", btn)
            uLine.AnchorPoint = Vector2.new(0, 1); uLine.Position = UDim2.fromScale(0, 1); uLine.Size = UDim2.new(1, 0, 0, 2)
            uLine.BackgroundTransparency = 1; uLine.BorderSizePixel = 0
        end
        btn.MouseButton1Click:Connect(function()
            if UI.SelectedSubIndex == idx then return end
            UI.SelectedSubIndex = idx; UI.RenderNavAndSubTabs(); UI.RenderContent()
        end)
    end
end
do
    local IsAnim, SavedBehav, SavedIcon = false, nil, nil
    function UI.ApplyMouseState(open)
        pcall(function()
            if open then
                if SavedBehav == nil then SavedBehav = Services.UserInputService.MouseBehavior end
                if SavedIcon == nil then SavedIcon = Services.UserInputService.MouseIconEnabled end
                Services.UserInputService.MouseBehavior = Enum.MouseBehavior.Default; Services.UserInputService.MouseIconEnabled = true
            else
                if SavedBehav ~= nil then Services.UserInputService.MouseBehavior = SavedBehav; SavedBehav = nil end
                if SavedIcon ~= nil then Services.UserInputService.MouseIconEnabled = SavedIcon; SavedIcon = nil end
            end
        end)
    end
    local menuTransition = nil
    function UI.SetMenuOpen(open, instant)
        open = not not open
        if STATE.MenuOpen == open and not instant then return end
        STATE.MenuOpen = open
        if open and UI.SetMobileAim then UI.SetMobileAim(false) end
        if UI.InputBlocker then UI.InputBlocker.Modal = false end
        UI.ApplyMouseState(open)
        if menuTransition then
            pcall(function() menuTransition:Cancel() end)
            menuTransition = nil
        end
        local base = UI.MobileBaseScale or 1
        if instant then
            UI.Wrapper.Visible = open
            UI.WindowScale.Scale = open and base or base * 0.92
            return
        end
        if open then UI.Wrapper.Visible = true end
        local target = open and base or base * 0.92
        local tw = UI.PlayTween(UI.WindowScale, open and 0.14 or 0.1,
            { Scale = target }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        menuTransition = tw
        if tw then
            tw.Completed:Connect(function()
                if menuTransition ~= tw then return end
                menuTransition = nil
                UI.Wrapper.Visible = STATE.MenuOpen
            end)
        else
            UI.WindowScale.Scale = target
            UI.Wrapper.Visible = open
        end
    end
end
function UI.UpdateSquareWaveBars(dt)
    if not UI.HexBarPanel then return end
    UI.HexBarPanel.Visible = STATE.HexBars
    if not STATE.HexBars then return end
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local hp = hum and math.clamp(hum.Health, 0, math.max(hum.MaxHealth, 1)) or 100
    local arm = 0
    if char and hum then
        local value = PlayerMod.ReadArmor(LocalPlayer, char, hum)
        arm = tonumber(value) or 0
    end
    UI.HpTank.ValLabel.Text = tostring(math.floor(hp + 0.5))
    UI.ArmTank.ValLabel.Text = tostring(math.floor(math.max(0, arm) + 0.5))
end
function UI.UpdateCrosshair(col, dt)
    UI.CrosshairFrame.Visible = STATE.CrosshairEnabled and not STATE.MenuOpen
    if not UI.CrosshairFrame.Visible then return end
    UI.ShotSpreadPulse = math.max(0, UI.ShotSpreadPulse - (dt * 6))
    local moveBonus = 0
    if STATE.CrosshairStyle == "Dynamic" then
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local vel = hrp and Vector3.new(hrp.AssemblyLinearVelocity.X, 0, hrp.AssemblyLinearVelocity.Z).Magnitude or 0
        moveBonus = math.clamp(vel * 0.25, 0, 8) + (UI.ShotSpreadPulse * 7)
    end
    local sz, gap, th, st, outline = STATE.CrosshairSize, STATE.CrosshairGap + moveBonus, STATE.CrosshairThickness, STATE.CrosshairStyle, STATE.CrosshairOutline
    UI.CH_Dot.Visible = (st == "Dot") or (STATE.CrosshairDot and st ~= "Circle")
    UI.CH_Dot.Size = UDim2.fromOffset(th + 2, th + 2); UI.CH_Dot.BackgroundColor3 = col; UI.CH_DotStroke.Enabled = outline
    UI.CH_Circle.Visible = (st == "Circle" or st == "AngelStar"); UI.CH_Circle.Size = UDim2.fromOffset(sz * 2, sz * 2)
    UI.CH_CircleStroke.Color = col; UI.CH_CircleStroke.Thickness = th
    local showLines = (st == "Plus" or st == "Cross" or st == "T-Cross" or st == "Dynamic" or st == "DemonX" or st == "AngelStar")
    for i, l in ipairs(UI.CH_Lines) do
        l.Visible = showLines and not (st == "T-Cross" and i == 1); l.BackgroundColor3 = col; UI.CH_Outlines[i].Enabled = outline
    end
    if st == "Plus" or st == "T-Cross" or st == "Dynamic" or st == "AngelStar" then
        UI.CH_Lines[1].Rotation = 0; UI.CH_Lines[1].Size = UDim2.fromOffset(th, sz); UI.CH_Lines[1].Position = UDim2.new(0.5, 0, 0.5, -(gap + sz * 0.5))
        UI.CH_Lines[2].Rotation = 0; UI.CH_Lines[2].Size = UDim2.fromOffset(th, sz); UI.CH_Lines[2].Position = UDim2.new(0.5, 0, 0.5, (gap + sz * 0.5))
        UI.CH_Lines[3].Rotation = 0; UI.CH_Lines[3].Size = UDim2.fromOffset(sz, th); UI.CH_Lines[3].Position = UDim2.new(0.5, -(gap + sz * 0.5), 0.5, 0)
        UI.CH_Lines[4].Rotation = 0; UI.CH_Lines[4].Size = UDim2.fromOffset(sz, th); UI.CH_Lines[4].Position = UDim2.new(0.5, (gap + sz * 0.5), 0.5, 0)
    elseif st == "Cross" or st == "DemonX" then
        local off = (st == "DemonX") and 0 or ((gap + sz * 0.5) * 0.707)
        local len = (st == "DemonX") and (sz * 1.45) or sz
        UI.CH_Lines[1].Rotation = 45;  UI.CH_Lines[1].Size = UDim2.fromOffset(th, len); UI.CH_Lines[1].Position = UDim2.new(0.5, -off, 0.5, -off)
        UI.CH_Lines[2].Rotation = 45;  UI.CH_Lines[2].Size = UDim2.fromOffset(th, len); UI.CH_Lines[2].Position = UDim2.new(0.5, off, 0.5, off)
        UI.CH_Lines[3].Rotation = -45; UI.CH_Lines[3].Size = UDim2.fromOffset(th, len); UI.CH_Lines[3].Position = UDim2.new(0.5, off, 0.5, -off)
        UI.CH_Lines[4].Rotation = -45; UI.CH_Lines[4].Size = UDim2.fromOffset(th, len); UI.CH_Lines[4].Position = UDim2.new(0.5, -off, 0.5, off)
    end
end
local function unloadAll()
    if STATE.Unloaded then return end
    -- Persist user preferences before resetting runtime state.
    pcall(Utils.SaveConfig)
    -- V23: teardown is idempotent and restores client-side world changes.
    STATE.Fullbright = false
    STATE.ChristmasNight = false
    pcall(function()
        local lighting = Services.Lighting
        local saved = Caches.SavedLighting
        if saved then
            for _, key in ipairs({"GlobalShadows", "Brightness", "Ambient", "OutdoorAmbient", "FogEnd", "ClockTime"}) do
                if saved[key] ~= nil then lighting[key] = saved[key] end
            end
        end
    end)
    pcall(function()
        for _, child in ipairs(Services.Workspace:GetChildren()) do
            if child.Name == "PANPA_ChristmasSnow_Local" then child:Destroy() end
        end
    end)
    pcall(function()
        local cas = game:GetService("ContextActionService")
        for _, name in ipairs({"PANPA_INSERT_TOGGLE_V19", "PANPA_DELETE_UNLOAD_V23", "PANPA_MENU_INPUT_BLOCK_V18"}) do
            cas:UnbindAction(name)
        end
    end)
    STATE.Unloaded = true
    PANPA_INSTANCE.alive = false
    if type(PANPA_REGISTRY) == "table" and rawget(PANPA_REGISTRY, "__PROJECT_PANPA_ACTIVE") == PANPA_INSTANCE then
        PANPA_REGISTRY.__PROJECT_PANPA_ACTIVE = nil
    end
    pcall(function() game:GetService("ContextActionService"):UnbindAction("ProjectPANPA_SetupDelete") end)
    if activeSetupGui then
        local gui = activeSetupGui
        activeSetupGui = nil
        pcall(function() gui:Destroy() end)
    end
    STATE.Spinbot = false; STATE.HitboxAI = false; STATE.ShoulderSwapEnabled = false; STATE.AspectRatioEnabled = false
    STATE.GodMode = false; STATE.AntiRagdoll = false; STATE.CustomMaxHealthEnabled = false
    STATE.Fullbright = false; STATE.HitboxExpander = false; STATE.HeadHalo = false
    pcall(function() Services.RunService:UnbindFromRenderStep("Demon_AspectReset") end)
    pcall(function() Services.RunService:UnbindFromRenderStep("Demon_Cam") end)
    pcall(function() Services.RunService:UnbindFromRenderStep("Demon_AspectFinal") end)
    pcall(function() Services.RunService:UnbindFromRenderStep("Demon_MouseGate") end)
    pcall(function() Services.RunService:UnbindFromRenderStep("Demon_MouseUnlock") end)
    local curCam = Services.Workspace.CurrentCamera
    if curCam and math.abs(curCam.CFrame.YVector.Magnitude - 1) > 0.001 then
        local cf = curCam.CFrame
        curCam.CFrame = CFrame.fromMatrix(cf.Position, cf.XVector.Unit, cf.YVector.Unit)
    end
    PlayerMod.StepSpinbot(0)
    PlayerMod.RestoreHitboxAIRender()
    PlayerMod.SetFly(false)
    PlayerMod.SetNoclip(false)
    SkinMod.RestoreOriginal()
    ESP.RebuildHeadHalo()
    Combat.RestoreHitboxes()
    UI.ApplyMouseState(false)
    World.RestorePrompts()
    World.RestoreFoliage(nil)
    -- ApplyLightingSettings deliberately skipped: STATE.Unloaded prevents it.
    for veh in pairs(Caches.VehicleModels) do World.ApplyVehicleBulletPierce(veh, false) end
    for veh, hl in pairs(Caches.VehicleChams) do pcall(function() hl:Destroy() end); Caches.VehicleChams[veh] = nil end
    if LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            pcall(function()
                hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
                hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
                hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
                hum.RequiresNeck = true
                if Caches.DefaultMaxHealth then
                    hum.MaxHealth = Caches.DefaultMaxHealth
                    if hum.Health > Caches.DefaultMaxHealth then hum.Health = Caches.DefaultMaxHealth end
                end
            end)
        end
    end
    if Camera then Camera.FieldOfView = Caches.DefaultCameraFOV end
    for _, conn in ipairs(Caches.Connections) do pcall(function() conn:Disconnect() end) end
    table.clear(Caches.Connections)
    for plr in pairs(Caches.PlayerESP) do ESP.RemovePlayer(plr) end
    for plr, e in pairs(Caches.LockerVisuals) do
        pcall(function() e.Highlight:Destroy() end); pcall(function() e.Billboard:Destroy() end); Caches.LockerVisuals[plr] = nil
    end
    for inst in pairs(Caches.Camera) do World.RemoveMarker(Caches.Camera, inst) end
    for inst in pairs(Caches.Bag) do World.RemoveMarker(Caches.Bag, inst) end
    for inst in pairs(Caches.Loot) do World.RemoveMarker(Caches.Loot, inst) end
    if UI.ESPGui then pcall(function() UI.ESPGui:Destroy() end) end
    if UI.ScreenGui then pcall(function() UI.ScreenGui:Destroy() end) end
    -- Extra UI instances can be parented outside the main ScreenGui.
    pcall(function()
        if UI.ESPGui then UI.ESPGui:Destroy() end
        if UI.NoirRoot then UI.NoirRoot:Destroy() end
    end)
end
PANPA_INSTANCE.unload = unloadAll
requestFullUnload = unloadAll
local function startMainRuntime()
    if not License.session or not STATE.Unlocked then return end
    Utils.EnforceTierLimits()
    UI.Build()
    local sessionGeneration = License.generation
    task.spawn(function()
        while not STATE.Unloaded and License.session and License.generation == sessionGeneration do
            task.wait(300)
            if STATE.Unloaded or License.generation ~= sessionGeneration then break end
            local result = verifyLicense(License.session.key)
            if not result then
                removeSavedKey(); License.session = nil; STATE.Unlocked = false
                License.generation += 1
                unloadAll()
                break
            end
            License.session = result
            STATE.KeyTier = result.data.plan
            Utils.EnforceTierLimits()
        end
    end)
    World.ApplySilentBackgroundOptimization()
    local CurrentShoulderOffset = 0
    local FpsFrames, FpsAccum, SlowAccum, WorldAccum = 0, 0, 0, 0
    local function normalizeCameraCFrame(cam)
        if not cam then return end
        local cf = cam.CFrame
        if math.abs(cf.YVector.Magnitude - 1) > 0.001 then
            cam.CFrame = CFrame.fromMatrix(cf.Position, cf.XVector.Unit, cf.YVector.Unit)
        end
    end
    local function applyAspectRatio(cam)
        if not cam or not STATE.AspectRatioEnabled then return end
        if math.abs(STATE.AspectRatio - 1.0) <= 0.001 then return end
        local cf = cam.CFrame
        if math.abs(cf.YVector.Magnitude - 1) < 0.001 then
            cam.CFrame = cf * CFrame.new(0, 0, 0, 1, 0, 0, 0, STATE.AspectRatio, 0, 0, 0, 1)
        end
    end
    pcall(function() Services.RunService:UnbindFromRenderStep("Demon_AspectReset") end)
    Services.RunService:BindToRenderStep("Demon_AspectReset", Enum.RenderPriority.First.Value, function()
        if STATE.Unloaded then return end
        normalizeCameraCFrame(Services.Workspace.CurrentCamera)
    end)
    pcall(function() Services.RunService:UnbindFromRenderStep("Demon_Cam") end)
    Services.RunService:BindToRenderStep("Demon_Cam", Enum.RenderPriority.Last.Value, function(dt)
        if STATE.Unloaded then return end
        local cam = Services.Workspace.CurrentCamera
        if not cam then return end
        local targetOff = (STATE.ShoulderSwapEnabled and STATE.ShoulderSide == -1) and -STATE.ShoulderOffsetDist or 0
        local alpha = math.clamp(1 - math.exp(-STATE.ShoulderSmooth * math.clamp(dt, 0.001, 0.05)), 0.05, 1)
        CurrentShoulderOffset = CurrentShoulderOffset + (targetOff - CurrentShoulderOffset) * alpha
        if math.abs(CurrentShoulderOffset) > 0.01 then
            cam.CFrame = cam.CFrame * CFrame.new(CurrentShoulderOffset, math.abs(CurrentShoulderOffset) * 0.03, 0)
        end
    end)
    pcall(function() Services.RunService:UnbindFromRenderStep("Demon_AspectFinal") end)
    Services.RunService:BindToRenderStep("Demon_AspectFinal", Enum.RenderPriority.Last.Value + 500000, function()
        if STATE.Unloaded then return end
        applyAspectRatio(Services.Workspace.CurrentCamera)
    end)
    pcall(function() Services.RunService:UnbindFromRenderStep("Demon_MouseUnlock") end)
    Services.RunService:BindToRenderStep("Demon_MouseUnlock", Enum.RenderPriority.Last.Value + 10, function()
        if STATE.Unloaded then return end
        if STATE.MenuOpen then
            if UI.InputBlocker then UI.InputBlocker.Modal = true end
            pcall(function()
                if Services.UserInputService.MouseBehavior ~= Enum.MouseBehavior.Default then
                    Services.UserInputService.MouseBehavior = Enum.MouseBehavior.Default
                end
                if not Services.UserInputService.MouseIconEnabled then
                    Services.UserInputService.MouseIconEnabled = true
                end
            end)
        end
    end)
    Utils.Track(Services.RunService.Stepped:Connect(function()
        if STATE.Unloaded then return end
        if STATE.Noclip then
            for i = #Caches.NoclipParts, 1, -1 do
                local part = Caches.NoclipParts[i]
                if part and part.Parent then part.CanCollide = false else table.remove(Caches.NoclipParts, i) end
            end
        end
    end))
    Utils.Track(Services.RunService.Heartbeat:Connect(function(dt)
        if STATE.Unloaded then return end
        PlayerMod.StepSpinbot(dt)
        PlayerMod.StepFly(dt)
        PlayerMod.StepFastStrafe(dt)
        PlayerMod.StepHitboxAIHeartbeat(dt)
        if STATE.RainbowRing then ESP.UpdateRainbowRing(dt) end
        if STATE.HeadHalo then ESP.UpdateHeadHalo(dt) end
        Combat.CheckAutoReload()
        if STATE.GodMode or STATE.AntiRagdoll or STATE.CustomMaxHealthEnabled then
            PlayerMod.ApplyHealthLimits(LocalPlayer.Character)
        end
    end))
    local aimRenderName = "PanpaInstantAim_" .. tostring(LocalPlayer.UserId)
    pcall(function() Services.RunService:UnbindFromRenderStep(aimRenderName) end)
    Services.RunService:BindToRenderStep(aimRenderName, Enum.RenderPriority.Last.Value + 500001, function(dt)
        if STATE.Unloaded then
            pcall(function() Services.RunService:UnbindFromRenderStep(aimRenderName) end)
            return
        end
        Camera = Services.Workspace.CurrentCamera
        if Camera then Combat.StepAimbotAndTrigger(dt) end
    end)
    Utils.Track(Services.RunService.RenderStepped:Connect(function(dt)
        if STATE.Unloaded then return end
        PlayerMod.RestoreHitboxAIRender()
        Camera = Services.Workspace.CurrentCamera
        if not Camera then return end
        normalizeCameraCFrame(Camera)
        if STATE.CameraFOVEnabled then Camera.FieldOfView = STATE.CameraFOV end
        UI.MobileUiAccum = (UI.MobileUiAccum or 0) + dt
        if not Services.UserInputService.TouchEnabled or UI.MobileUiAccum >= 0.08 then
            UI.MobileUiAccum = 0
            local themeCol = Utils.GetThemeColor(0)
            if UI.HeaderAccentLine then UI.HeaderAccentLine.BackgroundTransparency = 1 end
            if UI.FpsAccentStripe then UI.FpsAccentStripe.BackgroundColor3 = themeCol end
            if UI.FpsLabel then
                UI.FpsLabel.TextColor3 = Color3.fromRGB(255,104,112)
            end
            if UI.BrandStripe then UI.BrandStripe.BackgroundColor3 = themeCol end
            if UI.FpsBadgeStroke then UI.FpsBadgeStroke.Color = Color3.fromRGB(174,48,60) end
            if UI.FpsHudAccent then UI.FpsHudAccent.TextColor3 = Color3.fromRGB(255,104,112) end
            UI.ActiveBadge.TextColor3 = themeCol
            UI.NavIndicator.BackgroundColor3 = themeCol; UI.ContentScroll.ScrollBarImageColor3 = themeCol; UI.FOVStroke.Color = themeCol
            UI.UpdateCrosshair(themeCol, dt)
            UI.UpdateSquareWaveBars(dt)
            for _, nb in ipairs(UI.NavButtons) do
                local isSel = (nb.Index == UI.SelectedCatIndex)
                nb.Btn.TextColor3 = isSel and CONFIG.Theme.TextMain or CONFIG.Theme.TextDim
                nb.Btn.BackgroundColor3 = isSel and CONFIG.Theme.BgCard or CONFIG.Theme.BgSidebar
            end
        end
        FpsFrames += 1; FpsAccum += dt
        if FpsAccum >= 0.45 then
            UI.FpsLabel.Text = tostring(math.floor((FpsFrames / FpsAccum) + 0.5))
            FpsFrames, FpsAccum = 0, 0
        end
        SlowAccum += dt
        if SlowAccum >= 0.45 then
            SlowAccum = 0
            local myRole, myRoleCol = PlayerMod.GetRole(LocalPlayer)
            UI.StatusLabel.Text = Utils.T("RolePrefix") .. myRole; UI.StatusLabel.TextColor3 = myRoleCol
            Combat.StepHitboxExpander()
            if STATE.HideGameCrosshair and not STATE.MenuOpen then
                pcall(function() Services.UserInputService.MouseIconEnabled = false end)
                for obj in pairs(Caches.GameCrosshairs) do
                    if obj and obj.Parent then if obj.Visible then obj.Visible = false end else Caches.GameCrosshairs[obj] = nil end
                end
            end
            if STATE.NoRecoil or STATE.NoSpread or STATE.InstantReload or STATE.RapidFire or STATE.FullAuto then
                Combat.ApplyWeaponModsAsync(false)
            end
        end
        UI.FOVCircle.Visible = (STATE.Aimbot and not STATE.RageMode) and STATE.ShowFOV
        if UI.FOVCircle.Visible then UI.FOVCircle.Size = UDim2.fromOffset(STATE.AimbotFOV * 2 * (UI.MobileFOVScale or 1), STATE.AimbotFOV * 2 * (UI.MobileFOVScale or 1)) end
        applyAspectRatio(Camera)
        local camPos, now = Camera.CFrame.Position, os.clock()
        ESP.StepPlayers(camPos, now, themeCol)
        WorldAccum += dt
        if WorldAccum >= 0.25 then
            WorldAccum = 0
            World.StepMarkers(camPos, now)
        end
    end))
    local uis = Services.UserInputService
    Utils.Track(uis.InputChanged:Connect(function(input)
        if UI.ActiveDraggingSlider and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            UI.ActiveDraggingSlider.Apply(input.Position.X)
        end
    end))
    Utils.Track(uis.InputEnded:Connect(function(input)
        if UI.ActiveDraggingSlider and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
            UI.ActiveDraggingSlider = nil; Utils.SaveConfig()
        end
    end))
    Utils.Track(uis.InputBegan:Connect(function(input, gameProcessed)
        if STATE.Unloaded then return end
        if input.KeyCode == CONFIG.Keys.Toggle then return end
        if uis:GetFocusedTextBox() then return end
        if input.KeyCode == CONFIG.Keys.Unload then unloadAll(); return end
        if gameProcessed or STATE.MenuOpen then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 and STATE.CtrlClickTP
            and (uis:IsKeyDown(Enum.KeyCode.LeftControl) or uis:IsKeyDown(Enum.KeyCode.RightControl)) then
            local char = LocalPlayer.Character
            if char and Mouse and Mouse.Hit then
                pcall(function() char:PivotTo(CFrame.new(Mouse.Hit.Position + Vector3.new(0, 3.2, 0))) end)
            end
        elseif input.KeyCode == Enum.KeyCode.R and STATE.InstantReload then
            local char = LocalPlayer.Character
            local tool = char and char:FindFirstChildOfClass("Tool")
            if tool then Combat.PatchTool(tool) end
            task.defer(Combat.SpeedUpReloadAnimations)
        elseif input.KeyCode == CONFIG.Keys.Noclip then
            PlayerMod.SetNoclip(not STATE.Noclip)
            for _, fn in ipairs(UI.UIRefreshCallbacks) do fn() end
            Utils.ShowToast("Noclip: " .. (STATE.Noclip and "ON" or "OFF"), STATE.Noclip and CONFIG.Theme.Success or CONFIG.Theme.Danger)
        elseif input.KeyCode == CONFIG.Keys.Fly then
            PlayerMod.SetFly(not STATE.Fly)
            for _, fn in ipairs(UI.UIRefreshCallbacks) do fn() end
            Utils.ShowToast("Fly: " .. (STATE.Fly and "ON" or "OFF"), STATE.Fly and CONFIG.Theme.Success or CONFIG.Theme.Danger)
        elseif input.KeyCode == CONFIG.Keys.ShoulderSwap and STATE.ShoulderSwapEnabled then
            STATE.ShoulderSide = -STATE.ShoulderSide
            Utils.ShowToast("Shoulder: " .. ((STATE.ShoulderSide == -1) and "LEFT" or "RIGHT"), CONFIG.Theme.Accent)
        end
    end))
    Utils.Track(LocalPlayer.Idled:Connect(function()
        if not STATE.Unloaded and STATE.AntiAFK and Services.VirtualUser then
            pcall(function() Services.VirtualUser:CaptureController(); Services.VirtualUser:ClickButton2(Vector2.new()) end)
        end
    end))
    Utils.Track(Services.ProximityPromptService.PromptShown:Connect(function(prompt)
        if STATE.Unloaded then return end
        if not STATE.FastLoot or (STATE.FastLootExcludeRevive and World.IsReviveOrPlayerPrompt(prompt)) then
            if Caches.PromptBackup[prompt] ~= nil then
                local orig = Caches.PromptBackup[prompt]
                pcall(function() prompt.HoldDuration = orig.Hold; prompt.MaxActivationDistance = orig.Dist; prompt.RequiresLineOfSight = orig.LOS end)
                Caches.PromptBackup[prompt] = nil
            end
            return
        end
        if Caches.PromptBackup[prompt] == nil then
            Caches.PromptBackup[prompt] = { Hold = prompt.HoldDuration, Dist = prompt.MaxActivationDistance, LOS = prompt.RequiresLineOfSight }
        end
        local orig = Caches.PromptBackup[prompt]
        pcall(function()
            if STATE.FastLootMode == "Instant" then
                prompt.HoldDuration = 0
            else
                prompt.HoldDuration = math.clamp(orig.Hold * 0.4, STATE.FastLootHold, math.max(orig.Hold, STATE.FastLootHold))
            end
        end)
    end))
    Utils.Track(Services.ProximityPromptService.PromptButtonHoldBegan:Connect(function(prompt)
        if STATE.Unloaded or not STATE.FastLoot or STATE.FastLootMode ~= "Instant" then return end
        if STATE.FastLootExcludeRevive and World.IsReviveOrPlayerPrompt(prompt) then return end
        if typeof(fireproximityprompt) == "function" then
            task.defer(function() pcall(fireproximityprompt, prompt) end)
        end
    end))
    local function bindPlayer(plr)
        if plr == LocalPlayer then return end
        PlayerMod.CheckFriendAsync(plr); ESP.CreatePlayer(plr)
        Utils.Track(plr.CharacterAdded:Connect(function()
            World.RefreshCharacterSet(); ESP.ClearChams(plr); Caches.Loadout[plr] = nil; Caches.Cash[plr] = nil
        end))
        Utils.Track(plr.CharacterRemoving:Connect(function()
            ESP.ClearChams(plr); ESP.UpdateLocker(plr, nil, nil, false); World.RefreshCharacterSet()
        end))
    end
    for _, plr in ipairs(Services.Players:GetPlayers()) do bindPlayer(plr) end
    Utils.Track(Services.Players.PlayerAdded:Connect(bindPlayer))
    Utils.Track(Services.Players.PlayerRemoving:Connect(function(plr)
        ESP.RemovePlayer(plr); ESP.UpdateLocker(plr, nil, nil, false)
    end))
    local function bindLocalCharacter(char)
        if not char then return end
        Caches.DefaultMaxHealth = nil
        table.clear(Caches.NoclipBackup)
        World.RefreshCharacterSet(); PlayerMod.RebuildNoclipParts(); ESP.RebuildRainbowRing(); ESP.RebuildHeadHalo()
        local hum = char:WaitForChild("Humanoid", 5)
        if hum then
            Caches.DefaultMaxHealth = math.max(hum.MaxHealth, 100)
            PlayerMod.ApplyHealthLimits(char)
        end
        if STATE.SkinPreset ~= "Off" then
            task.delay(0.25, function() if not STATE.Unloaded then SkinMod.Apply(STATE.SkinPreset) end end)
        end
        Utils.Track(char.DescendantAdded:Connect(function(d)
            if STATE.Unloaded then return end
            if STATE.Noclip and d:IsA("BasePart") then
                table.insert(Caches.NoclipParts, d)
                if Caches.NoclipBackup[d] == nil then Caches.NoclipBackup[d] = d.CanCollide end
            end
            if d:IsA("Tool") and (STATE.NoRecoil or STATE.NoSpread or STATE.InstantReload or STATE.RapidFire or STATE.FullAuto) then
                Combat.PatchTool(d); Combat.ApplyWeaponModsAsync(false)
            end
        end))
        if STATE.Noclip then PlayerMod.SetNoclip(true) end
        if STATE.Fly then PlayerMod.SetFly(true) end
    end
    Utils.Track(LocalPlayer.CharacterAdded:Connect(bindLocalCharacter))
    Utils.Track(Services.Workspace.DescendantAdded:Connect(function(inst)
        if STATE.Unloaded then return end
        if STATE.NoBush or STATE.NoTree then
            if inst:IsA("BasePart") or inst:IsA("Decal") or inst:IsA("Texture") or inst:IsA("SurfaceAppearance") then
                World.ApplyFoliageToInstance(inst)
            end
        end
        if not (inst:IsA("Model") or inst:IsA("VehicleSeat")) then return end
        if inst:IsDescendantOf(Services.Players) then return end
        task.defer(function()
            task.wait(0.2)
            if not STATE.Unloaded and inst and inst.Parent then
                if inst:IsA("VehicleSeat") then
                    local veh = World.FindVehicleRoot(inst)
                    if veh then World.RegisterVehicle(veh); World.RefreshVehicleChams() end
                else
                    World.TryIndex(inst)
                end
            end
        end)
    end))
    local pg = LocalPlayer:FindFirstChild("PlayerGui")
    if pg then
        for _, d in ipairs(pg:GetDescendants()) do
            if d:IsA("GuiObject") and Utils.MatchKeyword(d.Name, { "crosshair", "reticle", "aimcursor" }) then Caches.GameCrosshairs[d] = true end
        end
        Utils.Track(pg.DescendantAdded:Connect(function(d)
            if d:IsA("GuiObject") and Utils.MatchKeyword(d.Name, { "crosshair", "reticle", "aimcursor" }) then Caches.GameCrosshairs[d] = true end
        end))
    end
    Combat.InstallMetaHooks()
    Utils.BuildItemRegistryAsync()
    if STATE.NoRecoil or STATE.NoSpread or STATE.InstantReload or STATE.RapidFire or STATE.FullAuto then Combat.ApplyWeaponModsAsync(true) end
    if STATE.NoBush or STATE.NoTree then World.RefreshFoliageAsync() end
    if STATE.Fullbright then World.ApplyLightingSettings() end
    if LocalPlayer.Character then bindLocalCharacter(LocalPlayer.Character) end
    local function panpaDashboard(root)
        if not root then return end
        for _, obj in ipairs(root:GetDescendants()) do
            if obj:IsA("GuiObject") then
                obj.BorderSizePixel = 0
                if obj.BackgroundTransparency < 0.96 then
                    obj.BackgroundTransparency = 0
                    if obj:IsA("TextButton") or obj:IsA("ImageButton") then
                        local c = obj:FindFirstChildOfClass("UICorner") or Instance.new("UICorner", obj)
                        c.CornerRadius = UDim.new(0, 10)
                    elseif obj:IsA("Frame") then
                        local c = obj:FindFirstChildOfClass("UICorner") or Instance.new("UICorner", obj)
                        c.CornerRadius = UDim.new(0, 13)
                    end
                end
                for _, ch in ipairs(obj:GetChildren()) do
                    if ch:IsA("UIGradient") and (ch.Name == "DemonGlassGradient" or ch.Name == "PANPA_PearlGradient") then
                        ch:Destroy()
                    elseif ch:IsA("UIStroke") and (ch.Name == "PANPA_GlassStroke" or ch.Name == "DemonGlassStroke") then
                        ch.Color = CONFIG.Theme.Border
                        ch.Transparency = 0.5
                        ch.Thickness = 1
                    end
                end
                if obj:IsA("TextButton") and obj.BackgroundTransparency < 0.96 and obj.BackgroundColor3 == CONFIG.Theme.Accent then
                    local gold = obj:FindFirstChild("PANPA_GoldButton") or Instance.new("UIGradient")
                    gold.Name = "PANPA_GoldButton"; gold.Rotation = 12
                    gold.Color = ColorSequence.new(Color3.fromRGB(255, 244, 142), Color3.fromRGB(245, 158, 44))
                    gold.Parent = obj
                    obj.TextColor3 = Color3.fromRGB(24, 19, 9)
                end
                if obj:IsA("TextButton") or obj:IsA("ImageButton") then obj.AutoButtonColor = false end
            end
        end
    end
    UI.PanpaRefreshGlass = panpaDashboard
    local oldRenderContent = UI.RenderContent
    UI.RenderContent = function(...)
        local result = oldRenderContent(...)
        task.defer(function() if not STATE.Unloaded then panpaDashboard(UI.MainWindow) end end)
        return result
    end
    UI.RenderNavAndSubTabs(); UI.RenderContent()
    panpaDashboard(UI.MainWindow)
    ESP.RebuildRainbowRing(); ESP.RebuildHeadHalo(); World.InitialScan()
    World.RefreshVehicleChams()
    UI.Wrapper.Visible = true; UI.WindowScale.Scale = (UI.MobileBaseScale or 1) * 0.92; UI.ApplyMouseState(true)
    UI.PlayTween(UI.WindowScale, 0.22, { Scale = UI.MobileBaseScale or 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    Utils.ShowToast(Utils.T("LoadedMsg"), CONFIG.Theme.Accent)
end

local function BuildPanpaGold()
    if STATE.Unloaded or not UI.ScreenGui then return end
    if UI.NoirRoot then UI.NoirRoot:Destroy() end
    local Tween=Services.TweenService
    local UIS=Services.UserInputService
    local function create(t,p,props)
        local x=Instance.new(t)
        for k,v in pairs(props or {}) do x[k]=v end
        -- Foreground controls must render above decorative glow/particles (Z=31/32).
        if x:IsA("GuiObject") and (not props or props.ZIndex==nil) then x.ZIndex=40 end
        x.Parent=p
        return x
    end
    local function corner(p,r) return create("UICorner",p,{CornerRadius=UDim.new(0,r)}) end
    local function grad(p,c1,c2,angle)
        return create("UIGradient",p,{Color=ColorSequence.new(c1,c2),Rotation=angle or 45})
    end
    local function tween(p,props,d)
        Tween:Create(p,TweenInfo.new(d or .22,Enum.EasingStyle.Cubic,Enum.EasingDirection.InOut),props):Play()
    end
    local colors={
        bg=Color3.fromRGB(17,13,13),top=Color3.fromRGB(34,15,20),
        panel=Color3.fromRGB(32,22,27),panel2=Color3.fromRGB(34,22,27),
        accent=Color3.fromRGB(244,69,78),accent2=Color3.fromRGB(153,37,48),
        text=Color3.fromRGB(255,248,247),dim=Color3.fromRGB(198,171,172),
        line=Color3.fromRGB(121,75,80)
    }
    local function text(p,t,x,y,w,h,sz,bold,color)
        return create("TextLabel",p,{
            BackgroundTransparency=1,Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),
            Text=t,TextColor3=color or colors.text,TextSize=sz or 14,
            Font=bold and Enum.Font.GothamBold or Enum.Font.GothamMedium,
            TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center
        })
    end
    -- A single owner controls the visible interface; themes never create a second ScreenGui.
    STATE.PanpaTheme="Liquid" -- single skin: no secondary theme
    local root=create("Frame",UI.ScreenGui,{
        Name="PROJECT_PANPA_FIGMA_REBUILD",AnchorPoint=Vector2.new(.5,.5),
        Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(1050,710),
        BackgroundColor3=colors.bg,BackgroundTransparency=0,BorderSizePixel=0,ClipsDescendants=true,ZIndex=30
    })
    UI.NoirRoot=root
    -- Remove the previous dashboard from rendering immediately; it must never show through glass.
    if UI.Wrapper then UI.Wrapper.Visible=false end
    corner(root,28)
    local rootGradient=grad(root,Color3.fromRGB(32,15,21),Color3.fromRGB(15,15,19),145)
    -- Capture empty-space clicks while the menu is open, without blocking controls.
    local menuClickShield=create("TextButton",root,{
        Name="MenuClickShield",Size=UDim2.fromScale(1,1),
        BackgroundTransparency=1,Text="",AutoButtonColor=false,
        Active=true,Modal=true,ZIndex=33
    })

    -- No free-floating corner frames: all highlights live in the root gradient.
    -- This avoids the square overhang at the top-left and top-right corners.
    -- Dense but lightweight UI snowfall, entirely clipped by the main window.
    local particles={}
    local random=Random.new(20261212)
    local snowStarted=os.clock()
    for i=1,34 do
        local d=random:NextInteger(4,7)
        local flake=create("Frame",root,{
            Name="Snowflake"..i,Size=UDim2.fromOffset(d,d),
            Position=UDim2.fromOffset(random:NextInteger(10,1040),random:NextInteger(95,705)),
            BackgroundColor3=Color3.fromRGB(255,248,248),
            BackgroundTransparency=random:NextNumber(.10,.38),
            BorderSizePixel=0,ZIndex=980,Active=false
        })
        corner(flake,d)
        pcall(function() flake.Interactable=false end)
        particles[#particles+1]={dot=flake,phase=random:NextNumber(0,6.28),
            alpha=flake.BackgroundTransparency,x=random:NextInteger(0,1050),
            y=random:NextInteger(0,710),speed=random:NextNumber(27,54),
            sway=random:NextNumber(5,20)}
    end
    -- Snow animation has its own lightweight connection, so errors elsewhere
    -- in the dashboard refresh cannot freeze the snow.
    local snowTime=0
    local snowTick=Services.RunService.Heartbeat:Connect(function(dt)
        if STATE.Unloaded or not root.Parent then return end
        if not root.Visible then return end
        snowTime=snowTime+math.min(dt,.08)
        for _,p in ipairs(particles) do
            local yy=(p.y+snowTime*p.speed)%755-25
            p.dot.Position=UDim2.fromOffset(
                p.x+math.sin(snowTime*.8+p.phase)*p.sway, yy)
        end
    end)
    root.Destroying:Connect(function() snowTick:Disconnect() end)
    local scale=create("UIScale",root,{Scale=1})
    local function fittedScale()
        local cam=workspace.CurrentCamera
        if not cam then return 1 end
        return math.min(.91,(cam.ViewportSize.X-28)/1050,(cam.ViewportSize.Y-28)/710)
    end
    scale.Scale=fittedScale()
    local top=create("Frame",root,{
        BackgroundColor3=Color3.fromRGB(61,30,35),BackgroundTransparency=1,BorderSizePixel=0,
        Position=UDim2.fromOffset(0,0),Size=UDim2.fromOffset(1050,95)
    })
    -- The header is transparent: one continuous rounded root surface.
    local topGradient={Color=ColorSequence.new(Color3.fromRGB(65,36,40),Color3.fromRGB(49,31,35))}
    -- Christmas-red category header with clipped rounded corners.
    top.ClipsDescendants=true
    -- White paw: five rounded vector shapes instead of an emoji font glyph.
    local paw=create("Frame",top,{Position=UDim2.fromOffset(29,26),
        Size=UDim2.fromOffset(45,44),BackgroundTransparency=1})
    for _,spec in ipairs({{11,19,24,21},{1,9,9,12},{12,0,9,12},{25,1,9,12},{36,11,9,12}}) do
        local shape=create("Frame",paw,{Position=UDim2.fromOffset(spec[1],spec[2]),
            Size=UDim2.fromOffset(spec[3],spec[4]),BackgroundColor3=colors.text,BorderSizePixel=0})
        corner(shape,12)
    end
    local function addSantaHat(parent,x,y,sz,z)
        local level=z or 45
        local red=Color3.fromRGB(204,31,44)
        local white=Color3.fromRGB(255,250,246)
        -- All cap pieces share a single rotated container so the silhouette stays aligned.
        local group=create("Frame",parent,{Name="ChristmasHat",Position=UDim2.fromOffset(x+sz*.04,y-sz*.08),
            Size=UDim2.fromOffset(sz,sz*.65),BackgroundTransparency=1,ZIndex=level,Rotation=-16})
        local body=create("Frame",group,{Name="HatBody",Position=UDim2.fromScale(.18,.24),
            Size=UDim2.fromScale(.65,.53),BackgroundColor3=red,BorderSizePixel=0,ZIndex=level})
        corner(body,sz*.18)
        local tip=create("Frame",group,{Name="FoldedTip",Position=UDim2.fromScale(.57,.09),
            Size=UDim2.fromScale(.32,.34),BackgroundColor3=red,BorderSizePixel=0,ZIndex=level,Rotation=34})
        corner(tip,sz*.13)
        local trim=create("Frame",group,{Name="WhiteTrim",Position=UDim2.fromScale(.12,.68),
            Size=UDim2.fromScale(.75,.22),BackgroundColor3=white,BorderSizePixel=0,ZIndex=level+1})
        corner(trim,sz*.12)
        local pom=create("Frame",group,{Name="Pompom",Position=UDim2.fromScale(.80,-.03),
            Size=UDim2.fromScale(.22,.34),BackgroundColor3=white,BorderSizePixel=0,ZIndex=level+2})
        corner(pom,sz*.18)
    end
    addSantaHat(paw,0,-4,32,45)
    text(top,"PROJECT PANPA",88,21,240,49,25,false)
    local search=create("TextBox",top,{
        Position=UDim2.fromOffset(325,22),Size=UDim2.fromOffset(200,52),
        BackgroundColor3=Color3.fromRGB(63,43,47),BorderSizePixel=0,
        Text="",PlaceholderText="Search...",PlaceholderColor3=Color3.fromRGB(203,183,182),
        TextXAlignment=Enum.TextXAlignment.Center,
        TextColor3=colors.text,TextSize=19,Font=Enum.Font.GothamMedium,ClearTextOnFocus=false
    })
    corner(search,20)
    local searchIcon=create("ImageLabel",top,{
        BackgroundTransparency=1,Position=UDim2.fromOffset(338,37),
        Size=UDim2.fromOffset(22,22),Image="rbxassetid://6031154871",
        ImageColor3=Color3.fromRGB(244,221,218),ImageTransparency=.30
    })
    local nav=create("Frame",top,{
        Position=UDim2.fromOffset(546,18),Size=UDim2.fromOffset(475,62),
        BackgroundTransparency=1
    })
    local clickSound=create("Sound",root,{Name="PanpaClick",SoundId="rbxassetid://12221967",Volume=.24})
    local typeSound=create("Sound",root,{Name="PanpaTyping",SoundId="rbxassetid://12221967",Volume=.09,PlaybackSpeed=1.65})
    local lastType=0
    local function play(sound)
        if not root.Visible then return end
        sound.TimePosition=0
        sound:Play()
    end
    local pawCursor=create("Frame",UI.ScreenGui,{
        Name="PawCursor",BackgroundTransparency=1,Size=UDim2.fromOffset(29,29),
        Visible=false,ZIndex=1500,Active=false
    })
    for _,v in ipairs({{8,13,14,13},{1,8,6,8},{8,1,6,8},{16,1,6,8},{23,8,6,8}}) do
        local f=create("Frame",pawCursor,{
            Position=UDim2.fromOffset(v[1],v[2]),Size=UDim2.fromOffset(v[3],v[4]),
            BackgroundColor3=Color3.fromRGB(255,247,244),BorderSizePixel=0,ZIndex=1501
        })
        corner(f,12)
        create("UIStroke",f,{Color=Color3.fromRGB(107,27,34),Thickness=1.1})
    end
    -- Decorative paw follows the true mouse hotspot without intercepting input.
    pawCursor.Active=false
    pcall(function() pawCursor.Interactable=false end)
    for _,cursorPart in ipairs(pawCursor:GetDescendants()) do
        if cursorPart:IsA("GuiObject") then
            cursorPart.Active=false
            pcall(function() cursorPart.Interactable=false end)
        end
    end
    pawCursor.Visible=false
    local trails={}
    local savedMouseIcon=UIS.MouseIconEnabled
    local lastTrail=0
    local lastCursorPosition=nil
    local crumb=text(root,"PROJECT PANPA  →  AIM",25,102,610,34,16,false,colors.dim)
    local titleL=text(root,"Silent Aim",26,137,460,32,19,false)
    local titleR=text(root,"Silent Aim Filters",540,137,480,32,19,false)
    local left=create("ScrollingFrame",root,{
        Position=UDim2.fromOffset(24,180),Size=UDim2.fromOffset(474,506),
        BackgroundColor3=colors.panel,BorderSizePixel=0,ScrollBarThickness=0,
        ScrollingEnabled=false,CanvasSize=UDim2.fromOffset(0,0),ClipsDescendants=true
    })
    corner(left,38)
    left.BackgroundTransparency=1
    -- Inner panel remains transparent to keep one continuous dark background.
    create("UIStroke",left,{Color=Color3.fromRGB(150,55,64),Thickness=1,Transparency=.76})
    local right=create("ScrollingFrame",root,{
        Position=UDim2.fromOffset(523,180),Size=UDim2.fromOffset(502,506),
        BackgroundColor3=colors.panel2,BorderSizePixel=0,ScrollBarThickness=0,
        ScrollingEnabled=false,CanvasSize=UDim2.fromOffset(0,0),ClipsDescendants=true
    })
    corner(right,38)
    right.BackgroundTransparency=1
    -- No gradient on the transparent right scroll region.
    create("UIStroke",right,{Color=Color3.fromRGB(150,55,64),Thickness=1,Transparency=.76})
    -- One uniform charcoal surface, with only subtle red illumination at the top.
    root.BackgroundColor3=Color3.fromRGB(65,40,44)
    root.BackgroundTransparency=0
    rootGradient.Color=ColorSequence.new({
        ColorSequenceKeypoint.new(0,Color3.fromRGB(96,47,54)),
        ColorSequenceKeypoint.new(.34,Color3.fromRGB(75,45,49)),
        ColorSequenceKeypoint.new(1,Color3.fromRGB(54,40,43))})
    top.BackgroundTransparency=1
    for _,panel in ipairs({left,right}) do
        panel.BackgroundTransparency=1
        panel.BackgroundColor3=Color3.fromRGB(20,12,13)
        local g=panel:FindFirstChildOfClass("UIGradient")
        if g then g:Destroy() end
        local st=panel:FindFirstChildOfClass("UIStroke")
        if st then st:Destroy() end
    end
    root.ClipsDescendants=true
    top.ClipsDescendants=true
    -- No extra overlay frames: avoids rectangular seams and corner leakage.
    -- Bottom-left account and license status. Expiry is taken only from verified server data.
    local profile=create("Frame",root,{
        Name="LicenseProfile",Position=UDim2.fromOffset(43,622),
        Size=UDim2.fromOffset(432,62),BackgroundColor3=Color3.fromRGB(47,30,34),
        BackgroundTransparency=.36,BorderSizePixel=0,ZIndex=45
    })
    corner(profile,17)
    create("UIStroke",profile,{Color=Color3.fromRGB(144,65,75),Thickness=1,Transparency=.35})
    local avatar=create("ImageLabel",profile,{
        Name="RobloxAvatar",Position=UDim2.fromOffset(9,8),Size=UDim2.fromOffset(46,46),
        BackgroundColor3=Color3.fromRGB(76,40,47),BorderSizePixel=0,
        Image="",ZIndex=46
    })
    corner(avatar,23)
    local userName=text(profile,"@"..tostring(LocalPlayer.Name),65,6,345,24,15,true,colors.text)
    userName.ZIndex=46
    local countdown=text(profile,"",65,29,350,24,12,false,colors.dim)
    countdown.ZIndex=46
    local okAvatar,avatarUrl=pcall(function()
        return Services.Players:GetUserThumbnailAsync(LocalPlayer.UserId,
            Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size150x150)
    end)
    if okAvatar and type(avatarUrl)=="string" then avatar.Image=avatarUrl end
    local function licenseRemaining()
        local session=License and License.session
        local data=session and session.data
        if not data then return "Lisans: doğrulanmadı" end
        if data.lifetime==true then return "Lisans: Lifetime" end
        if type(data.expires_at)~="string" then return "Lisans: süre bilgisi yok" end
        local ok,dt=pcall(function() return DateTime.fromIsoDate(data.expires_at) end)
        if not ok or not dt then return "Lisans: tarih okunamadı" end
        local seconds=math.max(0,math.floor(dt.UnixTimestamp-os.time()))
        local days=math.floor(seconds/86400)
        local hours=math.floor(seconds%86400/3600)
        local mins=math.floor(seconds%3600/60)
        local secs=seconds%60
        return string.format("Kalan: %dg %02ds %02dd %02dsn",days,hours,mins,secs)
    end
    countdown.Text=licenseRemaining()
    local holidayFooter=create("Frame",UI.ScreenGui,{
        Name="PANPA_ChristmasLicenseFooter",AnchorPoint=Vector2.new(.5,1),
        Position=UDim2.new(.5,0,1,-22),Size=UDim2.fromOffset(465,58),
        BackgroundColor3=Color3.fromRGB(43,19,25),BorderSizePixel=0,ZIndex=1200
    })
    corner(holidayFooter,17)
    create("UIStroke",holidayFooter,{Color=Color3.fromRGB(185,56,67),Thickness=1.5})
    grad(holidayFooter,Color3.fromRGB(74,26,35),Color3.fromRGB(31,20,27),0)
    local footerTitle=text(holidayFooter,"PROJECT PANPA  •  CHRISTMAS",18,5,440,23,13,true)
    footerTitle.ZIndex=1201
    local footerInfo=text(holidayFooter,"",18,27,440,23,13,false,colors.dim)
    footerInfo.ZIndex=1201
    local function refreshFooter()
        local tier=tostring(STATE.KeyTier or "BASIC"):upper()
        if tier~="BASIC" and tier~="PRO" and tier~="GOD" then tier="BASIC" end
        footerInfo.Text="PLAN: "..tier.."    •    "..licenseRemaining()
    end
    refreshFooter()
    root.Destroying:Connect(function() if holidayFooter.Parent then holidayFooter:Destroy() end end)
    local pages={
        {name="Aim",icon="rbxassetid://6031225819",tabs={
            {"Silent",{"Silent Aim",{{"Aimbot","Aimbot"},{"Sticky lock","AimbotSticky"},{"Aim FOV radius","AimbotFOV",10,700,5},{"Show FOV circle","ShowFOV"}}},{"Silent Aim Filters",{{"Wall check","WallCheck"},{"Skip teammates","SkipTeammates"},{"Skip downed","SkipDowned"},{"Auto whitelist friends","AutoWhitelistFriends"}}}},
            {"Assist",{"Human Aim",{{"Velocity prediction","AimbotPrediction"},{"Auto ping prediction","AutoPingPrediction"},{"Triggerbot","Triggerbot"}}},{"Regular Aim",{{"Sticky lock","AimbotSticky"},{"Wall check","WallCheck"},{"Show FOV circle","ShowFOV"}}}},
            {"Tools",{"Advanced Aim",{{"Rage mode","RageMode"},{"Rage auto fire","RageAutoFire"}}},{"Target Options",{{"Skip teammates","SkipTeammates"},{"Skip downed","SkipDowned"}}}}
        }},
        {name="Weapons",icon="rbxassetid://6034818372",tabs={
            {"Fire",{"Fire Control",{{"Silent aim","SilentAim"},{"No recoil","NoRecoil"},{"No spread","NoSpread"}}},{"Fire Modes",{{"Rapid fire","RapidFire"},{"Full auto","FullAuto"}}}},
            {"Reload",{"Reload",{{"Instant reload","InstantReload"},{"Auto reload","AutoReload"}}},{"Other",{{"Rapid fire","RapidFire"},{"Full auto","FullAuto"}}}},
            {"Effects",{"Bullet Effects",{{"Bullet tracer","BulletTracer"},{"Hit sound","HitSoundEnabled"}}},{"Other",{{"Bullet through cars","BulletThroughCars"}}}}
        }},
        {name="Visuals",icon="rbxassetid://6031075938",tabs={
            {"Players",{"Player ESP",{{"Player ESP","PlayerESP"},{"Skeleton ESP","SkeletonESP"},{"Chams","ChamsEnabled"}}},{"Filters",{{"Through walls","ChamsThroughWalls"},{"Locker ESP","LockerESP"},{"Show role","ShowRole"}}}},
            {"World",{"World ESP",{{"Camera ESP","CameraESP"},{"Bag ESP","BagESP"},{"Loot ESP","LootESP"}}},{"World Effects",{{"Vehicle Chams","VehicleChamsEnabled"},{"Fullbright","Fullbright"}}}},
            {"HUD",{"Overlay",{{"Crosshair","CrosshairEnabled"},{"Snaplines","Snaplines"},{"Offscreen arrows","OffscreenArrows"}}},{"Camera",{{"Shoulder swap","ShoulderSwapEnabled"},{"Custom camera FOV","CameraFOVEnabled"}}}}
        }},
        {name="Movement",icon="rbxassetid://6031265976",tabs={
            {"Player",{"Movement",{{"Fly","Fly"},{"Fly speed","FlySpeed",20,140,5},{"Fast strafe","FastStrafe"},{"Strafe speed","StrafeSpeed",6,60,1}}},{"Character",{{"Noclip","Noclip"},{"Anti ragdoll","AntiRagdoll"},{"Spinbot","Spinbot"}}}},
            {"World",{"Visibility",{{"Hide bushes","NoBush"},{"Hide trees","NoTree"},{"Hide doors","NoDoorVisual"}}},{"Interaction",{{"Fast loot","FastLoot"},{"Anti AFK","AntiAFK"}}}}
        }},
        {name="Settings",icon="rbxassetid://6031280882",tabs={
            {"Interface",{"Interface",{{"Night mode","ChristmasNight"},{"Head halo","HeadHalo"},{"Crosshair","CrosshairEnabled"}}},{"Display",{{"Show role","ShowRole"},{"Offscreen arrows","OffscreenArrows"},{"Snaplines","Snaplines"}}}},
            {"System",{"System",{{"Auto whitelist friends","AutoWhitelistFriends"},{"Auto reexecute","AutoReexecute"}}},{"Camera",{{"Shoulder swap","ShoulderSwapEnabled"},{"Custom camera FOV","CameraFOVEnabled"}}}},
        }}
    }
    -- A setting belongs to one tab per category; remove duplicated controls.
    for _,page in ipairs(pages) do
        local used={}
        for _,tab in ipairs(page.tabs) do
            for side=2,3 do
                local filtered={}
                for _,setting in ipairs(tab[side][2]) do
                    if not used[setting[2]] then
                        used[setting[2]]=true
                        filtered[#filtered+1]=setting
                    end
                end
                tab[side][2]=filtered
            end
        end
    end
    -- Opening-screen STATE.Language is the only language selector.
    -- Map both page labels and setting names; no second language button.
    local translations={
        TR={
            ["Liquid Glass (main)"]="Liquid Glass (ana tema)",
            Aim="Nişan",Weapons="Silahlar",Visuals="Görseller",Movement="Hareket",Settings="Ayarlar",
            Silent="Sessiz",Assist="Destek",Tools="Araçlar",Fire="Ateş",Reload="Şarjör",Effects="Efektler",
            Players="Oyuncular",World="Dünya",HUD="Gösterge",Player="Oyuncu",Other="Diğer",
            Interface="Arayüz",System="Sistem",Profile="Profil",
            ["Silent Aim"]="Sessiz Nişan",["Silent Aim Filters"]="Sessiz Nişan Filtreleri",
            ["Human Aim"]="İnsan Benzeri Nişan",["Regular Aim"]="Normal Nişan",
            ["Advanced Aim"]="Gelişmiş Nişan",["Target Options"]="Hedef Seçenekleri",
            ["Fire Control"]="Ateş Kontrolü",["Fire Modes"]="Ateş Modları",
            ["Bullet Effects"]="Mermi Efektleri",["Player ESP"]="Oyuncu ESP",
            ["World ESP"]="Dünya ESP",["World Effects"]="Dünya Efektleri",
            ["Overlay"]="Ekran Katmanı",["Camera"]="Kamera",["Character"]="Karakter",
            ["Visibility"]="Görünürlük",["Interaction"]="Etkileşim",
            ["Movement Tools"]="Hareket Araçları",["Safety"]="Güvenlik",
            ["Display"]="Görünüm",["Appearance"]="Görünüş",
            ["Aimbot"]="Otomatik Nişan",["Sticky lock"]="Sabit Hedef",
            ["Aim FOV radius"]="Nişan Alanı Yarıçapı",["Show FOV circle"]="Nişan Alanını Göster",
            ["Wall check"]="Duvar Kontrolü",["Skip teammates"]="Takım Arkadaşlarını Atla",
            ["Skip downed"]="Yere Düşenleri Atla",["Auto whitelist friends"]="Arkadaşları Otomatik İzinli Yap",
            ["Velocity prediction"]="Hız Tahmini",["Auto ping prediction"]="Gecikme Tahmini",
            ["Triggerbot"]="Otomatik Tetik",["Rage mode"]="Agresif Mod",
            ["Rage auto fire"]="Agresif Otomatik Ateş",["Silent aim"]="Sessiz Nişan",
            ["No recoil"]="Geri Tepme Yok",["No spread"]="Dağılma Yok",
            ["Rapid fire"]="Hızlı Ateş",["Full auto"]="Tam Otomatik",
            ["Instant reload"]="Anında Şarjör",["Auto reload"]="Otomatik Şarjör",
            ["Bullet tracer"]="Mermi İzi",["Hit sound"]="Vuruş Sesi",
            ["Bullet through cars"]="Araçlardan Geçen Mermi",
            ["Skeleton ESP"]="İskelet ESP",["Chams"]="Renklendirme",
            ["Through walls"]="Duvar Arkası",["Locker ESP"]="Dolap ESP",
            ["Show role"]="Rolü Göster",["Camera ESP"]="Kamera ESP",
            ["Bag ESP"]="Çanta ESP",["Loot ESP"]="Eşya ESP",
            ["Vehicle Chams"]="Araç Renklendirme",["Fullbright"]="Tam Aydınlık",
            ["Crosshair"]="Nişangâh",["Snaplines"]="Hedef Çizgileri",
            ["Offscreen arrows"]="Ekran Dışı Oklar",["Shoulder swap"]="Omuz Değiştir",
            ["Custom camera FOV"]="Özel Kamera Açısı",["Fly"]="Uçuş",
            ["Fly speed"]="Uçuş Hızı",["Fast strafe"]="Hızlı Yan Hareket",
            ["Strafe speed"]="Yan Hareket Hızı",["Noclip"]="Çarpışmasız Geçiş",
            ["Anti ragdoll"]="Düşme Koruması",["Spinbot"]="Dönme",
            ["Hide bushes"]="Çalıları Gizle",["Hide trees"]="Ağaçları Gizle",
            ["Hide doors"]="Kapıları Gizle",["Fast loot"]="Hızlı Toplama",
            ["Anti AFK"]="Boşta Kalma Koruması",["Rainbow accent"]="Gökkuşağı Vurgusu",
            ["Head halo"]="Baş Halesi",["Auto reexecute"]="Otomatik Yeniden Çalıştır"
        },
        AR={
            ["Liquid Glass (main)"]="الزجاج السائل (الرئيسي)",
            Aim="التصويب",Weapons="الأسلحة",Visuals="المرئيات",Movement="الحركة",Settings="الإعدادات",
            Silent="صامت",Assist="مساعدة",Tools="أدوات",Fire="إطلاق",Reload="إعادة تعبئة",Effects="مؤثرات",
            Players="اللاعبون",World="العالم",HUD="العرض",Player="اللاعب",Other="أخرى",
            Interface="الواجهة",System="النظام",Profile="الملف",
            ["Silent Aim"]="إطلاق صامت",["Silent Aim Filters"]="مرشحات الإطلاق الصامت",
            ["Human Aim"]="تصويب بشري",["Regular Aim"]="تصويب عادي",["Advanced Aim"]="تصويب متقدم",
            ["Target Options"]="خيارات الهدف",["Fire Control"]="التحكم بالإطلاق",
            ["Fire Modes"]="أنماط الإطلاق",["Bullet Effects"]="مؤثرات الرصاص",
            ["Player ESP"]="عرض اللاعبين",["World ESP"]="عرض العالم",
            ["World Effects"]="مؤثرات العالم",["Overlay"]="طبقة العرض",
            ["Camera"]="الكاميرا",["Character"]="الشخصية",["Visibility"]="الرؤية",
            ["Interaction"]="التفاعل",["Movement Tools"]="أدوات الحركة",["Safety"]="الأمان",
            ["Display"]="العرض",["Appearance"]="المظهر",["Aimbot"]="تصويب تلقائي",
            ["Sticky lock"]="تثبيت الهدف",["Aim FOV radius"]="نطاق التصويب",
            ["Show FOV circle"]="إظهار دائرة التصويب",["Wall check"]="فحص الجدران",
            ["Skip teammates"]="تجاهل الفريق",["Skip downed"]="تجاهل الساقطين",
            ["Auto whitelist friends"]="السماح للأصدقاء تلقائياً",
            ["Velocity prediction"]="توقع السرعة",["Auto ping prediction"]="توقع التأخير",
            ["Triggerbot"]="إطلاق تلقائي",["Rage mode"]="وضع هجومي",
            ["Rage auto fire"]="إطلاق هجومي تلقائي",["Silent aim"]="تصويب صامت",
            ["No recoil"]="بدون ارتداد",["No spread"]="بدون تشتت",
            ["Rapid fire"]="إطلاق سريع",["Full auto"]="آلي بالكامل",
            ["Instant reload"]="تعبئة فورية",["Auto reload"]="تعبئة تلقائية",
            ["Bullet tracer"]="أثر الرصاص",["Hit sound"]="صوت الإصابة",
            ["Bullet through cars"]="اختراق السيارات",["Skeleton ESP"]="عرض الهيكل",
            ["Chams"]="تلوين",["Through walls"]="خلف الجدران",
            ["Locker ESP"]="عرض الخزائن",["Show role"]="إظهار الدور",
            ["Camera ESP"]="عرض الكاميرات",["Bag ESP"]="عرض الحقائب",
            ["Loot ESP"]="عرض الغنائم",["Vehicle Chams"]="تلوين المركبات",
            ["Fullbright"]="إضاءة كاملة",["Crosshair"]="مؤشر التصويب",
            ["Snaplines"]="خطوط التتبع",["Offscreen arrows"]="أسهم خارج الشاشة",
            ["Shoulder swap"]="تبديل الكتف",["Custom camera FOV"]="زاوية كاميرا مخصصة",
            ["Fly"]="طيران",["Fly speed"]="سرعة الطيران",
            ["Fast strafe"]="حركة جانبية سريعة",["Strafe speed"]="سرعة الحركة الجانبية",
            ["Noclip"]="المرور عبر الأجسام",["Anti ragdoll"]="منع السقوط",
            ["Spinbot"]="دوران",["Hide bushes"]="إخفاء الشجيرات",
            ["Hide trees"]="إخفاء الأشجار",["Hide doors"]="إخفاء الأبواب",
            ["Fast loot"]="جمع سريع",["Anti AFK"]="منع الخمول",
            ["Rainbow accent"]="ألوان قوس قزح",["Head halo"]="هالة الرأس",
            ["Auto reexecute"]="إعادة التشغيل تلقائياً"
        }
    }
    local function localized(s)
        local language=string.upper(tostring(STATE.Language or "EN"))
        return (translations[language] and translations[language][s]) or s
    end
    local rainbowElements={}
    local function accentElement(obj,prop,enabled)
        rainbowElements[#rainbowElements+1]={object=obj,property=prop,enabled=enabled}
    end
    local selected,tabIndex=1,1
    local navButtons={}
    local sub=create("Frame",root,{
        BackgroundTransparency=1,Position=UDim2.fromOffset(766,105),Size=UDim2.fromOffset(260,39)
    })
    local function clear(p)
        for _,child in ipairs(p:GetChildren()) do
            if not child:IsA("UICorner") and not child:IsA("UIGradient") then child:Destroy() end
        end
    end
    local function row(parent,item,index,width)
        local key=item[2]
        
        local y=15+(index-1)*67
        local cell=create("Frame",parent,{
            Position=UDim2.fromOffset(21,y),Size=UDim2.fromOffset(width-42,61),
            BackgroundTransparency=1
        })
        local itemLabel=text(cell,localized(item[1]),0,4,width-154,47,16,false)
        itemLabel.TextSize=STATE.Language=="AR" and 14 or 16
        create("Frame",cell,{
            Position=UDim2.fromOffset(0,58),Size=UDim2.fromOffset(width-43,1),
            BackgroundColor3=Color3.fromRGB(128,79,82),BorderSizePixel=0,BackgroundTransparency=.20
        })
        if item[3] then
            local val=text(cell,"",width-111,2,67,25,12,false,colors.dim)
            val.TextXAlignment=Enum.TextXAlignment.Right
            local bar=create("Frame",cell,{
                Position=UDim2.fromOffset(0,48),Size=UDim2.fromOffset(width-44,5),
                BackgroundColor3=Color3.fromRGB(69,55,56),BorderSizePixel=0
            })
            corner(bar,3)
            local fill=create("Frame",bar,{BackgroundColor3=colors.accent,BorderSizePixel=0})
            corner(fill,3)
            accentElement(fill,"BackgroundColor3",true)
            local knob=create("TextButton",bar,{
                AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(13,13),
                BackgroundColor3=colors.accent,Text="",BorderSizePixel=0
            })
            corner(knob,7)
            accentElement(knob,"BackgroundColor3",true)
            local function redraw()
                local v=math.clamp(tonumber(STATE[key]) or item[3],item[3],item[4])
                local t=(v-item[3])/(item[4]-item[3])
                val.Text=tostring(v)
                fill.Size=UDim2.fromScale(t,1)
                knob.Position=UDim2.fromScale(t,.5)
            end
            local dragging=false
            local function update(x)
                local t=math.clamp((x-bar.AbsolutePosition.X)/math.max(1,bar.AbsoluteSize.X),0,1)
                STATE[key]=math.floor((item[3]+t*(item[4]-item[3]))/item[5]+.5)*item[5]
                redraw()
            end
            knob.MouseButton1Down:Connect(function() dragging=true end)
            bar.InputBegan:Connect(function(i)
                if i.UserInputType==Enum.UserInputType.MouseButton1 then dragging=true;update(i.Position.X) end
            end)
            local move=UIS.InputChanged:Connect(function(i)
                if dragging and i.UserInputType==Enum.UserInputType.MouseMovement then update(i.Position.X) end
            end)
            local release=UIS.InputEnded:Connect(function(i)
                if i.UserInputType==Enum.UserInputType.MouseButton1 then dragging=false end
            end)
            cell.Destroying:Connect(function() move:Disconnect();release:Disconnect() end)
            redraw()
        else
            local sw=create("TextButton",cell,{
                Position=UDim2.fromOffset(width-111,15),Size=UDim2.fromOffset(69,31),
                BackgroundColor3=STATE[key] and colors.accent2 or Color3.fromRGB(55,42,43),
                Text="",BorderSizePixel=0,AutoButtonColor=false
            })
            corner(sw,17)
            accentElement(sw,"BackgroundColor3",STATE[key])
            local dot=create("Frame",sw,{
                Position=UDim2.fromOffset(STATE[key] and 40 or 5,4),
                Size=UDim2.fromOffset(23,23),BackgroundColor3=colors.text,BorderSizePixel=0
            })
            corner(dot,12)
            sw.MouseButton1Click:Connect(function()
                local nextValue=not STATE[key]
                if key=="Fly" and PlayerMod.SetFly then
                    pcall(PlayerMod.SetFly,nextValue)
                else
                    STATE[key]=nextValue
                end

                if key=="Noclip" and PlayerMod.SetNoclip then pcall(PlayerMod.SetNoclip,STATE[key]) end
                if (key=="Fullbright" or key=="ChristmasNight") and World.ApplyLightingSettings then pcall(World.ApplyLightingSettings) end
                if key=="ChristmasNight" then pcall(Utils.SaveConfig) end
                for _,entry in ipairs(rainbowElements) do
                    if entry.object==sw then entry.enabled=STATE[key] end
                end
                tween(sw,{BackgroundColor3=STATE[key] and colors.accent2 or Color3.fromRGB(55,42,43)})
                tween(dot,{Position=UDim2.fromOffset(STATE[key] and 40 or 5,4)})
            end)
        end
    end
    local function render()
        clear(left);clear(right);clear(sub)
        local page=pages[selected]
        local current=page.tabs[tabIndex]
        crumb.Text="PROJECT PANPA  →  "..string.upper(localized(page.name))
        titleL.Text=localized(current[2][1])
        titleR.Text=localized(current[3][1])
        rainbowElements={}
        for i,b in ipairs(navButtons) do
            b:SetAttribute("NavSelected",i==selected)
            tween(b,{BackgroundColor3=i==selected and Color3.fromRGB(112,24,38) or Color3.fromRGB(47,31,35)})
        end
        for i,t in ipairs(page.tabs) do
            local b=create("TextButton",sub,{
                Position=UDim2.fromOffset((i-1)*85,0),Size=UDim2.fromOffset(80,36),
                BackgroundColor3=i==tabIndex and Color3.fromRGB(112,24,38) or colors.bg,
                Text=localized(t[1]),TextColor3=i==tabIndex and colors.text or colors.dim,
                Font=Enum.Font.GothamMedium,TextSize=13,BorderSizePixel=0,AutoButtonColor=false
            })
            corner(b,18)
            b.MouseButton1Click:Connect(function()
                if tabIndex==i then return end
                tween(b,{BackgroundColor3=Color3.fromRGB(164,34,47)},.11)
                tabIndex=i;render()
                -- Slide panels without temporarily dimming them.
                left.Position=UDim2.fromOffset(12,180)
                right.Position=UDim2.fromOffset(535,180)
                tween(left,{Position=UDim2.fromOffset(24,180)},.27)
                tween(right,{Position=UDim2.fromOffset(523,180)},.27)
            end)
        end
        local seenKeys={}
        for side,data in ipairs({current[2][2],current[3][2]}) do
            local frame=side==1 and left or right
            local width=side==1 and 474 or 502
            local n=0
            for _,item in ipairs(data) do
                if not seenKeys[item[2]] and (search.Text==""
                    or string.find(string.lower(item[1]),string.lower(search.Text),1,true)
                    or string.find(string.lower(localized(item[1])),string.lower(search.Text),1,true)) then
                    seenKeys[item[2]]=true
                    n=n+1;row(frame,item,n,width)
                end
            end
            local height=15+n*67
            frame.ScrollingEnabled=height>506
            frame.ScrollBarThickness=height>506 and 3 or 0
            frame.CanvasSize=UDim2.fromOffset(0,height>506 and height+10 or 0)
        end
    end
    for i,p in ipairs(pages) do
        local b=create("TextButton",nav,{
            Position=UDim2.fromOffset((i-1)*94,0),Size=UDim2.fromOffset(83,61),
            BackgroundColor3=Color3.fromRGB(47,31,35),BorderSizePixel=0,
            Text="",AutoButtonColor=false
        })
        corner(b,22)
        local icon=create("ImageLabel",b,{
            BackgroundTransparency=1,Position=UDim2.fromOffset(26,17),
            Size=UDim2.fromOffset(30,30),Image=p.icon,ImageColor3=colors.text
        })
        local short={Aim="AIM",Weapons="GUN",Visuals="ESP",Movement="MOVE",Settings="SET"}
        local label=create("TextLabel",b,{
            BackgroundTransparency=1,Position=UDim2.fromOffset(32,0),
            Size=UDim2.fromOffset(47,61),Text=short[p.name] or p.name,
            TextColor3=colors.text,Font=Enum.Font.GothamBold,TextSize=11,
            TextXAlignment=Enum.TextXAlignment.Left,Visible=false
        })
        b:SetAttribute("NavShortLabel",short[p.name] or p.name)
        b:SetAttribute("NavIndex",i)
        b:SetAttribute("NavSelected",i==selected)
        b:GetAttributeChangedSignal("NavSelected"):Connect(function()
            local active=b:GetAttribute("NavSelected")
            label.Visible=active
            tween(icon,{Position=UDim2.fromOffset(active and 8 or 26,active and 21 or 17),
                Size=UDim2.fromOffset(active and 21 or 30,active and 21 or 30)},.2)
        end)
        b.MouseButton1Click:Connect(function()
            if selected==i then return end
            selected=i;tabIndex=1;search.Text="";render()
            -- Theme opacity is authoritative; category changes must not overwrite it.
            left.Position=UDim2.fromOffset(12,180)
            right.Position=UDim2.fromOffset(535,180)
            tween(left,{Position=UDim2.fromOffset(24,180)},.27)
            tween(right,{Position=UDim2.fromOffset(523,180)},.27)
        end)
        b.MouseEnter:Connect(function() if selected~=i then tween(b,{BackgroundColor3=Color3.fromRGB(83,36,43)}) end end)
        b.MouseLeave:Connect(function() if selected~=i then tween(b,{BackgroundColor3=Color3.fromRGB(47,31,35)}) end end)
        navButtons[i]=b
    end
    search.PlaceholderText=localized("Search...")
    search:GetPropertyChangedSignal("Text"):Connect(render)
    search:GetPropertyChangedSignal("Text"):Connect(function()
        if search:IsFocused() and os.clock()-lastType>.045 then
            lastType=os.clock();play(typeSound)
        end
    end)
    Utils.Track(UIS.InputBegan:Connect(function(input,processed)
        if input.UserInputType==Enum.UserInputType.MouseButton1 and root.Visible then
            local m=UIS:GetMouseLocation()
            local a=root.AbsolutePosition;local z=root.AbsoluteSize
            if m.X>=a.X and m.X<=a.X+z.X and m.Y>=a.Y and m.Y<=a.Y+z.Y then
                play(clickSound)
            end
        end
    end))
    render()
    -- Preserve the existing Insert handler, but animate the replacement panel.
    local CAS=game:GetService("ContextActionService")
    local blockAction="PANPA_MENU_INPUT_BLOCK"
    local function sinkMovement(_,inputState)
        return Enum.ContextActionResult.Sink
    end
    local function setGameInputBlocked(open)
        -- No gameplay key capture; modal UI handles pointer focus.
        pcall(function() CAS:UnbindAction(blockAction) end)
    end
    -- Client-only world snowfall, visible around the local camera.
    local snowAnchor=Instance.new("Part")
    snowAnchor.Name="PANPA_ChristmasSnow_Local"
    snowAnchor.Size=Vector3.new(110,1,110)
    snowAnchor.Anchored=true;snowAnchor.CanCollide=false
    snowAnchor.CanTouch=false;snowAnchor.CanQuery=false
    snowAnchor.Transparency=1
    snowAnchor.Parent=workspace
    local snowEmitter=Instance.new("ParticleEmitter")
    snowEmitter.Name="PANPA_Snow"
    snowEmitter.Texture="rbxasset://textures/particles/sparkles_main.dds"
    snowEmitter.Rate=55
    snowEmitter.Lifetime=NumberRange.new(4,7)
    snowEmitter.Speed=NumberRange.new(1,3)
    snowEmitter.Acceleration=Vector3.new(0,-7,0)
    snowEmitter.SpreadAngle=Vector2.new(80,80)
    snowEmitter.EmissionDirection=Enum.NormalId.Bottom
    snowEmitter.Size=NumberSequence.new(.24)
    snowEmitter.Transparency=NumberSequence.new({
        NumberSequenceKeypoint.new(0,.1),NumberSequenceKeypoint.new(.15,.05),
        NumberSequenceKeypoint.new(.85,.12),NumberSequenceKeypoint.new(1,1)})
    snowEmitter.Color=ColorSequence.new(Color3.fromRGB(255,255,255))
    snowEmitter.Shape=Enum.ParticleEmitterShape.Box
    snowEmitter.ShapeStyle=Enum.ParticleEmitterShapeStyle.Volume
    snowEmitter.ShapeInOut=Enum.ParticleEmitterShapeInOut.Outward
    snowEmitter.Parent=snowAnchor
    local snowConnection=Services.RunService.Heartbeat:Connect(function()
        if STATE.Unloaded or not root.Parent then
            snowAnchor:Destroy()
            return
        end
        local cam=workspace.CurrentCamera
        if cam then snowAnchor.CFrame=CFrame.new(cam.CFrame.Position+Vector3.new(0,23,0)) end
    end)
    root.Destroying:Connect(function()
        snowConnection:Disconnect()
        if snowAnchor.Parent then snowAnchor:Destroy() end
        pcall(function() CAS:UnbindAction(blockAction) end)
    end)
    setGameInputBlocked(STATE.MenuOpen)
    local oldSetter=UI.SetMenuOpen
    local token=0
    UI.SetMenuOpen=function(open,instant)
        oldSetter(open,instant)
        -- The legacy setter may make the old window visible again.
        if UI.Wrapper then UI.Wrapper.Visible=false end
        setGameInputBlocked(open)
        if not open then UIS.MouseIconEnabled=savedMouseIcon end
        token=token+1
        local myToken=token
        if open then
            root.Visible=true
            scale.Scale=fittedScale()*.91
            -- Never fade the whole GUI to black; animate scale only.
        else
            -- The scale tween below handles closing.
        end
        local t=Tween:Create(scale,TweenInfo.new(instant and .01 or .25,Enum.EasingStyle.Cubic,Enum.EasingDirection.InOut),{
            Scale=fittedScale()*(open and 1 or .91)
        })
        t.Completed:Connect(function()
            if token==myToken and not STATE.MenuOpen then root.Visible=false end
        end)
        t:Play()
    end
    -- Delete always unloads, even when the menu is open or input is consumed.
    CAS:BindActionAtPriority("PANPA_DELETE_UNLOAD_V23",function(_,state)
        if state==Enum.UserInputState.Begin then
            unloadAll()
        end
        return Enum.ContextActionResult.Sink
    end,false,5000,Enum.KeyCode.Delete)
    root.Destroying:Connect(function()
        CAS:UnbindAction("PANPA_DELETE_UNLOAD_V23")
    end)
    CAS:BindActionAtPriority("PANPA_INSERT_TOGGLE_V19",function(_,state)
        if state==Enum.UserInputState.Begin and not UIS:GetFocusedTextBox() then
            UI.SetMenuOpen(not STATE.MenuOpen,false)
        end
        return Enum.ContextActionResult.Sink
    end,false,4000,Enum.KeyCode.Insert)
    root.Destroying:Connect(function()
        CAS:UnbindAction("PANPA_INSERT_TOGGLE_V19")
    end)
    root.Visible=STATE.MenuOpen
    -- All interactive controls are above background glows; do not fade foreground.
    local lastCountdownSecond=-1
    local lastLang=STATE.Language
    STATE.RainbowTheme=false
    local lastRainbow=false
    local previousHue=nil
    local searchHints={TR="Ara...",EN="Search...",AR="بحث..."}
    search.PlaceholderText=searchHints[STATE.Language] or "Search..."
    Utils.Track(Services.RunService.RenderStepped:Connect(function()
        if STATE.Unloaded or not root.Parent then
            UIS.MouseIconEnabled=savedMouseIcon
            if pawCursor.Parent then pawCursor:Destroy() end
            return
        end
        if UI.Wrapper and UI.Wrapper.Visible then UI.Wrapper.Visible=false end
        if UI.FpsBadge then UI.FpsBadge.Visible=not root.Visible end
        local m=UIS:GetMouseLocation()
        local a=root.AbsolutePosition
        local z=root.AbsoluteSize
        local inside=root.Visible and m.X>=a.X and m.X<=a.X+z.X and m.Y>=a.Y and m.Y<=a.Y+z.Y
        -- The paw is purely visual; all GUI controls use the native mouse position.
        -- Its top-left is aligned to the real pointer, including the bottom edge.
        pawCursor.Position=UDim2.fromOffset(m.X-3,m.Y-3)
        pawCursor.Visible=root.Visible
        -- Mouse visibility is handled on menu transitions, not every frame.
        -- Restore the normal cursor outside the menu.
        local currentSecond=os.time()
        if currentSecond~=lastCountdownSecond then
            lastCountdownSecond=currentSecond
            countdown.Text=licenseRemaining()
            refreshFooter()
        end
        local phase=os.clock()-snowStarted
        if hoverSheen then
            sheenGradient.Offset=Vector2.new(math.sin(phase*.35),0)
        else
            sheenGradient.Offset=Vector2.new(-1,0)
        end
        sheen.Visible=true
        for _,p in ipairs(particles) do
            if p.dot.Parent then
                p.dot.BackgroundTransparency=math.clamp(p.alpha+math.sin(phase*.5+p.phase)*.07,.16,.85)
                -- Snow movement runs on the independent Heartbeat connection.
            end
        end
        if lastLang~=STATE.Language then
            lastLang=STATE.Language
            search.PlaceholderText=searchHints[lastLang] or "Search..."
            render()
        end
        if STATE.RainbowTheme then
            local hue=(os.clock()*.13)%1
            local vivid=Color3.fromHSV(hue,.86,1)
            local dark=Color3.fromHSV(hue,.72,.38)
            for _,entry in ipairs(rainbowElements) do
                if entry.object.Parent and entry.enabled then
                    entry.object[entry.property]=entry.object:IsA("TextButton") and dark or vivid
                end
            end
            for i,b in ipairs(navButtons) do
                if i==selected then b.BackgroundColor3=dark end
            end
        elseif lastRainbow then
            for _,entry in ipairs(rainbowElements) do
                if entry.object.Parent and entry.enabled then
                    entry.object[entry.property]=entry.object:IsA("TextButton") and colors.accent2 or colors.accent
                end
            end
            navButtons[selected].BackgroundColor3=Color3.fromRGB(112,24,38)
        end
        lastRainbow=STATE.RainbowTheme
    end))
end

local originalStartMainRuntime=startMainRuntime
startMainRuntime=function(...)
    originalStartMainRuntime(...)
    if STATE.Unlocked and not STATE.Unloaded then
        -- Do not reset the saved night preference on every script launch.
        World.ApplyLightingSettings()
        BuildPanpaGold()
    end
end
-- Rose palette shared by startup, license, FPS HUD and the main menu.
CONFIG.Theme.Accent=Color3.fromRGB(244,69,78)
CONFIG.Theme.BgMain=Color3.fromRGB(22,15,18)
CONFIG.Theme.BgCard=Color3.fromRGB(39,23,27)
CONFIG.Theme.Border=Color3.fromRGB(157,66,76)
CONFIG.Theme.TextMain=Color3.fromRGB(255,249,245)
CONFIG.Theme.TextDim=Color3.fromRGB(205,174,174)
UI.RunStartupFlow(startMainRuntime)
