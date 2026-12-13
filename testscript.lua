--[=[
    FAKE TRADE FREEZE - SAFE LOCAL DEMO
    Dùng trong Roblox Studio: đặt LocalScript này vào StarterPlayer > StarterPlayerScripts.
    Đây là cửa sổ trade MÔ PHỎNG độc lập, không đọc/chụp/thay đổi Trade thật của game khác.
]=]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("FakeTradeFreezeDemo")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "FakeTradeFreezeDemo"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999
gui.Parent = playerGui

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 10)
    c.Parent = obj
end

local function stroke(obj, color, thickness, transparency)
    local s = Instance.new("UIStroke")
    s.Color = color or Color3.fromRGB(70, 85, 115)
    s.Thickness = thickness or 1
    s.Transparency = transparency or 0
    s.Parent = obj
end

local function makeLabel(parent, text, size, pos, font, color)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Text = text
    l.Size = size
    l.Position = pos
    l.Font = font or Enum.Font.Gotham
    l.TextColor3 = color or Color3.fromRGB(235, 240, 250)
    l.TextSize = 14
    l.Parent = parent
    return l
end

local function makeButton(parent, text, size, pos, color)
    local b = Instance.new("TextButton")
    b.Size = size
    b.Position = pos
    b.BackgroundColor3 = color or Color3.fromRGB(45, 65, 100)
    b.Text = text
    b.TextColor3 = Color3.fromRGB(255, 255, 255)
    b.TextSize = 13
    b.Font = Enum.Font.GothamBold
    b.AutoButtonColor = true
    b.Parent = parent
    corner(b, 8)
    return b
end

-- Hub shell
local hub = Instance.new("Frame")
hub.Name = "TrollHub"
hub.Size = UDim2.fromOffset(330, 390)
hub.Position = UDim2.new(0, 24, 0.5, -195)
hub.BackgroundColor3 = Color3.fromRGB(17, 21, 32)
hub.Parent = gui
corner(hub, 14)
stroke(hub, Color3.fromRGB(76, 105, 160), 1.5, 0.15)

local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 48)
top.BackgroundColor3 = Color3.fromRGB(27, 35, 52)
top.Parent = hub
corner(top, 14)
local topFix = Instance.new("Frame")
topFix.Size = UDim2.new(1, 0, 0, 14)
topFix.Position = UDim2.new(0, 0, 1, -14)
topFix.BackgroundColor3 = top.BackgroundColor3
topFix.BorderSizePixel = 0
topFix.Parent = top
makeLabel(top, "BLADE BALL  /  TROLL HUB DEMO", UDim2.new(1, -55, 1, 0), UDim2.fromOffset(14, 0), Enum.Font.GothamBold, Color3.fromRGB(220, 232, 255)).TextXAlignment = Enum.TextXAlignment.Left
local close = makeButton(top, "×", UDim2.fromOffset(32, 30), UDim2.new(1, -40, 0, 9), Color3.fromRGB(135, 48, 58))

-- Trade mock window
local trade = Instance.new("Frame")
trade.Name = "MockTradeWindow"
trade.Size = UDim2.new(1, -24, 0, 190)
trade.Position = UDim2.fromOffset(12, 62)
trade.BackgroundColor3 = Color3.fromRGB(29, 36, 52)
trade.Parent = hub
corner(trade, 11)
stroke(trade, Color3.fromRGB(83, 105, 145), 1, 0.2)
makeLabel(trade, "TRADE PREVIEW  ·  LOCAL DEMO", UDim2.new(1, -20, 0, 25), UDim2.fromOffset(10, 7), Enum.Font.GothamBold, Color3.fromRGB(170, 200, 255)).TextXAlignment = Enum.TextXAlignment.Left

local slot = Instance.new("Frame")
slot.Name = "SwordSlot"
slot.Size = UDim2.fromOffset(130, 112)
slot.Position = UDim2.fromOffset(12, 42)
slot.BackgroundColor3 = Color3.fromRGB(19, 25, 38)
slot.Parent = trade
corner(slot, 9)
stroke(slot, Color3.fromRGB(74, 91, 125), 1, 0.25)
makeLabel(slot, "YOUR OFFER", UDim2.new(1, 0, 0, 20), UDim2.fromOffset(0, 5), Enum.Font.GothamBold, Color3.fromRGB(150, 165, 195)).TextSize = 10
local swordIcon = makeLabel(slot, "⚔", UDim2.new(1, 0, 0, 52), UDim2.fromOffset(0, 25), Enum.Font.GothamBold, Color3.fromRGB(255, 210, 110))
swordIcon.TextSize = 36
local swordName = makeLabel(slot, "No sword", UDim2.new(1, -8, 0, 22), UDim2.fromOffset(4, 82), Enum.Font.GothamBold)
swordName.TextSize = 11

local other = Instance.new("Frame")
other.Size = UDim2.fromOffset(130, 112)
other.Position = UDim2.fromOffset(160, 42)
other.BackgroundColor3 = Color3.fromRGB(19, 25, 38)
other.Parent = trade
corner(other, 9)
stroke(other, Color3.fromRGB(74, 91, 125), 1, 0.25)
makeLabel(other, "OTHER PLAYER", UDim2.new(1, 0, 0, 20), UDim2.fromOffset(0, 5), Enum.Font.GothamBold, Color3.fromRGB(150, 165, 195)).TextSize = 10
makeLabel(other, "?", UDim2.new(1, 0, 0, 52), UDim2.fromOffset(0, 25), Enum.Font.GothamBold, Color3.fromRGB(150, 165, 195)).TextSize = 34
makeLabel(other, "Waiting...", UDim2.new(1, -8, 0, 22), UDim2.fromOffset(4, 82), Enum.Font.GothamBold).TextSize = 11

local status = makeLabel(trade, "Trade state: empty", UDim2.new(1, -20, 0, 20), UDim2.fromOffset(10, 164), Enum.Font.Gotham, Color3.fromRGB(170, 185, 210))
status.TextSize = 11
status.TextXAlignment = Enum.TextXAlignment.Left

-- Demonstration controls
makeLabel(hub, "DEMO CONTROLS", UDim2.new(1, -24, 0, 20), UDim2.fromOffset(12, 263), Enum.Font.GothamBold, Color3.fromRGB(160, 180, 215)).TextXAlignment = Enum.TextXAlignment.Left
local addBtn = makeButton(hub, "ADD SWORD", UDim2.fromOffset(145, 36), UDim2.fromOffset(12, 289), Color3.fromRGB(48, 91, 145))
local removeBtn = makeButton(hub, "REMOVE SWORD", UDim2.fromOffset(145, 36), UDim2.fromOffset(173, 289), Color3.fromRGB(105, 65, 75))
local freezeBtn = makeButton(hub, "FREEZE DISPLAY", UDim2.new(1, -24, 0, 40), UDim2.fromOffset(12, 335), Color3.fromRGB(154, 73, 53))

local hint = makeLabel(hub, "Freeze giữ nguyên hình trade demo; các nút phía dưới vẫn chạy.", UDim2.new(1, -24, 0, 18), UDim2.fromOffset(12, 377), Enum.Font.Gotham, Color3.fromRGB(130, 145, 175))
hint.TextSize = 10
hint.TextWrapped = true

-- Frozen visual layer: a clone of the mock trade window placed above it.
local frozenLayer
local frozen = false
local hasSword = false
local swordNames = {"Celestial Sword", "Solar Flare", "Frostbite", "Nebula Blade", "Crimson Edge"}
local swordIndex = 0

local function setFrozen(on)
    frozen = on
    if frozenLayer then
        frozenLayer:Destroy()
        frozenLayer = nil
    end
    if on then
        frozenLayer = trade:Clone()
        frozenLayer.Name = "FrozenTradeSnapshot"
        frozenLayer.Position = trade.Position
        frozenLayer.Size = trade.Size
        frozenLayer.AnchorPoint = trade.AnchorPoint
        frozenLayer.ZIndex = 20
        for _, d in ipairs(frozenLayer:GetDescendants()) do
            if d:IsA("GuiObject") then
                d.ZIndex = d.ZIndex + 20
            end
        end
        frozenLayer.Parent = hub
        frozenLayer.Active = true
        frozenLayer.Selectable = true
        freezeBtn.Text = "UNFREEZE DISPLAY"
        freezeBtn.BackgroundColor3 = Color3.fromRGB(49, 125, 91)
        status.Text = "Trade state: display frozen (demo)"
    else
        freezeBtn.Text = "FREEZE DISPLAY"
        freezeBtn.BackgroundColor3 = Color3.fromRGB(154, 73, 53)
        status.Text = hasSword and "Trade state: sword offered (demo)" or "Trade state: empty"
    end
end

addBtn.MouseButton1Click:Connect(function()
    hasSword = true
    swordIndex = (swordIndex % #swordNames) + 1
    swordName.Text = swordNames[swordIndex]
    swordIcon.Text = "⚔"
    swordIcon.TextColor3 = Color3.fromRGB(255, 210, 110)
    status.Text = "Trade state: sword offered (demo)"
end)

removeBtn.MouseButton1Click:Connect(function()
    hasSword = false
    swordName.Text = "No sword"
    swordIcon.Text = "＋"
    swordIcon.TextColor3 = Color3.fromRGB(145, 160, 185)
    status.Text = "Trade state: sword removed (demo)"
end)

freezeBtn.MouseButton1Click:Connect(function()
    setFrozen(not frozen)
end)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- Drag the hub by its title bar.
do
    local dragging = false
    local dragStart, startPos
    top.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = hub.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    game:GetService("UserInputService").InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            hub.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end
