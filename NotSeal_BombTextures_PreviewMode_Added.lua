-- NOTSEAL BOMB TEXTURES
-- Dark Pastel Blue UI

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- KEY SYSTEM + 25 SECOND LOADING SCREEN
local SCRIPT_KEY = "SEALX2026"
local keyGui = Instance.new("ScreenGui")
keyGui.Name = "NotSealKeySystem"
keyGui.ResetOnSpawn = false
keyGui.IgnoreGuiInset = true
keyGui.DisplayOrder = 10000
keyGui.Parent = playerGui

local keyBackground = Instance.new("Frame")
keyBackground.Size = UDim2.fromScale(1, 1)
keyBackground.BackgroundColor3 = Color3.fromRGB(12, 18, 31)
keyBackground.BackgroundTransparency = 0.12
keyBackground.BorderSizePixel = 0
keyBackground.Parent = keyGui

local keyPanel = Instance.new("Frame")
keyPanel.Size = UDim2.fromOffset(360, 220)
keyPanel.Position = UDim2.new(0.5, -180, 0.5, -110)
keyPanel.BackgroundColor3 = Color3.fromRGB(23, 38, 62)
keyPanel.BorderSizePixel = 0
keyPanel.Parent = keyBackground
Instance.new("UICorner", keyPanel).CornerRadius = UDim.new(0, 16)
local keyStroke = Instance.new("UIStroke")
keyStroke.Color = Color3.fromRGB(95, 190, 255)
keyStroke.Thickness = 2
keyStroke.Parent = keyPanel

local keyTitle = Instance.new("TextLabel")
keyTitle.Size = UDim2.new(1, -24, 0, 42)
keyTitle.Position = UDim2.fromOffset(12, 16)
keyTitle.BackgroundTransparency = 1
keyTitle.Text = "NOTSEAL BOMB TEXTURES"
keyTitle.TextColor3 = Color3.fromRGB(230, 245, 255)
keyTitle.TextSize = 20
keyTitle.Font = Enum.Font.FredokaOne
keyTitle.Parent = keyPanel

local keyHint = Instance.new("TextLabel")
keyHint.Size = UDim2.new(1, -30, 0, 25)
keyHint.Position = UDim2.fromOffset(15, 61)
keyHint.BackgroundTransparency = 1
keyHint.Text = "Enter your access key"
keyHint.TextColor3 = Color3.fromRGB(157, 194, 222)
keyHint.TextSize = 14
keyHint.Font = Enum.Font.FredokaOne
keyHint.Parent = keyPanel

local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(1, -48, 0, 42)
keyBox.Position = UDim2.fromOffset(24, 96)
keyBox.BackgroundColor3 = Color3.fromRGB(226, 232, 240)
keyBox.TextColor3 = Color3.fromRGB(35, 43, 57)
keyBox.PlaceholderColor3 = Color3.fromRGB(115, 125, 140)
keyBox.PlaceholderText = "Enter key..."
keyBox.Text = ""
keyBox.ClearTextOnFocus = false
keyBox.TextSize = 16
keyBox.Font = Enum.Font.FredokaOne
keyBox.Parent = keyPanel
Instance.new("UICorner", keyBox).CornerRadius = UDim.new(0, 9)

local keyButton = Instance.new("TextButton")
keyButton.Size = UDim2.new(1, -48, 0, 38)
keyButton.Position = UDim2.fromOffset(24, 151)
keyButton.BackgroundColor3 = Color3.fromRGB(95, 190, 255)
keyButton.TextColor3 = Color3.fromRGB(15, 30, 48)
keyButton.Text = "UNLOCK"
keyButton.TextSize = 16
keyButton.Font = Enum.Font.FredokaOne
keyButton.BorderSizePixel = 0
keyButton.Parent = keyPanel
Instance.new("UICorner", keyButton).CornerRadius = UDim.new(0, 9)

local keyAccepted = false
local function checkKey()
    if keyBox.Text == SCRIPT_KEY then
        keyAccepted = true
    else
        keyHint.Text = "Incorrect key. Try again."
        keyHint.TextColor3 = Color3.fromRGB(255, 130, 145)
        keyBox.Text = ""
    end
end
keyButton.Activated:Connect(checkKey)
keyBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then checkKey() end
end)

repeat task.wait() until keyAccepted
keyGui:Destroy()

local loadingGui = Instance.new("ScreenGui")
loadingGui.Name = "NotSealLoadingScreen"
loadingGui.ResetOnSpawn = false
loadingGui.IgnoreGuiInset = true
loadingGui.DisplayOrder = 10000
loadingGui.Parent = playerGui

local loadingBackground = Instance.new("Frame")
loadingBackground.Size = UDim2.fromScale(1, 1)
loadingBackground.BackgroundColor3 = Color3.fromRGB(12, 18, 31)
loadingBackground.BorderSizePixel = 0
loadingBackground.Parent = loadingGui

local loadingTitle = Instance.new("TextLabel")
loadingTitle.Size = UDim2.new(1, -40, 0, 54)
loadingTitle.Position = UDim2.new(0, 20, 0.5, -55)
loadingTitle.BackgroundTransparency = 1
loadingTitle.Text = "bomb textures scripts <3"
loadingTitle.TextColor3 = Color3.fromRGB(230, 245, 255)
loadingTitle.TextSize = 25
loadingTitle.Font = Enum.Font.FredokaOne
loadingTitle.Parent = loadingBackground

local loadingSub = Instance.new("TextLabel")
loadingSub.Size = UDim2.new(1, -40, 0, 30)
loadingSub.Position = UDim2.new(0, 20, 0.5, 3)
loadingSub.BackgroundTransparency = 1
loadingSub.Text = "Loading..."
loadingSub.TextColor3 = Color3.fromRGB(157, 194, 222)
loadingSub.TextSize = 15
loadingSub.Font = Enum.Font.FredokaOne
loadingSub.Parent = loadingBackground

local loadingBarBack = Instance.new("Frame")
loadingBarBack.Size = UDim2.new(0.55, 0, 0, 8)
loadingBarBack.Position = UDim2.new(0.225, 0, 0.5, 45)
loadingBarBack.BackgroundColor3 = Color3.fromRGB(32, 52, 80)
loadingBarBack.BorderSizePixel = 0
loadingBarBack.Parent = loadingBackground
Instance.new("UICorner", loadingBarBack).CornerRadius = UDim.new(1, 0)
local loadingBar = Instance.new("Frame")
loadingBar.Size = UDim2.new(0, 0, 1, 0)
loadingBar.BackgroundColor3 = Color3.fromRGB(95, 190, 255)
loadingBar.BorderSizePixel = 0
loadingBar.Parent = loadingBarBack
Instance.new("UICorner", loadingBar).CornerRadius = UDim.new(1, 0)

local loadingMessages = {
    {Text = "bomb textures scripts <3", Duration = 5},
    {Text = "don't pass the script without permission.", Duration = 10},
    {Text = "tysm for buying the script!", Duration = 10},
}
local elapsed = 0
for index, message in ipairs(loadingMessages) do
    -- Soft cross-fade between loading messages.
    if index > 1 then
        local fadeOut = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        TweenService:Create(loadingTitle, fadeOut, {TextTransparency = 1, TextSize = 20}):Play()
        TweenService:Create(loadingSub, fadeOut, {TextTransparency = 1}):Play()
        task.wait(0.36)
    end

    loadingTitle.Text = message.Text
    loadingTitle.TextTransparency = 1
    loadingTitle.TextSize = 20
    loadingSub.Text = "Loading..."
    loadingSub.TextTransparency = 1

    local fadeIn = TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    TweenService:Create(loadingTitle, fadeIn, {TextTransparency = 0, TextSize = 25}):Play()
    TweenService:Create(loadingSub, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()

    local startTime = os.clock()
    while os.clock() - startTime < message.Duration do
        elapsed = elapsed + task.wait(0.1)
        loadingBar.Size = UDim2.new(math.clamp(elapsed / 25, 0, 1), 0, 1, 0)
    end
end
loadingGui:Destroy()

local old = playerGui:FindFirstChild("BombTextureMenu")
if old then old:Destroy() end

-- COLORS

local C = {
    Background = Color3.fromRGB(17, 25, 43),
    Header = Color3.fromRGB(23, 38, 62),
    White = Color3.fromRGB(32, 52, 80),
    Gold = Color3.fromRGB(95, 190, 255),
    GoldLight = Color3.fromRGB(46, 112, 164),
    Text = Color3.fromRGB(230, 245, 255),
    Muted = Color3.fromRGB(157, 194, 222),
    Green = Color3.fromRGB(117, 218, 190),
    Pink = Color3.fromRGB(177, 170, 240),
    Row = Color3.fromRGB(27, 43, 68),
}

-- MENU THEMES (backgrounds shown in the user's video)
local ThemeOrder = {"White Forest", "Blue Aurora", "Night", "Cherry Blossom", "Blue Lake", "Red Forest"}
local Themes = {
    ["White Forest"] = {
        Image = "rbxassetid://98060637769687",
        Background = Color3.fromRGB(43, 44, 49), Header = Color3.fromRGB(59, 61, 67),
        White = Color3.fromRGB(83, 86, 94), Gold = Color3.fromRGB(220, 224, 231),
        GoldLight = Color3.fromRGB(142, 150, 163), Text = Color3.fromRGB(250, 250, 252),
        Muted = Color3.fromRGB(207, 211, 218), Green = Color3.fromRGB(151, 205, 177),
        Pink = Color3.fromRGB(222, 205, 218), Row = Color3.fromRGB(69, 72, 80),
    },
    ["Blue Aurora"] = {
        Image = "rbxassetid://129652144801846",
        Background = Color3.fromRGB(17, 25, 43), Header = Color3.fromRGB(23, 38, 62),
        White = Color3.fromRGB(32, 52, 80), Gold = Color3.fromRGB(95, 190, 255),
        GoldLight = Color3.fromRGB(46, 112, 164), Text = Color3.fromRGB(230, 245, 255),
        Muted = Color3.fromRGB(157, 194, 222), Green = Color3.fromRGB(117, 218, 190),
        Pink = Color3.fromRGB(177, 170, 240), Row = Color3.fromRGB(27, 43, 68),
    },
    ["Night"] = {
        Image = "rbxassetid://107675382874239",
        Background = Color3.fromRGB(17, 20, 31), Header = Color3.fromRGB(26, 30, 46),
        White = Color3.fromRGB(39, 43, 62), Gold = Color3.fromRGB(155, 155, 220),
        GoldLight = Color3.fromRGB(83, 87, 139), Text = Color3.fromRGB(238, 239, 255),
        Muted = Color3.fromRGB(166, 171, 202), Green = Color3.fromRGB(133, 190, 174),
        Pink = Color3.fromRGB(190, 160, 213), Row = Color3.fromRGB(32, 36, 54),
    },
    ["Cherry Blossom"] = {
        Image = "rbxassetid://75459745201332",
        Background = Color3.fromRGB(48, 34, 43), Header = Color3.fromRGB(67, 45, 59),
        White = Color3.fromRGB(91, 62, 78), Gold = Color3.fromRGB(255, 176, 207),
        GoldLight = Color3.fromRGB(163, 94, 128), Text = Color3.fromRGB(255, 239, 247),
        Muted = Color3.fromRGB(220, 177, 197), Green = Color3.fromRGB(160, 205, 170),
        Pink = Color3.fromRGB(255, 190, 220), Row = Color3.fromRGB(76, 51, 67),
    },
    ["Blue Lake"] = {
        Image = "rbxassetid://130146343466511",
        Background = Color3.fromRGB(24, 37, 48), Header = Color3.fromRGB(34, 53, 67),
        White = Color3.fromRGB(48, 72, 88), Gold = Color3.fromRGB(130, 205, 235),
        GoldLight = Color3.fromRGB(75, 137, 165), Text = Color3.fromRGB(233, 248, 255),
        Muted = Color3.fromRGB(169, 207, 222), Green = Color3.fromRGB(139, 211, 183),
        Pink = Color3.fromRGB(190, 205, 225), Row = Color3.fromRGB(39, 61, 75),
    },
    ["Red Forest"] = {
        Image = "rbxassetid://122841794063639",
        Background = Color3.fromRGB(43, 27, 25), Header = Color3.fromRGB(62, 37, 31),
        White = Color3.fromRGB(84, 49, 39), Gold = Color3.fromRGB(236, 151, 105),
        GoldLight = Color3.fromRGB(151, 83, 57), Text = Color3.fromRGB(255, 240, 228),
        Muted = Color3.fromRGB(218, 177, 153), Green = Color3.fromRGB(160, 199, 143),
        Pink = Color3.fromRGB(226, 157, 146), Row = Color3.fromRGB(72, 42, 34),
    },
}
local currentTheme = "Blue Aurora"

-- TEXTURES

local Sections = {
    {
        Title = "Colors",
        Icon = "🏠",
        Items = {
            {Name="Brown", Id="rbxassetid://134374345086836"},
            {Name="Cyan", Id="rbxassetid://74927506010910"},
            {Name="Mint", Id="rbxassetid://122812499686281"},
            {Name="Inverted", Id="rbxassetid://120983438862262"},
            {Name="Purple", Id="rbxassetid://125930500769382"},
            {Name="Orange", Id="rbxassetid://124453437164600"},
            {Name="Blue", Id="rbxassetid://91860337268489"},
            {Name="White", Id="rbxassetid://131542283223519"},
            {Name="Red", Id="rbxassetid://85204580187457"},
            {Name="Green", Id="rbxassetid://82379109467361"},
            {Name="Black", Id="rbxassetid://135025702281459"},
            {Name="Pink", Id="rbxassetid://78136851225924"},
            {Name="Snow", Id="rbxassetid://88086321054990"},
            {Name="Red&White", Id="rbxassetid://80129297431197"},
            {Name="Pastel Pink", Id="rbxassetid://117448540111504"},
            {Name="Beige", Id="rbxassetid://106958123698859"},
            {Name="Peach", Id="rbxassetid://125851420356656"},
            {Name="Sage", Id="rbxassetid://135049081729897"},
            {Name="Periwinkle Purple", Id="rbxassetid://84011239978819"},
            {Name="Lavender", Id="rbxassetid://128078085414448"},
            {Name="Periwinkle", Id="rbxassetid://127982101873307"},
            {Name="Baby Blue", Id="rbxassetid://71716317134041"},
            {Name="Rose Gold", Id="rbxassetid://87375002038084"},
        }
    },
    {
        Title = "Kawaii",
        Icon = "🌸",
        Items = {
            {Name="Hello Kitty", Id="rbxassetid://134152060447534"},
            {Name="Cinnamoroll", Id="rbxassetid://112367307457778"},
            {Name="Kuromi", Id="rbxassetid://113186355583640"},
            {Name="My Melody", Id="rbxassetid://84392729125809"},
            {Name="Ginger", Id="rbxassetid://129316444086685"},
            {Name="Rilakkuma", Id="rbxassetid://122494396297202"},
            {Name="Korilakkuma", Id="rbxassetid://128802188490738"},
            {Name="Pusheen", Id="rbxassetid://131444783369778"},
            {Name="Pochacco", Id="rbxassetid://84705125525742"},
            {Name="Chococat", Id="rbxassetid://92113189289017"},
            {Name="Miffy", Id="rbxassetid://139511263835852"},
        }
    },
    {
        Title = "Singers",
        Icon = "🎤",
        Items = {
            {Name="Sabrina", Id="rbxassetid://116343192120951"},
            {Name="Ariana", Id="rbxassetid://132646489940791"},
            {Name="Justin Bieber", Id="rbxassetid://125243999792781"},
            {Name="Billie Eilish", Id="rbxassetid://118760914860413"},
            {Name="Olivia Rodrigo", Id="rbxassetid://108961428922077"},
            {Name="Taylor Swift", Id="rbxassetid://73382635672308"},
            {Name="Lady Gaga", Id="rbxassetid://105769284676176"},
        }
    },
}

-- VARIABLES

local MESH_ID = "rbxassetid://104516854"

local currentTexture = nil
local currentName = "None"
local currentTab = "Colors"
local menuOpen = false

getgenv().CurrentBombTexture = nil

-- HELPERS

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
    return c
end

local function stroke(obj, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thickness or 1
    s.Parent = obj
    return s
end

local function isBomb(obj)
    if not obj then return false end
    local name = obj.Name:lower()

    return name:find("bomb")
        or name:find("prank")
        or name:find("gold")
        or name == "handle"
        or name == "effect"
end

local function applyTexture(obj, textureId)
    if not obj then return end

    local function setTex(part)
        if part:IsA("MeshPart") then
            part.TextureID = textureId or ""
        elseif part:IsA("SpecialMesh") then
            part.TextureId = textureId or ""
        elseif part:IsA("Decal") or part:IsA("Texture") then
            part.Texture = textureId or ""
        end
    end

    setTex(obj)
    for _, v in ipairs(obj:GetDescendants()) do
        setTex(v)
    end
end

local function applyToCharacter()
    local char = player.Character
    if not char or not currentTexture then return end

    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Tool") and isBomb(child) then
            applyTexture(child, currentTexture)
        end
    end
end

local function applyToBomb(obj)
    if not currentTexture or not obj then return end
    if isBomb(obj) then
        applyTexture(obj, currentTexture)
    end
end

-- GUI

local gui = Instance.new("ScreenGui")
gui.Name = "BombTextureMenu"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999
gui.Parent = playerGui

local scale = Instance.new("UIScale")
scale.Parent = gui

local function updateScale()
    local camera = Workspace.CurrentCamera
    if camera then
        scale.Scale = math.clamp(camera.ViewportSize.X / 950, 0.58, 1)
    end
end

updateScale()

if Workspace.CurrentCamera then
    Workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)
end

-- FLOATING BUTTON

local toggleBtn = Instance.new("TextButton")
toggleBtn.Name = "ToggleButton"
toggleBtn.Size = UDim2.fromOffset(49, 49)
toggleBtn.Position = UDim2.new(0, 18, 0.5, -25)
toggleBtn.BackgroundColor3 = C.Header
toggleBtn.Text = "💣"
toggleBtn.TextSize = 23
toggleBtn.Font = Enum.Font.FredokaOne
toggleBtn.TextColor3 = C.Text
toggleBtn.BorderSizePixel = 0
toggleBtn.Parent = gui
corner(toggleBtn, 15)
stroke(toggleBtn, C.Gold, 1.5)

-- MAIN WINDOW

local main = Instance.new("Frame")
main.Name = "MainMenu"
main.Size = UDim2.fromOffset(620, 390)
main.Position = UDim2.new(0.5, -310, 0.5, -195)
main.BackgroundColor3 = C.Background
main.BorderSizePixel = 0
main.Visible = false
main.ClipsDescendants = true
main.Parent = gui
corner(main, 19)
stroke(main, C.Gold, 2)

-- Background artwork sits behind the menu controls.
local refreshContent
local refreshPreviewTheme
local themeBackground = Instance.new("ImageLabel")
themeBackground.Name = "ThemeBackground"
themeBackground.Size = UDim2.fromScale(1, 1)
themeBackground.Position = UDim2.fromScale(0, 0)
themeBackground.BackgroundTransparency = 1
themeBackground.Image = Themes[currentTheme].Image
themeBackground.ScaleType = Enum.ScaleType.Crop
themeBackground.ImageTransparency = 0.10
themeBackground.ZIndex = 0
themeBackground.Parent = main
main.BackgroundTransparency = 0.24

local function applyTheme(themeName)
    local theme = Themes[themeName]
    if not theme then return end

    local previous = {}
    for key, value in pairs(C) do previous[key] = value end

    for key, value in pairs(theme) do
        if key ~= "Image" then C[key] = value end
    end

    local backgroundMap = {
        [previous.Background] = C.Background,
        [previous.Header] = C.Header,
        [previous.White] = C.White,
        [previous.Gold] = C.Gold,
        [previous.GoldLight] = C.GoldLight,
        [previous.Row] = C.Row,
    }
    local textMap = {
        [previous.Text] = C.Text,
        [previous.Muted] = C.Muted,
    }

    for _, object in ipairs(gui:GetDescendants()) do
        pcall(function()
            local mapped = backgroundMap[object.BackgroundColor3]
            if mapped then
                object.BackgroundColor3 = mapped
                if object ~= main then object.BackgroundTransparency = 0.10 end
            end
        end)
        pcall(function()
            local mapped = textMap[object.TextColor3]
            if mapped then object.TextColor3 = mapped end
        end)
        -- Theme every outline, including the rounded outer frame and preview/nav borders.
        if object:IsA("UIStroke") then
            object.Color = C.Gold
        end
    end

    -- Explicitly recolor the areas highlighted in the reference image.
    -- These surfaces keep the selected theme even if their original colors differ
    -- from the previous theme's palette.
    local themedSurfaces = {
        MainMenu = C.Background,
        ToggleButton = C.Header,
        TopBar = C.Header,
        Avatar = C.GoldLight,
        BombSelectedPreview = C.White,
        BombViewport = C.Background,
        BottomNavigation = C.Header,
    }
    for objectName, color in pairs(themedSurfaces) do
        local object = gui:FindFirstChild(objectName, true)
        if object and object:IsA("GuiObject") then
            object.BackgroundColor3 = color
        end
    end

    -- Keep every visible outline in the selected theme's accent color.
    for _, object in ipairs(gui:GetDescendants()) do
        if object:IsA("UIStroke") then
            object.Color = C.Gold
        end
    end

    currentTheme = themeName
    themeBackground.Image = theme.Image
    main.BackgroundColor3 = C.Background
    main.BackgroundTransparency = 0.24
    themeBackground.ImageTransparency = 0.10
    if refreshPreviewTheme then refreshPreviewTheme() end
    refreshContent()
end

-- TOP BAR

local top = Instance.new("Frame")
top.Name = "TopBar"
top.Size = UDim2.new(1, 0, 0, 36)
top.BackgroundColor3 = C.Header
top.BorderSizePixel = 0
top.Parent = main
corner(top, 18)

local function createDot(color, x)
    local dot = Instance.new("Frame")
    dot.Size = UDim2.fromOffset(14, 14)
    dot.Position = UDim2.fromOffset(x, 11)
    dot.BackgroundColor3 = color
    dot.BorderSizePixel = 0
    dot.Parent = top
    corner(dot, 20)
end

createDot(Color3.fromRGB(239, 91, 80), 15)
createDot(Color3.fromRGB(246, 184, 65), 38)
createDot(Color3.fromRGB(70, 190, 100), 61)

local topIcon = Instance.new("TextLabel")
topIcon.Size = UDim2.fromOffset(50, 30)
topIcon.Position = UDim2.new(1, -58, 0, 3)
topIcon.BackgroundTransparency = 1
topIcon.Text = "🐻"
topIcon.TextSize = 21
topIcon.Parent = top

-- PROFILE

local profile = Instance.new("Frame")
profile.Size = UDim2.new(1, -32, 0, 72)
profile.Position = UDim2.fromOffset(16, 42)
profile.BackgroundTransparency = 1
profile.Parent = main

local avatar = Instance.new("Frame")
avatar.Name = "Avatar"
avatar.Size = UDim2.fromOffset(54, 54)
avatar.BackgroundColor3 = C.GoldLight
avatar.BorderSizePixel = 0
avatar.Parent = profile
corner(avatar, 13)
stroke(avatar, C.Gold, 1.5)

local avatarText = Instance.new("TextLabel")
avatarText.Size = UDim2.fromScale(1, 1)
avatarText.BackgroundTransparency = 1
avatarText.Text = "💣"
avatarText.TextSize = 27
avatarText.Parent = avatar

local username = Instance.new("TextLabel")
username.Position = UDim2.fromOffset(65, 2)
username.Size = UDim2.new(0, 250, 0, 25)
username.BackgroundTransparency = 1
username.Text = "NOTSEAL BOMB TEXTURES"
username.TextColor3 = C.Text
username.Font = Enum.Font.FredokaOne
username.TextSize = 15
username.TextXAlignment = Enum.TextXAlignment.Left
username.Parent = profile

local online = Instance.new("TextLabel")
online.Position = UDim2.fromOffset(65, 30)
online.Size = UDim2.fromOffset(100, 20)
online.BackgroundTransparency = 1
online.Text = "● ONLINE"
online.TextColor3 = C.Green
online.Font = Enum.Font.FredokaOne
online.TextSize = 11
online.TextXAlignment = Enum.TextXAlignment.Left
online.Parent = profile

local userType = Instance.new("TextLabel")
userType.Position = UDim2.fromOffset(175, 30)
userType.Size = UDim2.fromOffset(110, 20)
userType.BackgroundTransparency = 1
userType.Text = "FREE USER"
userType.TextColor3 = C.Gold
userType.Font = Enum.Font.FredokaOne
userType.TextSize = 11
userType.TextXAlignment = Enum.TextXAlignment.Left
userType.Parent = profile

-- SEARCH

local search = Instance.new("TextBox")
search.Size = UDim2.fromOffset(190, 30)
search.Position = UDim2.new(1, -210, 0, 113)
search.BackgroundColor3 = Color3.fromRGB(205, 208, 214)
search.BorderSizePixel = 0
search.Text = ""
search.PlaceholderText = "🔎 Search design..."
search.PlaceholderColor3 = Color3.fromRGB(105, 110, 120)
search.TextColor3 = Color3.fromRGB(35, 38, 45)
search.Font = Enum.Font.FredokaOne
search.TextSize = 12
search.ClearTextOnFocus = false
search.Parent = main
corner(search, 8)

-- SECTION TITLE

local sectionTitle = Instance.new("TextLabel")
sectionTitle.Position = UDim2.fromOffset(18, 116)
sectionTitle.Size = UDim2.fromOffset(330, 25)
sectionTitle.BackgroundTransparency = 1
sectionTitle.Text = "COLORS"
sectionTitle.TextColor3 = C.Text
sectionTitle.Font = Enum.Font.FredokaOne
sectionTitle.TextSize = 14
sectionTitle.TextXAlignment = Enum.TextXAlignment.Left
sectionTitle.Parent = main

-- ITEM LIST

local content = Instance.new("ScrollingFrame")
content.Name = "TextureList"
content.Size = UDim2.fromOffset(350, 190)
content.Position = UDim2.fromOffset(16, 145)
content.BackgroundTransparency = 1
content.BorderSizePixel = 0
content.ScrollBarThickness = 3
content.ScrollBarImageColor3 = C.Gold
content.CanvasSize = UDim2.new()
content.AutomaticCanvasSize = Enum.AutomaticSize.Y
content.Parent = main

local list = Instance.new("UIListLayout")
list.Padding = UDim.new(0, 6)
list.SortOrder = Enum.SortOrder.LayoutOrder
list.Parent = content

-- 3D BOMB PREVIEW

local preview = Instance.new("Frame")
preview.Name = "BombSelectedPreview"
preview.Size = UDim2.fromOffset(180, 215)
preview.Position = UDim2.fromOffset(398, 145)
preview.BackgroundColor3 = C.White
preview.BorderSizePixel = 0
preview.ClipsDescendants = true
preview.Parent = main
corner(preview, 10)
stroke(preview, C.Gold, 1.5)

local previewTitle = Instance.new("TextLabel")
previewTitle.Size = UDim2.new(1, -10, 0, 20)
previewTitle.Position = UDim2.fromOffset(5, 5)
previewTitle.BackgroundTransparency = 1
previewTitle.Text = "BOMB SELECTED • 3D"
previewTitle.TextColor3 = C.Text
previewTitle.Font = Enum.Font.FredokaOne
previewTitle.TextSize = 10
previewTitle.Parent = preview

local viewport = Instance.new("ViewportFrame")
viewport.Name = "BombViewport"
viewport.Size = UDim2.new(1, -12, 0, 128)
viewport.Position = UDim2.fromOffset(6, 27)
viewport.BackgroundColor3 = C.Background
viewport.BorderSizePixel = 0
viewport.Ambient = Color3.fromRGB(190, 200, 220)
viewport.LightColor = Color3.fromRGB(255, 255, 255)
viewport.LightDirection = Vector3.new(-1, -1, -1)
viewport.Parent = preview
corner(viewport, 8)

local worldModel = Instance.new("WorldModel")
worldModel.Parent = viewport

local previewCamera = Instance.new("Camera")
previewCamera.FieldOfView = 38
previewCamera.CFrame = CFrame.new(Vector3.new(0, 0, 4.25), Vector3.new(0, 0, 0))
previewCamera.Parent = viewport
viewport.CurrentCamera = previewCamera

local previewPart = Instance.new("Part")
previewPart.Name = "BombPreviewMesh"
previewPart.Size = Vector3.new(2, 2, 2)
previewPart.Anchored = true
previewPart.CanCollide = false
previewPart.CastShadow = false
previewPart.Transparency = 0
previewPart.CFrame = CFrame.new()
previewPart.Parent = worldModel

local previewMesh = Instance.new("SpecialMesh")
previewMesh.MeshType = Enum.MeshType.FileMesh
previewMesh.MeshId = MESH_ID
previewMesh.TextureId = currentTexture or ""
previewMesh.Scale = Vector3.new(1.3, 1.3, 1.3)
previewMesh.Parent = previewPart

local previewName = Instance.new("TextLabel")
previewName.Size = UDim2.new(1, -10, 0, 23)
previewName.Position = UDim2.fromOffset(5, 159)
previewName.BackgroundTransparency = 1
previewName.Text = "None selected"
previewName.TextColor3 = C.Gold
previewName.Font = Enum.Font.FredokaOne
previewName.TextSize = 12
previewName.TextTruncate = Enum.TextTruncate.AtEnd
previewName.Parent = preview

local previewButton = Instance.new("TextButton")
previewButton.Name = "PreviewButton"
previewButton.Size = UDim2.new(1, -20, 0, 28)
previewButton.Position = UDim2.new(0, 10, 1, -33)
previewButton.BackgroundColor3 = C.Gold
previewButton.TextColor3 = C.Text
previewButton.Text = "Preview"
previewButton.TextSize = 12
previewButton.Font = Enum.Font.FredokaOne
previewButton.BorderSizePixel = 0
previewButton.Parent = preview
corner(previewButton, 12)

-- Rotate only the 3D preview. The Roblox game camera is never changed.
local previewDragging = false
local previewLastInput = nil
local previewRotationX = math.rad(-12)
local previewRotationY = math.rad(25)

local function updatePreviewRotation()
    previewPart.CFrame = CFrame.Angles(previewRotationX, previewRotationY, 0)
end

updatePreviewRotation()

viewport.InputBegan:Connect(function(input)
    if not main.Visible then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        previewDragging = true
        previewLastInput = input.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if not previewDragging or not previewLastInput then return end
    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
        local delta = input.Position - previewLastInput
        previewLastInput = input.Position
        previewRotationY = previewRotationY + delta.X * 0.012
        previewRotationX = math.clamp(previewRotationX + delta.Y * 0.012, math.rad(-85), math.rad(85))
        updatePreviewRotation()
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        previewDragging = false
        previewLastInput = nil
    end
end)

UserInputService.WindowFocusReleased:Connect(function()
    previewDragging = false
    previewLastInput = nil
end)

-- SELECT TEXTURE

local function selectTexture(data)
    currentTexture = data.Id
    currentName = data.Name
    getgenv().CurrentBombTexture = data.Id

    previewName.Text = data.Name
    previewMesh.TextureId = data.Id
    applyToCharacter()
end

-- CREATE ROWS

local function createRow(data, number)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -8, 0, 39)
    row.BackgroundColor3 = C.Row
    row.BorderSizePixel = 0
    row.Parent = content
    corner(row, 9)

    local numberCircle = Instance.new("Frame")
    numberCircle.Size = UDim2.fromOffset(25, 25)
    numberCircle.Position = UDim2.fromOffset(7, 7)
    numberCircle.BackgroundColor3 = C.Gold
    numberCircle.BorderSizePixel = 0
    numberCircle.Parent = row
    corner(numberCircle, 20)

    local numberText = Instance.new("TextLabel")
    numberText.Size = UDim2.fromScale(1, 1)
    numberText.BackgroundTransparency = 1
    numberText.Text = tostring(number)
    numberText.TextColor3 = Color3.new(1, 1, 1)
    numberText.Font = Enum.Font.FredokaOne
    numberText.TextSize = 11
    numberText.Parent = numberCircle

    local name = Instance.new("TextLabel")
    name.Size = UDim2.new(1, -125, 1, 0)
    name.Position = UDim2.fromOffset(42, 0)
    name.BackgroundTransparency = 1
    name.Text = string.upper(data.Name)
    name.TextColor3 = C.Text
    name.Font = Enum.Font.FredokaOne
    name.TextSize = 11
    name.TextXAlignment = Enum.TextXAlignment.Left
    name.Parent = row

    local apply = Instance.new("TextButton")
    apply.Size = UDim2.fromOffset(85, 27)
    apply.Position = UDim2.new(1, -94, 0.5, -13)
    apply.BackgroundColor3 = C.Gold
    apply.BorderSizePixel = 0
    apply.Text = "Apply"
    apply.TextColor3 = Color3.new(1, 1, 1)
    apply.TextSize = 11
    apply.Font = Enum.Font.FredokaOne
    apply.Parent = row
    corner(apply, 15)

    apply.MouseButton1Click:Connect(function()
        selectTexture(data)

        apply.Text = "Selected!"
        apply.BackgroundColor3 = C.Green

        task.delay(0.5, function()
            if apply.Parent then
                apply.Text = "Apply"
                apply.BackgroundColor3 = C.Gold
            end
        end)
    end)

    return row
end

-- SETTINGS

local function clearTextures()
    currentTexture = nil
    currentName = "None"
    getgenv().CurrentBombTexture = nil
    previewName.Text = "None selected"
    previewMesh.TextureId = ""

    local char = player.Character
    if char then
        for _, child in ipairs(char:GetChildren()) do
            if child:IsA("Tool") and isBomb(child) then
                applyTexture(child, nil)
            end
        end
    end
end

local function createSettings()
    local heading = Instance.new("TextLabel")
    heading.Size = UDim2.new(1, -8, 0, 24)
    heading.BackgroundTransparency = 1
    heading.Text = "CHANGE MENU THEME"
    heading.TextColor3 = C.Text
    heading.Font = Enum.Font.FredokaOne
    heading.TextSize = 11
    heading.TextXAlignment = Enum.TextXAlignment.Left
    heading.Parent = content

    for _, themeName in ipairs(ThemeOrder) do
        local themeData = Themes[themeName]
        local row = Instance.new("Frame")
        row.Size = UDim2.new(1, -8, 0, 36)
        row.BackgroundColor3 = C.Row
        row.BackgroundTransparency = 0.08
        row.BorderSizePixel = 0
        row.Parent = content
        corner(row, 9)

        local swatch = Instance.new("ImageLabel")
        swatch.Size = UDim2.fromOffset(28, 28)
        swatch.Position = UDim2.fromOffset(5, 4)
        swatch.BackgroundColor3 = C.White
        swatch.BorderSizePixel = 0
        swatch.Image = themeData.Image
        swatch.ScaleType = Enum.ScaleType.Crop
        swatch.Parent = row
        corner(swatch, 6)

        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1, -130, 1, 0)
        label.Position = UDim2.fromOffset(42, 0)
        label.BackgroundTransparency = 1
        label.Text = themeName .. (currentTheme == themeName and "  ✓" or "")
        label.TextColor3 = C.Text
        label.Font = Enum.Font.FredokaOne
        label.TextSize = 11
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.Parent = row

        local choose = Instance.new("TextButton")
        choose.Size = UDim2.fromOffset(76, 25)
        choose.Position = UDim2.new(1, -83, 0.5, -12)
        choose.BackgroundColor3 = C.Gold
        choose.BorderSizePixel = 0
        choose.Text = currentTheme == themeName and "Selected" or "Apply"
        choose.TextColor3 = C.Text
        choose.Font = Enum.Font.FredokaOne
        choose.TextSize = 10
        choose.Parent = row
        corner(choose, 13)
        choose.MouseButton1Click:Connect(function()
            applyTheme(themeName)
        end)
    end

    local resetRow = Instance.new("Frame")
    resetRow.Size = UDim2.new(1, -8, 0, 42)
    resetRow.BackgroundColor3 = C.Row
    resetRow.BorderSizePixel = 0
    resetRow.Parent = content
    corner(resetRow, 9)

    local resetLabel = Instance.new("TextLabel")
    resetLabel.Size = UDim2.new(1, -110, 1, 0)
    resetLabel.Position = UDim2.fromOffset(12, 0)
    resetLabel.BackgroundTransparency = 1
    resetLabel.Text = "RESET TEXTURE"
    resetLabel.TextColor3 = C.Text
    resetLabel.Font = Enum.Font.FredokaOne
    resetLabel.TextSize = 11
    resetLabel.TextXAlignment = Enum.TextXAlignment.Left
    resetLabel.Parent = resetRow

    local resetButton = Instance.new("TextButton")
    resetButton.Size = UDim2.fromOffset(85, 27)
    resetButton.Position = UDim2.new(1, -94, 0.5, -13)
    resetButton.BackgroundColor3 = C.Gold
    resetButton.Text = "Reset"
    resetButton.TextColor3 = C.Text
    resetButton.Font = Enum.Font.FredokaOne
    resetButton.TextSize = 11
    resetButton.BorderSizePixel = 0
    resetButton.Parent = resetRow
    corner(resetButton, 15)
    resetButton.MouseButton1Click:Connect(clearTextures)
end

-- REFRESH CONTENT

refreshContent = function()
    for _, child in ipairs(content:GetChildren()) do
        if child ~= list then
            child:Destroy()
        end
    end

    local count = 0
    local query = search.Text:lower()

    if currentTab == "Settings" then
        sectionTitle.Text = "SETTINGS"
        createSettings()
        return
    end

    for _, section in ipairs(Sections) do
        if currentTab == "All" or currentTab == section.Title then
            for _, data in ipairs(section.Items) do
                if query == "" or data.Name:lower():find(query, 1, true) then
                    count += 1
                    createRow(data, count)
                end
            end
        end
    end

    sectionTitle.Text = string.upper(currentTab) ..
        "  •  " .. tostring(count) .. " TEXTURES"
end

-- FULL-SCREEN PREVIEW MODE
-- Opened by the Preview button under the small 3D model.
-- Shows a theme-matched full-screen background, a large rotatable model,
-- a vertical list of every texture, and Quit to return to the regular menu.
local previewMode = Instance.new("Frame")
previewMode.Name = "FullScreenPreview"
previewMode.Size = UDim2.fromScale(1, 1)
previewMode.Position = UDim2.fromScale(0, 0)
previewMode.BackgroundColor3 = C.Background
previewMode.BorderSizePixel = 0
previewMode.Visible = false
previewMode.ZIndex = 50
previewMode.Active = true
previewMode.Parent = gui

local previewModeBackground = Instance.new("ImageLabel")
previewModeBackground.Name = "PreviewThemeBackground"
previewModeBackground.Size = UDim2.fromScale(1, 1)
previewModeBackground.BackgroundTransparency = 1
previewModeBackground.Image = Themes[currentTheme].Image
previewModeBackground.ScaleType = Enum.ScaleType.Crop
previewModeBackground.ImageTransparency = 0.08
previewModeBackground.ZIndex = 50
previewModeBackground.Active = true
previewModeBackground.Parent = previewMode

local previewModeTitle = Instance.new("TextLabel")
previewModeTitle.Size = UDim2.new(1, -30, 0, 42)
previewModeTitle.Position = UDim2.fromOffset(15, 12)
previewModeTitle.BackgroundTransparency = 1
previewModeTitle.Text = "BOMB TEXTURE PREVIEW"
previewModeTitle.TextColor3 = C.Text
previewModeTitle.Font = Enum.Font.FredokaOne
previewModeTitle.TextSize = 22
previewModeTitle.TextXAlignment = Enum.TextXAlignment.Left
previewModeTitle.ZIndex = 52
previewModeTitle.Parent = previewMode

local largeViewport = Instance.new("ViewportFrame")
largeViewport.Name = "LargeBombViewport"
largeViewport.Size = UDim2.new(0.57, -24, 0.72, -10)
largeViewport.Position = UDim2.new(0, 16, 0, 65)
largeViewport.BackgroundColor3 = C.Background
largeViewport.BackgroundTransparency = 0.12
largeViewport.BorderSizePixel = 0
largeViewport.Ambient = Color3.fromRGB(190, 200, 220)
largeViewport.LightColor = Color3.fromRGB(255, 255, 255)
largeViewport.LightDirection = Vector3.new(-1, -1, -1)
largeViewport.ZIndex = 52
largeViewport.Active = true
largeViewport.Parent = previewMode
corner(largeViewport, 14)
stroke(largeViewport, C.Gold, 1.5)

local largeWorld = Instance.new("WorldModel")
largeWorld.Parent = largeViewport
local largeCamera = Instance.new("Camera")
largeCamera.FieldOfView = 32
largeCamera.CFrame = CFrame.new(Vector3.new(0, 0, 5.2), Vector3.new(0, 0, 0))
largeCamera.Parent = largeViewport
largeViewport.CurrentCamera = largeCamera
local largePart = Instance.new("Part")
largePart.Name = "LargeBombPreview"
largePart.Size = Vector3.new(2, 2, 2)
largePart.Anchored = true
largePart.CanCollide = false
largePart.CastShadow = false
largePart.CFrame = CFrame.Angles(previewRotationX, previewRotationY, 0)
largePart.Parent = largeWorld
local largeMesh = Instance.new("SpecialMesh")
largeMesh.MeshType = Enum.MeshType.FileMesh
largeMesh.MeshId = MESH_ID
largeMesh.TextureId = currentTexture or ""
largeMesh.Scale = Vector3.new(1.8, 1.8, 1.8)
largeMesh.Parent = largePart

local largeName = Instance.new("TextLabel")
largeName.Size = UDim2.new(0.57, -24, 0, 28)
largeName.Position = UDim2.new(0, 16, 0.79, 0)
largeName.BackgroundTransparency = 1
largeName.Text = currentName or "None selected"
largeName.TextColor3 = C.Gold
largeName.Font = Enum.Font.FredokaOne
largeName.TextSize = 15
largeName.ZIndex = 52
largeName.Parent = previewMode

local previewTextureList = Instance.new("ScrollingFrame")
previewTextureList.Name = "PreviewTextureOptions"
previewTextureList.Size = UDim2.new(0.43, -22, 0.72, -10)
previewTextureList.Position = UDim2.new(0.57, 6, 0, 65)
previewTextureList.BackgroundColor3 = C.Row
previewTextureList.BackgroundTransparency = 0.08
previewTextureList.BorderSizePixel = 0
previewTextureList.ScrollBarThickness = 4
previewTextureList.ScrollBarImageColor3 = C.Gold
previewTextureList.AutomaticCanvasSize = Enum.AutomaticSize.Y
previewTextureList.CanvasSize = UDim2.new()
previewTextureList.ZIndex = 52
previewTextureList.Active = true
previewTextureList.Parent = previewMode
corner(previewTextureList, 12)
stroke(previewTextureList, C.Gold, 1)
local previewTextureLayout = Instance.new("UIListLayout")
previewTextureLayout.Padding = UDim.new(0, 6)
previewTextureLayout.SortOrder = Enum.SortOrder.LayoutOrder
previewTextureLayout.Parent = previewTextureList
local previewTexturePadding = Instance.new("UIPadding")
previewTexturePadding.PaddingTop = UDim.new(0, 8)
previewTexturePadding.PaddingLeft = UDim.new(0, 7)
previewTexturePadding.PaddingRight = UDim.new(0, 7)
previewTexturePadding.Parent = previewTextureList

local quitPreview = Instance.new("TextButton")
quitPreview.Name = "QuitPreview"
quitPreview.Size = UDim2.fromOffset(150, 38)
quitPreview.Position = UDim2.new(0.5, -75, 1, -52)
quitPreview.BackgroundColor3 = C.Gold
quitPreview.TextColor3 = C.Text
quitPreview.Text = "Quit"
quitPreview.TextSize = 16
quitPreview.Font = Enum.Font.FredokaOne
quitPreview.BorderSizePixel = 0
quitPreview.ZIndex = 52
quitPreview.Parent = previewMode
corner(quitPreview, 18)

refreshPreviewTheme = function()
    previewMode.BackgroundColor3 = C.Background
    previewModeBackground.Image = Themes[currentTheme].Image
    previewModeTitle.TextColor3 = C.Text
    largeName.TextColor3 = C.Gold
    largeViewport.BackgroundColor3 = C.Background
    previewTextureList.BackgroundColor3 = C.Row
    quitPreview.BackgroundColor3 = C.Gold
    quitPreview.TextColor3 = C.Text
end

local function populatePreviewTextures()
    for _, child in ipairs(previewTextureList:GetChildren()) do
        if child ~= previewTextureLayout and child ~= previewTexturePadding then child:Destroy() end
    end
    local index = 0
    for _, section in ipairs(Sections) do
        for _, data in ipairs(section.Items) do
            index += 1
            local option = Instance.new("TextButton")
            option.Name = "TextureOption"
            option.LayoutOrder = index
            option.Size = UDim2.new(1, -2, 0, 34)
            option.BackgroundColor3 = C.White
            option.BorderSizePixel = 0
            option.Text = data.Name
            option.TextColor3 = C.Text
            option.TextSize = 11
            option.Font = Enum.Font.FredokaOne
            option.TextTruncate = Enum.TextTruncate.AtEnd
            option.ZIndex = 53
            option.Parent = previewTextureList
            corner(option, 8)
            option.Activated:Connect(function()
                selectTexture(data)
                largeMesh.TextureId = data.Id
                largeName.Text = data.Name
                for _, item in ipairs(previewTextureList:GetChildren()) do
                    if item:IsA("TextButton") then item.BackgroundColor3 = C.White end
                end
                option.BackgroundColor3 = C.GoldLight
            end)
        end
    end
end

local function openPreviewMode()
    largeMesh.TextureId = currentTexture or ""
    largeName.Text = currentName or "None selected"
    largePart.CFrame = CFrame.Angles(previewRotationX, previewRotationY, 0)
    refreshPreviewTheme()
    populatePreviewTextures()
    main.Visible = false
    previewMode.Visible = true
end

previewButton.Activated:Connect(openPreviewMode)
quitPreview.Activated:Connect(function()
    previewMode.Visible = false
    main.Visible = true
end)

-- Rotate the large model independently without touching the game camera.
local largeDragging = false
local largeLastInput = nil
largeViewport.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        largeDragging = true
        largeLastInput = input.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if not largeDragging or not largeLastInput then return end
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        local delta = input.Position - largeLastInput
        largeLastInput = input.Position
        previewRotationY = previewRotationY + delta.X * 0.012
        previewRotationX = math.clamp(previewRotationX + delta.Y * 0.012, math.rad(-85), math.rad(85))
        local rotation = CFrame.Angles(previewRotationX, previewRotationY, 0)
        largePart.CFrame = rotation
        previewPart.CFrame = rotation
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        largeDragging = false
        largeLastInput = nil
    end
end)

-- BOTTOM NAVIGATION

local nav = Instance.new("Frame")
nav.Name = "BottomNavigation"
nav.Size = UDim2.fromOffset(390, 43)
nav.Position = UDim2.new(0.5, -195, 1, -51)
nav.BackgroundColor3 = C.Header
nav.BorderSizePixel = 0
nav.Parent = main
corner(nav, 25)
stroke(nav, C.Gold, 1.5)

local tabs = {
    {Name="Colors", Icon="🏠"},
    {Name="Kawaii", Icon="🌸"},
    {Name="Singers", Icon="🎤"},
    {Name="All", Icon="🔎"},
    {Name="Settings", Icon="⚙️"},
}

local navButtons = {}

local function setTab(tabName)
    currentTab = tabName
    search.Text = ""

    for name, button in pairs(navButtons) do
        button.BackgroundColor3 =
            name == tabName and C.GoldLight or C.Header
    end

    refreshContent()
end

for i, tab in ipairs(tabs) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.fromOffset(68, 35)
    btn.Position = UDim2.fromOffset(5 + (i-1)*76, 4)
    btn.BackgroundColor3 = C.Header
    btn.BorderSizePixel = 0
    btn.Text = tab.Icon
    btn.TextSize = 19
    btn.Parent = nav
    corner(btn, 20)

    navButtons[tab.Name] = btn

    btn.MouseButton1Click:Connect(function()
        setTab(tab.Name)
    end)
end

search:GetPropertyChangedSignal("Text"):Connect(refreshContent)

-- MENU ANIMATION

local function toggleMenu()
    menuOpen = not menuOpen

    if menuOpen then
        main.Visible = true
        main.Size = UDim2.fromOffset(620, 0)

        TweenService:Create(main,
            TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            {Size = UDim2.fromOffset(620, 390)}
        ):Play()
    else
        local tween = TweenService:Create(main,
            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
            {Size = UDim2.fromOffset(620, 0)}
        )

        tween:Play()

        tween.Completed:Connect(function()
            if not menuOpen then
                main.Visible = false
            end
        end)
    end
end

toggleBtn.MouseButton1Click:Connect(toggleMenu)

-- DRAG FLOATING BUTTON

local draggingBtn = false
local dragStartBtn
local startPosBtn

toggleBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        draggingBtn = true
        dragStartBtn = input.Position
        startPosBtn = toggleBtn.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if draggingBtn and dragStartBtn then
        if input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch then

            local delta = input.Position - dragStartBtn

            toggleBtn.Position = UDim2.new(
                startPosBtn.X.Scale,
                startPosBtn.X.Offset + delta.X,
                startPosBtn.Y.Scale,
                startPosBtn.Y.Offset + delta.Y
            )
        end
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        draggingBtn = false
    end
end)

-- DRAG MAIN WINDOW

local dragging = false
local dragStart
local startPos

top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and dragStart then
        if input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch then

            local delta = input.Position - dragStart

            main.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- CHARACTER SUPPORT

local function onCharacterAdded(char)
    currentTexture = nil
    currentName = "None"
    getgenv().CurrentBombTexture = nil
    previewName.Text = "None selected"

    char.ChildAdded:Connect(function(child)
        if child:IsA("Tool") and isBomb(child) then
            task.wait(0.05)

            if currentTexture then
                applyTexture(child, currentTexture)
            end

            child.AncestryChanged:Connect(function(_, parent)
                if parent and (
                    parent == Workspace
                    or parent:IsDescendantOf(Workspace)
                ) then
                    task.wait(0.08)
                    applyToBomb(child)
                end
            end)
        end
    end)
end

if player.Character then
    onCharacterAdded(player.Character)
end

player.CharacterAdded:Connect(onCharacterAdded)

-- BACKPACK

local backpack = player:FindFirstChild("Backpack")

if backpack then
    backpack.ChildAdded:Connect(function(child)
        if child:IsA("Tool") and isBomb(child) and currentTexture then
            applyTexture(child, currentTexture)
        end
    end)
end

-- WORKSPACE SUPPORT

Workspace.DescendantAdded:Connect(function(obj)
    if not (
        obj:IsA("MeshPart")
        or obj:IsA("BasePart")
        or obj:IsA("SpecialMesh")
        or obj:IsA("Tool")
        or obj:IsA("Model")
    ) then
        return
    end

    if isBomb(obj) then
        task.defer(function()
            task.wait(0.03)

            local tex = getgenv().CurrentBombTexture

            if tex then
                applyTexture(obj, tex)

                if obj.Parent and isBomb(obj.Parent) then
                    applyTexture(obj.Parent, tex)
                end
            end
        end)
    end
end)

-- INITIALIZE

setTab("Colors")

-- Show the menu automatically after loading with a soft fade-in.
-- menuOpen starts true so the floating button's first click closes it normally.
menuOpen = true
main.Visible = true
main.Size = UDim2.fromOffset(620, 390)

local fadeTargets = {}
local function fadeProperty(object, property, targetValue)
    local ok, original = pcall(function() return object[property] end)
    if not ok or type(original) ~= "number" then return end
    fadeTargets[#fadeTargets + 1] = {Object = object, Property = property, Value = original}
    pcall(function() object[property] = targetValue end)
end

-- Fade the panel surfaces, text, images, and outlines without changing their final theme.
fadeProperty(main, "BackgroundTransparency", 1)
for _, object in ipairs(main:GetDescendants()) do
    if object:IsA("GuiObject") then
        fadeProperty(object, "BackgroundTransparency", 1)
    end
    if object:IsA("TextLabel") or object:IsA("TextButton") or object:IsA("TextBox") then
        fadeProperty(object, "TextTransparency", 1)
    end
    if object:IsA("ImageLabel") or object:IsA("ImageButton") then
        fadeProperty(object, "ImageTransparency", 1)
    end
    if object:IsA("UIStroke") then
        fadeProperty(object, "Transparency", 1)
    end
end

local fadeInfo = TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
for _, item in ipairs(fadeTargets) do
    if item.Object and item.Object.Parent then
        pcall(function()
            TweenService:Create(item.Object, fadeInfo, {[item.Property] = item.Value}):Play()
        end)
    end
end
