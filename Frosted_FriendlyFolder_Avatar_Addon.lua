--[[
    Frosted FriendlyFolder Avatar Add-on
    Companion script for Frosted NPC Avatar Changer V6.
    Standalone file: does not modify or replace V6.

    Requirements:
      - A Folder named "FriendlyFolder" somewhere under Workspace.
      - NPCs must be Models containing a Humanoid.
      - Enter a Roblox username or numeric UserId in the GUI.

    Compatibility:
      This uses standard Roblox HumanoidDescription APIs. Games that block
      client-side avatar changes or use custom non-Humanoid rigs may not allow
      avatar changes from a client script.
]]

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then
    warn("[Frosted FriendlyFolder Add-on] LocalPlayer unavailable.")
    return
end

local ADDON_NAME = "FrostedFriendlyFolderAvatarAddon"
local FOLDER_NAME = "FriendlyFolder"
local APPLY_DELAY = 0.15
local WATCH_NEW_NPCS = true

-- Clean up a previous copy of this add-on.
local Environment = (getgenv and getgenv()) or _G
if Environment.FrostedFriendlyFolderAddonCleanup then
    pcall(Environment.FrostedFriendlyFolderAddonCleanup)
end

local Alive = true
local Connections = {}
local Applying = {}
local SelectedFolder

local function Track(connection)
    table.insert(Connections, connection)
    return connection
end

local function FindFriendlyFolder()
    local matches = {}
    for _, item in ipairs(Workspace:GetDescendants()) do
        if item:IsA("Folder") and item.Name == FOLDER_NAME then
            table.insert(matches, item)
        end
    end
    if Workspace:FindFirstChild(FOLDER_NAME) and Workspace[FOLDER_NAME]:IsA("Folder") then
        table.insert(matches, 1, Workspace[FOLDER_NAME])
    end
    -- Prefer the direct Workspace child when present; otherwise use the first
    -- exact-name match. No game-specific parent path is assumed.
    local chosen = matches[1]
    if #matches > 1 then
        warn("[Frosted FriendlyFolder Add-on] Multiple FriendlyFolder instances found; using " .. chosen:GetFullName())
    end
    return chosen
end

local function IsNPCModel(instance)
    if not instance:IsA("Model") then
        return false
    end
    local humanoid = instance:FindFirstChildOfClass("Humanoid")
    return humanoid ~= nil
end

local function GetNPCModels(folder)
    local result = {}
    local seen = {}
    for _, child in ipairs(folder:GetDescendants()) do
        if IsNPCModel(child) and not seen[child] then
            seen[child] = true
            table.insert(result, child)
        end
    end
    for _, child in ipairs(folder:GetChildren()) do
        if IsNPCModel(child) and not seen[child] then
            seen[child] = true
            table.insert(result, child)
        end
    end
    return result
end

local function FindBodyAttachment(npc, attachmentName)
    for _, descendant in ipairs(npc:GetDescendants()) do
        if descendant:IsA("Attachment")
            and descendant.Name == attachmentName
            and descendant.Parent
            and descendant.Parent:IsA("BasePart")
            and not descendant:FindFirstAncestorWhichIsA("Accessory") then
            return descendant
        end
    end
    return nil
end

-- Strict post-apply validation: an accessory must have a Handle attachment
-- and an exact-name attachment on a body part. No positional fallback.
local function ValidateAccessoryAttachments(npc)
    local checked, removed, repaired = 0, 0, 0

    for _, accessory in ipairs(npc:GetChildren()) do
        if accessory:IsA("Accessory") then
            checked += 1
            local handle = accessory:FindFirstChild("Handle")
            local handleAttachment = handle and handle:FindFirstChildWhichIsA("Attachment")

            if not handle or not handle:IsA("BasePart") or not handleAttachment then
                accessory:Destroy()
                removed += 1
            else
                local bodyAttachment = FindBodyAttachment(npc, handleAttachment.Name)
                if not bodyAttachment then
                    accessory:Destroy()
                    removed += 1
                else
                    local bodyPart = bodyAttachment.Parent
                    local weld = handle:FindFirstChild("AccessoryWeld")
                    if not weld or not weld:IsA("Weld") then
                        if weld then weld:Destroy() end
                        weld = Instance.new("Weld")
                        weld.Name = "AccessoryWeld"
                        weld.Parent = handle
                        repaired += 1
                    end

                    weld.Part0 = bodyPart
                    weld.Part1 = handle
                    weld.C0 = bodyAttachment.CFrame
                    weld.C1 = handleAttachment.CFrame
                end
            end
        end
    end

    return checked, removed, repaired
end

local function ResolveUserId(value)
    value = tostring(value or ""):match("^%s*(.-)%s*$")
    if value == "" then
        return nil, "Enter a username or UserId."
    end

    local numericId = tonumber(value)
    if numericId and numericId > 0 and numericId % 1 == 0 then
        return numericId
    end

    local ok, userId = pcall(function()
        return Players:GetUserIdFromNameAsync(value)
    end)
    if not ok or not userId then
        return nil, "Username lookup failed: " .. tostring(userId)
    end
    return userId
end

-- Restore the classic R6 head alignment after an avatar is applied.
-- R6 default: Head center is 1.5 studs above Torso, with no extra rotation.
local function ResetR6Head(npc)
    local humanoid = npc:FindFirstChildOfClass("Humanoid")
    local head = npc:FindFirstChild("Head")
    local torso = npc:FindFirstChild("Torso")
    if not humanoid or humanoid.RigType ~= Enum.HumanoidRigType.R6
        or not head or not head:IsA("BasePart")
        or not torso or not torso:IsA("BasePart") then
        return false, "Not a standard R6 rig"
    end

    local neck = torso:FindFirstChild("Neck") or head:FindFirstChild("Neck")
    if not neck or not neck:IsA("Motor6D") then
        return false, "R6 Neck Motor6D not found"
    end

    neck.Part0 = torso
    neck.Part1 = head
    neck.C0 = CFrame.new(0, 1, 0)
    neck.C1 = CFrame.new(0, -0.5, 0)
    neck.Transform = CFrame.new()
    head.CFrame = torso.CFrame * CFrame.new(0, 1.5, 0)
    return true
end

local function ApplyToNPC(npc, description)
    if not Alive or not npc or not npc.Parent or not IsNPCModel(npc) then
        return false, "NPC model or Humanoid unavailable."
    end
    if Applying[npc] then
        return false, "Already applying."
    end

    Applying[npc] = true
    local humanoid = npc:FindFirstChildOfClass("Humanoid")
    local ok, err = pcall(function()
        humanoid:ApplyDescription(description)
    end)

    if ok then
        task.wait(APPLY_DELAY)
        if npc.Parent then
            local headReset, headReason = ResetR6Head(npc)
            if not headReset then
                warn("[Frosted FriendlyFolder Add-on] R6 head reset skipped for " .. npc.Name .. ": " .. tostring(headReason))
            end
            local checked, removed, repaired = ValidateAccessoryAttachments(npc)
            print(string.format(
                "[Frosted FriendlyFolder Add-on] %s: avatar applied; accessories checked=%d, removed=%d, welds repaired=%d",
                npc.Name, checked, removed, repaired
            ))
        end
    end

    Applying[npc] = nil
    if not ok then
        return false, tostring(err)
    end
    return true
end

-- GUI
local oldGui
pcall(function()
    local parent = (gethui and gethui()) or game:GetService("CoreGui")
    oldGui = parent:FindFirstChild(ADDON_NAME)
    if oldGui then oldGui:Destroy() end
end)

local Gui = Instance.new("ScreenGui")
Gui.Name = ADDON_NAME
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true
Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local guiParent
pcall(function()
    if gethui then guiParent = gethui() end
end)
if not guiParent then
    guiParent = LocalPlayer:WaitForChild("PlayerGui")
end
Gui.Parent = guiParent

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(390, 245)
Main.Position = UDim2.new(0.5, -195, 0.5, -122)
Main.BackgroundColor3 = Color3.fromRGB(13, 18, 29)
Main.BorderSizePixel = 0
Main.Parent = Gui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(75, 116, 170)
Stroke.Transparency = 0.35
Stroke.Parent = Main

local Header = Instance.new("TextLabel")
Header.Size = UDim2.new(1, -88, 0, 34)
Header.Position = UDim2.fromOffset(12, 9)
Header.BackgroundTransparency = 1
Header.Font = Enum.Font.GothamBold
Header.Text = "FROSTED  /  FRIENDLYFOLDER ADD-ON"
Header.TextColor3 = Color3.fromRGB(225, 238, 255)
Header.TextSize = 14
Header.TextXAlignment = Enum.TextXAlignment.Left
Header.Parent = Main
Header.Active = true

local Subtitle = Instance.new("TextLabel")
Subtitle.Size = UDim2.new(1, -24, 0, 22)
Subtitle.Position = UDim2.fromOffset(12, 43)
Subtitle.BackgroundTransparency = 1
Subtitle.Font = Enum.Font.Gotham
Subtitle.Text = "Standalone V6 companion • strict accessory matching"
Subtitle.TextColor3 = Color3.fromRGB(145, 165, 192)
Subtitle.TextSize = 11
Subtitle.TextXAlignment = Enum.TextXAlignment.Left
Subtitle.Parent = Main

local UserInput = Instance.new("TextBox")
UserInput.Size = UDim2.new(1, -24, 0, 38)
UserInput.Position = UDim2.fromOffset(12, 76)
UserInput.BackgroundColor3 = Color3.fromRGB(24, 32, 48)
UserInput.BorderSizePixel = 0
UserInput.ClearTextOnFocus = false
UserInput.Font = Enum.Font.Gotham
UserInput.PlaceholderText = "Roblox username or UserId"
UserInput.PlaceholderColor3 = Color3.fromRGB(115, 132, 155)
UserInput.Text = ""
UserInput.TextColor3 = Color3.fromRGB(240, 245, 255)
UserInput.TextSize = 13
UserInput.Parent = Main
Instance.new("UICorner", UserInput).CornerRadius = UDim.new(0, 7)

local function MakeButton(text, position, width)
    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(width, 36)
    button.Position = position
    button.BackgroundColor3 = Color3.fromRGB(48, 91, 145)
    button.BorderSizePixel = 0
    button.AutoButtonColor = true
    button.Font = Enum.Font.GothamBold
    button.Text = text
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.TextSize = 12
    button.Parent = Main
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)
    return button
end

local ApplyButton = MakeButton("APPLY TO FRIENDLY NPCS", UDim2.fromOffset(12, 124), 228)
local RefreshButton = MakeButton("REFRESH FOLDER", UDim2.fromOffset(250, 124), 128)

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -24, 0, 57)
Status.Position = UDim2.fromOffset(12, 170)
Status.BackgroundTransparency = 1
Status.Font = Enum.Font.Gotham
Status.Text = "Searching for FriendlyFolder..."
Status.TextColor3 = Color3.fromRGB(160, 190, 220)
Status.TextSize = 11
Status.TextWrapped = true
Status.TextXAlignment = Enum.TextXAlignment.Left
Status.TextYAlignment = Enum.TextYAlignment.Top
Status.Parent = Main

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(26, 26)
Close.Position = UDim2.new(1, -34, 0, 8)
Close.BackgroundColor3 = Color3.fromRGB(105, 47, 58)
Close.BorderSizePixel = 0
Close.Font = Enum.Font.GothamBold
Close.Text = "X"
Close.TextColor3 = Color3.new(1, 1, 1)
Close.TextSize = 12
Close.Parent = Main
Instance.new("UICorner", Close).CornerRadius = UDim.new(0, 6)

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.fromOffset(26, 26)
Minimize.Position = UDim2.new(1, -66, 0, 8)
Minimize.BackgroundColor3 = Color3.fromRGB(48, 75, 112)
Minimize.BorderSizePixel = 0
Minimize.Font = Enum.Font.GothamBold
Minimize.Text = "—"
Minimize.TextColor3 = Color3.new(1, 1, 1)
Minimize.TextSize = 14
Minimize.Parent = Main
Instance.new("UICorner", Minimize).CornerRadius = UDim.new(0, 6)

-- Drag the window by its title area (mouse and touch supported).
local dragging = false
local dragInput
local dragStart
local startPosition

Track(Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
        dragInput = input
    end
end))

Track(UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPosition.X.Scale, startPosition.X.Offset + delta.X,
            startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
        )
    end
end))

Track(UserInputService.InputEnded:Connect(function(input)
    if input == dragInput or input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
        dragInput = nil
    end
end))

local IsMinimized = false
local ExpandedSize = Main.Size
local function SetMinimized(state)
    IsMinimized = state
    Subtitle.Visible = not state
    UserInput.Visible = not state
    ApplyButton.Visible = not state
    RefreshButton.Visible = not state
    Status.Visible = not state
    Main.Size = state and UDim2.fromOffset(390, 50) or ExpandedSize
    Minimize.Text = state and "+" or "—"
end

Track(Minimize.MouseButton1Click:Connect(function()
    SetMinimized(not IsMinimized)
end))

local function SetStatus(message, color)
    if Status and Status.Parent then
        Status.Text = tostring(message)
        Status.TextColor3 = color or Color3.fromRGB(160, 190, 220)
    end
end

local function RefreshFolder()
    SelectedFolder = FindFriendlyFolder()
    if not SelectedFolder then
        SetStatus("FriendlyFolder not found. Add a Folder named FriendlyFolder under Workspace.", Color3.fromRGB(255, 145, 145))
        return false
    end
    local npcs = GetNPCModels(SelectedFolder)
    SetStatus(string.format("Folder found: %s\nHumanoid NPCs detected: %d", SelectedFolder:GetFullName(), #npcs), Color3.fromRGB(145, 220, 175))
    return true
end

local function ApplyAll()
    if not RefreshFolder() then return end

    local userId, lookupError = ResolveUserId(UserInput.Text)
    if not userId then
        SetStatus(lookupError, Color3.fromRGB(255, 145, 145))
        return
    end

    SetStatus("Loading avatar description for UserId " .. tostring(userId) .. "...")
    local ok, description = pcall(function()
        return Players:GetHumanoidDescriptionFromUserId(userId)
    end)
    if not ok or not description then
        SetStatus("Could not load avatar description: " .. tostring(description), Color3.fromRGB(255, 145, 145))
        return
    end

    local npcs = GetNPCModels(SelectedFolder)
    if #npcs == 0 then
        SetStatus("FriendlyFolder exists, but contains no Models with Humanoids.", Color3.fromRGB(255, 190, 120))
        description:Destroy()
        return
    end

    local success, failed = 0, 0
    for index, npc in ipairs(npcs) do
        local applied = ApplyToNPC(npc, description)
        if applied then success += 1 else failed += 1 end
        SetStatus(string.format("Applying avatar... %d/%d\nSucceeded: %d  |  Failed: %d", index, #npcs, success, failed))
        task.wait(0.05)
    end

    description:Destroy()
    SetStatus(string.format("Finished.\nUpdated: %d  |  Failed: %d  |  Folder: %s", success, failed, SelectedFolder:GetFullName()),
        failed == 0 and Color3.fromRGB(145, 220, 175) or Color3.fromRGB(255, 190, 120))
end

Track(ApplyButton.MouseButton1Click:Connect(function()
    task.spawn(ApplyAll)
end))

Track(RefreshButton.MouseButton1Click:Connect(RefreshFolder))

Track(Close.MouseButton1Click:Connect(function()
    Alive = false
    for _, connection in ipairs(Connections) do
        pcall(function() connection:Disconnect() end)
    end
    if Gui then Gui:Destroy() end
    if Environment.FrostedFriendlyFolderAddonCleanup then
        Environment.FrostedFriendlyFolderAddonCleanup = nil
    end
end))

if WATCH_NEW_NPCS then
    task.spawn(function()
        while Alive do
            if not SelectedFolder or not SelectedFolder.Parent then
                RefreshFolder()
            end
            task.wait(2)
        end
    end)
end

Environment.FrostedFriendlyFolderAddonCleanup = function()
    Alive = false
    for _, connection in ipairs(Connections) do
        pcall(function() connection:Disconnect() end)
    end
    if Gui then pcall(function() Gui:Destroy() end) end
end

RefreshFolder()
print("[Frosted FriendlyFolder Add-on] Loaded. Requires Workspace descendant Folder named FriendlyFolder.")
