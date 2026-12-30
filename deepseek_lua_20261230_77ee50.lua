-- Script esecutore Roblox - UI completa con armi, aimbot, ESP, silent aim
-- Versione corretta definitiva: CanvasSize manuale e aggiornamento forzato

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Camera = workspace.CurrentCamera

-- ============ VARIABILI ============
local aimbotEnabled = false
local aimbotFOV = 150
local aimbotKey = Enum.KeyCode.E
local silentAimEnabled = false
local silentAimFOV = 200
local espEnabled = false
local espColor = Color3.fromRGB(255, 0, 0)
local weaponDamage = 100
local weaponFireRate = 0.1
local weaponRange = 1000

-- ============ UI ============
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SurvivorUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 320, 0, 420)
MainFrame.Position = UDim2.new(0.5, -160, 0.5, -210)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
MainFrame.BackgroundTransparency = 0.1
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 40)
TitleBar.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 12)
TitleCorner.Parent = TitleBar

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -40, 1, 0)
TitleLabel.Position = UDim2.new(0, 15, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "Survivor Cheat Menu"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextSize = 18
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = TitleBar

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -35, 0, 5)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseBtn.BorderSizePixel = 0
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 16
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Parent = TitleBar

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 8)
CloseCorner.Parent = CloseBtn

CloseBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
end)

local OpenBtn = Instance.new("TextButton")
OpenBtn.Size = UDim2.new(0, 50, 0, 50)
OpenBtn.Position = UDim2.new(0, 10, 0.5, -25)
OpenBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
OpenBtn.BorderSizePixel = 0
OpenBtn.Text = "UI"
OpenBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
OpenBtn.TextSize = 14
OpenBtn.Font = Enum.Font.GothamBold
OpenBtn.Parent = ScreenGui

local OpenCorner = Instance.new("UICorner")
OpenCorner.CornerRadius = UDim.new(0, 12)
OpenCorner.Parent = OpenBtn

OpenBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

-- ============ SCROLL FRAME ============
local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Size = UDim2.new(1, -20, 1, -55)
ScrollFrame.Position = UDim2.new(0, 10, 0, 45)
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.BorderSizePixel = 0
ScrollFrame.ScrollBarThickness = 4
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 500)
ScrollFrame.ClipsDescendants = false
ScrollFrame.Parent = MainFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Padding = UDim.new(0, 8)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Parent = ScrollFrame

-- Funzione per aggiornare canvas
local function updateCanvas()
    local total = 0
    for _, child in pairs(ScrollFrame:GetChildren()) do
        if child:IsA("GuiObject") then
            total = total + child.Size.Y.Offset + 8
        end
    end
    ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, total + 20)
end

-- ============ FUNZIONI UI ============
local function createToggle(name, callback)
    local ToggleFrame = Instance.new("Frame")
    ToggleFrame.Size = UDim2.new(1, 0, 0, 35)
    ToggleFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 48)
    ToggleFrame.BorderSizePixel = 0
    ToggleFrame.Parent = ScrollFrame
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = ToggleFrame

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -70, 1, 0)
    Label.Position = UDim2.new(0, 10, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = name
    Label.TextColor3 = Color3.fromRGB(220, 220, 220)
    Label.TextSize = 14
    Label.Font = Enum.Font.Gotham
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = ToggleFrame

    local Switch = Instance.new("TextButton")
    Switch.Size = UDim2.new(0, 50, 0, 22)
    Switch.Position = UDim2.new(1, -60, 0.5, -11)
    Switch.BackgroundColor3 = Color3.fromRGB(80, 80, 100)
    Switch.BorderSizePixel = 0
    Switch.Text = "OFF"
    Switch.TextColor3 = Color3.fromRGB(255, 255, 255)
    Switch.TextSize = 11
    Switch.Font = Enum.Font.GothamBold
    Switch.Parent = ToggleFrame
    local swCorner = Instance.new("UICorner")
    swCorner.CornerRadius = UDim.new(0, 11)
    swCorner.Parent = Switch

    local state = false
    Switch.MouseButton1Click:Connect(function()
        state = not state
        Switch.Text = state and "ON" or "OFF"
        Switch.BackgroundColor3 = state and Color3.fromRGB(0, 170, 0) or Color3.fromRGB(80, 80, 100)
        callback(state)
    end)
    updateCanvas()
    return ToggleFrame
end

local function createSlider(name, min, max, default, callback)
    local SliderFrame = Instance.new("Frame")
    SliderFrame.Size = UDim2.new(1, 0, 0, 50)
    SliderFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 48)
    SliderFrame.BorderSizePixel = 0
    SliderFrame.Parent = ScrollFrame
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = SliderFrame

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -20, 0, 20)
    Label.Position = UDim2.new(0, 10, 0, 5)
    Label.BackgroundTransparency = 1
    Label.Text = name .. ": " .. default
    Label.TextColor3 = Color3.fromRGB(220, 220, 220)
    Label.TextSize = 13
    Label.Font = Enum.Font.Gotham
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = SliderFrame

    local Bar = Instance.new("Frame")
    Bar.Size = UDim2.new(1, -20, 0, 8)
    Bar.Position = UDim2.new(0, 10, 0, 32)
    Bar.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
    Bar.BorderSizePixel = 0
    Bar.Parent = SliderFrame
    local barCorner = Instance.new("UICorner")
    barCorner.CornerRadius = UDim.new(0, 4)
    barCorner.Parent = Bar

    local Fill = Instance.new("Frame")
    Fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    Fill.BackgroundColor3 = Color3.fromRGB(0, 140, 255)
    Fill.BorderSizePixel = 0
    Fill.Parent = Bar
    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(0, 4)
    fillCorner.Parent = Fill

    local value = default
    local dragging = false

    local function update(input)
        local pos = math.clamp((input.Position.X - Bar.AbsolutePosition.X) / Bar.AbsoluteSize.X, 0, 1)
        value = math.floor(min + (max - min) * pos)
        Fill.Size = UDim2.new(pos, 0, 1, 0)
        Label.Text = name .. ": " .. value
        callback(value)
    end

    Bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            update(input)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            update(input)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    updateCanvas()
    return SliderFrame
end

-- ============ AIMBOT ============
local function getClosestPlayer(fov)
    local closest = nil
    local shortestDist = fov
    local mousePos = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Head") then
            local head = player.Character.Head
            local screenPos, onScreen = Camera:WorldToViewportPoint(head.Position)
            if onScreen then
                local dist = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
                if dist < shortestDist then
                    shortestDist = dist
                    closest = player
                end
            end
        end
    end
    return closest
end

RunService.RenderStepped:Connect(function()
    if aimbotEnabled then
        local target = getClosestPlayer(aimbotFOV)
        if target and target.Character and target.Character:FindFirstChild("Head") then
            if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
                Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Character.Head.Position)
            end
        end
    end
end)

-- ============ SILENT AIM ============
local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
    local method = getnamecallmethod()
    if silentAimEnabled and method == "Fire" and self:IsA("Tool") then
        local target = getClosestPlayer(silentAimFOV)
        if target and target.Character and target.Character:FindFirstChild("Head") then
            local args = {...}
            if args[2] then
                args[2] = target.Character.Head.Position
            end
            return oldNamecall(self, unpack(args))
        end
    end
    return oldNamecall(self, ...)
end)

-- ============ ESP ============
local espObjects = {}
local function removeESP(player)
    if espObjects[player] then
        for _, obj in pairs(espObjects[player]) do
            if obj and obj.Parent then obj:Destroy() end
        end
        espObjects[player] = nil
    end
end

local function addESP(player)
    if player == LocalPlayer then return end
    removeESP(player)
    espObjects[player] = {}
    local function setupChar(char)
        local highlight = Instance.new("Highlight")
        highlight.Name = "ESP_Highlight"
        highlight.FillColor = espColor
        highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
        highlight.FillTransparency = 0.5
        highlight.Parent = char
        table.insert(espObjects[player], highlight)

        local billboard = Instance.new("BillboardGui")
        billboard.Name = "ESP_Name"
        billboard.Size = UDim2.new(0, 100, 0, 20)
        billboard.StudsOffset = Vector3.new(0, 3, 0)
        billboard.AlwaysOnTop = true
        billboard.Parent = char:FindFirstChild("Head") or char
        local nameLabel = Instance.new("TextLabel")
        nameLabel.Size = UDim2.new(1, 0, 1, 0)
        nameLabel.BackgroundTransparency = 1
        nameLabel.Text = player.Name
        nameLabel.TextColor3 = espColor
        nameLabel.TextSize = 12
        nameLabel.Font = Enum.Font.GothamBold
        nameLabel.Parent = billboard
        table.insert(espObjects[player], billboard)
    end
    if player.Character then setupChar(player.Character) end
    player.CharacterAdded:Connect(function(char)
        if espEnabled then setupChar(char) end
    end)
end

local function updateESP()
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            if espEnabled then
                if not espObjects[player] then addESP(player) end
            else
                removeESP(player)
            end
        end
    end
end

Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function()
        if espEnabled then addESP(player) end
    end)
end)
Players.PlayerRemoving:Connect(function(player)
    removeESP(player)
end)

-- ============ AK-47 ============
local function createAK47()
    local tool = Instance.new("Tool")
    tool.Name = "AK-47"
    tool.RequiresHandle = true
    tool.CanBeDropped = false
    tool.Parent = LocalPlayer:WaitForChild("Backpack")

    local handle = Instance.new("Part")
    handle.Name = "Handle"
    handle.Size = Vector3.new(1, 1, 3)
    handle.Color = Color3.fromRGB(40, 30, 20)
    handle.Material = Enum.Material.Wood
    handle.Parent = tool

    local barrel = Instance.new("Part")
    barrel.Name = "Barrel"
    barrel.Size = Vector3.new(0.3, 0.3, 2)
    barrel.Color = Color3.fromRGB(30, 30, 30)
    barrel.Material = Enum.Material.Metal
    barrel.CanCollide = false
    barrel.Parent = tool
    local weld = Instance.new("WeldConstraint")
    weld.Part0 = handle
    weld.Part1 = barrel
    weld.Parent = barrel

    local lastFire = 0
    tool.Activated:Connect(function()
        if tick() - lastFire < weaponFireRate then return end
        lastFire = tick()

        local mouse = LocalPlayer:GetMouse()
        local target = nil
        local bestDist = weaponRange

        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                local hrp = player.Character:FindFirstChild("HumanoidRootPart")
                local humanoid = player.Character:FindFirstChild("Humanoid")
                if hrp and humanoid and humanoid.Health > 0 then
                    local dist = (hrp.Position - handle.Position).Magnitude
                    if dist < bestDist then
                        local screenPos, onScreen = Camera:WorldToViewportPoint(hrp.Position)
                        if onScreen then
                            bestDist = dist
                            target = player
                        end
                    end
                end
            end
        end

        local origin = handle.Position
        local direction = target and (target.Character.HumanoidRootPart.Position - origin).Unit * weaponRange or mouse.Hit.Position - origin
        local ray = Ray.new(origin, direction)

        local hitPart, hitPos = workspace:FindPartOnRay(ray, LocalPlayer.Character)
        if hitPart then
            local hitChar = hitPart:FindFirstAncestorOfClass("Model")
            if hitChar then
                local hitPlayer = Players:GetPlayerFromCharacter(hitChar)
                if hitPlayer and hitPlayer ~= LocalPlayer then
                    local humanoid = hitChar:FindFirstChild("Humanoid")
                    if humanoid and humanoid.Health > 0 then
                        humanoid:TakeDamage(weaponDamage)
                    end
                end
            end
        end

        local beam = Instance.new("Part")
        beam.Size = Vector3.new(0.1, 0.1, direction.Magnitude)
        beam.CFrame = CFrame.new(origin + direction / 2, origin + direction)
        beam.Anchored = true
        beam.CanCollide = false
        beam.Color = Color3.fromRGB(255, 200, 0)
        beam.Material = Enum.Material.Neon
        beam.Parent = workspace
        TweenService:Create(beam, TweenInfo.new(0.1), {Transparency = 1}):Play()
        game:GetService("Debris"):AddItem(beam, 0.15)
    end)

    return tool
end

-- ============ AGGIUNGI ELEMENTI UI ============
createToggle("Aimbot (Tieni RMB)", function(state)
    aimbotEnabled = state
end)

createSlider("Aimbot FOV", 50, 500, 150, function(value)
    aimbotFOV = value
end)

createToggle("Silent Aim", function(state)
    silentAimEnabled = state
end)

createSlider("Silent Aim FOV", 50, 500, 200, function(value)
    silentAimFOV = value
end)

createToggle("ESP", function(state)
    espEnabled = state
    updateESP()
end)

createSlider("Danno AK-47", 10, 500, 100, function(value)
    weaponDamage = value
end)

createSlider("Cadenza di fuoco (ms)", 50, 1000, 100, function(value)
    weaponFireRate = value / 1000
end)

local GiveWeaponBtn = Instance.new("TextButton")
GiveWeaponBtn.Size = UDim2.new(1, 0, 0, 40)
GiveWeaponBtn.BackgroundColor3 = Color3.fromRGB(0, 140, 255)
GiveWeaponBtn.BorderSizePixel = 0
GiveWeaponBtn.Text = "Dai AK-47"
GiveWeaponBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
GiveWeaponBtn.TextSize = 15
GiveWeaponBtn.Font = Enum.Font.GothamBold
GiveWeaponBtn.Parent = ScrollFrame
local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 6)
btnCorner.Parent = GiveWeaponBtn

GiveWeaponBtn.MouseButton1Click:Connect(function()
    for _, item in pairs(LocalPlayer.Backpack:GetChildren()) do
        if item.Name == "AK-47" then item:Destroy() end
    end
    local char = LocalPlayer.Character
    if char then
        for _, item in pairs(char:GetChildren()) do
            if item.Name == "AK-47" then item:Destroy() end
        end
    end
    createAK47()
end)

-- ============ FOV CIRCLE ============
local FOVCircle = Instance.new("Frame")
FOVCircle.Size = UDim2.new(0, 150, 0, 150)
FOVCircle.Position = UDim2.new(0.5, -75, 0.5, -75)
FOVCircle.BackgroundTransparency = 1
FOVCircle.BorderSizePixel = 0
FOVCircle.Visible = false
FOVCircle.Parent = ScreenGui
local fovCorner = Instance.new("UICorner")
fovCorner.CornerRadius = UDim.new(1, 0)
fovCorner.Parent = FOVCircle
local fovStroke = Instance.new("UIStroke")
fovStroke.Color = Color3.fromRGB(0, 255, 0)
fovStroke.Thickness = 2
fovStroke.Parent = FOVCircle

RunService.RenderStepped:Connect(function()
    local fov = silentAimEnabled and silentAimFOV or (aimbotEnabled and aimbotFOV or 0)
    if fov > 0 then
        FOVCircle.Visible = true
        FOVCircle.Size = UDim2.new(0, fov * 2, 0, fov * 2)
        FOVCircle.Position = UDim2.new(0.5, -fov, 0.5, -fov)
    else
        FOVCircle.Visible = false
    end
end)

-- ============ AGGIORNAMENTO PERIODICO CANVAS ============
task.spawn(function()
    while true do
        task.wait(0.5)
        updateCanvas()
    end
end)

print("Survivor Cheat Menu caricato correttamente")