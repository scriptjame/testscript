-- BLADE BALL - LOCAL UI DEMO
-- Place this LocalScript in StarterPlayer > StarterPlayerScripts in Roblox Studio.
-- This is a local-only interface demo. It does not access, freeze, or alter Blade Ball's
-- real trade window, inventory, purchases, Robux, or server statistics.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local old = PlayerGui:FindFirstChild("BladeBallPanel")
if old then old:Destroy() end

local COLORS = {
    panel = Color3.fromRGB(25, 26, 32),
    header = Color3.fromRGB(34, 35, 43),
    row = Color3.fromRGB(43, 44, 53),
    rowHover = Color3.fromRGB(55, 57, 68),
    text = Color3.fromRGB(245, 245, 248),
    muted = Color3.fromRGB(165, 168, 180),
    accent = Color3.fromRGB(106, 166, 255),
    green = Color3.fromRGB(89, 205, 139),
    red = Color3.fromRGB(235, 103, 110),
}

local gui = Instance.new("ScreenGui")
gui.Name = "BladeBallPanel"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = PlayerGui

local function corner(parent, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 8)
    c.Parent = parent
    return c
end

local function stroke(parent, color, transparency)
    local s = Instance.new("UIStroke")
    s.Color = color or Color3.fromRGB(75, 78, 91)
    s.Transparency = transparency or 0.35
    s.Thickness = 1
    s.Parent = parent
    return s
end

local function label(parent, text, size, color, font)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextSize = size or 13
    l.TextColor3 = color or COLORS.text
    l.Font = font or Enum.Font.Gotham
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = parent
    return l
end

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(285, 330)
main.Position = UDim2.new(0, 24, 0.32, 0)
main.BackgroundColor3 = COLORS.panel
main.BorderSizePixel = 0
main.Parent = gui
corner(main, 12)
stroke(main, Color3.fromRGB(91, 100, 125), 0.2)

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 48)
header.BackgroundColor3 = COLORS.header
header.BorderSizePixel = 0
header.Parent = main
corner(header, 12)

local title = label(header, "⚔  BLADE BALL", 16, COLORS.text, Enum.Font.GothamBold)
title.Position = UDim2.fromOffset(14, 0)
title.Size = UDim2.new(1, -50, 1, 0)

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(30, 30)
close.Position = UDim2.new(1, -38, 0, 9)
close.BackgroundColor3 = COLORS.row
close.Text = "×"
close.TextSize = 22
close.TextColor3 = COLORS.muted
close.Font = Enum.Font.Gotham
close.Parent = header
corner(close, 8)
close.MouseButton1Click:Connect(function() gui:Destroy() end)

-- Dragging
do
    local dragging, dragInput, dragStart, startPos
    header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = main.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    header.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    game:GetService("UserInputService").InputChanged:Connect(function(input)
        if dragging and (input == dragInput or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

local body = Instance.new("Frame")
body.BackgroundTransparency = 1
body.Position = UDim2.fromOffset(12, 58)
body.Size = UDim2.new(1, -24, 1, -70)
body.Parent = main

local function makeButton(text, y)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 38)
    b.Position = UDim2.fromOffset(0, y)
    b.BackgroundColor3 = COLORS.row
    b.BorderSizePixel = 0
    b.Text = text
    b.TextColor3 = COLORS.text
    b.TextSize = 13
    b.Font = Enum.Font.GothamMedium
    b.AutoButtonColor = false
    b.Parent = body
    corner(b, 8)
    b.MouseEnter:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.12), {BackgroundColor3 = COLORS.rowHover}):Play()
    end)
    b.MouseLeave:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.12), {BackgroundColor3 = COLORS.row}):Play()
    end)
    return b
end

local selectButton = makeButton("Select Player                         ▾", 0)

local freezeRow = Instance.new("Frame")
freezeRow.Size = UDim2.new(1, 0, 0, 38)
freezeRow.Position = UDim2.fromOffset(0, 48)
freezeRow.BackgroundColor3 = COLORS.row
freezeRow.BorderSizePixel = 0
freezeRow.Parent = body
corner(freezeRow, 8)

local freezeText = label(freezeRow, "Freeze Trade", 13, COLORS.text, Enum.Font.GothamMedium)
freezeText.Position = UDim2.fromOffset(12, 0)
freezeText.Size = UDim2.new(1, -65, 1, 0)

local freezeToggle = Instance.new("TextButton")
freezeToggle.Size = UDim2.fromOffset(42, 22)
freezeToggle.Position = UDim2.new(1, -52, 0.5, -11)
freezeToggle.BackgroundColor3 = Color3.fromRGB(91, 94, 105)
freezeToggle.Text = ""
freezeToggle.Parent = freezeRow
corner(freezeToggle, 11)
local freezeKnob = Instance.new("Frame")
freezeKnob.Size = UDim2.fromOffset(16, 16)
freezeKnob.Position = UDim2.fromOffset(3, 3)
freezeKnob.BackgroundColor3 = Color3.new(1, 1, 1)
freezeKnob.Parent = freezeToggle
corner(freezeKnob, 8)

local boothRow = Instance.new("Frame")
boothRow.Size = UDim2.new(1, 0, 0, 38)
boothRow.Position = UDim2.fromOffset(0, 96)
boothRow.BackgroundColor3 = COLORS.row
boothRow.BorderSizePixel = 0
boothRow.Parent = body
corner(boothRow, 8)

local boothText = label(boothRow, "Purchase Booth", 13, COLORS.text, Enum.Font.GothamMedium)
boothText.Position = UDim2.fromOffset(12, 0)
boothText.Size = UDim2.new(1, -65, 1, 0)

local boothToggle = Instance.new("TextButton")
boothToggle.Size = UDim2.fromOffset(42, 22)
boothToggle.Position = UDim2.new(1, -52, 0.5, -11)
boothToggle.BackgroundColor3 = Color3.fromRGB(91, 94, 105)
boothToggle.Text = ""
boothToggle.Parent = boothRow
corner(boothToggle, 11)
local boothKnob = Instance.new("Frame")
boothKnob.Size = UDim2.fromOffset(16, 16)
boothKnob.Position = UDim2.fromOffset(3, 3)
boothKnob.BackgroundColor3 = Color3.new(1, 1, 1)
boothKnob.Parent = boothToggle
corner(boothKnob, 8)

local feedTitle = label(body, "Recent activity", 11, COLORS.muted, Enum.Font.GothamBold)
feedTitle.Position = UDim2.fromOffset(2, 146)
feedTitle.Size = UDim2.new(1, -4, 0, 18)

local feed = Instance.new("Frame")
feed.Position = UDim2.fromOffset(0, 168)
feed.Size = UDim2.new(1, 0, 0, 80)
feed.BackgroundColor3 = COLORS.header
feed.BorderSizePixel = 0
feed.Parent = body
corner(feed, 8)

local feedLayout = Instance.new("UIListLayout")
feedLayout.Padding = UDim.new(0, 3)
feedLayout.SortOrder = Enum.SortOrder.LayoutOrder
feedLayout.Parent = feed

local feedPadding = Instance.new("UIPadding")
feedPadding.PaddingTop = UDim.new(0, 7)
feedPadding.PaddingLeft = UDim.new(0, 9)
feedPadding.PaddingRight = UDim.new(0, 7)
feedPadding.Parent = feed

local feedLines = {}
local function addActivity(text)
    local line = label(feed, text, 11, COLORS.muted)
    line.Size = UDim2.new(1, -4, 0, 18)
    table.insert(feedLines, line)
    while #feedLines > 3 do
        local first = table.remove(feedLines, 1)
        first:Destroy()
    end
end
addActivity("Waiting for activity...")

-- Freeze snapshot is applied to the existing Recent Activity panel.
-- The feed continues updating underneath; only its visible copy is held.
local freezeOverlay = nil

-- Player picker with Roblox headshots for everyone currently in this server.
local picker = Instance.new("Frame")
picker.Name = "PlayerPicker"
picker.Size = UDim2.fromOffset(285, 240)
picker.AnchorPoint = Vector2.new(0.5, 0.5)
picker.Position = UDim2.new(0.5, 0, 0.5, 0)
picker.BackgroundColor3 = COLORS.panel
picker.ZIndex = 20
picker.BorderSizePixel = 0
picker.Visible = false
picker.Parent = gui
corner(picker, 10)
stroke(picker, Color3.fromRGB(91, 100, 125), 0.2)

local pickerTitle = label(picker, "PLAYERS IN THIS SERVER", 11, COLORS.muted, Enum.Font.GothamBold)
pickerTitle.Position = UDim2.fromOffset(12, 8)
pickerTitle.Size = UDim2.new(1, -48, 0, 22)
pickerTitle.ZIndex = 21

local pickerClose = Instance.new("TextButton")
pickerClose.Size = UDim2.fromOffset(26, 24)
pickerClose.Position = UDim2.new(1, -34, 0, 6)
pickerClose.BackgroundColor3 = COLORS.row
pickerClose.Text = "×"
pickerClose.TextColor3 = COLORS.muted
pickerClose.TextSize = 18
pickerClose.Font = Enum.Font.Gotham
pickerClose.ZIndex = 22
pickerClose.Parent = picker
corner(pickerClose, 6)
pickerClose.MouseButton1Click:Connect(function()
    picker.Visible = false
end)

local playerScroll = Instance.new("ScrollingFrame")
playerScroll.Position = UDim2.fromOffset(8, 34)
playerScroll.Size = UDim2.new(1, -16, 1, -42)
playerScroll.BackgroundTransparency = 1
playerScroll.BorderSizePixel = 0
playerScroll.ScrollBarThickness = 3
playerScroll.CanvasSize = UDim2.new()
playerScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
playerScroll.ZIndex = 21
playerScroll.Parent = picker

local playerLayout = Instance.new("UIListLayout")
playerLayout.Padding = UDim.new(0, 5)
playerLayout.SortOrder = Enum.SortOrder.LayoutOrder
playerLayout.Parent = playerScroll

local selectedPlayerName = nil
local function refreshPlayers()
    for _, child in ipairs(playerScroll:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    for _, plr in ipairs(Players:GetPlayers()) do
        local item = Instance.new("TextButton")
        item.Size = UDim2.new(1, -5, 0, 42)
        item.BackgroundColor3 = COLORS.row
        item.BorderSizePixel = 0
        item.Text = ""
        item.ZIndex = 22
        item.Parent = playerScroll
        corner(item, 7)

        local avatar = Instance.new("ImageLabel")
        avatar.Size = UDim2.fromOffset(32, 32)
        avatar.Position = UDim2.fromOffset(6, 5)
        avatar.BackgroundColor3 = COLORS.header
        avatar.BorderSizePixel = 0
        avatar.ZIndex = 23
        avatar.Parent = item
        corner(avatar, 16)

        task.spawn(function()
            local ok, image = pcall(function()
                return Players:GetUserThumbnailAsync(plr.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
            end)
            if ok and avatar.Parent then avatar.Image = image end
        end)

        local name = label(item, plr.DisplayName, 12, COLORS.text, Enum.Font.GothamMedium)
        name.Position = UDim2.fromOffset(46, 3)
        name.Size = UDim2.new(1, -52, 0, 19)
        name.ZIndex = 24
        local username = label(item, "@" .. plr.Name, 10, COLORS.muted)
        username.Position = UDim2.fromOffset(46, 21)
        username.Size = UDim2.new(1, -52, 0, 16)
        username.ZIndex = 24

        item.MouseButton1Click:Connect(function()
            selectedPlayerName = plr.Name
            selectButton.Text = plr.DisplayName .. "  ▾"
            picker.Visible = false
            addActivity("Selected " .. plr.DisplayName)
        end)
    end
    task.defer(function()
        playerScroll.CanvasSize = UDim2.fromOffset(0, playerLayout.AbsoluteContentSize.Y + 8)
    end)
end

local pickerBusy = false
selectButton.MouseButton1Click:Connect(function()
    if pickerBusy then return end
    if picker.Visible then
        picker.Visible = false
        return
    end

    pickerBusy = true
    selectButton.Text = "Loading players..."
    addActivity("Initializing player list...")
    task.wait(0.25)
    addActivity("Reading current server players...")
    refreshPlayers()
    task.wait(0.2)
    picker.Visible = true
    selectButton.Text = selectedPlayerName and (selectedPlayerName .. "  ▾") or "Select Player                         ▾"
    addActivity("Player list ready")
    pickerBusy = false
end)
Players.PlayerAdded:Connect(function()
    if picker.Visible then refreshPlayers() end
end)
Players.PlayerRemoving:Connect(function()
    if picker.Visible then refreshPlayers() end
end)

local freezeOn = false
local freezeBusy = false

local function createActivitySnapshot()
    if freezeOverlay then freezeOverlay:Destroy() end

    freezeOverlay = Instance.new("Frame")
    freezeOverlay.Name = "FrozenActivitySnapshot"
    freezeOverlay.Position = feed.Position
    freezeOverlay.Size = feed.Size
    freezeOverlay.BackgroundColor3 = feed.BackgroundColor3
    freezeOverlay.BorderSizePixel = 0
    freezeOverlay.ZIndex = 20
    freezeOverlay.ClipsDescendants = true
    freezeOverlay.Parent = body
    corner(freezeOverlay, 8)

    local padding = Instance.new("UIPadding")
    padding.PaddingTop = UDim.new(0, 7)
    padding.PaddingLeft = UDim.new(0, 9)
    padding.PaddingRight = UDim.new(0, 7)
    padding.Parent = freezeOverlay

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 3)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = freezeOverlay

    for index, sourceLine in ipairs(feedLines) do
        local snapshotLine = Instance.new("TextLabel")
        snapshotLine.BackgroundTransparency = 1
        snapshotLine.Size = UDim2.new(1, -4, 0, 18)
        snapshotLine.Font = sourceLine.Font
        snapshotLine.Text = sourceLine.Text
        snapshotLine.TextSize = sourceLine.TextSize
        snapshotLine.TextColor3 = sourceLine.TextColor3
        snapshotLine.TextXAlignment = Enum.TextXAlignment.Left
        snapshotLine.TextTruncate = Enum.TextTruncate.AtEnd
        snapshotLine.LayoutOrder = index
        snapshotLine.ZIndex = 21
        snapshotLine.Parent = freezeOverlay
    end
end

freezeToggle.MouseButton1Click:Connect(function()
    if freezeBusy then return end
    freezeBusy = true
    freezeToggle.Active = false

    freezeOn = not freezeOn
    if freezeOn then
        createActivitySnapshot()
        addActivity("Activity display frozen (local preview)")
    else
        if freezeOverlay then
            freezeOverlay:Destroy()
            freezeOverlay = nil
        end
        addActivity("Activity display refreshed")
    end

    TweenService:Create(freezeToggle, TweenInfo.new(0.15), {
        BackgroundColor3 = freezeOn and COLORS.accent or Color3.fromRGB(91, 94, 105)
    }):Play()
    TweenService:Create(freezeKnob, TweenInfo.new(0.15), {
        Position = freezeOn and UDim2.fromOffset(23, 3) or UDim2.fromOffset(3, 3)
    }):Play()

    freezeToggle.Active = true
    freezeBusy = false
end)

local boothOn = false
local boothLoopId = 0
local items = {"Sword", "Emote", "Effect", "Explosion"}
local boothBusy = false
local boothModels = {}

-- Identify ONLY a booth that visibly belongs to the local player.
-- If ownership cannot be confirmed, do not guess another player's booth.
local function textMatchesLocalPlayer(value)
    local text = string.lower(tostring(value or ""))
    local username = string.lower(LocalPlayer.Name)
    local displayName = string.lower(LocalPlayer.DisplayName)
    return (username ~= "" and string.find(text, username, 1, true) ~= nil)
        or (displayName ~= "" and string.find(text, displayName, 1, true) ~= nil)
end

local function boothBelongsToLocalPlayer(booth)
    local ownerKeys = {"owner", "ownername", "ownerusername", "playername", "boothowner", "userid", "owneruserid"}
    for _, key in ipairs(ownerKeys) do
        local value = booth:GetAttribute(key)
        if value ~= nil then
            if tostring(value) == tostring(LocalPlayer.UserId) or textMatchesLocalPlayer(value) then
                return true
            end
        end
    end

    for _, child in ipairs(booth:GetDescendants()) do
        local lowerName = string.lower(child.Name)
        if child:IsA("StringValue") or child:IsA("ObjectValue") or child:IsA("IntValue") or child:IsA("NumberValue") then
            if string.find(lowerName, "owner", 1, true) or string.find(lowerName, "player", 1, true) or string.find(lowerName, "user", 1, true) then
                local value = child.Value
                if typeof(value) == "Instance" then
                    if value == LocalPlayer or value.Name == LocalPlayer.Name then return true end
                elseif tostring(value) == tostring(LocalPlayer.UserId) or textMatchesLocalPlayer(value) then
                    return true
                end
            end
        elseif child:IsA("TextLabel") or child:IsA("TextButton") then
            if textMatchesLocalPlayer(child.Text) then return true end
        end
    end

    return textMatchesLocalPlayer(booth.Name)
end

local function findOwnedBooth()
    local character = LocalPlayer.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not root then return nil end

    local bestPosition, bestDistance = nil, math.huge
    for _, object in ipairs(workspace:GetDescendants()) do
        local isBooth = (object:IsA("Model") or object:IsA("BasePart"))
            and string.find(string.lower(object.Name), "booth", 1, true) ~= nil
        if isBooth and boothBelongsToLocalPlayer(object) then
            local position
            if object:IsA("Model") then
                local ok, pivot = pcall(function() return object:GetPivot() end)
                if ok then position = pivot.Position end
            else
                position = object.Position
            end
            if position then
                local distance = (position - root.Position).Magnitude
                if distance < bestDistance then
                    bestDistance = distance
                    bestPosition = position
                end
            end
        end
    end
    if bestPosition then return bestPosition, true end

    -- Safe fallback: place the visual crowd in front of the local character.
    -- Never fall back to an arbitrary nearby booth owned by someone else.
    return root.Position + root.CFrame.LookVector * 10, false
end

local function getGroundY(position)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    local exclusions = {}
    if LocalPlayer.Character then table.insert(exclusions, LocalPlayer.Character) end
    for _, model in ipairs(boothModels) do
        if model and model.Parent then table.insert(exclusions, model) end
    end
    params.FilterDescendantsInstances = exclusions
    local result = workspace:Raycast(position + Vector3.new(0, 80, 0), Vector3.new(0, -250, 0), params)
    return result and result.Position.Y or position.Y
end

local function clearBoothVisitors()
    for _, model in ipairs(boothModels) do
        if model and model.Parent then model:Destroy() end
    end
    table.clear(boothModels)
end

local function getServerVisitors()
    local visitors = {}
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            table.insert(visitors, player)
        end
    end
    table.sort(visitors, function(a, b) return a.Name < b.Name end)
    return visitors
end

local function animateModelTo(model, targetCFrame)
    local pivotValue = Instance.new("CFrameValue")
    pivotValue.Value = model:GetPivot()
    local changedConnection = pivotValue:GetPropertyChangedSignal("Value"):Connect(function()
        if model.Parent then model:PivotTo(pivotValue.Value) end
    end)
    local start = pivotValue.Value
    local middlePosition = (start.Position + targetCFrame.Position) / 2 + Vector3.new(0, 4, 0)
    local flatLook = Vector3.new(targetCFrame.LookVector.X, 0, targetCFrame.LookVector.Z)
    if flatLook.Magnitude < 0.001 then flatLook = Vector3.new(0, 0, -1) end
    local middle = CFrame.lookAt(middlePosition, middlePosition + flatLook.Unit)
    local first = TweenService:Create(pivotValue, TweenInfo.new(0.85, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Value = middle})
    first:Play()
    first.Completed:Wait()
    if model.Parent then
        local second = TweenService:Create(pivotValue, TweenInfo.new(0.85, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {Value = targetCFrame})
        second:Play()
        second.Completed:Wait()
    end
    changedConnection:Disconnect()
    pivotValue:Destroy()
end

local function getUprightGroundedCFrame(model, desiredPosition, lookAtPosition)
    local groundY = getGroundY(desiredPosition)
    local pivot = model:GetPivot()
    local boxCFrame, boxSize = model:GetBoundingBox()
    local bottomOffset = (boxCFrame.Position.Y - boxSize.Y / 2) - pivot.Position.Y
    local pivotY = groundY - bottomOffset + 0.04
    local position = Vector3.new(desiredPosition.X, pivotY, desiredPosition.Z)
    local flatTarget = Vector3.new(lookAtPosition.X, position.Y, lookAtPosition.Z)
    if (flatTarget - position).Magnitude < 0.001 then
        flatTarget = position + Vector3.new(0, 0, -1)
    end
    return CFrame.lookAt(position, flatTarget)
end

local function spawnLocalBuyer(player, index, total, boothPosition, crowdDirection)
    task.spawn(function()
        local ok, model = pcall(function()
            return Players:CreateHumanoidModelFromUserIdAsync(player.UserId)
        end)
        if not ok or not model or not boothOn or not gui.Parent then
            if model then model:Destroy() end
            return
        end

        local character = LocalPlayer.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if not root then model:Destroy() return end

        model.Name = "LocalVisualVisitor_" .. player.Name
        model.Parent = workspace

        -- Compact crowd: everyone stands shoulder-to-shoulder in two short rows.
        local direction = Vector3.new(crowdDirection.X, 0, crowdDirection.Z)
        if direction.Magnitude < 0.001 then direction = Vector3.new(root.CFrame.LookVector.X, 0, root.CFrame.LookVector.Z) end
        direction = direction.Unit
        local right = Vector3.new(-direction.Z, 0, direction.X)
        local column = (index - 1) % 3 - 1
        local row = math.floor((index - 1) / 3)
        local desiredPosition = boothPosition + direction * (2.2 + row * 0.85) + right * (column * 0.9)

        local startPosition = root.Position + Vector3.new(math.random(-2, 2), 0, math.random(-2, 2))
        for _, descendant in ipairs(model:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Anchored = true
                descendant.CanCollide = false
                descendant.CanTouch = false
                descendant.CanQuery = false
            elseif descendant:IsA("Script") or descendant:IsA("LocalScript") then
                descendant:Destroy()
            end
        end

        local humanoid = model:FindFirstChildOfClass("Humanoid")
        if humanoid then
            -- Use Roblox's normal overhead display name; no custom SIM/nameplate.
            humanoid.DisplayName = player.DisplayName
            humanoid.NameDisplayDistance = 100
            humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
        end

        local destination = getUprightGroundedCFrame(model, desiredPosition, boothPosition)
        model:PivotTo(getUprightGroundedCFrame(model, startPosition, desiredPosition))
        table.insert(boothModels, model)
        animateModelTo(model, destination)
        if boothOn and model.Parent then
            addActivity(player.DisplayName .. " arrived at your booth (simulated)")
        end
    end)
end

local PURCHASE_SOUND_ID = "rbxassetid://13114759"
local function playPurchaseSound()
    if PURCHASE_SOUND_ID == "" then return end
    local sound = Instance.new("Sound")
    sound.Name = "LocalPurchaseChime"
    sound.SoundId = PURCHASE_SOUND_ID
    sound.Volume = 0.4
    sound.Parent = SoundService
    sound:Play()
    sound.Ended:Connect(function() sound:Destroy() end)
    task.delay(8, function() if sound.Parent then sound:Destroy() end end)
end

boothToggle.MouseButton1Click:Connect(function()
    if boothBusy then return end
    boothBusy = true
    boothToggle.Active = false

    boothOn = not boothOn
    boothLoopId += 1
    local thisLoop = boothLoopId

    TweenService:Create(boothToggle, TweenInfo.new(0.15), {
        BackgroundColor3 = boothOn and COLORS.green or Color3.fromRGB(91, 94, 105)
    }):Play()
    TweenService:Create(boothKnob, TweenInfo.new(0.15), {
        Position = boothOn and UDim2.fromOffset(23, 3) or UDim2.fromOffset(3, 3)
    }):Play()

    boothToggle.Active = true
    boothBusy = false

    if boothOn then
        clearBoothVisitors()
        local visitors = getServerVisitors()
        local boothPosition, ownsDetectedBooth = findOwnedBooth()
        local character = LocalPlayer.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if not boothPosition or not root then
            addActivity("Cannot create visitors: character position unavailable")
            boothOn = false
            boothToggle.BackgroundColor3 = Color3.fromRGB(91, 94, 105)
            boothKnob.Position = UDim2.fromOffset(3, 3)
            return
        end

        local crowdDirection = Vector3.new(root.Position.X - boothPosition.X, 0, root.Position.Z - boothPosition.Z)
        if crowdDirection.Magnitude < 0.001 then
            crowdDirection = Vector3.new(root.CFrame.LookVector.X, 0, root.CFrame.LookVector.Z)
        end
        if ownsDetectedBooth then
            addActivity("Your booth identified by owner information")
        else
            addActivity("Your booth owner could not be verified; using a spot in front of you")
        end

        if #visitors == 0 then
            addActivity("No other players in this server to mirror as local visual visitors")
        else
            addActivity("Sending local visual visitors toward your booth...")
            local visitorCount = math.min(#visitors, 6)
            for index = 1, visitorCount do
                spawnLocalBuyer(visitors[index], index, visitorCount, boothPosition, crowdDirection)
            end
        end

        task.spawn(function()
            while boothOn and boothLoopId == thisLoop and gui.Parent do
                task.wait(math.random(4, 7))
                if not boothOn or boothLoopId ~= thisLoop or not gui.Parent then break end
                local currentVisitors = getServerVisitors()
                if #currentVisitors > 0 then
                    local buyer = currentVisitors[math.random(1, #currentVisitors)]
                    local item = items[math.random(1, #items)]
                    addActivity(buyer.DisplayName .. " purchased " .. item .. " (simulated)")
                    playPurchaseSound()
                end
            end
        end)
    else
        addActivity("Purchase Booth visual simulation stopped")
        clearBoothVisitors()
    end
end)

gui.Destroying:Connect(function()
    boothOn = false
    clearBoothVisitors()
end)
