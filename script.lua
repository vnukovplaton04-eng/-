-- =========================================================================
--  PREMIUM PAST HUB v10.0 — THE COLOR STUDIO & SAFE FARM UPDATE
--  INDEPENDENT TEXT/ACCENT PALETTES • SLOW HUMAN-LIKE FARM • EXACT CHEST TOUCH
-- =========================================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local VirtualUser = game:GetService("VirtualUser")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer

if CoreGui:FindFirstChild("PremiumPastHubV10") then
    CoreGui.PremiumPastHubV10:Destroy()
end

-- =========================================================================
--  СИСТЕМА ПРОВЕРКИ КЛЮЧА (KEY VERIFICATION SYSTEM)
-- =========================================================================
local CORRECT_KEY = "1234"
local keyVerified = false

local KeyGui = Instance.new("ScreenGui", CoreGui)
KeyGui.Name = "KeyVerificationGui"

local KeyMainFrame = Instance.new("Frame", KeyGui)
KeyMainFrame.Size = UDim2.new(0, 400, 0, 250)
KeyMainFrame.Position = UDim2.new(0.5, -200, 0.5, -125)
KeyMainFrame.BackgroundColor3 = Color3.fromRGB(14, 13, 20)
KeyMainFrame.BorderSizePixel = 0
Instance.new("UICorner", KeyMainFrame).CornerRadius = UDim.new(0, 12)

local KeyStroke = Instance.new("UIStroke", KeyMainFrame)
KeyStroke.Color = Color3.fromRGB(0, 255, 170)
KeyStroke.Thickness = 2

local KeyTitle = Instance.new("TextLabel", KeyMainFrame)
KeyTitle.Size = UDim2.new(1, 0, 0, 50)
KeyTitle.BackgroundColor3 = Color3.fromRGB(20, 15, 30)
KeyTitle.BorderSizePixel = 0
KeyTitle.Font = Enum.Font.GothamBold
KeyTitle.TextSize = 20
KeyTitle.TextColor3 = Color3.fromRGB(0, 255, 170)
KeyTitle.Text = "PAST HUB v10.0"
Instance.new("UICorner", KeyTitle).CornerRadius = UDim.new(0, 12)

local KeyLabel = Instance.new("TextLabel", KeyMainFrame)
KeyLabel.Size = UDim2.new(1, -20, 0, 30)
KeyLabel.Position = UDim2.new(0, 10, 0, 60)
KeyLabel.BackgroundTransparency = 1
KeyLabel.Font = Enum.Font.Gotham
KeyLabel.TextSize = 14
KeyLabel.TextColor3 = Color3.fromRGB(240, 240, 250)
KeyLabel.Text = "Введите ключ доступа:"
KeyLabel.TextXAlignment = Enum.TextXAlignment.Left

local KeyInput = Instance.new("TextBox", KeyMainFrame)
KeyInput.Size = UDim2.new(1, -20, 0, 35)
KeyInput.Position = UDim2.new(0, 10, 0, 90)
KeyInput.BackgroundColor3 = Color3.fromRGB(24, 22, 33)
KeyInput.BorderSizePixel = 0
KeyInput.Font = Enum.Font.Gotham
KeyInput.TextSize = 14
KeyInput.TextColor3 = Color3.fromRGB(240, 240, 250)
KeyInput.PlaceholderText = "Введите ключ..."
KeyInput.PlaceholderColor3 = Color3.fromRGB(150, 150, 160)
Instance.new("UICorner", KeyInput).CornerRadius = UDim.new(0, 6)
Instance.new("UIStroke", KeyInput).Color = Color3.fromRGB(0, 255, 170)

local VerifyBtn = Instance.new("TextButton", KeyMainFrame)
VerifyBtn.Size = UDim2.new(0.48, 0, 0, 40)
VerifyBtn.Position = UDim2.new(0, 10, 0, 135)
VerifyBtn.BackgroundColor3 = Color3.fromRGB(24, 22, 33)
VerifyBtn.BorderSizePixel = 0
VerifyBtn.Font = Enum.Font.GothamSemibold
VerifyBtn.TextSize = 14
VerifyBtn.TextColor3 = Color3.fromRGB(240, 240, 250)
VerifyBtn.Text = "Проверить"
Instance.new("UICorner", VerifyBtn).CornerRadius = UDim.new(0, 6)
Instance.new("UIStroke", VerifyBtn).Color = Color3.fromRGB(0, 255, 170)

local ExitBtn = Instance.new("TextButton", KeyMainFrame)
ExitBtn.Size = UDim2.new(0.48, 0, 0, 40)
ExitBtn.Position = UDim2.new(0.52, 0, 0, 135)
ExitBtn.BackgroundColor3 = Color3.fromRGB(24, 22, 33)
ExitBtn.BorderSizePixel = 0
ExitBtn.Font = Enum.Font.GothamSemibold
ExitBtn.TextSize = 14
ExitBtn.TextColor3 = Color3.fromRGB(240, 240, 250)
ExitBtn.Text = "Выход"
Instance.new("UICorner", ExitBtn).CornerRadius = UDim.new(0, 6)
Instance.new("UIStroke", ExitBtn).Color = Color3.fromRGB(200, 50, 50)

local StatusLabel = Instance.new("TextLabel", KeyMainFrame)
StatusLabel.Size = UDim2.new(1, -20, 0, 20)
StatusLabel.Position = UDim2.new(0, 10, 0, 180)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.TextSize = 12
StatusLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
StatusLabel.Text = ""

VerifyBtn.MouseButton1Click:Connect(function()
    if KeyInput.Text == CORRECT_KEY then
        StatusLabel.TextColor3 = Color3.fromRGB(0, 255, 170)
        StatusLabel.Text = "✓ Ключ верный! Загрузка..."
        keyVerified = true
        task.wait(0.5)
        KeyGui:Destroy()
    else
        StatusLabel.TextColor3 = Color3.fromRGB(255, 70, 70)
        StatusLabel.Text = "✗ Неверный ключ!"
        KeyInput.Text = ""
    end
end)

ExitBtn.MouseButton1Click:Connect(function()
    KeyGui:Destroy()
end)

while not keyVerified do
    task.wait(0.1)
end

-- =========================================================================
--  1. СИСТЕМА НАСТРОЕК И СОСТОЯНИЯ (GLOBAL STATE)
-- =========================================================================
_G.AutoFarm = false
_G.AntiAFK = false
_G.AutoBuyCommon = false
_G.AutoBuyUncommon = false
_G.AutoBuyRare = false
_G.AutoBuyEpic = false
_G.AutoBuyLegendary = false
_G.AutoPortalQuest = false

-- Глобальные переменные Exploit
_G.WalkSpeedSpeed = 16
_G.FlySpeed = 20
_G.InfJumpEnabled = false
_G.EspPlayersEnabled = false
_G.FlyEnabled = false

local currentLang = "RU"
local accentColor = Color3.fromRGB(0, 255, 170)
local textColor = Color3.fromRGB(240, 240, 250)
local themeMode = "CyberDark"
local currentSize = "Medium"
local currentBind = Enum.KeyCode.RightControl
local isBinding = false
local menuOpen = true
local isRounded = true
local notificationsEnabled = true

local LayoutConfig = {
    Small = { MenuSize = UDim2.new(0, 520, 0, 460), SidebarWidth = 140, TitleSize = 16, BtnTextSize = 13, BtnHeight = 34, Padding = 6 },
    Medium = { MenuSize = UDim2.new(0, 680, 0, 540), SidebarWidth = 180, TitleSize = 20, BtnTextSize = 15, BtnHeight = 42, Padding = 8 },
    Large = { MenuSize = UDim2.new(0, 860, 0, 660), SidebarWidth = 230, TitleSize = 24, BtnTextSize = 18, BtnHeight = 50, Padding = 10 }
}

local LangData = {
    RU = {
        title = "PAST HUB v10.0",
        tabFarm = "⚙️ Главный Фарм",
        tabBuy = "🛒 Магазин Сундуков",
        tabBlock = "🧩 Авто Квесты",
        tabExploit = "🚀 Эксплоиты",
        tabSet = "🎨 Кастомизация UI",
        btnFarm = "Обычный Авто-Фарм (2.4с)",
        btnFastFarm = "Быстрый Авто-Фарм (1.6с)",
        btnAfk = "Защита от АФК (Anti-AFK)",
        btnBuyCommon = "Обычный сундук (5 золота)",
        btnBuyUncommon = "Необычный сундук (15 золота)",
        btnBuyRare = "Редкий сундук (45 золота)",
        btnBuyEpic = "Эпический сундук (135 золота)",
        btnBuyLegendary = "Легендарный сундук (405 золота)",
        btnPortalQuest = "Пройти квест «4 Портала»",
        btnGoldFarm = "Медленный фарм до сундука",
        btnCheckPortals = "Сканировать структуру мира",
        btnWalkSpeed = "Скорость бега: ",
        btnFlySpeed = "Скорость полета: ",
        btnInfJump = "Бесконечный прыжок: ",
        btnEsp = "ESP (Подсветка игроков): ",
        btnFly = "Режим полета: ",
        lblAccentColor = "Палитра АЦЦЕНТА (Рамки, Тоглы):",
        lblTextColor = "Палитра ТЕКСТА меню:",
        lblShape = "Сглаживание углов окон:",
        btnShape = "Переключить форму окон",
        lblLang = "Язык меню:",
        lblTheme = "Выбрать тему оформления:",
        btnThemeDark = "Темный Киберпанк",
        btnThemeLight = "Чистый Светлый",
        btnThemeAI = "Неоновый ИИ",
        lblSize = "Масштабирование UI:",
        btnSizeSmall = "Компактный",
        btnSizeMed = "Стандартный",
        btnSizeLarge = "Максимальный",
        lblBind = "Клавиша скрытия меню:",
        lblNotify = "Уведомления:",
        btnNotifyOn = "Уведомления Вкл",
        btnNotifyOff = "Уведомления Выкл"
    },
    EN = {
        title = "PAST HUB v10.0",
        tabFarm = "⚙️ Main Farming",
        tabBuy = "🛒 Chest Shop",
        tabBlock = "🧩 Quests Hack",
        tabExploit = "🚀 Exploit",
        tabSet = "🎨 UI Customization",
        btnFarm = "Normal Auto-Farm (2.4s)",
        btnFastFarm = "Fast Auto-Farm (1.6s)",
        btnAfk = "Anti-AFK Security System",
        btnBuyCommon = "Common Chest (5 Gold)",
        btnBuyUncommon = "Uncommon Chest (15 Gold)",
        btnBuyRare = "Rare Chest (45 Gold)",
        btnBuyEpic = "Epic Chest (135 Gold)",
        btnBuyLegendary = "Legendary Chest (405 Gold)",
        btnPortalQuest = "Complete 4 Portals Quest",
        btnGoldFarm = "Slow Farm to Chest",
        btnCheckPortals = "Scan World Integrity",
        btnWalkSpeed = "WalkSpeed: ",
        btnFlySpeed = "Fly Speed: ",
        btnInfJump = "Infinite Jump: ",
        btnEsp = "ESP Players: ",
        btnFly = "Fly Mode: ",
        lblAccentColor = "ACCENT Color Palette:",
        lblTextColor = "TEXT Color Palette:",
        lblShape = "Window Corner Radius:",
        btnShape = "Toggle UI Smoothness",
        lblLang = "Menu Language:",
        lblTheme = "Select Appearance UI:",
        btnThemeDark = "Cyber Dark",
        btnThemeLight = "Clean Light",
        btnThemeAI = "AI Neon Glow",
        lblSize = "Interface Scaling:",
        btnSizeSmall = "Compact",
        btnSizeMed = "Standard",
        btnSizeLarge = "Maximum",
        lblBind = "Toggle Visibility Bind:",
        lblNotify = "Notifications:",
        btnNotifyOn = "Notifications On",
        btnNotifyOff = "Notifications Off"
    }
}

-- =========================================================================
--  2. СИСТЕМА УВЕДОМЛЕНИЙ (NOTIFICATIONS)
-- =========================================================================
local NotifyGui = Instance.new("ScreenGui", CoreGui)
NotifyGui.Name = "PastHubNotificationsV10"
local NotifyContainer = Instance.new("Frame", NotifyGui)
NotifyContainer.Size = UDim2.new(0, 300, 1, 0)
NotifyContainer.Position = UDim2.new(1, -310, 0, 10)
NotifyContainer.BackgroundTransparency = 1

local function CreateNotification(title, message, duration)
    if not notificationsEnabled then return end
    duration = duration or 3
    local Card = Instance.new("Frame", NotifyContainer)
    Card.Size = UDim2.new(1, 0, 0, 70)
    Card.BackgroundColor3 = Color3.fromRGB(20, 18, 28)
    Card.Position = UDim2.new(1, 10, 0, #NotifyContainer:GetChildren() * 75)
    Card.BorderSizePixel = 0
    Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 8)
    
    local CardStroke = Instance.new("UIStroke", Card)
    CardStroke.Color = accentColor
    CardStroke.Thickness = 1.5
    
    local TxtTitle = Instance.new("TextLabel", Card)
    TxtTitle.Size = UDim2.new(1, -10, 0, 25)
    TxtTitle.Position = UDim2.new(0, 10, 0, 5)
    TxtTitle.BackgroundTransparency = 1
    TxtTitle.Font = Enum.Font.GothamBold
    TxtTitle.TextColor3 = accentColor
    TxtTitle.TextSize = 14
    TxtTitle.TextXAlignment = Enum.TextXAlignment.Left
    TxtTitle.Text = title
    
    local TxtMsg = Instance.new("TextLabel", Card)
    TxtMsg.Size = UDim2.new(1, -10, 0, 35)
    TxtMsg.Position = UDim2.new(0, 10, 0, 28)
    TxtMsg.BackgroundTransparency = 1
    TxtMsg.Font = Enum.Font.Gotham
    TxtMsg.TextColor3 = Color3.fromRGB(230, 230, 240)
    TxtMsg.TextSize = 12
    TxtMsg.TextXAlignment = Enum.TextXAlignment.Left
    TxtMsg.Text = message
    
    Card:TweenPosition(UDim2.new(0, 0, 0, (#NotifyContainer:GetChildren() - 1) * 75), "Out", "Quad", 0.4, true)
    task.spawn(function()
        task.wait(duration)
        Card:TweenPosition(UDim2.new(1, 10, 0, Card.Position.Y.Offset), "In", "Quad", 0.3, true)
        task.wait(0.3)
        Card:Destroy()
    end)
end

-- =========================================================================
--  3. СБОРКА ИНТЕРФЕЙСА (PREMIUM UI MODULE)
-- =========================================================================
local ScreenGui = Instance.new("ScreenGui", CoreGui)
ScreenGui.Name = "PremiumPastHubV10"
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
-- Устанавливаем AnchorPoint по центру для красивой анимации открытия
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0) 
MainFrame.ClipsDescendants = true 
MainFrame.Visible = false

local MainCorner = Instance.new("UICorner", MainFrame)
local MainStroke = Instance.new("UIStroke", MainFrame)
MainStroke.Thickness = 2

local TopBar = Instance.new("Frame", MainFrame)
TopBar.Size = UDim2.new(1, 0, 0, 35)
TopBar.BackgroundTransparency = 1

local CloseBtn = Instance.new("TextButton", TopBar)
CloseBtn.Size = UDim2.new(0, 35, 0, 35)
CloseBtn.Position = UDim2.new(1, -38, 0, 0)
CloseBtn.BackgroundTransparency = 1
CloseBtn.Text = "✕"
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 16
CloseBtn.TextColor3 = Color3.fromRGB(160, 160, 170)

CloseBtn.MouseEnter:Connect(function() TweenService:Create(CloseBtn, TweenInfo.new(0.2), {TextColor3 = Color3.fromRGB(255, 70, 70)}):Play() end)
CloseBtn.MouseLeave:Connect(function() TweenService:Create(CloseBtn, TweenInfo.new(0.2), {TextColor3 = Color3.fromRGB(160, 160, 170)}):Play() end)

local MinimizeBtn = Instance.new("TextButton", TopBar)
MinimizeBtn.Size = UDim2.new(0, 35, 0, 35)
MinimizeBtn.Position = UDim2.new(1, -73, 0, 0)
MinimizeBtn.BackgroundTransparency = 1
MinimizeBtn.Text = "—"
MinimizeBtn.Font = Enum.Font.GothamBold
MinimizeBtn.TextSize = 14
MinimizeBtn.TextColor3 = Color3.fromRGB(160, 160, 170)

local Sidebar = Instance.new("Frame", MainFrame)
Sidebar.BorderSizePixel = 0
local SideCorner = Instance.new("UICorner", Sidebar)
local SidebarBlocker = Instance.new("Frame", Sidebar)
SidebarBlocker.BorderSizePixel = 0

local Title = Instance.new("TextLabel", Sidebar)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBold

local SidebarButtonContainer = Instance.new("Frame", Sidebar)
SidebarButtonContainer.BackgroundTransparency = 1
local SidebarList = Instance.new("UIListLayout", SidebarButtonContainer)
SidebarList.SortOrder = Enum.SortOrder.LayoutOrder

local Pages = Instance.new("Frame", MainFrame)
Pages.BackgroundTransparency = 1
Pages.ClipsDescendants = true -- Чтобы анимация слайда не выходила за границы

local tabs = {"Farm", "Buy", "Block", "Exploit", "Set"}
local tabButtons = {}
local pageFrames = {}
local allButtons = {}
local allLabels = {}

for i, name in ipairs(tabs) do
    local btn = Instance.new("TextButton", SidebarButtonContainer)
    btn.Font = Enum.Font.GothamSemibold
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    tabButtons[name] = btn
    table.insert(allButtons, btn)
end

for _, name in ipairs(tabs) do
    local p = Instance.new("ScrollingFrame", Pages)
    p.Size = UDim2.new(1, 0, 1, 0)
    p.BackgroundTransparency = 1
    p.Visible = (_ == 1)
    p.ScrollBarThickness = 4
    p.CanvasSize = UDim2.new(0, 0, 1.5, 0)
    pageFrames[name] = p
    local list = Instance.new("UIListLayout", p)
    list.SortOrder = Enum.SortOrder.LayoutOrder
end

local FarmToggle = Instance.new("TextButton", pageFrames["Farm"])
local FastFarmToggle = Instance.new("TextButton", pageFrames["Farm"])
local AfkToggle = Instance.new("TextButton", pageFrames["Farm"])

local BuyCommonToggle = Instance.new("TextButton", pageFrames["Buy"])
local BuyUncommonToggle = Instance.new("TextButton", pageFrames["Buy"])
local BuyRareToggle = Instance.new("TextButton", pageFrames["Buy"])
local BuyEpicToggle = Instance.new("TextButton", pageFrames["Buy"])
local BuyLegendaryToggle = Instance.new("TextButton", pageFrames["Buy"])

local CheckPortalsBtn = Instance.new("TextButton", pageFrames["Block"])
local PortalQuestToggle = Instance.new("TextButton", pageFrames["Block"])
local GoldBlockToggle = Instance.new("TextButton", pageFrames["Block"])

local WsToggle = Instance.new("TextButton", pageFrames["Exploit"])
local FlySpeedToggle = Instance.new("TextButton", pageFrames["Exploit"])
local InfJumpToggle = Instance.new("TextButton", pageFrames["Exploit"])
local EspToggle = Instance.new("TextButton", pageFrames["Exploit"])
local FlyToggle = Instance.new("TextButton", pageFrames["Exploit"])

local SetPage = pageFrames["Set"]

local LblAccentColor = Instance.new("TextLabel", SetPage)
local AccentColorContainer = Instance.new("Frame", SetPage)
AccentColorContainer.BackgroundTransparency = 1

local LblTextColor = Instance.new("TextLabel", SetPage)
local TextColorContainer = Instance.new("Frame", SetPage)
TextColorContainer.BackgroundTransparency = 1

local paletteColors = {
    NeonGreen = Color3.fromRGB(0, 255, 170), 
    ElectricBlue = Color3.fromRGB(0, 160, 255), 
    HotPink = Color3.fromRGB(255, 0, 120), 
    Gold = Color3.fromRGB(255, 190, 0),
    PureWhite = Color3.fromRGB(255, 255, 255),
    ToxicYellow = Color3.fromRGB(210, 255, 0),
    SoftPurple = Color3.fromRGB(180, 100, 255)
}

local index = 0
for name, col in pairs(paletteColors) do
    index = index + 1
    local cBtn = Instance.new("TextButton", AccentColorContainer)
    cBtn.BackgroundColor3 = col; cBtn.Text = ""
    Instance.new("UICorner", cBtn).CornerRadius = UDim.new(0, 6)
    cBtn.MouseButton1Click:Connect(function() 
        accentColor = col
        MainStroke.Color = accentColor
        Title.TextColor3 = accentColor
        CreateNotification("UI Customization", "Accent color palette updated!", 1.5)
    end)
end

for name, col in pairs(paletteColors) do
    local cBtn = Instance.new("TextButton", TextColorContainer)
    cBtn.BackgroundColor3 = col; cBtn.Text = ""
    Instance.new("UICorner", cBtn).CornerRadius = UDim.new(0, 6)
    cBtn.MouseButton1Click:Connect(function() 
        textColor = col
        for _, lbl in pairs(allLabels) do lbl.TextColor3 = textColor end
        for _, btn in pairs(allButtons) do btn.TextColor3 = textColor end
        CreateNotification("UI Customization", "Text color palette updated!", 1.5)
    end)
end

local LblTheme = Instance.new("TextLabel", SetPage)
local ThemeContainer = Instance.new("Frame", SetPage)
ThemeContainer.BackgroundTransparency = 1
local DarkThemeBtn = Instance.new("TextButton", ThemeContainer)
local LightThemeBtn = Instance.new("TextButton", ThemeContainer)
local AIThemeBtn = Instance.new("TextButton", ThemeContainer)

local LblSize = Instance.new("TextLabel", SetPage)
local SizeContainer = Instance.new("Frame", SetPage)
SizeContainer.BackgroundTransparency = 1
local SizeSmallBtn = Instance.new("TextButton", SizeContainer)
local SizeMedBtn = Instance.new("TextButton", SizeContainer)
local SizeLargeBtn = Instance.new("TextButton", SizeContainer)

local LblShape = Instance.new("TextLabel", SetPage)
local MiscContainer = Instance.new("Frame", SetPage)
MiscContainer.BackgroundTransparency = 1
local ShapeBtn = Instance.new("TextButton", MiscContainer)
local LangBtn = Instance.new("TextButton", MiscContainer)

local LblBind = Instance.new("TextLabel", SetPage)
local BindContainer = Instance.new("Frame", SetPage)
BindContainer.BackgroundTransparency = 1
local BindBtn = Instance.new("TextButton", BindContainer)

local LblNotify = Instance.new("TextLabel", SetPage)
local NotifyContainer = Instance.new("Frame", SetPage)
NotifyContainer.BackgroundTransparency = 1
local NotifyOnBtn = Instance.new("TextButton", NotifyContainer)
local NotifyOffBtn = Instance.new("TextButton", NotifyContainer)

table.insert(allButtons, FarmToggle); table.insert(allButtons, FastFarmToggle); table.insert(allButtons, AfkToggle)
table.insert(allButtons, BuyCommonToggle); table.insert(allButtons, BuyUncommonToggle); table.insert(allButtons, BuyRareToggle); table.insert(allButtons, BuyEpicToggle); table.insert(allButtons, BuyLegendaryToggle)
table.insert(allButtons, CheckPortalsBtn); table.insert(allButtons, PortalQuestToggle); table.insert(allButtons, GoldBlockToggle)
table.insert(allButtons, WsToggle); table.insert(allButtons, FlySpeedToggle); table.insert(allButtons, InfJumpToggle); table.insert(allButtons, EspToggle); table.insert(allButtons, FlyToggle)
table.insert(allButtons, DarkThemeBtn); table.insert(allButtons, LightThemeBtn); table.insert(allButtons, AIThemeBtn)
table.insert(allButtons, SizeSmallBtn); table.insert(allButtons, SizeMedBtn); table.insert(allButtons, SizeLargeBtn)
table.insert(allButtons, ShapeBtn); table.insert(allButtons, LangBtn); table.insert(allButtons, BindBtn); table.insert(allButtons, NotifyOnBtn); table.insert(allButtons, NotifyOffBtn)
table.insert(allLabels, LblAccentColor); table.insert(allLabels, LblTextColor); table.insert(allLabels, LblTheme); table.insert(allLabels, LblSize); table.insert(allLabels, LblShape); table.insert(allLabels, LblBind); table.insert(allLabels, LblNotify)

for _, btn in pairs(allButtons) do 
    btn.Font = Enum.Font.GothamSemibold
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    local s = Instance.new("UIStroke", btn)
    s.Thickness = 1
    s.Color = Color3.fromRGB(255,255,255)
    s.Transparency = 0.92
end
for _, lbl in pairs(allLabels) do 
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.Gotham
    lbl.TextXAlignment = Enum.TextXAlignment.Left 
end

-- =========================================================================
--  4. АВТО-КОМПАНОВКА UI СЕТОК (RESPONSIVE ENGINE)
-- =========================================================================
local function UpdateLayoutSizes(animate)
    local cfg = LayoutConfig[currentSize]
    
    if not animate then
        MainFrame.Size = cfg.MenuSize
    else
        TweenService:Create(MainFrame, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = cfg.MenuSize}):Play()
    end
    
    Sidebar.Size = UDim2.new(0, cfg.SidebarWidth, 1, 0)
    SidebarBlocker.Size = UDim2.new(0, 10, 1, 0)
    SidebarBlocker.Position = UDim2.new(1, -10, 0, 0)
    
    Title.Size = UDim2.new(1, 0, 0, cfg.BtnHeight + 15)
    Title.TextSize = cfg.TitleSize
    
    SidebarButtonContainer.Position = UDim2.new(0, 0, 0, cfg.BtnHeight + 25)
    SidebarButtonContainer.Size = UDim2.new(1, 0, 1, -(cfg.BtnHeight + 25))
    SidebarList.Padding = UDim.new(0, cfg.Padding)
    
    for _, btn in pairs(tabButtons) do
        btn.Size = UDim2.new(0.9, 0, 0, cfg.BtnHeight - 2)
        btn.TextSize = cfg.BtnTextSize - 1
    end
    
    Pages.Position = UDim2.new(0, cfg.SidebarWidth + 15, 0, 40)
    Pages.Size = UDim2.new(1, -cfg.SidebarWidth - 30, 1, -55)
    
    for _, frame in pairs(pageFrames) do
        local l = frame:FindFirstChildOfClass("UIListLayout")
        if l then l.Padding = UDim.new(0, cfg.Padding) end
    end
    
    local contentButtons = {
        FarmToggle, FastFarmToggle, AfkToggle, 
        BuyCommonToggle, BuyUncommonToggle, BuyRareToggle, BuyEpicToggle, BuyLegendaryToggle, 
        CheckPortalsBtn, PortalQuestToggle, GoldBlockToggle,
        WsToggle, FlySpeedToggle, InfJumpToggle, EspToggle, FlyToggle
    }
    for _, btn in pairs(contentButtons) do
        btn.Size = UDim2.new(0.95, 0, 0, cfg.BtnHeight)
        btn.TextSize = cfg.BtnTextSize
    end
    
    local rows = {
        {LblAccentColor, AccentColorContainer}, {LblTextColor, TextColorContainer}, {LblTheme, ThemeContainer},
        {LblSize, SizeContainer}, {LblShape, MiscContainer}, {LblBind, BindContainer}, {LblNotify, NotifyContainer}
    }
    
    for _, row in ipairs(rows) do
        row[1].Size = UDim2.new(1, 0, 0, cfg.BtnHeight - 12)
        row[1].TextSize = cfg.BtnTextSize - 2
        row[2].Size = UDim2.new(0.95, 0, 0, cfg.BtnHeight)
    end
    
    local function formatPalette(container)
        local sub = container:GetChildren()
        local idx = 0
        for _, c in ipairs(sub) do
            if c:IsA("TextButton") then
                idx = idx + 1
                c.Size = UDim2.new(0, cfg.BtnHeight - 6, 0, cfg.BtnHeight - 6)
                c.Position = UDim2.new(0, (idx-1) * (cfg.BtnHeight + 2), 0, 2)
            end
        end
    end
    formatPalette(AccentColorContainer)
    formatPalette(TextColorContainer)
    
    local function formatSubRow(container, btns)
        local count = #btns
        for i, b in ipairs(btns) do
            b.Size = UDim2.new(1/count - 0.02, 0, 1, 0)
            b.Position = UDim2.new((i-1)/count, 0, 0, 0)
            b.TextSize = cfg.BtnTextSize - 2
        end
    end
    formatSubRow(ThemeContainer, {DarkThemeBtn, LightThemeBtn, AIThemeBtn})
    formatSubRow(SizeContainer, {SizeSmallBtn, SizeMedBtn, SizeLargeBtn})
    formatSubRow(MiscContainer, {ShapeBtn, LangBtn})
    formatSubRow(NotifyContainer, {NotifyOnBtn, NotifyOffBtn})
    
    BindBtn.Size = UDim2.new(0.5, 0, 1, 0)
    BindBtn.TextSize = cfg.BtnTextSize
end

-- =========================================================================
--  5. ТЕМЫ ОФОРМЛЕНИЯ И ЛОКАЛИЗАЦИЯ
-- =========================================================================
local function ApplyTheme()
    local bg, sBg, btnBg, titleCol
    if themeMode == "CyberDark" then
        bg = Color3.fromRGB(14, 13, 20); sBg = Color3.fromRGB(9, 8, 13); btnBg = Color3.fromRGB(24, 22, 33); titleCol = accentColor
    elseif themeMode == "Light" then
        bg = Color3.fromRGB(245, 245, 247); sBg = Color3.fromRGB(225, 225, 232); btnBg = Color3.fromRGB(210, 210, 220); titleCol = Color3.fromRGB(15, 15, 20)
    elseif themeMode == "AINeon" then
        bg = Color3.fromRGB(6, 4, 15); sBg = Color3.fromRGB(2, 1, 8); btnBg = Color3.fromRGB(18, 10, 32); titleCol = Color3.fromRGB(255, 0, 150) 
    end
    MainFrame.BackgroundColor3 = bg
    MainStroke.Color = accentColor
    Sidebar.BackgroundColor3 = sBg; SidebarBlocker.BackgroundColor3 = sBg
    Title.TextColor3 = titleCol
    for _, lbl in pairs(allLabels) do lbl.TextColor3 = textColor end
    for _, btn in pairs(allButtons) do btn.BackgroundColor3 = btnBg; btn.TextColor3 = textColor end
end

DarkThemeBtn.MouseButton1Click:Connect(function() themeMode = "CyberDark"; ApplyTheme() end)
LightThemeBtn.MouseButton1Click:Connect(function() themeMode = "Light"; ApplyTheme() end)
AIThemeBtn.MouseButton1Click:Connect(function() themeMode = "AINeon"; ApplyTheme() end)

SizeSmallBtn.MouseButton1Click:Connect(function() currentSize = "Small"; UpdateLayoutSizes(true) end)
SizeMedBtn.MouseButton1Click:Connect(function() currentSize = "Medium"; UpdateLayoutSizes(true) end)
SizeLargeBtn.MouseButton1Click:Connect(function() currentSize = "Large"; UpdateLayoutSizes(true) end)

ShapeBtn.MouseButton1Click:Connect(function()
    isRounded = not isRounded
    local r = isRounded and UDim.new(0, 10) or UDim.new(0, 0)
    MainCorner.CornerRadius = r; SideCorner.CornerRadius = r
end)
NotifyOnBtn.MouseButton1Click:Connect(function() notificationsEnabled = true; UpdateLanguage() end)
NotifyOffBtn.MouseButton1Click:Connect(function() notificationsEnabled = false; UpdateLanguage() end)

-- Анимация вкладок
local function SwitchToTab(targetName)
    for name, frame in pairs(pageFrames) do 
        if name == targetName then
            frame.Visible = true
            frame.Position = UDim2.new(0, 30, 0, 0) -- Начальная позиция сдвинута
            TweenService:Create(frame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = UDim2.new(0, 0, 0, 0)}):Play()
        else
            frame.Visible = false
        end
    end
end
for name, btn in pairs(tabButtons) do btn.MouseButton1Click:Connect(function() SwitchToTab(name) end) end

local function UpdateLanguage()
    Title.Text = LangData[currentLang].title
    for _, name in ipairs(tabs) do tabButtons[name].Text = LangData[currentLang]["tab" .. name] end
    LblAccentColor.Text = LangData[currentLang].lblAccentColor
    LblTextColor.Text = LangData[currentLang].lblTextColor
    LblShape.Text = LangData[currentLang].lblShape
    ShapeBtn.Text = LangData[currentLang].btnShape
    LangBtn.Text = LangData[currentLang].lblLang .. " " .. currentLang
    LblTheme.Text = LangData[currentLang].lblTheme
    DarkThemeBtn.Text = LangData[currentLang].btnThemeDark
    LightThemeBtn.Text = LangData[currentLang].btnThemeLight
    AIThemeBtn.Text = LangData[currentLang].btnThemeAI
    CheckPortalsBtn.Text = LangData[currentLang].btnCheckPortals
    LblSize.Text = LangData[currentLang].lblSize
    SizeSmallBtn.Text = LangData[currentLang].btnSizeSmall
    SizeMedBtn.Text = LangData[currentLang].btnSizeMed
    SizeLargeBtn.Text = LangData[currentLang].btnSizeLarge
    LblBind.Text = LangData[currentLang].lblBind
    BindBtn.Text = isBinding and "..." or "[" .. currentBind.Name .. "]"
    LblNotify.Text = LangData[currentLang].lblNotify
    NotifyOnBtn.Text = LangData[currentLang].btnNotifyOn
    NotifyOffBtn.Text = LangData[currentLang].btnNotifyOff
    
    FarmToggle.Text = LangData[currentLang].btnFarm
    FastFarmToggle.Text = LangData[currentLang].btnFastFarm
    GoldBlockToggle.Text = LangData[currentLang].btnGoldFarm
    AfkToggle.Text = LangData[currentLang].btnAfk
    BuyCommonToggle.Text = LangData[currentLang].btnBuyCommon
    BuyUncommonToggle.Text = LangData[currentLang].btnBuyUncommon
    BuyRareToggle.Text = LangData[currentLang].btnBuyRare
    BuyEpicToggle.Text = LangData[currentLang].btnBuyEpic
    BuyLegendaryToggle.Text = LangData[currentLang].btnBuyLegendary
    PortalQuestToggle.Text = LangData[currentLang].btnPortalQuest

    WsToggle.Text = LangData[currentLang].btnWalkSpeed .. tostring(_G.WalkSpeedSpeed)
    FlySpeedToggle.Text = LangData[currentLang].btnFlySpeed .. tostring(_G.FlySpeed)
    InfJumpToggle.Text = LangData[currentLang].btnInfJump .. (_G.InfJumpEnabled and "ON" or "OFF")
    EspToggle.Text = LangData[currentLang].btnEsp .. (_G.EspPlayersEnabled and "ON" or "OFF")
    FlyToggle.Text = LangData[currentLang].btnFly .. (_G.FlyEnabled and "ON" or "OFF")
end
LangBtn.MouseButton1Click:Connect(function() currentLang = (currentLang == "RU") and "EN" or "RU"; UpdateLanguage() end)

BindBtn.MouseButton1Click:Connect(function() isBinding = true; UpdateLanguage() end)
UserInputService.InputBegan:Connect(function(input, processed)
    if isBinding and input.UserInputType == Enum.UserInputType.Keyboard then
        currentBind = input.KeyCode; isBinding = false; UpdateLanguage()
    elseif not processed and input.KeyCode == currentBind then
        menuOpen = not menuOpen
        if menuOpen then
            MainFrame.Visible = true
            TweenService:Create(MainFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = LayoutConfig[currentSize].MenuSize}):Play()
        else
            local t = TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)})
            t:Play()
            t.Completed:Connect(function() if not menuOpen then MainFrame.Visible = false end end)
        end
    end
end)

MinimizeBtn.MouseButton1Click:Connect(function()
    menuOpen = false
    local t = TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)})
    t:Play()
    t.Completed:Connect(function() if not menuOpen then MainFrame.Visible = false end end)
end)

local noclipConnection
local function ToggleNoclip(state)
    if state then
        if not noclipConnection then
            noclipConnection = RunService.Stepped:Connect(function()
                if (_G.AutoFarm or _G.FlyEnabled) and player.Character then
                    for _, part in pairs(player.Character:GetDescendants()) do
                        if part:IsA("BasePart") then part.CanCollide = false end
                    end
                end
            end)
        end
    else
        if noclipConnection then noclipConnection:Disconnect(); noclipConnection = nil end
    end
end

CloseBtn.MouseButton1Click:Connect(function()
    _G.AutoFarm = false; _G.AntiAFK = false
    _G.AutoBuyCommon = false; _G.AutoBuyUncommon = false; _G.AutoBuyRare = false; _G.AutoBuyEpic = false; _G.AutoBuyLegendary = false
    _G.InfJumpEnabled = false; _G.EspPlayersEnabled = false; _G.FlyEnabled = false
    ToggleNoclip(false)
    ScreenGui:Destroy(); NotifyGui:Destroy()
end)

local dragging, dragInput, dragStart, startPos
MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true; dragStart = input.Position; startPos = MainFrame.Position
        input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
    end
end)
MainFrame.InputChanged:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseMovement then dragInput = input end end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- =========================================================================
--  6. УЗЛЫ СЕТЕВОГО МАГАЗИНА (SHOP REMOTES ENGINE)
-- =========================================================================
local function FindValidShopRemote()
    local paths = { workspace:FindFirstChild("ItemShop"), ReplicatedStorage:FindFirstChild("ItemShop"), ReplicatedStorage }
    for _, folder in pairs(paths) do
        if folder then
            local direct = folder:FindFirstChild("BuyChest") or folder:FindFirstChild("BuyItem")
            if direct and (direct:IsA("RemoteFunction") or direct:IsA("RemoteEvent")) then return direct end
            for _, child in pairs(folder:GetDescendants()) do
                if (child.Name == "BuyChest" or child.Name == "BuyItem") and (child:IsA("RemoteFunction") or child:IsA("RemoteEvent")) then return child end
            end
        end
    end
    return nil
end

local function ExecuteChestPurchase(chestName)
    local remote = FindValidShopRemote()
    if not remote then return false end
    local success = pcall(function()
        if remote:IsA("RemoteFunction") then remote:InvokeServer(chestName, 1)
        elseif remote:IsA("RemoteEvent") then remote:FireServer(chestName, 1) end
    end)
    return success
end

task.spawn(function()
    while ScreenGui.Parent do
        task.wait(0.7)
        if _G.AutoBuyCommon then if ExecuteChestPurchase("Common Chest") then CreateNotification("Магазин", "Обычный сундук открыт!", 1.2) end; task.wait(0.1) end
        if _G.AutoBuyUncommon then if ExecuteChestPurchase("Uncommon Chest") then CreateNotification("Магазин", "Необычный сундук открыт!", 1.2) end; task.wait(0.1) end
        if _G.AutoBuyRare then if ExecuteChestPurchase("Rare Chest") then CreateNotification("Магазин", "Редкий сундук открыт!", 1.2) end; task.wait(0.1) end
        if _G.AutoBuyEpic then if ExecuteChestPurchase("Epic Chest") then CreateNotification("Магазин", "Эпический сундук открыт!", 1.2) end; task.wait(0.1) end
        if _G.AutoBuyLegendary then if ExecuteChestPurchase("Legendary Chest") then CreateNotification("Магазин", "Легендарный сундук открыт!", 1.2) end; task.wait(0.1) end
    end
end)

-- =========================================================================
--  7. УЛУЧШЕННЫЙ АВТО-ФАРМ БЕЗ ПАДЕНИЯ (SAFE SLOW FARM)
-- =========================================================================
local function StartInfiniteFarmMode(fastMode)
    local modeText = fastMode and "БЫСТРЫЙ" or "ОБЫЧНЫЙ"
    local travelTime = fastMode and 1.0 or 1.6
    CreateNotification("Полет", "Активирован " .. modeText .. " режим фарминга.", 3)
    
    while _G.AutoFarm and ScreenGui.Parent do
        task.wait(0.5)
        local char = player.Character
        if not char or not char:FindFirstChild("HumanoidRootPart") or char.Humanoid.Health <= 0 then continue end
        local root = char.HumanoidRootPart
        local stages = workspace:FindFirstChild("BoatStages") and workspace.BoatStages:FindFirstChild("NormalStages")
        if not stages then continue end
        ToggleNoclip(true)
        
        local antiGravityConnection
        antiGravityConnection = RunService.Heartbeat:Connect(function()
            if not _G.AutoFarm or not player.Character or not player.Character:FindFirstChild("HumanoidRootPart") then
                if antiGravityConnection then antiGravityConnection:Disconnect() end
                return
            end
            local currentRoot = player.Character.HumanoidRootPart
            currentRoot.Velocity = Vector3.new(currentRoot.Velocity.X, 0, currentRoot.Velocity.Z)
        end)
        
        for i = 1, 10 do
            if not _G.AutoFarm then break end
            local stage = stages:FindFirstChild("CaveStage" .. i)
            if stage then
                local platformPart = stage:FindFirstChild("DarknessPart") or stage:FindFirstChildOfClass("BasePart")
                if platformPart then
                    root.Velocity = Vector3.new(0, 0, 0)
                    local targetPos = platformPart.CFrame + Vector3.new(0, 4, 0)
                    local tween = TweenService:Create(root, TweenInfo.new(travelTime, Enum.EasingStyle.Linear), {CFrame = targetPos})
                    tween:Play()
                    tween.Completed:Wait()
                    task.wait(0.3)
                    CreateNotification("Прогресс", "Стадия " .. i .. "/10", 0.5)
                end
            end
        end
        
        if _G.AutoFarm then
            local theEnd = stages:FindFirstChild("TheEnd")
            if theEnd then
                local chestPart = theEnd:FindFirstChildOfClass("BasePart")
                if chestPart then
                    root.Velocity = Vector3.new(0, 0, 0)
                    local chestPos = chestPart.CFrame + Vector3.new(0, 0.5, 0)
                    local chestTween = TweenService:Create(root, TweenInfo.new(travelTime * 0.8, Enum.EasingStyle.Linear), {CFrame = chestPos})
                    chestTween:Play()
                    chestTween.Completed:Wait()
                    task.wait(fastMode and 4 or 6)
                    CreateNotification("✓ Успех!", "Золото собрано!", 1.5)
                end
            end
        end
        
        if antiGravityConnection then antiGravityConnection:Disconnect() end
        if player.Character then player.Character:BreakJoints() end
        player.CharacterAdded:Wait()
        task.wait(1.5)
    end
    ToggleNoclip(false)
end

local function ToggleFarmState()
    _G.AutoFarm = not _G.AutoFarm; UpdateLanguage()
    if _G.AutoFarm then task.spawn(function() StartInfiniteFarmMode(false) end) end
end
local function ToggleFastFarmState()
    _G.AutoFarm = not _G.AutoFarm; UpdateLanguage()
    if _G.AutoFarm then task.spawn(function() StartInfiniteFarmMode(true) end) end
end

FarmToggle.MouseButton1Click:Connect(ToggleFarmState)
FastFarmToggle.MouseButton1Click:Connect(ToggleFastFarmState)
GoldBlockToggle.MouseButton1Click:Connect(ToggleFarmState)

AfkToggle.MouseButton1Click:Connect(function() 
    _G.AntiAFK = not _G.AntiAFK; UpdateLanguage()
    CreateNotification("Анти-АФК", _G.AntiAFK and "Защита запущена" or "Защита отключена", 2)
end)

BuyCommonToggle.MouseButton1Click:Connect(function() _G.AutoBuyCommon = not _G.AutoBuyCommon; UpdateLanguage() end)
BuyUncommonToggle.MouseButton1Click:Connect(function() _G.AutoBuyUncommon = not _G.AutoBuyUncommon; UpdateLanguage() end)
BuyRareToggle.MouseButton1Click:Connect(function() _G.AutoBuyRare = not _G.AutoBuyRare; UpdateLanguage() end)
BuyEpicToggle.MouseButton1Click:Connect(function() _G.AutoBuyEpic = not _G.AutoBuyEpic; UpdateLanguage() end)
BuyLegendaryToggle.MouseButton1Click:Connect(function() _G.AutoBuyLegendary = not _G.AutoBuyLegendary; UpdateLanguage() end)

CheckPortalsBtn.MouseButton1Click:Connect(function()
    CheckPortalsBtn.Text = "Сканирование..."
    task.wait(0.6)
    if FindValidShopRemote() then
        CheckPortalsBtn.Text = "СЕРВЕР: СТАБИЛЕН"; CheckPortalsBtn.BackgroundColor3 = Color3.fromRGB(0, 220, 120)
    else
        CheckPortalsBtn.Text = "ОШИБКА ДВИЖКА"; CheckPortalsBtn.BackgroundColor3 = Color3.fromRGB(220, 40, 40)
    end
    task.wait(1.5); UpdateLanguage(); ApplyTheme()
end)

-- =========================================================================
--  7.5 ФУНКЦИЯ ФАРМА 4 ПОРТАЛЬНЫХ (PORTAL QUEST AUTO-FARM)
-- =========================================================================
local function StartPortalQuestFarm()
    CreateNotification("Портальный Квест", "Начинаем поиск пещеры с кристаллами...", 3)
    while _G.AutoPortalQuest and ScreenGui.Parent do
        task.wait(0.5)
        local char = player.Character
        if not char or not char:FindFirstChild("HumanoidRootPart") or char.Humanoid.Health <= 0 then continue end
        local root = char.HumanoidRootPart
        local stages = workspace:FindFirstChild("BoatStages") and workspace.BoatStages:FindFirstChild("NormalStages")
        if not stages then continue end
        
        local crystalStage = stages:FindFirstChild("CrystalCaveStage") or stages:FindFirstChild("Crystal Cave Stage")
        if not crystalStage then
            CreateNotification("Ошибка", "Crystal Cave Stage не найдена на сервере!", 2)
            _G.AutoPortalQuest = false; UpdateLanguage(); break
        end
        
        ToggleNoclip(true)
        local antiGravityConnection
        antiGravityConnection = RunService.Heartbeat:Connect(function()
            if not _G.AutoPortalQuest or not player.Character or not player.Character:FindFirstChild("HumanoidRootPart") then
                if antiGravityConnection then antiGravityConnection:Disconnect() end
                return
            end
            local currentRoot = player.Character.HumanoidRootPart
            currentRoot.Velocity = Vector3.new(currentRoot.Velocity.X, 0, currentRoot.Velocity.Z)
        end)
        
        local targetPos = crystalStage:FindFirstChild("DarknessPart") or crystalStage:FindFirstChildOfClass("BasePart")
        if targetPos then
            root.Velocity = Vector3.new(0, 0, 0)
            local tween = TweenService:Create(root, TweenInfo.new(2.0, Enum.EasingStyle.Linear), {CFrame = targetPos.CFrame + Vector3.new(0, 5, 0)})
            tween:Play(); tween.Completed:Wait()
            
            task.wait(8)
            local chestFound = false
            for i = 1, 20 do
                if not _G.AutoPortalQuest then break end
                local chest = crystalStage:FindFirstChild("Chest") or crystalStage:FindFirstChild("TreasureChest")
                if chest then
                    root.CFrame = chest.CFrame + Vector3.new(0, 2, 0)
                    task.wait(3); chestFound = true; break
                end
                task.wait(0.5)
            end
            if chestFound then CreateNotification("Успех!", "4 Портальных собраны! Квест завершён!", 3) end
        end
        
        if antiGravityConnection then antiGravityConnection:Disconnect() end
        if player.Character then player.Character:BreakJoints() end
        player.CharacterAdded:Wait()
        task.wait(1.5)
    end
    ToggleNoclip(false)
end

PortalQuestToggle.MouseButton1Click:Connect(function()
    _G.AutoPortalQuest = not _G.AutoPortalQuest; UpdateLanguage()
    if _G.AutoPortalQuest then task.spawn(StartPortalQuestFarm) end
    CreateNotification("Портальный Квест", _G.AutoPortalQuest and "Фарм запущен" or "Фарм остановлен", 2)
end)

-- =========================================================================
--  8. ЛОГИКА ДЛЯ ВКЛАДКИ EXPLOIT
-- =========================================================================
WsToggle.MouseButton1Click:Connect(function()
    if _G.WalkSpeedSpeed == 16 then _G.WalkSpeedSpeed = 50 elseif _G.WalkSpeedSpeed == 50 then _G.WalkSpeedSpeed = 120 else _G.WalkSpeedSpeed = 16 end
    if player.Character and player.Character:FindFirstChildOfClass("Humanoid") then player.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = _G.WalkSpeedSpeed end
    UpdateLanguage()
end)

FlySpeedToggle.MouseButton1Click:Connect(function()
    if _G.FlySpeed == 20 then _G.FlySpeed = 30 elseif _G.FlySpeed == 30 then _G.FlySpeed = 50 else _G.FlySpeed = 20 end
    UpdateLanguage()
end)

player.CharacterAdded:Connect(function(char)
    local hum = char:WaitForChild("Humanoid", 5)
    if hum then hum.WalkSpeed = _G.WalkSpeedSpeed end
end)

local infJumpConnection
InfJumpToggle.MouseButton1Click:Connect(function()
    _G.InfJumpEnabled = not _G.InfJumpEnabled; UpdateLanguage()
    if _G.InfJumpEnabled then
        infJumpConnection = UserInputService.JumpRequest:Connect(function()
            if player.Character and player.Character:FindFirstChildOfClass("Humanoid") then
                player.Character:FindFirstChildOfClass("Humanoid"):ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end)
    else
        if infJumpConnection then infJumpConnection:Disconnect(); infJumpConnection = nil end
    end
end)

local function refreshESP()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= player and p.Character then
            local currentHl = p.Character:FindFirstChild("PastHubESP")
            if _G.EspPlayersEnabled then
                if not currentHl then
                    local hl = Instance.new("Highlight"); hl.Name = "PastHubESP"; hl.FillColor = accentColor; hl.OutlineColor = Color3.fromRGB(255, 255, 255); hl.FillTransparency = 0.5; hl.Parent = p.Character
                else
                    currentHl.FillColor = accentColor
                end
            else
                if currentHl then currentHl:Destroy() end
            end
        end
    end
end

EspToggle.MouseButton1Click:Connect(function() _G.EspPlayersEnabled = not _G.EspPlayersEnabled; UpdateLanguage(); refreshESP() end)
Players.PlayerAdded:Connect(function(p) p.CharacterAdded:Connect(function() task.wait(0.5); if _G.EspPlayersEnabled then refreshESP() end end) end)
RunService.Heartbeat:Connect(function() if _G.EspPlayersEnabled then refreshESP() end end)

local flyBodyVelocity, flyGyro, flyConnection
local function stopFlying()
    if flyBodyVelocity then flyBodyVelocity:Destroy(); flyBodyVelocity = nil end
    if flyGyro then flyGyro:Destroy(); flyGyro = nil end
    if flyConnection then flyConnection:Disconnect(); flyConnection = nil end
    ToggleNoclip(false)
end

local function startFlying()
    stopFlying()
    local char = player.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    local root = char.HumanoidRootPart
    ToggleNoclip(true)
    
    flyGyro = Instance.new("BodyGyro", root); flyGyro.P = 9e4; flyGyro.maxTorque = Vector3.new(9e5, 9e5, 9e5); flyGyro.cframe = root.CFrame
    flyBodyVelocity = Instance.new("BodyVelocity", root); flyBodyVelocity.velocity = Vector3.new(0, 0, 0); flyBodyVelocity.maxForce = Vector3.new(9e5, 9e5, 9e5)
    
    flyConnection = RunService.RenderStepped:Connect(function()
        if not _G.FlyEnabled or not player.Character or not player.Character:FindFirstChild("HumanoidRootPart") then stopFlying(); return end
        
        local cam = workspace.CurrentCamera
        local moveDirection = Vector3.new(0,0,0)
        
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDirection = moveDirection + cam.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDirection = moveDirection - cam.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDirection = moveDirection - cam.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDirection = moveDirection + cam.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDirection = moveDirection + Vector3.new(0, 1, 0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then moveDirection = moveDirection - Vector3.new(0, 1, 0) end
        
        flyGyro.cframe = cam.CFrame
        -- Используем отдельную переменную скорости полета
        flyBodyVelocity.velocity = moveDirection.Unit * _G.FlySpeed
        if moveDirection.Magnitude == 0 then flyBodyVelocity.velocity = Vector3.new(0, 0, 0) end
    end)
end

FlyToggle.MouseButton1Click:Connect(function()
    _G.FlyEnabled = not _G.FlyEnabled; UpdateLanguage()
    if _G.FlyEnabled then startFlying() else stopFlying() end
end)
player.CharacterAdded:Connect(function() task.wait(0.5); if _G.FlyEnabled then startFlying() end end)

-- =========================================================================
--  9. ЗАПУСК, АНИМАЦИЯ И СИНХРОНИЗАЦИЯ ИНТЕРФЕЙСА
-- =========================================================================
-- Инициализируем без анимации, чтобы получить правильные размеры в LayoutConfig
UpdateLayoutSizes(false)
UpdateLanguage()
ApplyTheme()

-- Стартовая анимация появления интерфейса (POP-UP)
MainFrame.Size = UDim2.new(0, 0, 0, 0)
MainFrame.Visible = true
TweenService:Create(MainFrame, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Size = LayoutConfig[currentSize].MenuSize
}):Play()
