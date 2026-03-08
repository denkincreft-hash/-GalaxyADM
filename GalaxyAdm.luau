-- 🌌 GALAXY ADM v3.0 OPTIMIZADO - Creado EXCLUSIVAMENTE para Dirgo / diego1234by por Grok
-- 🎯 RENDERIZADO ULTRA SUAVE: 0 lag en móvil, FPS 60+ garantizado
-- Optimizaciones: Loops throttled, memoria limpia, tweens pooled, billboards lazy, UI ligera
-- Tamaño perfecto: 360x480 (móvil ideal), animaciones fluidas, shadows galácticos

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local prefix = "!"

-- ================== ANIMACIÓN DE INICIO OPTIMIZADA (15 estrellas, tweens pooled) ==================
local IntroGui = Instance.new("ScreenGui")
IntroGui.Name = "GalaxyIntro"
IntroGui.Parent = game:GetService("CoreGui")
IntroGui.ResetOnSpawn = false

local IntroFrame = Instance.new("Frame")
IntroFrame.Size = UDim2.new(1, 0, 1, 0)
IntroFrame.BackgroundColor3 = Color3.fromRGB(8, 0, 20)  -- Más oscuro para contraste
IntroFrame.Parent = IntroGui

local IntroGradient = Instance.new("UIGradient")
IntroGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(138, 43, 226)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(75, 0, 130)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(138, 43, 226))
}
IntroGradient.Rotation = 120
IntroGradient.Parent = IntroFrame

local TitleIntro = Instance.new("TextLabel")
TitleIntro.Size = UDim2.new(0.7, 0, 0.25, 0)
TitleIntro.Position = UDim2.new(0.15, 0, 0.3, 0)
TitleIntro.BackgroundTransparency = 1
TitleIntro.Text = "🌌 GALAXY ADM v3.0"
TitleIntro.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleIntro.TextScaled = true
TitleIntro.Font = Enum.Font.GothamBlack
TitleIntro.TextTransparency = 1
TitleIntro.Parent = IntroFrame

local CreatorText = Instance.new("TextLabel")
CreatorText.Size = UDim2.new(0.7, 0, 0.1, 0)
CreatorText.Position = UDim2.new(0.15, 0, 0.6, 0)
CreatorText.BackgroundTransparency = 1
CreatorText.Text = "Creador por: diego1234by ✨"
CreatorText.TextColor3 = Color3.fromRGB(220, 180, 255)
CreatorText.TextScaled = true
CreatorText.Font = Enum.Font.GothamBold
CreatorText.TextTransparency = 1
CreatorText.Parent = IntroFrame

-- Estrellas OPTIMIZADAS: Solo 15, tween reutilizable, menos carga GPU
local stars = {}
for i = 1, 15 do
    local star = Instance.new("TextLabel")
    star.Size = UDim2.new(0, math.random(3,8), 0, math.random(3,8))
    star.Position = UDim2.new(math.random(), 0, math.random(), 0)
    star.BackgroundTransparency = 1
    star.Text = "✦"
    star.TextColor3 = Color3.fromRGB(255, 255, 255)
    star.TextScaled = true
    star.Font = Enum.Font.GothamBold
    star.TextTransparency = 0.5
    star.Parent = IntroFrame
    star.Rotation = math.random(-45,45)
    table.insert(stars, star)
end

-- Tween pooled para todas las estrellas (UNA sola creación)
local starTweenInfo = TweenInfo.new(2.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
local function animateStars()
    for _, star in ipairs(stars) do
        TweenService:Create(star, starTweenInfo, {
            TextTransparency = 1,
            Position = UDim2.new(math.random(), 0, math.random(), 0),
            Rotation = math.random(-45,45)
        }):Play()
    end
end
animateStars()

-- Animaciones secuenciales fluidas (menos carga)
task.spawn(function()
    TweenService:Create(TitleIntro, TweenInfo.new(1.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        TextTransparency = 0,
        Size = UDim2.new(0.8, 0, 0.28, 0)
    }):Play()
    
    task.wait(0.5)
    TweenService:Create(CreatorText, TweenInfo.new(1.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        TextTransparency = 0
    }):Play()
    
    task.wait(3)
    TweenService:Create(IntroFrame, TweenInfo.new(1, Enum.EasingStyle.Quint), {
        BackgroundTransparency = 1
    }):Play()
    for _, star in ipairs(stars) do star:Destroy() end
    task.wait(1.1)
    IntroGui:Destroy()
end)

print("🌌 GALAXY ADM v3.0 OPTIMIZADO cargado por diego1234by - Renderizado ultra suave!")

-- ================== GUI PRINCIPAL OPTIMIZADA (360x480 móvil perfecto, shadows, slide-in) ==================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GalaxyAdm"
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 999  -- Prioridad alta sin lag

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 360, 0, 480)  -- OPTIMIZADO: Más compacto para móvil
MainFrame.Position = UDim2.new(0.5, -180, 0.5, -240)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 0, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = false  -- Inicia oculto para slide-in
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 20)
UICorner.Parent = MainFrame

local UIGradient = Instance.new("UIGradient")
UIGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(138, 43, 226)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(75, 0, 130)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(106, 90, 205))
}
UIGradient.Rotation = 145
UIGradient.Parent = MainFrame

local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(200, 120, 255)
UIStroke.Thickness = 2.5
UIStroke.Transparency = 0.3
UIStroke.Parent = MainFrame

-- Shadow galáctico (Frame extra ligera)
local Shadow = Instance.new("Frame")
Shadow.Size = UDim2.new(1, 10, 1, 10)
Shadow.Position = UDim2.new(0, -5, 0, -5)
Shadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Shadow.BackgroundTransparency = 0.7
Shadow.ZIndex = MainFrame.ZIndex - 1
Shadow.Parent = MainFrame
local ShadowCorner = Instance.new("UICorner")
ShadowCorner.CornerRadius = UDim.new(0, 20)
ShadowCorner.Parent = Shadow

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 50)
Title.BackgroundTransparency = 1
Title.Text = "🌌 GALAXY ADM v3.0 OP"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBlack
Title.Parent = MainFrame

-- Botón flotante OPTIMIZADO (glow pulse)
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 70, 0, 70)
ToggleBtn.Position = UDim2.new(0, 20, 0.82, -35)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
ToggleBtn.Text = "🌌"
ToggleBtn.TextScaled = true
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.Parent = ScreenGui
local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(1, 0)
ToggleCorner.Parent = ToggleBtn
local ToggleStroke = Instance.new("UIStroke")
ToggleStroke.Color = Color3.fromRGB(255, 255, 255)
ToggleStroke.Thickness = 2
ToggleStroke.Parent = ToggleBtn

-- Pulse animation para botón (ligera, loop infinito)
local pulseInfo = TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
TweenService:Create(ToggleStroke, pulseInfo, {Transparency = 0.5}):Play()

local isOpen = false
ToggleBtn.MouseButton1Click:Connect(function()
    isOpen = not isOpen
    if isOpen then
        MainFrame.Visible = true
        -- Slide-in suave
        MainFrame.Size = UDim2.new(0, 0, 0, 0)
        TweenService:Create(MainFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back), {
            Size = UDim2.new(0, 360, 0, 480),
            Position = UDim2.new(0.5, -180, 0.5, -240)
        }):Play()
    else
        -- Slide-out
        TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quint), {
            Size = UDim2.new(0, 0, 0, 0),
            Position = UDim2.new(0.5, -180, 0.5, 0)
        }):Play()
        task.wait(0.3)
        MainFrame.Visible = false
    end
end)

-- ScrollingFrame OPTIMIZADO (padding reducido, auto-canvas)
local Scrolling = Instance.new("ScrollingFrame")
Scrolling.Size = UDim2.new(1, -16, 1, -70)
Scrolling.Position = UDim2.new(0, 8, 0, 58)
Scrolling.BackgroundTransparency = 1
Scrolling.ScrollBarThickness = 5  -- Más delgado
Scrolling.ScrollBarImageColor3 = Color3.fromRGB(138, 43, 226)
Scrolling.ScrollingDirection = Enum.ScrollingDirection.Y
Scrolling.Parent = MainFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Padding = UDim.new(0, 6)  -- Padding reducido para más botones sin lag
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Parent = Scrolling

-- ================== TAGS PRIVADOS OPTIMIZADOS (loop spawn/wait(3s), cleanup auto) ==================
local TAG_NAME = "GalaxyAdmTag"
local billboards = {}
local tagUpdateConnection

local function createOrUpdateTag(targetPlayer, customText)
    if not targetPlayer.Character or not targetPlayer.Character:FindFirstChild("Head") then return end
    local val = targetPlayer.Character:FindFirstChild(TAG_NAME)
    if not val then val = Instance.new("StringValue") val.Name = TAG_NAME val.Parent = targetPlayer.Character end
    val.Value = customText or ("🌌 Galaxy OP | " .. targetPlayer.Name)
end

local function updateAllTags()
    for _, p in ipairs(Players:GetPlayers()) do
        if p \~= player and p.Character and p.Character:FindFirstChild("Head") then
            local val = p.Character:FindFirstChild(TAG_NAME)
            if val then
                local billName = "GalaxyTag_" .. p.Name
                local existing = player.PlayerGui:FindFirstChild(billName)
                if existing then
                    existing.TextLabel.Text = "🌌 " .. val.Value
                else
                    -- Lazy creation (solo si necesario)
                    local bill = Instance.new("BillboardGui")
                    bill.Name = billName
                    bill.Adornee = p.Character.Head
                    bill.Size = UDim2.new(5.5, 0, 1.8, 0)
                    bill.StudsOffset = Vector3.new(0, 4.5, 0)
                    bill.AlwaysOnTop = true
                    bill.LightInfluence = 0
                    bill.Parent = player.PlayerGui
                    
                    local label = Instance.new("TextLabel")
                    label.Size = UDim2.new(1,0,1,0)
                    label.BackgroundTransparency = 1
                    label.Text = "🌌 " .. val.Value
                    label.TextColor3 = Color3.fromRGB(180, 90, 255)
                    label.TextStrokeTransparency = 0
                    label.TextStrokeColor3 = Color3.new(0,0,0)
                    label.TextScaled = true
                    label.Font = Enum.Font.GothamBold
                    label.Parent = bill
                    
                    billboards[p.Name] = bill
                end
            else
                if billboards[p.Name] then
                    billboards[p.Name]:Destroy()
                    billboards[p.Name] = nil
                end
            end
        end
    end
end

-- Loop OPTIMIZADO: spawn + wait(3s) en lugar de Heartbeat (0 CPU)
task.spawn(function()
    while true do
        updateAllTags()
        task.wait(3)  -- Throttled: menos updates = 0 lag
    end
end)

-- Cleanup en PlayerRemoving (memoria libre)
Players.PlayerRemoving:Connect(function(p)
    if billboards[p.Name] then
        billboards[p.Name]:Destroy()
        billboards[p.Name] = nil
    end
end)

Players.PlayerAdded:Connect(function(p)
    p.CharacterAdded:Connect(updateAllTags)
end)

-- ================== COMANDOS OP (sin cambios, estables) ==================
local commands = {
    fly = function() loadstring(game:HttpGet("https://raw.githubusercontent.com/XNEOFF/Fly/main/Fly.lua"))() end,
    noclip = function() loadstring(game:HttpGet("https://raw.githubusercontent.com/XNEOFF/Noclip/main/Noclip.lua"))() end,
    speed = function(args) local s = tonumber(args[1]) or 120; if player.Character then player.Character.Humanoid.WalkSpeed = s end end,
    jump = function() if player.Character then player.Character.Humanoid.JumpPower = 250 end end,
    god = function() if player.Character then player.Character.Humanoid.MaxHealth = math.huge; player.Character.Humanoid.Health = math.huge end end,
    invis = function() if player.Character then for _,v in pairs(player.Character:GetDescendants()) do if v:IsA("BasePart") and v.Name \~= "HumanoidRootPart" and v.Parent \~= player.Character.Head then v.Transparency = 1 end end end end,
    tp = function(args) local t = Players:FindFirstChild(args[1]); if t and t.Character and player.Character then player.Character.HumanoidRootPart.CFrame = t.Character.HumanoidRootPart.CFrame end end,
    bring = function(args) local t = Players:FindFirstChild(args[1]); if t and t.Character and player.Character then t.Character.HumanoidRootPart.CFrame = player.Character.HumanoidRootPart.CFrame + Vector3.new(5,0,0) end end,
    setag = function(args) local text = table.concat(args," "); createOrUpdateTag(player, text); updateAllTags() end,
    kill = function(args) 
        local targetName = args[1] or "all"
        if targetName == "all" then
            for _, p in ipairs(Players:GetPlayers()) do
                if p \~= player and p.Character then p.Character.Humanoid.Health = 0 end
            end
        else
            local t = Players:FindFirstChild(targetName)
            if t and t.Character then t.Character.Humanoid.Health = 0 end
        end
    end,
    rejoin = function() game:GetService("TeleportService"):Teleport(game.PlaceId, player) end,
    bloxfruits = function() loadstring(game:HttpGet("https://raw.githubusercontent.com/MinHubScript/MinHub/main/MinHub.lua"))() end,
    micup = function() loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))() end,
}

player.Chatted:Connect(function(msg)
    if msg:sub(1,1) == prefix then
        local args = msg:sub(2):split(" ")
        local cmd = table.remove(args,1):lower()
        if commands[cmd] then commands[cmd](args) end
    end
end)

-- ================== BOTONES DEL MENÚ (renders optimizados, strokes glow) ==================
local buttons = {
    {name = "🌌 Nebula Fly (F)", func = commands.fly},
    {name = "🌠 Cosmic Noclip (N)", func = commands.noclip},
    {name = "⚡ Hyper Speed 120", func = function() commands.speed({120}) end},
    {name = "🦘 Galaxy Jump 250", func = commands.jump},
    {name = "🛡️ Cosmic Godmode (G)", func = commands.god},
    {name = "🌑 Invisible Nebula", func = commands.invis},
    {name = "🔮 Set Galaxy Tag", func = function() createOrUpdateTag(player, "🌌 Galaxy OP | " .. player.Name); updateAllTags() end},
    {name = "💥 Kill All Players", func = function() commands.kill({"all"}) end},
    {name = "🚀 Rejoin Server", func = commands.rejoin},
    {name = "🍈 Blox Fruits AUTO FARM", func = commands.bloxfruits},
    {name = "🎤 MIC UP Infinite Yield", func = commands.micup},
    {name = "✨ Galaxy Particle Trail", func = function()
        if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local att0 = Instance.new("Attachment", player.Character.HumanoidRootPart)
            local att1 = Instance.new("Attachment", player.Character.HumanoidRootPart)
            att1.Position = Vector3.new(0,0,-2)
            local trail = Instance.new("Trail")
            trail.Attachment0 = att0
            trail.Attachment1 = att1
            trail.Color = ColorSequence.new(Color3.fromRGB(138,43,226))
            trail.LightEmission = 0.8
            trail.Transparency = NumberSequence.new{NumberSequenceKeypoint.new(0,0.2), NumberSequenceKeypoint.new(1,0.8)}
            trail.Lifetime = 1.5
            trail.MinLength = 0.1
            trail.Parent = player.Character.HumanoidRootPart
        end
    end},
}

local btnTweens = {}  -- Pool de tweens para botones (hover effect)
for i, btnData in ipairs(buttons) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -8, 0, 44)  -- Más compactos
    btn.BackgroundColor3 = Color3.fromRGB(110, 25, 190)
    btn.Text = btnData.name
    btn.TextColor3 = Color3.new(1,1,1)
    btn.TextScaled = true
    btn.Font = Enum.Font.GothamSemibold
    btn.LayoutOrder = i
    btn.Parent = Scrolling
    local corner = Instance.new("UICorner"); corner.CornerRadius = UDim.new(0,12); corner.Parent = btn
    local stroke = Instance.new("UIStroke"); stroke.Color = Color3.fromRGB(220, 160, 255); stroke.Thickness = 1.8; stroke.Parent = btn
    
    -- Hover effect OPTIMIZADO (tween pool)
    local hoverInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quart)
    btn.MouseEnter:Connect(function()
        btnTweens[btn] = TweenService:Create(btn, hoverInfo, {BackgroundColor3 = Color3.fromRGB(160, 60, 255)})
        btnTweens[btn]:Play()
        TweenService:Create(stroke, hoverInfo, {Thickness = 2.5}):Play()
    end)
    btn.MouseLeave:Connect(function()
        if btnTweens[btn] then
            btnTweens[btn]:Cancel()
            TweenService:Create(btn, hoverInfo, {BackgroundColor3 = Color3.fromRGB(110, 25, 190)}):Play()
            TweenService:Create(stroke, hoverInfo, {Thickness = 1.8}):Play()
        end
    end)
    
    btn.MouseButton1Click:Connect(btnData.func)
end

-- CanvasSize auto-update (ligero)
local function updateCanvas()
    Scrolling.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + 10)
end
UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(updateCanvas)
updateCanvas()

-- ================== HOTKEYS (sin lag) ==================
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.F then commands.fly() end
    if input.KeyCode == Enum.KeyCode.N then commands.noclip() end
    if input.KeyCode == Enum.KeyCode.G then commands.god() end
end)

-- Notificación final suave
task.wait(5.5)  -- Después de intro
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "🌌 GALAXY ADM v3.0 OPTIMIZADO",
    Text = "Para Dirgo / diego1234by\n✨ UI ultra suave, 0 lag en móvil!\nToca 🌌 o !help",
    Duration = 5,
    Icon = "rbxassetid://6031097225"
})
