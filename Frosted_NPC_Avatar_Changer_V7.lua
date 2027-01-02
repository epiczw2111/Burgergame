-- Frosted NPC Avatar Changer V7
-- Original by Gerald Broflovski | Rewritten with username lookup + GUI
-- Toggle the GUI with RightShift (configurable below)

local StarterGui = game:GetService("StarterGui")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

-- Create the startup loader before waiting for the game to finish loading.
local LocalPlayer = Players.LocalPlayer
while not LocalPlayer do
	task.wait()
	LocalPlayer = Players.LocalPlayer
end

local LoaderGui, LoaderStatus, LoaderBar, LoaderPercent, LoaderError, LoaderDismiss
local LoaderDismissed = false
local function CreateStartupLoader()
	LoaderGui = Instance.new("ScreenGui")
	LoaderGui.Name = "NPCAvatarChangerLoader"
	LoaderGui.IgnoreGuiInset = true
	LoaderGui.ResetOnSpawn = false
	LoaderGui.DisplayOrder = 10000
	local Parent
	if type(gethui) == "function" then
		local Ok, Result = pcall(gethui)
		if Ok and Result then Parent = Result end
	end
	if Parent then
		local Ok = pcall(function() LoaderGui.Parent = Parent end)
		if not Ok then Parent = nil end
	end
	if not Parent then
		LoaderGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
	end

	local Backdrop = Instance.new("Frame")
	Backdrop.Name = "Backdrop"
	Backdrop.Size = UDim2.fromScale(1, 1)
	Backdrop.BackgroundColor3 = Color3.fromRGB(3, 7, 15)
	Backdrop.BorderSizePixel = 0
	Backdrop.Parent = LoaderGui

	local BackgroundGradient = Instance.new("UIGradient")
	BackgroundGradient.Rotation = 28
	BackgroundGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(5, 12, 27)),
		ColorSequenceKeypoint.new(0.52, Color3.fromRGB(10, 22, 38)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 9, 35)),
	})
	BackgroundGradient.Parent = Backdrop

	local Grid = Instance.new("Frame")
	Grid.Name = "GridOverlay"
	Grid.Size = UDim2.fromScale(1, 1)
	Grid.BackgroundTransparency = 1
	Grid.Parent = Backdrop
	for Index = 1, 18 do
		local Line = Instance.new("Frame")
		Line.Size = UDim2.new(0, 1, 1, 0)
		Line.Position = UDim2.new(Index / 18, 0, 0, 0)
		Line.BackgroundColor3 = Color3.fromRGB(80, 150, 190)
		Line.BackgroundTransparency = 0.94
		Line.BorderSizePixel = 0
		Line.Parent = Grid
	end
	for Index = 1, 12 do
		local Line = Instance.new("Frame")
		Line.Size = UDim2.new(1, 0, 0, 1)
		Line.Position = UDim2.new(0, 0, Index / 12, 0)
		Line.BackgroundColor3 = Color3.fromRGB(80, 150, 190)
		Line.BackgroundTransparency = 0.95
		Line.BorderSizePixel = 0
		Line.Parent = Grid
	end

	local Header = Instance.new("TextLabel")
	Header.BackgroundTransparency = 1
	Header.Position = UDim2.new(0, 24, 0, 22)
	Header.Size = UDim2.new(1, -48, 0, 22)
	Header.Font = Enum.Font.Code
	Header.Text = "FROSTED SYSTEMS     /     NPC AVATAR CHANGER"
	Header.TextColor3 = Color3.fromRGB(115, 205, 230)
	Header.TextSize = 11
	Header.TextXAlignment = Enum.TextXAlignment.Left
	Header.Parent = Backdrop

	local Card = Instance.new("Frame")
	Card.Name = "BootConsole"
	Card.AnchorPoint = Vector2.new(0.5, 0.5)
	Card.Position = UDim2.fromScale(0.5, 0.51)
	Card.Size = UDim2.new(0.9, 0, 0, 330)
	Card.BackgroundColor3 = Color3.fromRGB(8, 16, 29)
	Card.BackgroundTransparency = 0.04
	Card.BorderSizePixel = 0
	Card.Parent = Backdrop
	Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 18)
	local CardStroke = Instance.new("UIStroke")
	CardStroke.Color = Color3.fromRGB(70, 190, 220)
	CardStroke.Transparency = 0.35
	CardStroke.Thickness = 1.5
	CardStroke.Parent = Card

	local TopLine = Instance.new("Frame")
	TopLine.Size = UDim2.new(1, 0, 0, 4)
	TopLine.BackgroundColor3 = Color3.fromRGB(85, 220, 240)
	TopLine.BorderSizePixel = 0
	TopLine.Parent = Card
	local TopGradient = Instance.new("UIGradient")
	TopGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(65, 125, 255)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(70, 235, 220)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(185, 95, 255)),
	})
	TopGradient.Parent = TopLine

	local Side = Instance.new("Frame")
	Side.Position = UDim2.fromOffset(0, 4)
	Side.Size = UDim2.new(0, 9, 1, -4)
	Side.BackgroundColor3 = Color3.fromRGB(50, 180, 220)
	Side.BorderSizePixel = 0
	Side.Parent = Card
	local SideGradient = Instance.new("UIGradient")
	SideGradient.Rotation = 90
	SideGradient.Color = TopGradient.Color
	SideGradient.Parent = Side

	local Brand = Instance.new("TextLabel")
	Brand.BackgroundTransparency = 1
	Brand.Position = UDim2.fromOffset(28, 26)
	Brand.Size = UDim2.new(1, -56, 0, 54)
	Brand.Font = Enum.Font.GothamBlack
	Brand.Text = "FROSTED"
	Brand.TextColor3 = Color3.fromRGB(232, 248, 255)
	Brand.TextSize = 34
	Brand.TextXAlignment = Enum.TextXAlignment.Left
	Brand.Parent = Card

	local Edition = Instance.new("TextLabel")
	Edition.BackgroundTransparency = 1
	Edition.Position = UDim2.fromOffset(30, 77)
	Edition.Size = UDim2.new(1, -60, 0, 20)
	Edition.Font = Enum.Font.Code
	Edition.Text = "WELCOME TO V7!     //     BUILD 07"
	Edition.TextColor3 = Color3.fromRGB(94, 190, 220)
	Edition.TextSize = 10
	Edition.TextXAlignment = Enum.TextXAlignment.Left
	Edition.Parent = Card

	local Divider = Instance.new("Frame")
	Divider.Position = UDim2.fromOffset(28, 111)
	Divider.Size = UDim2.new(1, -56, 0, 1)
	Divider.BackgroundColor3 = Color3.fromRGB(55, 95, 125)
	Divider.BackgroundTransparency = 0.35
	Divider.BorderSizePixel = 0
	Divider.Parent = Card

	LoaderStatus = Instance.new("TextLabel")
	LoaderStatus.BackgroundTransparency = 1
	LoaderStatus.Position = UDim2.fromOffset(30, 132)
	LoaderStatus.Size = UDim2.new(1, -60, 0, 25)
	LoaderStatus.Font = Enum.Font.GothamMedium
	LoaderStatus.Text = "Preparing startup environment..."
	LoaderStatus.TextColor3 = Color3.fromRGB(205, 225, 238)
	LoaderStatus.TextSize = 13
	LoaderStatus.TextXAlignment = Enum.TextXAlignment.Left
	LoaderStatus.Parent = Card

	local Track = Instance.new("Frame")
	Track.Name = "ProgressTrack"
	Track.Position = UDim2.fromOffset(30, 174)
	Track.Size = UDim2.new(1, -60, 0, 12)
	Track.BackgroundColor3 = Color3.fromRGB(24, 39, 58)
	Track.BorderSizePixel = 0
	Track.Parent = Card
	Instance.new("UICorner", Track).CornerRadius = UDim.new(1, 0)

	LoaderBar = Instance.new("Frame")
	LoaderBar.Name = "ProgressFill"
	LoaderBar.Size = UDim2.fromScale(0.05, 1)
	LoaderBar.BackgroundColor3 = Color3.fromRGB(80, 220, 235)
	LoaderBar.BorderSizePixel = 0
	LoaderBar.Parent = Track
	Instance.new("UICorner", LoaderBar).CornerRadius = UDim.new(1, 0)
	local BarGradient = Instance.new("UIGradient")
	BarGradient.Color = TopGradient.Color
	BarGradient.Parent = LoaderBar

	LoaderPercent = Instance.new("TextLabel")
	LoaderPercent.BackgroundTransparency = 1
	LoaderPercent.Position = UDim2.fromOffset(30, 196)
	LoaderPercent.Size = UDim2.new(1, -60, 0, 22)
	LoaderPercent.Font = Enum.Font.Code
	LoaderPercent.Text = "05%     /     INITIALIZING"
	LoaderPercent.TextColor3 = Color3.fromRGB(105, 220, 235)
	LoaderPercent.TextSize = 11
	LoaderPercent.TextXAlignment = Enum.TextXAlignment.Left
	LoaderPercent.Parent = Card

	local StatusStrip = Instance.new("Frame")
	StatusStrip.Position = UDim2.fromOffset(30, 238)
	StatusStrip.Size = UDim2.new(1, -60, 0, 46)
	StatusStrip.BackgroundColor3 = Color3.fromRGB(13, 27, 43)
	StatusStrip.BorderSizePixel = 0
	StatusStrip.Parent = Card
	Instance.new("UICorner", StatusStrip).CornerRadius = UDim.new(0, 9)

	local StatusText = Instance.new("TextLabel")
	StatusText.BackgroundTransparency = 1
	StatusText.Position = UDim2.fromOffset(12, 0)
	StatusText.Size = UDim2.new(1, -24, 1, 0)
	StatusText.Font = Enum.Font.Code
	StatusText.Text = "●  CORE SYSTEMS     ●  NPC SCANNER     ●  INTERFACE"
	StatusText.TextColor3 = Color3.fromRGB(105, 170, 195)
	StatusText.TextSize = 10
	StatusText.TextXAlignment = Enum.TextXAlignment.Left
	StatusText.Parent = StatusStrip

	LoaderError = Instance.new("TextLabel")
	LoaderError.BackgroundTransparency = 1
	LoaderError.Position = UDim2.fromOffset(30, 292)
	LoaderError.Size = UDim2.new(1, -130, 0, 24)
	LoaderError.Font = Enum.Font.Code
	LoaderError.Text = ""
	LoaderError.TextColor3 = Color3.fromRGB(255, 125, 135)
	LoaderError.TextSize = 10
	LoaderError.TextXAlignment = Enum.TextXAlignment.Left
	LoaderError.TextTruncate = Enum.TextTruncate.AtEnd
	LoaderError.Visible = false
	LoaderError.Parent = Card

	LoaderDismiss = Instance.new("TextButton")
	LoaderDismiss.AnchorPoint = Vector2.new(1, 1)
	LoaderDismiss.Position = UDim2.new(1, -20, 1, -14)
	LoaderDismiss.Size = UDim2.fromOffset(78, 28)
	LoaderDismiss.BackgroundColor3 = Color3.fromRGB(28, 60, 80)
	LoaderDismiss.Text = "CLOSE"
	LoaderDismiss.TextColor3 = Color3.fromRGB(225, 245, 255)
	LoaderDismiss.TextSize = 11
	LoaderDismiss.Font = Enum.Font.GothamBold
	LoaderDismiss.Visible = false
	LoaderDismiss.Parent = Card
	Instance.new("UICorner", LoaderDismiss).CornerRadius = UDim.new(0, 7)

	local Scan = Instance.new("Frame")
	Scan.Name = "ScanLine"
	Scan.Size = UDim2.new(1, 0, 0, 2)
	Scan.BackgroundColor3 = Color3.fromRGB(105, 230, 245)
	Scan.BackgroundTransparency = 0.72
	Scan.BorderSizePixel = 0
	Scan.Parent = Backdrop
	local ScanGradient = Instance.new("UIGradient")
	ScanGradient.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.5, 0.12),
		NumberSequenceKeypoint.new(1, 1),
	})
	ScanGradient.Parent = Scan
	local ScanTween = TweenService:Create(Scan, TweenInfo.new(3.5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {
		Position = UDim2.fromScale(0, 1),
	})
	Scan.Position = UDim2.fromScale(0, 0)
	ScanTween:Play()

	local Pulse = TweenService:Create(CardStroke, TweenInfo.new(1.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
		Transparency = 0.12,
	})
	Pulse:Play()

	LoaderDismiss.MouseButton1Click:Connect(function()
		LoaderDismissed = true
		if LoaderGui then LoaderGui:Destroy(); LoaderGui = nil end
	end)
end
local function SetStartupProgress(Percent, Message)
	if not LoaderGui or LoaderDismissed then return end
	LoaderStatus.Text = Message
	LoaderPercent.Text = tostring(Percent) .. "%  •  " .. (Percent >= 100 and "READY" or "INITIALIZING")
	pcall(function()
		TweenService:Create(LoaderBar, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			Size = UDim2.fromScale(math.clamp(Percent / 100, 0.08, 1), 1)
		}):Play()
	end)
	task.wait(0.05)
end

local function CloseStartupLoader(Failed, Message)
	if not LoaderGui or LoaderDismissed then return end
	if Failed then
		LoaderStatus.Text = "Startup check failed"
		LoaderStatus.TextColor3 = Color3.fromRGB(255, 135, 135)
		LoaderPercent.Text = "STARTUP STOPPED"
		LoaderError.Text = tostring(Message):sub(1, 500)
		LoaderError.Visible = true
		LoaderDismiss.Visible = true
		task.delay(120, function()
			if LoaderGui and not LoaderDismissed then LoaderGui:Destroy(); LoaderGui = nil end
		end)
		return
	end
	local Backdrop = LoaderGui:FindFirstChild("Backdrop")
	if Backdrop then
		local Fade = TweenService:Create(Backdrop, TweenInfo.new(0.3), { BackgroundTransparency = 1 })
		Fade:Play()
		task.wait(0.32)
	end
	if LoaderGui then LoaderGui:Destroy(); LoaderGui = nil end
end

CreateStartupLoader()
if not game:IsLoaded() then
	SetStartupProgress(8, "Waiting for game to finish loading...")
	game.Loaded:Wait()
end

-- Safe traceback fallback for executors that omit debug.traceback.
local function SafeTraceback(Err, Level)
	local DebugLibrary = debug
	if DebugLibrary and type(DebugLibrary.traceback) == "function" then
		local Ok, Result = pcall(DebugLibrary.traceback, tostring(Err), Level or 2)
		if Ok and Result then return Result end
	end
	return tostring(Err)
end

-- Everything runs inside xpcall so startup errors include a traceback.
local ScriptOk, ScriptErr = xpcall(function()

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local AssetService = game:GetService("AssetService")

local LocalPlayer = Players.LocalPlayer
while not LocalPlayer do
	task.wait()
	LocalPlayer = Players.LocalPlayer
end

--------------------------------------------------------------------
-- CONFIG
--------------------------------------------------------------------
local Config = {
	StartUserId = 10970900737, -- applied on launch (set to nil to start empty)
	ApplyOnStart = true,
	ToggleKey = Enum.KeyCode.RightShift,
	GirlTorsoMeshId = "48112070",
	MaxHistory = 4,
	Presets = { 137918450876923, 83272436408100, 86083087737884 }, -- Named presets
	UserPresets = { 8706049397, 8668130330, 10970900737 }, -- Original user presets
	RareChance = 500, -- 1 in 500 roll on launch and on every icon tap
	RareVolume = 0.5, -- 0 = silent
	RareFolder = "NPCIcon", -- put rare1.webm ... rare4.webm in this workspace folder
}

local State = {
	AutoApply = true,
	GirlTorso = false,
	Lock = true, -- keep colors/faces from being reverted by the game
	NoAccessories = false,
	Skin = nil, -- Color3 override for every body part
	FaceTexture = nil,
	FaceId = nil,
	DamagedFaceTexture = nil,
	DamagedFaceId = nil,
	DeadFaceTexture = nil,
	DeadFaceId = nil,
	DamagedFaceDuration = 3,
	DamagedSoundId = "",
	Busy = false,
	Current = nil, -- { UserId, Name, Model }
	History = {},
	HandleMeshId = nil, -- cosmetic Accessory.Handle mesh override
	HandleTextureId = nil, -- cosmetic Accessory.Handle texture override
}

-- Per-NPC targeting: "all" changes every friendly NPC; "selected" only those in State.Targets.
State.TargetMode = "all"
State.Targets = setmetatable({}, { __mode = "k" })
function State.IsTarget(NPC)
	return State.TargetMode ~= "selected" or State.Targets[NPC] == true
end

-- One-step undo. A new action replaces the previous undo.
function State.PushUndo(Label, Fn)
	State.Undo = { Label = Label, Fn = Fn }
	if State.OnUndoChanged then pcall(State.OnUndoChanged) end
end

-- V6 appearance defaults (the APPEARANCE tab overwrites these from saved settings).
State.AnimSpeed = 1 -- multiplier on every interface tween duration
State.CornerScale = 1
State.UIScaleMult = 1
State.ToastDurationMult = 1
State.ToastTop = false
State.ToastStyle = "Solid"
State.SidebarCfg = { Labels = "Full", Indicator = "Both", Groups = true, Size = "Normal", Opacity = 0, Transition = "Slide", Remember = false, LastTab = "Home" }

--------------------------------------------------------------------
-- CLEANUP FROM PREVIOUS RUN
--------------------------------------------------------------------
local Env = (getgenv and getgenv()) or _G
if Env.NPCAvatarChangerCleanup then
	pcall(Env.NPCAvatarChangerCleanup)
end

local Connections = {}
local function Track(Connection)
	table.insert(Connections, Connection)
	return Connection
end

--------------------------------------------------------------------
-- NPC FOLDER
--------------------------------------------------------------------
SetStartupProgress(24, "Validating NPC folder structure...")
local NPCFolders = workspace:WaitForChild("NPCFolders", 15)
local FriendlyFolder = NPCFolders and NPCFolders:WaitForChild("FriendlyFolder", 15)

if not FriendlyFolder then
	error("Could not find workspace.NPCFolders.FriendlyFolder - are you in the right game?")
end

SetStartupProgress(42, "NPC structure verified • preparing avatar systems")

--------------------------------------------------------------------
-- AVATAR LOGIC
--------------------------------------------------------------------
local Snapshots = setmetatable({}, { __mode = "k" })
State.Restored = setmetatable({}, { __mode = "k" }) -- NPCs the user restored: the "keep applied" fixes leave them alone

local ClothingClasses = { "Shirt", "Pants", "ShirtGraphic" }
local ColorPartNames = { "Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg" }

local function IdStr(Id)
	return string.format("%.0f", Id) -- safe for 15-digit asset IDs
end

--------------------------------------------------------------------
-- APPEARANCE LOCK
-- Games often reset NPC colors/faces on a timer. While locked, we
-- re-apply our colors + face instantly (property signals) and every
-- 0.25s (catches replaced parts / BodyColors).
--------------------------------------------------------------------
local BodyColorProps = {
	Head = "HeadColor3",
	Torso = "TorsoColor3",
	["Left Arm"] = "LeftArmColor3",
	["Right Arm"] = "RightArmColor3",
	["Left Leg"] = "LeftLegColor3",
	["Right Leg"] = "RightLegColor3",
}

local Locks = setmetatable({}, { __mode = "k" })
local DamageUntil = setmetatable({}, { __mode = "k" })
local DamageTokens = setmetatable({}, { __mode = "k" })

-- Damaged sound: independent of the appearance lock. The old code lived inside RefreshLock,
-- which returns early when no skin/face override is set or Lock is off, so the sound never played.
local DamageSound = { Watched = {}, Status = {}, Elapsed = 0 }

function DamageSound.Play(NPC)
	local Id = tostring(State.DamagedSoundId or ""):match("%d+")
	if not Id then return end
	local Head = NPC:FindFirstChild("Head")
	if not Head or not Head:IsA("BasePart") then return end
	local Sound = Head:FindFirstChild("FrostedDamagedSound")
	if Sound and not Sound:IsA("Sound") then
		Sound:Destroy()
		Sound = nil
	end
	if not Sound then
		Sound = Instance.new("Sound")
		Sound.Name = "FrostedDamagedSound"
		Sound.Volume = 0.7
		Sound.Parent = Head
	end
	local Wanted = "rbxassetid://" .. Id
	if Sound.SoundId ~= Wanted then
		Sound.SoundId = Wanted
	end
	-- Play() is ignored while already playing, so repeated hits must restart it explicitly.
	if Sound.IsPlaying then Sound:Stop() end
	Sound.TimePosition = 0
	Sound:Play()
	if DamageSound.Status[Id] == nil then
		DamageSound.Status[Id] = "pending"
		task.spawn(function()
			local Ok, Err = pcall(function()
				game:GetService("ContentProvider"):PreloadAsync({ Sound }, function(Asset, Fetch)
					if Fetch == Enum.AssetFetchStatus.Success then
						DamageSound.Status[Id] = "ok"
					else
						DamageSound.Status[Id] = "failed"
						warn("[Frosted NPC Avatar Changer] Damaged sound " .. tostring(Asset) .. " did not load (" .. tostring(Fetch) ..
							"). The ID may be invalid, not audio, private, moderated, or not permitted for this experience.")
					end
				end)
			end)
			if not Ok then
				DamageSound.Status[Id] = nil -- allow a retry on the next hit
				warn("[Frosted NPC Avatar Changer] Damaged sound preload error: " .. tostring(Err))
			end
		end)
	end
end

function DamageSound.Unwatch(NPC)
	local Data = DamageSound.Watched[NPC]
	if Data then
		pcall(function() Data.Conn:Disconnect() end) -- already-disconnected connections may throw on some executors
		DamageSound.Watched[NPC] = nil
	end
end

function DamageSound.Watch(NPC)
	local Humanoid = NPC:FindFirstChildOfClass("Humanoid")
	if not Humanoid then return end
	local Existing = DamageSound.Watched[NPC]
	if Existing and Existing.Humanoid == Humanoid then return end
	DamageSound.Unwatch(NPC)
	local Last = Humanoid.Health
	local Conn = Humanoid.HealthChanged:Connect(function(Health)
		local Previous = Last
		Last = Health
		if Health < Previous and Health > 0 then
			local Ok, Err = pcall(DamageSound.Play, NPC)
			if not Ok then warn("[Frosted NPC Avatar Changer] Damaged sound failed: " .. tostring(Err)) end
		end
	end)
	DamageSound.Watched[NPC] = { Conn = Conn, Humanoid = Humanoid }
end

function DamageSound.Sweep()
	if FriendlyFolder then
		for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
			pcall(DamageSound.Watch, NPC)
		end
	end
	for NPC, Data in pairs(DamageSound.Watched) do
		if not NPC.Parent or not Data.Humanoid.Parent then
			DamageSound.Unwatch(NPC)
		end
	end
end

function DamageSound.Clear()
	for NPC in pairs(DamageSound.Watched) do
		DamageSound.Unwatch(NPC)
	end
end

local function SameColor(A, B)
	return math.abs(A.R - B.R) + math.abs(A.G - B.G) + math.abs(A.B - B.B) < 0.01
end

-- Build a true white-pixel version of a face while preserving its alpha channel.
-- This makes every visible pixel white (including eyes and mouth), not merely tinted.
local WhiteFaceImages = {}
local function GetWhiteFaceImage(Texture)
	if not Texture or Texture == "" then
		return nil
	end
	if WhiteFaceImages[Texture] then
		return WhiteFaceImages[Texture]
	end

	local Ok, Editable = pcall(function()
		return AssetService:CreateEditableImageAsync(Content.fromUri(Texture))
	end)
	if not Ok or not Editable then
		return nil
	end

	local Converted = pcall(function()
		local Size = Editable.Size
		local Pixels = Editable:ReadPixelsBuffer(Vector2.zero, Size)
		for Index = 0, (Size.X * Size.Y) - 1 do
			local Offset = Index * 4
			if buffer.readu8(Pixels, Offset + 3) > 0 then
				buffer.writeu8(Pixels, Offset, 255)
				buffer.writeu8(Pixels, Offset + 1, 255)
				buffer.writeu8(Pixels, Offset + 2, 255)
			end
		end
		Editable:WritePixelsBuffer(Vector2.zero, Size, Pixels)
	end)
	if not Converted then
		pcall(function() Editable:Destroy() end)
		return nil
	end

	WhiteFaceImages[Texture] = Editable
	return Editable
end

local function ClearLock(NPC)
	local Lock = Locks[NPC]
	if Lock then
		for _, Connection in ipairs(Lock.Conns) do
			pcall(function()
				Connection:Disconnect()
			end)
		end
		Locks[NPC] = nil
	end
end

local function IsPureBlackSkinned(NPC, Head)
	-- Treat dark shades as black, not just exact RGB(0, 0, 0).
	-- The head alone controls face whitening; other body colors do not matter.
	local function IsBlackShade(Color)
		return Color ~= nil
			and math.max(Color.R, Color.G, Color.B) <= 0.35
	end

	if Head and Head:IsA("BasePart") and IsBlackShade(Head.Color) then
		return true
	end

	local BodyColors = NPC:FindFirstChildOfClass("BodyColors")
	return BodyColors ~= nil and IsBlackShade(BodyColors.HeadColor3)
end

local function EnforceFace(NPC, Texture)
	local Head = NPC:FindFirstChild("Head")
	if not Head then
		return
	end

	-- Some R6 ally heads render their original face from a SpecialMesh texture.
	local HeadMesh = Head:FindFirstChildOfClass("SpecialMesh")
	if HeadMesh and HeadMesh.TextureId ~= "" then
		pcall(function()
			HeadMesh.TextureId = ""
		end)
	end

	if Head:IsA("MeshPart") and Head.TextureID ~= "" then
		pcall(function()
			Head.TextureID = ""
		end)
	end

	-- Remove original face objects, but preserve the managed FrostedCustomFace.
	-- Catch standard "face" names and other Decal/Texture face objects regardless
	-- of their custom names or Roblox class.
	local ManagedFace
	for _, Object in ipairs(Head:GetChildren()) do
		local ObjectName = Object.Name:lower()
		if Object.Name == "FrostedCustomFace" and Object:IsA("Decal") then
			ManagedFace = Object
		elseif ObjectName == "face" or Object:IsA("Decal") or Object:IsA("Texture") then
			Object:Destroy()
		elseif Object.Name == "FrostedCustomFace" then
			-- Replace a wrongly typed object using the reserved managed-face name.
			Object:Destroy()
		end
	end

	if not ManagedFace then
		ManagedFace = Instance.new("Decal")
		ManagedFace.Name = "FrostedCustomFace"
		ManagedFace.Face = Enum.NormalId.Front
		ManagedFace.Parent = Head
	end
	ManagedFace.Texture = Texture

	-- Pure-black heads get a slightly enlarged, high-contrast face overlay.
	-- The original face texture is reused; the NPC's skin color is untouched.
	if IsPureBlackSkinned(NPC, Head) then
		ManagedFace.Color3 = Color3.new(1, 1, 1)
		ManagedFace.Transparency = 1

		local FaceGui = Head:FindFirstChild("FrostedCustomFaceGui")
		if not FaceGui then
			FaceGui = Instance.new("SurfaceGui")
			FaceGui.Name = "FrostedCustomFaceGui"
			FaceGui.Face = Enum.NormalId.Front
			-- Respect depth/occlusion so hats, hair, and other accessories
			-- render in front of the face instead of being covered by it.
			FaceGui.AlwaysOnTop = false
			FaceGui.LightInfluence = 0
			FaceGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
			FaceGui.PixelsPerStud = 100
			FaceGui.Parent = Head
		end
		-- Also update reused GUIs left by earlier script runs.
		FaceGui.AlwaysOnTop = false

		local FaceImage = FaceGui:FindFirstChild("FaceImage")
		if not FaceImage then
			FaceImage = Instance.new("ImageLabel")
			FaceImage.Name = "FaceImage"
			FaceImage.BackgroundTransparency = 1
			-- Keep the overlay within the head surface so it does not extend
			-- unnecessarily into nearby accessory geometry.
			FaceImage.Size = UDim2.fromScale(1, 1)
			FaceImage.Position = UDim2.fromScale(0, 0)
			FaceImage.ScaleType = Enum.ScaleType.Stretch
			FaceImage.Parent = FaceGui
		end
		local WhiteImage = GetWhiteFaceImage(Texture)
		if WhiteImage then
			FaceImage.Image = ""
			FaceImage.ImageContent = Content.fromObject(WhiteImage)
		else
			-- Keep the original face visible if EditableImage is unavailable.
			FaceImage.ImageContent = Content.none
			FaceImage.Image = Texture
			FaceImage.ImageColor3 = Color3.new(1, 1, 1)
		end
	else
		ManagedFace.Transparency = 0
		local FaceGui = Head:FindFirstChild("FrostedCustomFaceGui")
		if FaceGui then
			FaceGui:Destroy()
		end
	end
end

local function Enforce(NPC, Lock)
	if not NPC.Parent then
		return
	end

	if next(Lock.Colors) ~= nil then
		local BodyColors = NPC:FindFirstChildOfClass("BodyColors")
		if not BodyColors then
			BodyColors = Instance.new("BodyColors")
			BodyColors.Parent = NPC
		end

		for PartName, Color in pairs(Lock.Colors) do
			local Prop = BodyColorProps[PartName]
			if not SameColor(BodyColors[Prop], Color) then
				BodyColors[Prop] = Color
			end

			local Part = NPC:FindFirstChild(PartName)
			if Part and Part:IsA("BasePart") and not SameColor(Part.Color, Color) then
				Part.Color = Color
			end
		end
	end

	if Lock.Face then
		local FaceTexture = State.FaceTexture
		local Humanoid = NPC:FindFirstChildOfClass("Humanoid")
		if Humanoid then
			if Humanoid.Health <= 0 and State.DeadFaceTexture then
				FaceTexture = State.DeadFaceTexture
			elseif Humanoid.Health < Humanoid.MaxHealth and State.DamagedFaceTexture
				and (DamageUntil[NPC] or 0) > os.clock() then
				FaceTexture = State.DamagedFaceTexture
			end
		end
		if FaceTexture then
			EnforceFace(NPC, FaceTexture)
		end
	end
end

-- Build the desired colors/face from State and apply (and lock) them
local function RefreshLock(NPC)
	ClearLock(NPC)

	local Colors = {}
	local Source = State.Current and State.Current.Model:FindFirstChildOfClass("BodyColors")
	for PartName, Prop in pairs(BodyColorProps) do
		if State.Skin then
			Colors[PartName] = State.Skin
		elseif Source then
			Colors[PartName] = Source[Prop]
		end
	end

	local HasFaceOverride = State.FaceTexture or State.DamagedFaceTexture or State.DeadFaceTexture
	local Lock = { Colors = Colors, Face = HasFaceOverride, Conns = {} }
	if next(Colors) == nil and not Lock.Face then
		return
	end

	pcall(Enforce, NPC, Lock)

	if not State.Lock then
		return
	end

	Locks[NPC] = Lock

	for PartName in pairs(Colors) do
		local Part = NPC:FindFirstChild(PartName)
		if Part and Part:IsA("BasePart") then
			table.insert(Lock.Conns, Part:GetPropertyChangedSignal("Color"):Connect(function()
				pcall(Enforce, NPC, Lock)
			end))
		end
	end

	table.insert(Lock.Conns, NPC.ChildAdded:Connect(function()
		task.defer(pcall, Enforce, NPC, Lock)
	end))

	local Head = NPC:FindFirstChild("Head")
	if Head then
		table.insert(Lock.Conns, Head.ChildAdded:Connect(function()
			task.defer(pcall, Enforce, NPC, Lock)
		end))
	end

	local Humanoid = NPC:FindFirstChildOfClass("Humanoid")
	if Humanoid then
		local LastHealth = Humanoid.Health
		table.insert(Lock.Conns, Humanoid.HealthChanged:Connect(function(Health)
			if Health < LastHealth and Health > 0 then
				DamageTokens[NPC] = (DamageTokens[NPC] or 0) + 1
				local Token = DamageTokens[NPC]
				DamageUntil[NPC] = os.clock() + math.clamp(tonumber(State.DamagedFaceDuration) or 3, 0.1, 60)
				-- Damaged sound is handled by DamageSound.Watch (independent of lock/face/skin settings).
				task.delay(math.clamp(tonumber(State.DamagedFaceDuration) or 3, 0.1, 60), function()
					if DamageTokens[NPC] == Token and NPC.Parent then
						pcall(Enforce, NPC, Lock)
					end
				end)
			end
			LastHealth = Health
			pcall(Enforce, NPC, Lock)
		end))
	end
end

Track(RunService.Heartbeat:Connect(function(Delta)
	DamageSound.Elapsed += Delta
	if DamageSound.Elapsed >= 0.5 then
		DamageSound.Elapsed = 0
		pcall(DamageSound.Sweep)
	end
end))

local LockTimer = 0
Track(RunService.Heartbeat:Connect(function(Delta)
	LockTimer += Delta
	if LockTimer < 0.25 then
		return
	end
	LockTimer = 0

	for NPC, Lock in pairs(Locks) do
		if NPC.Parent then
			pcall(Enforce, NPC, Lock)
		else
			ClearLock(NPC)
		end
	end
end))

local function RestoreFace(NPC)
	local Snap = Snapshots[NPC]
	local Head = NPC:FindFirstChild("Head")
	if not (Snap and Head) then
		return
	end

	local HeadMesh = Head:FindFirstChildOfClass("SpecialMesh")
	if HeadMesh and Snap.HeadSpecialMeshTextureId ~= nil then
		pcall(function()
			HeadMesh.TextureId = Snap.HeadSpecialMeshTextureId
		end)
	end

	for _, Object in ipairs(Head:GetChildren()) do
		if Object:IsA("Decal") and (Object.Name:lower() == "face" or Object.Name == "FrostedCustomFace") then
			Object:Destroy()
		end
	end
	for _, Face in ipairs(Snap.Faces) do
		Face:Clone().Parent = Head
	end
	if Head:IsA("MeshPart") and Snap.Meshes.Head then
		pcall(function()
			Head.TextureID = Snap.Meshes.Head.TextureID
		end)
	end
end

local function ClonePart(Object)
	local Ok, Clone = pcall(function()
		return Object:Clone()
	end)
	return Ok and Clone or nil
end

-- Remember how the NPC originally looked (once per NPC)
local function Snapshot(NPC)
	if Snapshots[NPC] then
		return
	end

	local Snap = {
		Clothing = {},
		BodyColors = nil,
		CharacterMeshes = {},
		Accessories = {},
		Meshes = {},
		HeadSpecialMeshTextureId = nil,
		Colors = {},
		Faces = {},
	}

	for _, ClassName in ipairs(ClothingClasses) do
		local Object = NPC:FindFirstChildOfClass(ClassName)
		if Object then
			Snap.Clothing[ClassName] = ClonePart(Object)
		end
	end

	local BodyColors = NPC:FindFirstChildOfClass("BodyColors")
	if BodyColors then
		Snap.BodyColors = ClonePart(BodyColors)
	end

	for _, Child in ipairs(NPC:GetChildren()) do
		if Child:IsA("CharacterMesh") then
			table.insert(Snap.CharacterMeshes, ClonePart(Child))
		elseif Child:IsA("Accessory") then
			table.insert(Snap.Accessories, ClonePart(Child))
		elseif Child:IsA("MeshPart") then
			Snap.Meshes[Child.Name] = { MeshId = Child.MeshId, TextureID = Child.TextureID }
		end
	end

	for _, PartName in ipairs(ColorPartNames) do
		local Part = NPC:FindFirstChild(PartName)
		if Part and Part:IsA("BasePart") then
			Snap.Colors[PartName] = Part.Color
		end
	end

	local SnapHead = NPC:FindFirstChild("Head")
	if SnapHead then
		local HeadMesh = SnapHead:FindFirstChildOfClass("SpecialMesh")
		if HeadMesh then
			Snap.HeadSpecialMeshTextureId = HeadMesh.TextureId
		end
		for _, Object in ipairs(SnapHead:GetChildren()) do
			if Object:IsA("Decal") and Object.Name:lower() == "face" then
				table.insert(Snap.Faces, ClonePart(Object))
			end
		end
	end

	Snapshots[NPC] = Snap
end

local function RestoreNPC(NPC)
	local Snap = Snapshots[NPC]
	if not Snap then
		return false
	end

	State.Restored[NPC] = true
	ClearLock(NPC) -- otherwise the lock would fight the restore

	for _, ClassName in ipairs(ClothingClasses) do
		local Old = NPC:FindFirstChildOfClass(ClassName)
		if Old then
			Old:Destroy()
		end
		if Snap.Clothing[ClassName] then
			Snap.Clothing[ClassName]:Clone().Parent = NPC
		end
	end

	local OldBodyColors = NPC:FindFirstChildOfClass("BodyColors")
	if OldBodyColors then
		OldBodyColors:Destroy()
	end
	if Snap.BodyColors then
		Snap.BodyColors:Clone().Parent = NPC
	end

	for _, Child in ipairs(NPC:GetChildren()) do
		if Child:IsA("CharacterMesh") or Child:IsA("Accessory") then
			Child:Destroy()
		end
	end
	for _, Mesh in ipairs(Snap.CharacterMeshes) do
		Mesh:Clone().Parent = NPC
	end
	for _, Accessory in ipairs(Snap.Accessories) do
		Accessory:Clone().Parent = NPC
	end

	for PartName, Data in pairs(Snap.Meshes) do
		local Part = NPC:FindFirstChild(PartName)
		if Part and Part:IsA("MeshPart") then
			pcall(function()
				Part.MeshId = Data.MeshId
			end)
			Part.TextureID = Data.TextureID
		end
	end

	for PartName, Color in pairs(Snap.Colors) do
		local Part = NPC:FindFirstChild(PartName)
		if Part and Part:IsA("BasePart") then			Part.Color = Color
		end
	end

	local RestoreHead = NPC:FindFirstChild("Head")
	if RestoreHead and Snap.HeadSpecialMeshTextureId ~= nil then
		local HeadMesh = RestoreHead:FindFirstChildOfClass("SpecialMesh")
		if HeadMesh then
			pcall(function() HeadMesh.TextureId = Snap.HeadSpecialMeshTextureId end) -- property can be locked on some meshes
		end
	end

	RestoreFace(NPC)
	return true
end

-- Error recovery for ONE npc: restores only that NPC from its existing snapshot. It can not
-- throw and it can not recurse into itself, so it is safe to call from any error handler.
local NPCRecovery = { Active = setmetatable({}, { __mode = "k" }) }
function NPCRecovery.Run(NPC)
	if typeof(NPC) ~= "Instance" or not NPC.Parent or NPCRecovery.Active[NPC] then
		return false
	end
	NPCRecovery.Active[NPC] = true
	local Ok, Result = pcall(RestoreNPC, NPC)
	NPCRecovery.Active[NPC] = nil
	if not Ok then
		warn("[Frosted NPC Avatar Changer] Recovery restore failed for " .. NPC.Name .. ": " .. tostring(Result))
	end
	return Ok and Result == true
end

local function SaveOriginalFace(Head)
	local Saved = {}
	for _, Object in ipairs(Head:GetChildren()) do
		if Object:IsA("Decal") and Object.Name:lower() == "face" then
			table.insert(Saved, Object:Clone())
		end
	end
	return Saved
end

local function RestoreOriginalFace(Head, Saved)
	for _, Object in ipairs(Head:GetChildren()) do
		if Object:IsA("Decal") and (Object.Name:lower() == "face" or Object.Name == "FrostedCustomFace") then
			Object:Destroy()
		end
	end
	for _, Face in ipairs(Saved) do
		Face.Parent = Head
	end
end

local function ApplyBodyColors(NPC, Appearance)
	local Source = Appearance:FindFirstChildOfClass("BodyColors")
	if not Source then
		return
	end

	local Old = NPC:FindFirstChildOfClass("BodyColors")
	if Old then
		Old:Destroy()
	end

	local New = Source:Clone()
	New.Parent = NPC

	local ColorProperties = {
		Head = "HeadColor3",
		Torso = "TorsoColor3",
		["Left Arm"] = "LeftArmColor3",
		["Right Arm"] = "RightArmColor3",
		["Left Leg"] = "LeftLegColor3",
		["Right Leg"] = "RightLegColor3",
	}

	for PartName, Property in pairs(ColorProperties) do
		local Part = NPC:FindFirstChild(PartName)
		if Part and Part:IsA("BasePart") then
			Part.Color = New[Property]
		end
	end
end

local function ApplyR6CharacterMeshes(NPC, Appearance)
	local Humanoid = NPC:FindFirstChildOfClass("Humanoid")
	if not Humanoid or Humanoid.RigType ~= Enum.HumanoidRigType.R6 then
		return
	end

	for _, Object in ipairs(NPC:GetChildren()) do
		if Object:IsA("CharacterMesh") then
			Object:Destroy()
		end
	end

	for _, Source in ipairs(Appearance:GetChildren()) do
		if Source:IsA("CharacterMesh") then
			Source:Clone().Parent = NPC
		end
	end

	if State.GirlTorso then
		local TorsoMesh
		for _, Object in ipairs(NPC:GetChildren()) do
			if Object:IsA("CharacterMesh") and Object.BodyPart == Enum.BodyPart.Torso then
				TorsoMesh = Object
				break
			end
		end

		if TorsoMesh then
			TorsoMesh.MeshId = tonumber(Config.GirlTorsoMeshId) or 0
		else
			TorsoMesh = Instance.new("CharacterMesh")
			TorsoMesh.Name = "GirlTorsoMesh"
			TorsoMesh.BodyPart = Enum.BodyPart.Torso
			TorsoMesh.MeshId = tonumber(Config.GirlTorsoMeshId) or 0
			TorsoMesh.Parent = NPC
		end
	end
end

local function ApplyR15Body(NPC, Appearance)
	for _, Source in ipairs(Appearance:GetChildren()) do
		if Source:IsA("MeshPart") then
			local Target = NPC:FindFirstChild(Source.Name)
			if Target and Target:IsA("MeshPart") then
				Target.MeshId = Source.MeshId
				Target.TextureID = Source.TextureID
			end
		end
	end
end

-- Optional fallback for creature-style R6 rigs that have a torso but lack
-- one or more standard Robloxian limbs. Only standard R6 humanoid rigs are
-- touched; custom/non-R6 rigs are left unchanged.
local function GiveMissingRobloxianLimbs(NPC)
	local Humanoid = NPC:FindFirstChildOfClass("Humanoid")
	local Torso = NPC:FindFirstChild("Torso")
	local Root = NPC:FindFirstChild("HumanoidRootPart")
	if not Humanoid or Humanoid.RigType ~= Enum.HumanoidRigType.R6
		or not Torso or not Torso:IsA("BasePart")
		or not Root or not Root:IsA("BasePart") then
		return 0
	end

	local Definitions = {
		{ Name = "Left Arm",  X = -1.5, Y = 0 },
		{ Name = "Right Arm", X = 1.5, Y = 0 },
		{ Name = "Left Leg",  X = -0.5, Y = -2 },
		{ Name = "Right Leg", X = 0.5, Y = -2 },
	}
	local Added = 0
	for _, Definition in ipairs(Definitions) do
		if not NPC:FindFirstChild(Definition.Name) then
			local Limb = Instance.new("Part")
			Limb.Name = Definition.Name
			Limb.Size = Vector3.new(1, 2, 1)
			Limb.Color = Torso.Color
			Limb.Material = Torso.Material
			Limb.Transparency = Torso.Transparency
			Limb.CanCollide = false
			Limb.Anchored = false
			Limb.TopSurface = Enum.SurfaceType.Smooth
			Limb.BottomSurface = Enum.SurfaceType.Smooth
			Limb.CFrame = Torso.CFrame * CFrame.new(Definition.X, Definition.Y, 0)
			Limb.Parent = NPC

			local Motor = Instance.new("Motor6D")
			Motor.Name = Definition.Name .. " Motor"
			Motor.Part0 = Torso
			Motor.Part1 = Limb
			Motor.C0 = CFrame.new(Definition.X, Definition.Y, 0)
			Motor.C1 = CFrame.new()
			Motor.Parent = Torso
			Added += 1
		end
	end
	return Added
end

local function GetNPCScale(NPC)
	local Ok, Scale = pcall(function()
		return NPC:GetScale()
	end)
	return Ok and Scale or 1
end

local function RemoveAccessoryJoints(Handle)
	for _, Child in ipairs(Handle:GetChildren()) do
		if Child:IsA("JointInstance") or Child:IsA("WeldConstraint") then
			Child:Destroy()
		end
	end
end

-- Accessory fitting is based on MEASURED geometry, not on an assumed model scale.
-- Geometry() returns the size the accessory actually renders at: the SpecialMesh scale for
-- file meshes (their part Size is ignored when rendering), Size x Scale for primitive meshes,
-- and Size for MeshParts. It is recorded while the accessory is still unscaled
-- ("FrostedNaturalGeom") so the current scale can always be re-measured later.
local AccessoryFit = {}
function AccessoryFit.Geometry(Accessory)
	local Handle = Accessory:FindFirstChild("Handle")
	if not (Handle and Handle:IsA("BasePart")) then return nil end
	local Mesh = Handle:FindFirstChildWhichIsA("DataModelMesh")
	if Mesh and Mesh:IsA("SpecialMesh") and Mesh.MeshType == Enum.MeshType.FileMesh then
		return Mesh.Scale
	elseif Mesh then
		local Size, Scale = Handle.Size, Mesh.Scale
		return Vector3.new(Size.X * Scale.X, Size.Y * Scale.Y, Size.Z * Scale.Z)
	end
	return Handle.Size
end

-- Body attachments only. The old search walked every descendant of the NPC, so on rigs whose
-- accessories are listed before the body parts it could pick an attachment that belongs to
-- ANOTHER accessory's Handle (all hats share "HatAttachment" etc.) and weld the new item to it.
function AccessoryFit.FindBodyAttachment(NPC, Name, Exclude)
	local Fallback
	for _, Candidate in ipairs(NPC:GetDescendants()) do
		if Candidate:IsA("Attachment") and Candidate.Name == Name then
			local Part = Candidate.Parent
			if Part and Part:IsA("BasePart")
				and not (Exclude and Candidate:IsDescendantOf(Exclude))
				and not Part:FindFirstAncestorWhichIsA("Accessory")
				and not Part:FindFirstAncestorWhichIsA("Tool") then
				if Part.Parent == NPC then
					return Candidate -- a real body part of the rig
				end
				Fallback = Fallback or Candidate
			end
		end
	end
	return Fallback
end

-- Checks (and, when Repair is true, rebuilds) the weld between an accessory's Handle and the
-- body attachment it is supposed to sit on. Returns state, detail where state is one of
-- "ok", "repaired", "wrong", "skipped".
function AccessoryFit.Verify(NPC, Accessory, Repair)
	local Handle = Accessory:FindFirstChild("Handle")
	if not (Handle and Handle:IsA("BasePart")) then return "skipped", "no Handle" end
	local HandleAttachment = Handle:FindFirstChildWhichIsA("Attachment")
	if not HandleAttachment then return "skipped", "legacy accessory without a Handle attachment" end
	local BodyAttachment = AccessoryFit.FindBodyAttachment(NPC, HandleAttachment.Name, Accessory)
	if not BodyAttachment then return "skipped", "NPC has no body attachment named " .. HandleAttachment.Name end
	local BodyPart = BodyAttachment.Parent

	local function Near(A, B)
		return (A.Position - B.Position).Magnitude < 0.03 + 0.03 * A.Position.Magnitude
	end
	local Joints, Good = {}, false
	for _, Object in ipairs(NPC:GetDescendants()) do
		if (Object:IsA("JointInstance") or Object:IsA("WeldConstraint"))
			and (Object.Part0 == Handle or Object.Part1 == Handle) then
			local Other = Object.Part0 == Handle and Object.Part1 or Object.Part0
			-- Joints between the Handle and the accessory's own other parts are legitimate.
			if not (Other and Other:IsDescendantOf(Accessory)) then
				table.insert(Joints, Object)
				if Other == BodyPart then
					if Object:IsA("JointInstance") then
						if Object.Part0 == BodyPart and Near(Object.C0, BodyAttachment.CFrame)
							and Near(Object.C1, HandleAttachment.CFrame) then
							Good = true
						end
					else
						local Expected = BodyPart.CFrame * BodyAttachment.CFrame * HandleAttachment.CFrame:Inverse()
						if Near(Handle.CFrame, Expected) then Good = true end
					end
				end
			end
		end
	end
	if Good then return "ok", "welded to " .. BodyPart.Name end

	local Found = "no weld"
	if #Joints > 0 then
		local Names = {}
		for _, Joint in ipairs(Joints) do
			local Other = Joint.Part0 == Handle and Joint.Part1 or Joint.Part0
			table.insert(Names, Other and Other:GetFullName() or "nothing")
		end
		Found = "welded to " .. table.concat(Names, ", ")
	end
	local Detail = Found .. " (expected " .. BodyPart.Name .. " via " .. HandleAttachment.Name .. ")"
	if not Repair then return "wrong", Detail end

	for _, Joint in ipairs(Joints) do
		Joint:Destroy()
	end
	local Weld = Instance.new("Weld")
	Weld.Name = "AccessoryWeld"
	Weld.Part0 = BodyPart
	Weld.Part1 = Handle
	Weld.C0 = BodyAttachment.CFrame
	Weld.C1 = HandleAttachment.CFrame
	Handle.Anchored = false
	Weld.Parent = Handle
	return "repaired", Detail
end

-- Attaches ONE accessory from an avatar model to an NPC (clone, scale, weld to the matching body
-- attachment). Returns the new Accessory, or nil when it cannot be attached. Used by ApplyAccessories
-- and by the "always show applied accessories" setting to put back a single missing item.
function AccessoryFit.Attach(NPC, Source, NPCScale)
	local Accessory = Source:Clone()
	local Handle = Accessory:FindFirstChild("Handle")
	if not Handle or not Handle:IsA("BasePart") then
		Accessory:Destroy()
		return nil
	end
	local AccessoryAttachment = Handle:FindFirstChildWhichIsA("Attachment")
	if not AccessoryAttachment then
		Accessory:Destroy()
		return nil
	end
	local TargetAttachment = AccessoryFit.FindBodyAttachment(NPC, AccessoryAttachment.Name, Accessory)
	if not TargetAttachment then
		Accessory:Destroy()
		return nil
	end

	-- Record the unscaled geometry first so later size changes can be measured against it.
	local Natural = AccessoryFit.Geometry(Accessory)
	if Natural then
		Accessory:SetAttribute("FrostedNaturalGeom", Natural)
		Accessory:SetAttribute("FrostedWatchdogAccessory", true)
		Accessory:SetAttribute("FrostedAccessoryScale", NPCScale)
	end

	for _, Descendant in ipairs(Accessory:GetDescendants()) do
		if Descendant:IsA("BasePart") then
			Descendant:SetAttribute("FrostedOrigTransparency", Descendant.Transparency)
			Descendant.Size *= NPCScale
			Descendant.CanCollide = false
			Descendant.CanTouch = false
			Descendant.CanQuery = false
			Descendant.Massless = true
		elseif Descendant:IsA("SpecialMesh") then
			Descendant.Scale *= NPCScale
		elseif Descendant:IsA("Attachment") then
			Descendant.Position *= NPCScale
		end
	end

	Accessory.Parent = NPC

	local BodyPart = TargetAttachment.Parent
	RemoveAccessoryJoints(Handle)

	Handle.CFrame = BodyPart.CFrame
		* TargetAttachment.CFrame
		* AccessoryAttachment.CFrame:Inverse()

	local Weld = Instance.new("Weld")
	Weld.Name = "AccessoryWeld"
	Weld.Part0 = BodyPart
	Weld.Part1 = Handle
	Weld.C0 = TargetAttachment.CFrame
	Weld.C1 = AccessoryAttachment.CFrame
	Weld.Parent = Handle
	return Accessory
end

local function ApplyAccessories(NPC, Appearance, NPCScale)
	for _, Object in ipairs(NPC:GetChildren()) do
		if Object:IsA("Accessory") then
			local IsApplierAccessory = Object:GetAttribute("FrostedApplierIndex") ~= nil
			local RemoveOriginal = State.Fixes and State.Fixes.RemoveOriginalAccessories
			if IsApplierAccessory or RemoveOriginal then
				Object:Destroy()
			end
		end
	end

	if State.NoAccessories then
		return
	end

	local Index = 0
	for _, Source in ipairs(Appearance:GetChildren()) do
		if Source:IsA("Accessory") then
			Index += 1
			local Accessory = AccessoryFit.Attach(NPC, Source, NPCScale)
			if Accessory then
				-- Which accessory of the applied avatar this is, so a missing one can be put back.
				Accessory:SetAttribute("FrostedApplierIndex", Index)
			end
		end
	end
end


--------------------------------------------------------------------
-- COSMETIC ACCESSORY HANDLE OVERRIDES
-- Only edits Handles inside Accessory instances. It deliberately does
-- not modify Tool Handles or add/equip any gear. Existing arm welds and
-- attachments are left intact.
--------------------------------------------------------------------
local HandleOriginals = setmetatable({}, { __mode = "k" })

local function NormalizeAssetContent(Value)
	Value = tostring(Value or ""):match("^%s*(.-)%s*$")
	if Value == "" then
		return nil
	end

	local Id = Value:match("^rbxassetid://(%d+)$")
		or Value:match("[?&]id=(%d+)")
		or Value:match("^%d+$")
	if Id then
		return "rbxassetid://" .. Id
	end

	return nil
end

local function CaptureHandleOriginal(Handle)
	if HandleOriginals[Handle] then
		return HandleOriginals[Handle]
	end

	local Original = {
		IsMeshPart = Handle:IsA("MeshPart"),
		MeshId = nil,
		TextureID = nil,
		SpecialMesh = Handle:FindFirstChildOfClass("SpecialMesh"),
		SpecialMeshMeshId = nil,
		SpecialMeshTextureId = nil,
		GeneratedSpecialMesh = false,
		GeneratedDecals = {},
		OriginalDecals = {},
	}

	if Handle:IsA("MeshPart") then
		Original.MeshId = Handle.MeshId
		Original.TextureID = Handle.TextureID
	end

	if Original.SpecialMesh then
		Original.SpecialMeshMeshId = Original.SpecialMesh.MeshId
		Original.SpecialMeshTextureId = Original.SpecialMesh.TextureId
	end

	for _, Child in ipairs(Handle:GetChildren()) do
		if Child:IsA("Decal") or Child:IsA("Texture") then
			table.insert(Original.OriginalDecals, {
				Object = Child,
				Texture = Child.Texture,
			})
		end
	end

	HandleOriginals[Handle] = Original
	return Original
end

local function ApplyHandleOverrides(NPC)
	local Edited = 0
	local MeshContent = NormalizeAssetContent(State.HandleMeshId)
	local TextureContent = NormalizeAssetContent(State.HandleTextureId)

	for _, Accessory in ipairs(NPC:GetChildren()) do
		if not Accessory:IsA("Accessory") then
			continue
		end

		local Handle = Accessory:FindFirstChild("Handle")
		if not Handle or not Handle:IsA("BasePart") then
			continue
		end

		local Original = CaptureHandleOriginal(Handle)

		if Handle:IsA("MeshPart") then
			if MeshContent then
				pcall(function()
					Handle.MeshId = MeshContent
				end)
			else
				pcall(function()
					Handle.MeshId = Original.MeshId
				end)
			end

			if TextureContent then
				pcall(function()
					Handle.TextureID = TextureContent
				end)
			else
				pcall(function()
					Handle.TextureID = Original.TextureID
				end)
			end

		else
			local SpecialMesh = Handle:FindFirstChildOfClass("SpecialMesh")

			if MeshContent then
				if not SpecialMesh then
					SpecialMesh = Instance.new("SpecialMesh")
					SpecialMesh.Name = "NPCAvatarCosmeticMesh"
					SpecialMesh.MeshType = Enum.MeshType.FileMesh
					SpecialMesh.Parent = Handle
					Original.GeneratedSpecialMesh = true
					Original.SpecialMesh = SpecialMesh
				end
				pcall(function()
					SpecialMesh.MeshType = Enum.MeshType.FileMesh
					SpecialMesh.MeshId = MeshContent
				end)
			elseif Original.GeneratedSpecialMesh and SpecialMesh then
				SpecialMesh:Destroy()
				Original.GeneratedSpecialMesh = false
				Original.SpecialMesh = nil
			elseif Original.SpecialMesh and SpecialMesh then
				pcall(function()
					SpecialMesh.MeshId = Original.SpecialMeshMeshId
				end)
			end

			SpecialMesh = Handle:FindFirstChildOfClass("SpecialMesh")
			if SpecialMesh then
				if TextureContent then
					pcall(function()
						SpecialMesh.TextureId = TextureContent
					end)
				elseif Original.SpecialMesh and not Original.GeneratedSpecialMesh then
					pcall(function()
						SpecialMesh.TextureId = Original.SpecialMeshTextureId
					end)
				end
			elseif TextureContent then
				-- Plain Part Handles can still receive a cosmetic surface texture.
				for _, Face in ipairs(Enum.NormalId:GetEnumItems()) do
					local Decal = Handle:FindFirstChild("NPCAvatarHandleTexture_" .. Face.Name)
					if not Decal then
						Decal = Instance.new("Decal")
						Decal.Name = "NPCAvatarHandleTexture_" .. Face.Name
						Decal.Face = Face
						Decal.Parent = Handle
						table.insert(Original.GeneratedDecals, Decal)
					end
					Decal.Texture = TextureContent
				end
			else
				for _, Decal in ipairs(Original.GeneratedDecals) do
					if Decal and Decal.Parent then
						Decal:Destroy()
					end
				end
				table.clear(Original.GeneratedDecals)
			end
		end

		Edited += 1
	end

	return Edited
end

local function ApplyAppearance(NPC, Appearance)
	if not NPC:IsA("Model") or not NPC.Parent then
		return false
	end

	local Head = NPC:FindFirstChild("Head") or NPC:WaitForChild("Head", 2)
	if not Head or not Head:IsA("BasePart") then
		return false
	end

	local Humanoid = NPC:FindFirstChildOfClass("Humanoid") or NPC:WaitForChild("Humanoid", 2)
	if not Humanoid then
		return false
	end

	Snapshot(NPC)
	-- Capture the face currently on the NPC before restoring its original snapshot.
	-- This lets a face added after an earlier application survive the next re-apply.
	local SavedFaces = nil
	if State.Fixes and State.Fixes.PreservePastFaces then
		SavedFaces = SaveOriginalFace(Head)
	end
	RestoreNPC(NPC) -- always start clean so avatars never stack
	State.Restored[NPC] = nil -- a fresh apply puts the NPC back under the "keep applied" settings

	if SavedFaces then
		RestoreOriginalFace(Head, SavedFaces)
	else
		SavedFaces = SaveOriginalFace(Head)
	end
	local NPCScale = GetNPCScale(NPC)

	if State.Fixes and State.Fixes.GiveRobloxianLimbs then
		pcall(GiveMissingRobloxianLimbs, NPC)
	end
	ApplyBodyColors(NPC, Appearance)

	-- Keep original clothing when it exists. If the NPC has no clothing at all,
	-- fall back to the avatar's clothing so the NPC is not left without an outfit.
	local HasOriginalClothes = false
	for _, ClassName in ipairs(ClothingClasses) do
		if NPC:FindFirstChildOfClass(ClassName) then
			HasOriginalClothes = true
			break
		end
	end
	local PreserveClothes = State.Fixes and State.Fixes.KeepClothes and HasOriginalClothes
	if not PreserveClothes then
		for _, ClassName in ipairs(ClothingClasses) do
			local Old = NPC:FindFirstChildOfClass(ClassName)
			if Old then
				Old:Destroy()
			end
			local New = Appearance:FindFirstChildOfClass(ClassName)
			if New then
				New:Clone().Parent = NPC
			end
		end
	end

	ApplyR6CharacterMeshes(NPC, Appearance)
	pcall(ApplyR15Body, NPC, Appearance)
	ApplyAccessories(NPC, Appearance, NPCScale)
	ApplyHandleOverrides(NPC)

	RestoreOriginalFace(Head, SavedFaces)
	RefreshLock(NPC) -- applies + locks colors / skin tone / face override
	return true
end

-- Reliable application: retry incomplete NPC spawns and cancel stale requests.
local AvatarApplyTokens = setmetatable({}, { __mode = "k" })
local function ApplyAppearanceReliable(NPC, Appearance, Attempts)
	-- Avatar models returned by CreateHumanoidModelFromUserIdAsync are unparented
	-- templates by design. Do not require Appearance.Parent to exist.
	if not NPC or not NPC:IsA("Model") or not Appearance or not Appearance:IsA("Model") then
		return false
	end
	AvatarApplyTokens[NPC] = (AvatarApplyTokens[NPC] or 0) + 1
	local Token = AvatarApplyTokens[NPC]
	local LastErr
	for Attempt = 1, math.clamp(tonumber(Attempts) or 3, 1, 5) do
		if not NPC.Parent or AvatarApplyTokens[NPC] ~= Token or not Appearance then
			return false
		end
		local Ok, Applied = xpcall(ApplyAppearance, function(E)
			return SafeTraceback(tostring(E), 2) -- keep the original error + traceback
		end, NPC, Appearance)
		if Ok and Applied then
			return true
		end
		if not Ok then LastErr = Applied end
		if Attempt < (Attempts or 3) then
			task.wait(0.3)
		end
	end
	if LastErr then
		warn("[Frosted NPC Avatar Changer] Avatar apply failed on " .. NPC.Name .. ":\n" .. tostring(LastErr))
		-- Only this NPC, and only if no newer apply has taken over: undo the half-applied state.
		if NPC.Parent and AvatarApplyTokens[NPC] == Token then
			NPCRecovery.Run(NPC)
		end
	end
	return false
end

local function CountNPCs()
	local Count = 0
	for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
		if NPC:IsA("Model") then
			Count += 1
		end
	end
	return Count
end

local function ApplyToAll()
	if not State.Current then
		return 0
	end

	local Done = 0
	for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
		if State.IsTarget(NPC) then
			local Result = ApplyAppearanceReliable(NPC, State.Current.Model, 3)
			if Result then
				Done += 1
			end
		end
	end
	return Done
end

local function RestoreAll()
	local Done = 0
	for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
		local Ok, Result = pcall(RestoreNPC, NPC)
		if Ok and Result then
			Done += 1
		elseif not Ok then
			-- One broken NPC must not stop the others.
			warn("[Frosted NPC Avatar Changer] Restore failed for " .. NPC.Name .. ": " .. tostring(Result))
		end
	end
	return Done
end

--------------------------------------------------------------------
-- USERNAME RESOLUTION
--------------------------------------------------------------------
local function ResolveUser(Query)
	Query = (Query or ""):match("^%s*(.-)%s*$")

	if Query == "" then
		return nil, nil, "Type a username first"
	end

	-- Numeric input is treated as a UserId
	if Query:match("^%d+$") then
		local UserId = tonumber(Query)
		local Ok, Name = pcall(Players.GetNameFromUserIdAsync, Players, UserId)
		if Ok and Name then
			return UserId, Name
		end
		return nil, nil, "No user with that ID"
	end

	local Ok, UserId = pcall(Players.GetUserIdFromNameAsync, Players, Query)
	if Ok and UserId then
		return UserId, Query
	end

	return nil, nil, "User '" .. Query .. "' not found"
end

local function LoadAppearance(UserId)
	-- Use Roblox's current avatar-model API first. GetCharacterAppearanceAsync
	-- is deprecated, so keep it only as a compatibility fallback.
	local Ok, Model = pcall(function()
		return Players:CreateHumanoidModelFromUserIdAsync(UserId)
	end)
	if Ok and Model then
		return Model
	end

	local LegacyOk, LegacyModel = pcall(function()
		return Players:GetCharacterAppearanceAsync(UserId)
	end)
	if LegacyOk and LegacyModel then
		return LegacyModel
	end

	warn("[NPC Avatar Changer] Avatar load failed for UserId " .. tostring(UserId)
		.. " | Current API: " .. tostring(Model)
		.. " | Legacy fallback: " .. tostring(LegacyModel))
	return nil
end

--------------------------------------------------------------------
-- SAVED AVATARS STORAGE
--------------------------------------------------------------------
local SAVE_FILE = "NPCAvatarChanger_Saved.json"
local CanPersist = type(writefile) == "function"
	and type(readfile) == "function"
	and type(isfile) == "function"

local SavedAvatars = {} -- { { UserId = n, Name = s, SavedAt = n }, ... }

local function FindSaved(UserId)
	for Index, Entry in ipairs(SavedAvatars) do
		if Entry.UserId == UserId then
			return Index, Entry
		end
	end
	return nil
end

local function PersistSaved()
	if not CanPersist then
		return false
	end
	local Ok = pcall(function()
		writefile(SAVE_FILE, HttpService:JSONEncode(SavedAvatars))
	end)
	return Ok
end

local function LoadSavedFromDisk()
	if not CanPersist then
		return
	end

	local Ok, Data = pcall(function()
		if isfile(SAVE_FILE) then
			return HttpService:JSONDecode(readfile(SAVE_FILE))
		end
	end)

	if Ok and type(Data) == "table" then
		for _, Entry in ipairs(Data) do
			if type(Entry) == "table"
				and type(Entry.UserId) == "number"
				and type(Entry.Name) == "string"
				and not FindSaved(Entry.UserId) then
				table.insert(SavedAvatars, {
					UserId = Entry.UserId,
					Name = Entry.Name,
					SavedAt = tonumber(Entry.SavedAt) or 0,
				})
			end
		end
	end
end

LoadSavedFromDisk()

--------------------------------------------------------------------
-- GUI HELPERS
--------------------------------------------------------------------
local Theme = {
	Background = Color3.fromRGB(12, 13, 20),
	Card = Color3.fromRGB(19, 20, 31),
	CardHover = Color3.fromRGB(33, 35, 52),
	Text = Color3.fromRGB(241, 244, 252),
	SubText = Color3.fromRGB(150, 156, 178),
	Accent1 = Color3.fromRGB(232, 62, 72), -- Christmas red
	Accent2 = Color3.fromRGB(168, 24, 48), -- berry
	Ice = Color3.fromRGB(205, 232, 255), -- snow
	Pine = Color3.fromRGB(32, 156, 92), -- holly green
	Gold = Color3.fromRGB(255, 200, 70),
	GoldDeep = Color3.fromRGB(255, 140, 36),
	Good = Color3.fromRGB(98, 220, 140),
	Bad = Color3.fromRGB(255, 120, 110),
	Warn = Color3.fromRGB(255, 214, 102),
	Muted = Color3.fromRGB(98, 104, 126),
}

local function Create(Class, Props, Children)
	local Object = Instance.new(Class)
	local ParentValue = Props.Parent
	for Key, Value in pairs(Props) do
		if Key ~= "Parent" then
			Object[Key] = Value
		end
	end
	for _, Child in ipairs(Children or {}) do
		Child.Parent = Object
	end
	-- frosted glass finish on every card
	if Class == "Frame" and Theme.Card == Props.BackgroundColor3 then
		Object.BackgroundTransparency = 0
		local Edge = Instance.new("UIStroke")
		Edge.Color = Theme.Ice
		Edge.Thickness = 1
		Edge.Transparency = 0.9
		if not Object:FindFirstChildOfClass("UIStroke") then
			Edge.Parent = Object
		end
		local Sheen = Instance.new("UIGradient")
		Sheen.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(222, 226, 238))
		Sheen.Rotation = 90
		Sheen.Parent = Object
	end
	Object.Parent = ParentValue
	return Object
end

local function Tween(Object, Time, Goal, Style, Direction)
	local T = TweenService:Create(
		Object,
		TweenInfo.new(math.max(Time * (State.AnimSpeed or 1), 0.01), Style or Enum.EasingStyle.Quad, Direction or Enum.EasingDirection.Out),
		Goal
	)
	T:Play()
	return T
end

local function Corner(Radius)
	local Object = Create("UICorner", { CornerRadius = UDim.new(0, math.floor(Radius * (State.CornerScale or 1) + 0.5)) })
	Object:SetAttribute("FrostedBaseRadius", Radius) -- so the Corner roundness setting can rescale it later
	return Object
end

local function AccentGradient(Rotation)
	return Create("UIGradient", {
		Color = ColorSequence.new(Theme.Accent1, Theme.Accent2),
		Rotation = Rotation or 0,
	})
end

local function GetGuiParent()
	if gethui then
		local Ok, Result = pcall(gethui)
		if Ok and Result then
			return Result
		end
	end

	-- PlayerGui is the most reliable parent on mobile executors (Arceus X, etc.)
	return LocalPlayer:WaitForChild("PlayerGui")
end

--------------------------------------------------------------------
-- LOCAL ASSETS (icon image)
--------------------------------------------------------------------
local CustomAsset = getcustomasset or getsynasset
local IconImage
do
	local DATA = "iVBORw0KGgoAAAANSUhEUgAAAKAAAACgCAMAAAC8EZcfAAABgFBMVEUgWaVi1eYxndxhm6parNNMVFgqYtKg3Oxjp6vJ5O0UGRsmT14aNVWOqa13eXqm6u9ljp1rkZ2bq7Elap8njqsA//94+fogcHoICAhMb5uduMoMDAyb2OYRERMaN59ldKDr8vMAAP9usOVutNOY2ung8PUvbIoknacnqPI5yOQeW3eQqrOmsOR/f//w/PxRd4eFprQaVHMXbpggl8ZWfI2Nuc0BfO5jgH5ltttjzN1tyeIAN3olkc9EeOMkiaZqAABWa3SJtccAP584QD0vorgA/wBAQj5PcnxbyLb/f////wDh0qUAAAAICAkVFRVvh5AseJAzhpVRiJFvl5lPlZlxmKdneoUUaI5VaXHR+/2Lpa9TeohwpKwtaHRPl6WFmpr+/v4xh6kmJyZkdXuu9v0ZdZMRV3ar6fQWNYuW5vHs/f5TdnsoaYyR2OuGm6c1la4wR08ydHurx9QzNjYLSW4ZZnmWt8iw19kWeKsOWYmOyNOR19k4k5svWWorZtFuxtHdjXgpAAAAgHRSTlP8/P31+/7/9Q766vz/+QQRoGAWEPoBAwla+/qdnSP+EiQBDqJlXpYOFP5YnA8Cp1dVqWGYr1QL/2hTngVW/2YCZI8Q/6IB/4EOAgERAP7+/v7+/v7+/v7+/v7+/v7+/v4C/v7+/f7+/v/+/f7+/v7+/v7+/v7+/v7+/v7+/v7//X1bjO4AABd1SURBVHjazZyJX9rouscTEopsCtYuWls7tZ1Op51Oz5yZM8s59yx3XyIJWSCGJGwCIshaUbEM//r9PW8Ctj3nc68IyrwzbbWLfPt79icv5aRFnWQS361Iiz7cYr7MTjIhbCaSi+dbDOCqtCIkVDnx/Q0gcgvhSwiC9K0sJWVhBZ/95gBXAKe9fi0nZVl4JhV+e4D3pO8Tf03k5XhyNZGUHvzWAAsFmDhZSMhy/nUy8e2iA5mb3wGBtKPKMHBSMOSPfbBQKCwfsCA9fYocqKo7T+V1KSckLxW8x355yYD3pWTv6IW0srOZTMhC4vvVlfvffDFBLzwtzE/IzanfmiwPamuw9H98LycSf2Q/u8a0K+zEw+Gnc1uZmwMO31bX4XfG/0h/+NPubnF3e/eXn/70FRRcuy+tS0lNPt2W1panYIGZ+AdR+PKn7VDtgA+ItaOj/YNj/qc/ELq0bhlycu6g5q4NV6AwwMt/tRuq7R/VxAAOf0Rnv7b7lSQ9k37YXUBW5K6b+14fvS0UVqS7u8NQOBwOBbzjER4d1X75Z2bcZUXxqpQ0rPAL5Bcx1OudhiZ8gUDoaB8HiKFn0trKqrQ0wHe2bLyTEoPeVq/XC4lTwMDxvneOaj9JhXvLS9Qrr4XE48TAig8AKN65BBRr+5Oz7SWcZUXxf0nfWzjxwdbgDs6ETxSngPu/zJ1k5gDckRK2ZgAwPhDv+McjDF0SPp+fkLs237eyrBkgtLa4X3/9dYooBiYSHuD/n6U3ywFclR7kZJ9QIMApo0gSEhud/YNnhfvLAVz9PucT2hznE3qM/3RHPDioeYAH+3PXuusBPoCBcz6hAEDuzseEYqhWqx34Z026v5Q8+L2cazBCY5NjhDg+IiSsscMA55XwWoAr0goJmGMicv6ZIJIfhmqTQxIWbh0QKUZWCa+Rk3Pcx4Qe4q+hUKjO+Or1g+fzBfI1TSzIqk/YPOQ+RQQjJDzGqdOBje/fNuCqtKLSYTbmDg8PPyOEGzJAH3E+G3PXiuGkoU4Qo4fsfCbi1sUl4dpcNuauFSMJQ54QcoeHnyD66Xo4HDLCEDnh2hIAVf/kDqfnyZNLRAIEYf14+zm/PVfbfz0fFGz77wEnhMwJCRCOCO1WEveXAHh61PMANw8P/5GGv4oDcXwcQhl5tp689SiW1gR5ELY/BowdPvERGeMdDj3DcPvZkvrB1fU4huFB/BLwSSyGIGFFjxBZUzPelbwMePu1eFV6Exdk2Yr7gE8On3BUlln52wTmEwCOxdVvVgpL3M28s41EkgE+4QTD0GSv+KmaYaN/eCKKK3NKN99cjHnyXRLDp7755HDT9vg8QDRgtihyInUxa29fSMvbzbCEmGxyAvgMTZP92iejhbUHw9B2YXVFPj16UVhfFuDOyj3prvStQXwG41OpeVCZguIxeoR1I2M9R+uzxPXbvZ0122YKqh8DgvA4hF9+bRvhF3PuWecCvP9MoqLyEWBuAoiOcPt5IaltHb2Qlgb4DVL2c5EBupcK6p6JRf7gIBSSM9a2tL4kwIK0tl3jRcbn6lMFdaagiNmufnAwMNSd+R7tzLNh3a7Xa0gokHAKCAVdg/Du3OEPaGraXllWmlkB3/FxLUTlbVNgZ5MVkk2OppI7gWM21oWWMxezwY41zMfcPzi0A+G9sTi0upzNArX9Yp06ep7jzj2sQ9Yx0Gd3RL7O8OrHP827nLkuIAYnQ/RmDh6VjTs/Pye08yYaLZ+uVj8e7kr3luWDq1LCdsUhEGukFKYPNsl5+4QawY1FISkVvlgWYGH12a7tUswOqLf3FwlwSpCNRRbaws4CGpq5KskPaBS8FK0KLg794M8qhmoZQmFlmStgCfGZMASvFgssDU46LlloWcYAgNJSAaWVlYScsA3V8I8sZzKZXAatdatF6+ulAyJO5KQHiAkgGIllMkHTzGQ8wMFg+QpKSY0eyDH1jNjenvkbA1yV1oV31tS8neCnCm4lCs+kpQIWCuuJdavlA8rMBYPmxAcHodfoGG/9efG9y1dcK0g78fBngLmMD7jV29qip3nSnIizAT4jm91bu3/fe9Gnr3ufAeYoiA0DfIPewArvv3hakG6to6YGX/rP+177VFhfe/E23OqFpj44AczI9PBkgNMLhWv7+2+f3soC895LBORffv6F5+sYNn4G5evwUVwOhSeAgmdhT0ELCobC+6Fejx7NzjU2cVdMyeRzP/PsHBztH+yHX8u9I6scDw8Mz8ZmxmAamjFZMCxSLxzqDXphAL6Yp2nlrpZPpJWfRA+PDx0cHe0f7RvvW0ctM+87oWB0IjE6kVREbm1hpgNcfECAIJzHyFcBvCeRaX26A7zi/sHBsBnbDEMw67Tn2zjonXJrq3ca3kKloyfJHuDbwo0Crkpf6+OLeih0wJ6k41uI54UsF9uKZzINubc1qcUCdQmtra2B1bIGcEMCrLH7AXNIeBUFX3bVcgOtlHDBnqZj0OD5jUo2tmnIGdM0eoNWy8ND/kPNa8malQEmAZ4yBY/eSteuev8/4BfSy7SqaWq6i45Kt4endZi6XalwsRiColE2BWQ8xHKr5edq8FmHm3QVpBfyLlgcsfVCYQ1nvTDjRYarAN5Np3VN03VNVhuNXEMRRDHLZTGC5InHNAUY1ZJJTTpl8DUPDxHF+/4FkKNw76n0l48S6v015PqFAd6DgiA0DC2vaZosK11XEJocCGMZuZwpN0yzFbYymXLZB5QtAyPeZtgLEODFh+NdqL79dvv5c6C99L/uF4tTUCFAq5XP0xowrTiOopwT4GY+wwDl+CkJSB+im5Gt5nn2nBvEWTLsxa2hlz4nNwVor4Rcv0gTK+liWidAEOpq2hkpaUh4GJUzsHGjAR17PWqzmJHLGbmZPTs73+zJltVqQT7+1SskqAkfABnwL0+vNPFdDdCT0APU044Dm2NO35SDBAU/LMs9i0KkHCTEzWylcpbltvBTVq0+ZvkTOerITwDeueB3pWcLSjMFLg1CVwNg3tbdD10Hn3NPopSbNRIOnmiEW14Mk4rZs0ol+37TsscXXnb3wmX/gJ+e49PxxpUekV2p1HFpEOlkYsvWP6SdKkkazZSDQdnLLWU50zrNyxTVcrljNrPgi+a6ip52hWEIo71HONWvXr8YjhOLBASfQdd4BPApJwBUkBvLsaCWb+XJtOCyesjTppnPB4O594ggM+c4TrfbaCDH65otCOMLDPZk3GP+Yjgc8uLiAKN4CR2ILUsDYBqAFfJKy+yYFNhECBl7lolSTIDlUSzWQWZHtCsqrdcbPza63a7akFVhzNdq/PD0dKGAG3gNANnxlv7hI0ANLLKWybNmVTblQWSv38jn4ZpmLGZ6gGmM8RodfAn8pq47HkO909PTi0UCcvRCsFM+ToCVk2olC0K9UYa/aRm5pZEblk2rvBdREUrBfzejUS2NaFfSH3Sig/fq9IFKziyOT8Mg5AM7V6nPVwUEDwDzZOFK9X02yyTsmGYHxRiRwsI3Y+1FdM2ingt2ha+epD1ACv94HCkKfI4i8hdhUnCRgJzCQUPDigsf0hsMMEvIjRhYUOG8/JIx452YRo1hw2IsBKhPAC3Pf5UuAHlm4sDdBQNSx4AXRgZ5f84AVQ1iyXKjnPFSoCmXR7YWDZoWpXMCJBMbNgPMGy74PAX5C1h4oYAwscIVVaQaH/A8W0kDEGppZbZLYAo25Ibe7QTloEN8FQAyJ4R5UYOImQEGRHGxgA+kL5UmCFGPbVvQK1lmYgKUIaE8ASw3GiZaCQeq9gkGv++EPBWEgmDlqYiDT3G67QADfLVYwGaWAkUzdDfNAKsVElBrBOUGaxPKZQZopNUOoJmAlWq1UvHCJA9AimAcx2kH4IShRQPS10Y9NqANC5JqlrmkhlbGLDMnRGtT1uy0Hg0G4zpYLgH1fL6l6YbOCAEojscXyDLFu1e5Bn41QOaEaLpUw3XddPW9QiZmMaMyBT1AlGRbdzrBPIthmJjyZfoDJLQgveoSttIFIDkhH4CCf1gI4N0pYFq1ddj4pFpEFNOggvqgQT/mhNRdZ+xmB9VO0xAMJwgm5qptXcDM4iILqExBdyxCwQsC/GahgMVi0QWgzhRsorRQ0lEzBOjph4+sTtBUzWgnihk+CsBzzwnzrIikVV1tOiN3zBMgv2gF0+SC5IMKfLCiUG3Fq6qZBptDWNOFH4JRtROJoFcAIwGSKxjwQfxBCmMVCmLmgoQAfLloQJVmu7RCUYyXhYJ4xRx8kKoddf+UsTtOOupQ86Oq0ffVM99X87arezGCUuIGAqh2aBZWFmbiRJpFiGsILFFTFCs6cOFTOURxo1z2gyRjRRVl1DBH0SgErAKw4lVjPwniNJ0i3QanXvvlVZ7zXC2KVa+bEeKop5XKOXN+VFkdL0gNPx2WB4PyiOKgoTZUJXvuA7qabbuMjwzRrE4B/3yVfutKgL8DTVp1baoHaBYIMMvaALQskDDjZWpyRrlJNRrawhUAWMyyLshwmYAcarrSHBXZhXr44HfSy4UArkjfIkWwXiGvfZgAKjAdci8AMSYFfROXW01vGoAPwlerbeLDn3OZfVkumAAejxcJiBd107qQt4wpoJ+oESZo9IOTRNNifsYAEe0EiOiwNczVxNakbyOO3pMwvlgk4NekiqtrcWvasGazE0Cl00ntmTTBw8QGC3d4J45SPdnIKvhz5IFFmLdJB202KTi+EAN/kr5aEOB3Xh3WLDZ1ot/CXI5GRfMICbBD/RYtQfx0pLN8WW0zX7Vtv1EgwG7DB+QXBohEw6U/tFFRaaprp9MAZEOJ6uUPAiwFafSUM6NJumT5EoBVeKFmu36OUXwFRXG4QMAH0ndnwEEQ01gBG6PXqngNKyMcxfYAiKYGg/tngEU/H2l6cUo4UkQKYgD+fmGV5Gvu7OyMK8oaNcY0uFcClWK7zWqs7pr9PZxUKdLvBEcsyTDA7CeAMDLnRzEBjk8Z4KIU/DqKKeQsgG6BDchOVWm3i8UNUaBVg6owQHb6UY+PVUQABipeKbHJV/1KwgD5RQKuS0nZHHUwiZxtFDfOlOzJqAkVq9X0uBY+HQuumfLwUnsxR2fZEhm8wgDPsmfpD4IWRxfkG7lZJR8kwFeLAqQbKAbtywFZzaIcnAUCxWpDdaKxUat3fMyPiTBFlB3F1dkalvrV7HsCrFD85+Oa3ywAsBmgwXOBgJRpEgJ7FpJDG4Au6v17dE20Ux9FYqOcoPZT/gmiO9XpuijrqBngBhpC9Fu2QambNQs01hEgv0BAMvQ7BqnJjWAnNlLRbploCtTuKJqOpmDdVCSVijTGY1GIs3xOgO8DGwxQRxEnQOqo1a4qEODpmP/XBVUSnG92vCecyQQYW7JpuAo524+m2VCjukPWJROnGuLFcT0crvG80C5iaOID2bQ/lLCxGF0itHcEfoy5U/zz4gCJbpX1Rm8AKWcSG8i/stbKo4sxNT9IYOKR2uk4ppnLUf/YPgvwogfYamk0lKCPJb6cQKsFofjVghrWj4RcZ0qurz9gBUKmrYtleYBQkABHTpROBz8qGIA3smwmaYEQ45ZLHTVKSZsPhS00NQtbfXws5MrOqiR9TWsXtvmjZyeXgI7uqLp/nOrJyQYBssxjaZrtx7FT3eAv7HYgEL2pSxUPvvld9STaTbO9FSby8iQPpkwNEwC6LzMadaIOAHmXpMbvyucNL1c7VIxFVwycNRM3BPiF9ADjxkm3q9JTOVtwgykvTe8BkC2y8l4tOTnhxzRB56B03LJd1vcD0EnDvFxzEPriZgD/KH0NPtqPUx+t6d1SitkXkKa/DPR2WU6XF86pjJ9xCt2+TXvrLadaFAPZ3DD0w+rqjQBiRvEAf5QxKKmNDsswDPBfcqyBQC0hBQEo0nAHyI1AYAOolUrTaTbRD3JCKPTDla4Hc9ez8Aks3MCw2XByTmnPT4N7exGHNkVU6xigsuHKZjDaiUbfo0iescOh4+ccKxR6c7W3OnHXsfB5FoANjMO5huJ0UpeApRHmETK82qA1kVJsGoJA90HM4AiYUVp9nr+vbg5C2+tXfCsWdx0Ln4NPUX/EpNntOn2/k2HfRxu5H8FHP39ykm63haFtyzKDBOYmMDuxWK4Xen7lN+pcxwf9EKa34ECmyN7eFDEVVel+I5qFLm2oN9r1g7qmoT57dxrYvYFMZgvut37VSwwzA6K/Pq9iWFMz7D043c4kCZKSqWBO8QAV6rs3ioKgxvd5PlBsC65gCB7m1psZrvdfAxAWpk0I8JSuMpq005EgU1CZAJ6cICyK6fbFfph/Rc14seg+f7P+LplI7szyTsCZb79Jd6vkgMBQYV9nIuBep0GAHR+w2yXA7EaAr4XDdR9Q2J1cWpBuDlD6t7vRLnJgTlZZXY1NAM08fT9RUKENcBYZhQHCxK4gFNNCYX0F/810h4abPYi/bKv0lBXyOc1RaRIissZ0ZNoS4SVgDYAUH27RWJPezHrDh5uZ70EWDq+rjK/ZSfkK9i2Z/eCkVc8JK9nzc45MXKvX+IDrvV/ib09nvk3IzVxHvjxrbwi2rdMiAyHiAwaHqgc4jRLa35CCdQIsGrZoGLnB0cy3CWc3MUZ2AaOH7RaVZqc0abSQjAm15D3DltHag4+ZuH5M/5jPcNgbDg05PPNtQm5mC1c+kLGGQ3g915lM7CXw0uhUGk0AaTDGgMof1Pl6nXdlazAchoTB0axvwpodMJt2Xdu2aVffHk0Ag3b7EpBdA4CNaRvB13gGiAptDEOhkHfR7OYAUUcqDNBtt9uia07qnCkUixHWLdCWMkf3FMjGAMT8e1znRdvS5Pgp3ccMz2bjGQH/SIBtAqTMq0yCOKJhzIywTJ2lJTC98UBpZitnIn9Mt1D4to3hSmMXRme08cyA351V2gID5LiRv1DY6xtuuxhjgE2SEIBdVGOlKJKCBCj2BrZsseuONwp4F1nmbAoYox4mVQKgILTbCkkYoydmkFjQXZ1WrHydAQbE7a2BIVun4fCM1zFnBvQVJEKl48/re5244LZdZmMHzinYcQR6GwNTmyIEgRL4vSQ9tzXZGJyGbxjwd2cbaYpiHYCxPb+bDgLQVeij0ogExN8Ale2sSHssArx4FXj539I7WFnW4jcNmK2kBRtDZLqo9FM+oAnFVKZnyeE4pagabAkMVp4P1XmqxnelZ/d/+JtgtZKzvddzRsBVKdKJOipi0tCLTslv9PcAqHp9TWTEcdPnttmqAgUPCND9K3u8vrY+6ztRZy11jyN7pVLHlONwQmdS6PbKcdmryqnUSOHS6QngeTbA19Et1ATzES1CqVG94WZBirCSGzRlV4+mJmutYJmG9wh92IFh06ph0+SOhiYAD6zt98xS5LG3ZrxxBfe81FeKBc3gpNcqBYkv9ZDELDXJwoZt6B8YIIrd/umP+PXH0rXO7IA+YarU708ULKUY4OOIFyW0lUYYU5o5R7Grh+L9VCT18LYAUx8d3wdLJQ/wkTc3FVVdMwDIVQjwFW8FS5FI6tHtAEqPJhIS1BSQ/czjh2z8VJAHBQKsnJGNX/HlPv0NIrcH+BlhyjMwfFCizyIOdTuC7X7YqDAnVIP9UuTaTjgr4ENvEcj2baVpFE8AWRxHc7odzxPgBgDPwMcAb0nBh9PHXnsTL7zk8+zfD7Lb1KbjYDZ+PwqWPMDHtwfoBYVHNgVkee6h92nJO/1gpwPzlsCXSj26VUD23puS/3CEnUefJaHU5NnJHjgJsB+5HR+UHj4iR+sTYT81tfTDaZ3xBExNt8L4vX182u/3H13rH1y41lsnCZJh+L4YmSbhRwzwk0SJjF6irF56dDsKfqKkB/joYw9IpT7P5ADsk4q3DMhwHlJWfCj9X4AsHwWpWC8BkMXF36XJS89kT0H3mH0/8tNbBvwHaXIi3fSiQJ+i5paahatmoT6LoNSkUpeumWQWDiixya4fLJfLkyxUombs2nwLB5QeeznoMk8S46Prf72FA15Cpqa9xBx8NwP4aaKci+8GAaeQc/FJ/wsAN/N+aQDocgAAAABJRU5ErkJggg=="
	local Alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
	pcall(function()
		local Out, Buffer, Bits = {}, 0, 0
		for Char in DATA:gmatch("[%w+/]") do
			Buffer = Buffer * 64 + Alphabet:find(Char, 1, true) - 1
			Bits += 6
			if Bits >= 8 then
				Bits -= 8
				local Byte = math.floor(Buffer / 2 ^ Bits)
				table.insert(Out, string.char(Byte))
				Buffer -= Byte * 2 ^ Bits
			end
		end
		writefile("NPCAvatarChanger_Icon.png", table.concat(Out))
		IconImage = CustomAsset("NPCAvatarChanger_Icon.png")
	end)
end

SetStartupProgress(68, "Building controls and interface...")

--------------------------------------------------------------------
-- BUILD GUI
--------------------------------------------------------------------
local Gui = Create("ScreenGui", {
	Name = "NPCAvatarChanger",
	ResetOnSpawn = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	IgnoreGuiInset = true,
	DisplayOrder = 999,
	Parent = GetGuiParent(),
})

local WIDTH, HEIGHT, TITLE_H, TAB_H = 860, 644, 46, 48 -- HEIGHT includes the 24px status bar

-- Shrink the window to fit small phone screens
local Camera = workspace.CurrentCamera
local function ComputeFit()
	local Viewport = Camera and Camera.ViewportSize or Vector2.new(1280, 720)
	return math.clamp(math.min((Viewport.X - 16) / WIDTH, (Viewport.Y - 16) / HEIGHT), 0.4, 1)
end
local FitScale = ComputeFit()

-- Final window scale = screen fit x the user's UI-scale setting (never larger than the screen allows).
function State.EffectiveScale()
	local Viewport = Camera and Camera.ViewportSize or Vector2.new(1280, 720)
	local Raw = math.min((Viewport.X - 16) / WIDTH, (Viewport.Y - 16) / HEIGHT)
	return math.clamp(FitScale * (State.UIScaleMult or 1), 0.4, math.clamp(Raw, FitScale, 1.5))
end

local Main = Create("Frame", {
	Name = "Main",
	Size = UDim2.fromOffset(WIDTH, HEIGHT),
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0.5, -(HEIGHT * FitScale) / 2),
	BackgroundColor3 = Theme.Background,
	BorderSizePixel = 0,
	ClipsDescendants = true,
	Parent = Gui,
}, {
	Corner(16),
	Create("UIScale", { Name = "OpenScale", Scale = 0.85 }),
	Create("UIGradient", {
		Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(205, 208, 222)),
		Rotation = 90,
	}),
})

-- Animated rainbow-ish accent border
local BorderStroke = Create("UIStroke", {
	Thickness = 2,
	Transparency = 0.2,
	Color = Color3.new(1, 1, 1),
	ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	Parent = Main,
})
local BorderGradient = Create("UIGradient", {
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Theme.Accent1),
		ColorSequenceKeypoint.new(0.25, Color3.new(1, 1, 1)),
		ColorSequenceKeypoint.new(0.5, Theme.Pine),
		ColorSequenceKeypoint.new(0.75, Theme.Gold),
		ColorSequenceKeypoint.new(1, Theme.Accent1),
	}),
	Parent = BorderStroke,
})

local BorderAnimClock = 0
Track(RunService.Heartbeat:Connect(function(Delta)
	if not Main.Visible then return end
	BorderAnimClock += Delta
	if BorderAnimClock < 1 / 20 then return end
	local Step = BorderAnimClock
	BorderAnimClock = 0
	BorderGradient.Rotation = (BorderGradient.Rotation + Step * 60) % 360
end))

-- Title bar
local TitleBar = Create("Frame", {
	Name = "TitleBar",
	Size = UDim2.new(1, 0, 0, TITLE_H),
	BackgroundTransparency = 1,
	Parent = Main,
})

Create("Frame", {
	Name = "Logo",
	Visible = false,
	Size = UDim2.fromOffset(28, 28),
	Position = UDim2.fromOffset(14, 9),
	BackgroundColor3 = Color3.new(1, 1, 1),
	Parent = TitleBar,
}, {
	Corner(8),
	AccentGradient(45),
	Create("TextLabel", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "N",
		Font = Enum.Font.GothamBlack,
		TextSize = 16,
		TextColor3 = Color3.new(1, 1, 1),
	}),
})

Create("TextLabel", {
	Size = UDim2.new(1, -120, 1, -1),
	Position = UDim2.fromOffset(22, 0),
	BackgroundTransparency = 1,
	Text = "Frosted NPC Avatar Changer",
	Font = Enum.Font.GothamBold,
	TextSize = 17,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = Theme.Text,
	Parent = TitleBar,
})

local function TitleButton(Text, OffsetFromRight, HoverColor)
	local Button = Create("TextButton", {
		Size = UDim2.fromOffset(28, 28),
		Position = UDim2.new(1, -OffsetFromRight, 0, 9),
		BackgroundTransparency = 1,
		Text = Text,
		Font = Enum.Font.GothamBold,
		TextSize = 20,
		TextColor3 = Theme.SubText,
		AutoButtonColor = false,
		Parent = TitleBar,
	})

	Button.MouseEnter:Connect(function()
		Tween(Button, 0.15, { TextColor3 = HoverColor })
	end)
	Button.MouseLeave:Connect(function()
		Tween(Button, 0.15, { TextColor3 = Theme.SubText })
	end)
	return Button
end

Create("Frame", {
	Size = UDim2.new(1, 0, 0, 1),
	Position = UDim2.fromOffset(0, TITLE_H - 1),
	BackgroundColor3 = Theme.Ice,
	BackgroundTransparency = 0.92,
	BorderSizePixel = 0,
	Parent = TitleBar,
})

local CloseButton = TitleButton("\u{D7}", 42, Theme.Bad)
local MinimizeButton = TitleButton("\u{2013}", 76, Theme.Text)

-- Dragging (1:1 with the finger even when the window is scaled down)
do
	local Dragging, DragStart, StartPos, Factor = false, nil, nil, 1
	local function OffsetFactor()
		local Original = Main.Position
		local Before = Main.AbsolutePosition.X
		Main.Position = Original + UDim2.fromOffset(100, 0)
		local After = Main.AbsolutePosition.X
		Main.Position = Original
		local Value = (After - Before) / 100
		if Value > 0.05 then
			return Value
		end
		return Main.OpenScale.Scale
	end

	Track(TitleBar.InputBegan:Connect(function(Input)
		if Input.UserInputType == Enum.UserInputType.MouseButton1
			or Input.UserInputType == Enum.UserInputType.Touch then
			Dragging = true
			DragStart = Input.Position
			StartPos = Main.Position
			Factor = OffsetFactor()
		end
	end))

	Track(UserInputService.InputChanged:Connect(function(Input)
		if Dragging and (Input.UserInputType == Enum.UserInputType.MouseMovement
			or Input.UserInputType == Enum.UserInputType.Touch) then
			local Delta = (Input.Position - DragStart) / Factor
			Main.Position = UDim2.new(
				StartPos.X.Scale, StartPos.X.Offset + Delta.X,
				StartPos.Y.Scale, StartPos.Y.Offset + Delta.Y
			)
		end
	end))

	Track(UserInputService.InputEnded:Connect(function(Input)
		if Input.UserInputType == Enum.UserInputType.MouseButton1
			or Input.UserInputType == Enum.UserInputType.Touch then
			Dragging = false
		end
	end))
end

-- Command-center layout: fixed left navigation rail + spacious workspace.
local SIDEBAR_W = 158
local PAGE_X = SIDEBAR_W + 10
local PAGE_Y = TITLE_H

local Sidebar = Create("Frame", {
	Name = "CommandSidebar",
	Size = UDim2.new(0, SIDEBAR_W, 1, -TITLE_H - 12 - 24),
	Position = UDim2.fromOffset(8, TITLE_H + 6),
	BackgroundColor3 = Theme.Card,
	BorderSizePixel = 0,
	Parent = Main,
}, {
	Corner(13),
	Create("UIStroke", { Color = Theme.Ice, Thickness = 1, Transparency = 0.88 }),
})
Create("TextLabel", {
	Name = "SidebarEyebrow",
	Size = UDim2.new(1, -20, 0, 14),
	Position = UDim2.fromOffset(10, 12),
	BackgroundTransparency = 1,
	Text = "FROSTED SYSTEMS  \u{2022}  V7",
	Font = Enum.Font.Code,
	TextSize = 9,
	TextColor3 = Theme.Ice,
	TextXAlignment = Enum.TextXAlignment.Left,
	Parent = Sidebar,
})
Create("TextLabel", {
	Name = "SidebarHeading",
	Size = UDim2.new(1, -20, 0, 22),
	Position = UDim2.fromOffset(10, 27),
	BackgroundTransparency = 1,
	Text = "CONTROL DECK",
	Font = Enum.Font.GothamBlack,
	TextSize = 13,
	TextColor3 = Theme.Text,
	TextXAlignment = Enum.TextXAlignment.Left,
	Parent = Sidebar,
})
Create("Frame", {
	Size = UDim2.new(1, -20, 0, 1),
	Position = UDim2.fromOffset(10, 56),
	BackgroundColor3 = Theme.Ice,
	BackgroundTransparency = 0.82,
	BorderSizePixel = 0,
	Parent = Sidebar,
})
local TabBar = Create("ScrollingFrame", {
	Name = "TabBar",
	Size = UDim2.new(1, -14, 1, -72),
	Position = UDim2.fromOffset(7, 64),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 2,
	ScrollBarImageColor3 = Theme.Ice,
	ScrollingDirection = Enum.ScrollingDirection.Y,
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	CanvasSize = UDim2.new(0, 0, 0, 0),
	Parent = Sidebar,
})
Create("UIListLayout", {
	SortOrder = Enum.SortOrder.LayoutOrder,
	Padding = UDim.new(0, 5),
	Parent = TabBar,
})
Create("UIPadding", {
	PaddingTop = UDim.new(0, 2),
	PaddingBottom = UDim.new(0, 6),
	PaddingLeft = UDim.new(0, 2),
	PaddingRight = UDim.new(0, 2),
	Parent = TabBar,
})

local function MakePage(Name)
	return Create("Frame", {
		Name = Name,
		Size = UDim2.new(1, -PAGE_X - 8, 1, -PAGE_Y - 8 - 24),
		Position = UDim2.fromOffset(PAGE_X, PAGE_Y + 4),
		BackgroundTransparency = 1,
		Visible = false,
		Parent = Main,
	})
end

local Body = MakePage("Body")
local SavedPage = MakePage("SavedPage")
local FacesPage = MakePage("FacesPage")
local ToolsPage = MakePage("ToolsPage")
local DecalsPage = MakePage("DecalsPage")
local PresetsPage = MakePage("PresetsPage")
local FacePresetsPage = MakePage("FacePresetsPage")
local UserPresetsPage = MakePage("UserPresetsPage")
local HandlesPage = MakePage("HandlesPage")
local ClothingPage = MakePage("ClothingPage")
local ChangelogPage = MakePage("ChangelogPage")
local FeedbackPage = MakePage("FeedbackPage")

Body.Visible = true

local CurrentTab = "Home"
local ContentHidden = false
local TabPages = {
	Home = Body, Presets = PresetsPage, UserPresets = UserPresetsPage, Faces = FacesPage, FacePresets = FacePresetsPage, Saved = SavedPage,
	Gear = MakePage("GearPage"), Accessories = MakePage("AccessoriesPage"), Handles = HandlesPage, Clothing = ClothingPage, Size = MakePage("SizePage"),
	Effects = MakePage("EffectsPage"), Tags = MakePage("TagsPage"), Settings = ToolsPage, Decals = DecalsPage,
	AnimationScanner = MakePage("AnimationScannerPage"), Changelog = ChangelogPage, Feedback = FeedbackPage,	Owner = MakePage("OwnerPage"),
	Control = MakePage("ControlPage"),
	NPCs = MakePage("NPCsPage"),
	Diagnostics = MakePage("DiagnosticsPage"),
	Appearance = MakePage("AppearancePage"),
}
local SwitchTab

local function ApplyTabVisibility()
	Sidebar.Visible = not ContentHidden
	for Name, Page in pairs(TabPages) do
		Page.Visible = not ContentHidden and CurrentTab == Name
	end
end

do
	local Items = {
		{ "Home", "⌂  OVERVIEW" }, { "Control", "◎  CONTROL" }, { "Appearance", "✦  APPEARANCE" },
		{ false, "AVATAR" },
		{ "NPCs", "◍  NPC BROWSER" }, { "Presets", "◇  PRESETS" }, { "UserPresets", "▤  USER PRESETS" }, { "Faces", "◉  FACES" },
		{ "FacePresets", "◈  FACE PRESETS" }, { "Saved", "▣  SAVED" }, { "Decals", "▧  DECAL ADD" },
		{ false, "BUILD" },
		{ "Gear", "✣  TOOL CHANGER" }, { "Handles", "⬡  HANDLES" }, { "Clothing", "♧  CLOTHING" }, { "Size", "↕  SIZE" },
		{ "Effects", "✧  EFFECTS" }, { "Accessories", "♢  ACCESSORIES" }, { "Tags", "▱  NAME TAGS" },
		{ false, "SYSTEM" },
		{ "Diagnostics", "◌  DIAGNOSTICS" }, { "Settings", "⚙  SETTINGS" }, { "AnimationScanner", "◉  ANIMATION SCANNER" }, { "Feedback", "✉  FEEDBACK" },
		{ "Changelog", "≡  CHANGELOG" }, { "Owner", "◆  OWNER" },
	}
	local Buttons = {}
	for Index, Item in ipairs(Items) do
		if not Item[1] then
			-- non-clickable group header
			Create("TextLabel", {
				Name = "Group" .. Item[2],
				Size = UDim2.new(1, -2, 0, 20),
				BackgroundTransparency = 1,
				Text = Item[2],
				Font = Enum.Font.GothamBlack,
				TextSize = 9,
				TextColor3 = Theme.Muted,
				TextXAlignment = Enum.TextXAlignment.Left,
				LayoutOrder = Index,
				Parent = TabBar,
			}, { Create("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingTop = UDim.new(0, 6) }) })
			continue
		end
		local Button = Create("TextButton", {
			Name = Item[1],
			Size = UDim2.new(1, -2, 0, 34),
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			LayoutOrder = Index,
			Parent = TabBar,
		})
		local Pill = Create("Frame", {
			Name = "ActiveSurface",
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Theme.Ice,
			BackgroundTransparency = 1,
			Parent = Button,
		}, {
			Corner(8),
			Create("UIStroke", { Color = Theme.Ice, Thickness = 1, Transparency = 1 }),
		})
		local Bar = Create("Frame", {
			Name = "AccentBar",
			Size = UDim2.fromOffset(3, 16),
			Position = UDim2.new(0, 3, 0.5, -8),
			BackgroundColor3 = Theme.Accent1,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 3,
			Parent = Button,
		}, { Corner(2) })
		local Label = Create("TextLabel", {
			Size = UDim2.new(1, -16, 1, 0),
			Position = UDim2.fromOffset(10, 0),
			BackgroundTransparency = 1,
			Text = Item[2],
			Font = Enum.Font.GothamBold,
			TextSize = 10,
			TextColor3 = Theme.SubText,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 2,
			Parent = Button,
		})
		Buttons[Item[1]] = { Pill = Pill, Bar = Bar, Label = Label, Button = Button, Index = Index }
		Track(Button.MouseEnter:Connect(function()
			if CurrentTab ~= Item[1] then Tween(Pill, 0.12, { BackgroundTransparency = 0.82 }) end
		end))
		Track(Button.MouseLeave:Connect(function()
			if CurrentTab ~= Item[1] then Tween(Pill, 0.12, { BackgroundTransparency = 1 }) end
		end))
		Track(Button.MouseButton1Click:Connect(function() SwitchTab(Item[1]) end))
	end

	-- Shared by the click handler, the Appearance tab and startup: styles one tab button for the
	-- current active-indicator setting (pill / bar / both / text colour only).
	local Labels = {}
	for _, Item in ipairs(Items) do
		if Item[1] then Labels[Item[1]] = Item[2] end
	end
	function State.StyleTabButton(Data, Active)
		local Indicator = State.SidebarCfg.Indicator
		local ShowPill = Indicator == "Pill" or Indicator == "Both"
		local ShowBar = Indicator == "Bar" or Indicator == "Both"
		Tween(Data.Pill, 0.2, { BackgroundTransparency = (Active and ShowPill) and 0.12 or 1 })
		local Stroke = Data.Pill:FindFirstChildOfClass("UIStroke")
		if Stroke then Tween(Stroke, 0.2, { Transparency = (Active and ShowPill) and 0.3 or 1 }) end
		Tween(Data.Label, 0.2, { TextColor3 = Active and (Indicator == "None" and Theme.Accent1 or Theme.Text) or Theme.SubText })
		Tween(Data.Bar, 0.2, { BackgroundTransparency = (Active and ShowBar) and 0 or 1 })
	end
	function State.RefreshTabStyles()
		for Name, Data in pairs(Buttons) do State.StyleTabButton(Data, Name == CurrentTab) end
	end
	State.Sidebar = { Buttons = Buttons, Labels = Labels, Frame = Sidebar, Bar = TabBar }

	Buttons.Home.Pill.BackgroundTransparency = 0.12
	Buttons.Home.Label.TextColor3 = Theme.Text
	Buttons.Home.Bar.BackgroundTransparency = 0

	function SwitchTab(Tab)
		if not Buttons[Tab] then return end
		CurrentTab = Tab
		State.RefreshTabStyles()
		ApplyTabVisibility()
		local Page = TabPages[Tab]
		local Mode = State.SidebarCfg.Transition
		local Rest = UDim2.fromOffset(PAGE_X, PAGE_Y + 4)
		if Mode == "None" then
			Page.Position = Rest
		else
			Page.Position = Mode == "Drop" and UDim2.fromOffset(PAGE_X, PAGE_Y - 12) or UDim2.fromOffset(PAGE_X + 12, PAGE_Y + 4)
			Tween(Page, 0.24, { Position = Rest }, Enum.EasingStyle.Quint)
		end
		if State.OnTabChanged then pcall(State.OnTabChanged, Tab) end
	end
	local FrostedSharedEnvironment = (getgenv and getgenv()) or _G
	FrostedSharedEnvironment.FrostedRegisterExternalTab = function(Name, LabelText, Page)
		if not Name or not LabelText or not Page or TabPages[Name] or Buttons[Name] then
			return false
		end
		Page.Name = Name .. "Page"
		Page.Size = UDim2.new(1, -PAGE_X - 8, 1, -PAGE_Y - 8 - 24)
		Page.Position = UDim2.fromOffset(PAGE_X, PAGE_Y + 4)
		Page.Visible = false
		Page.Parent = Main
		TabPages[Name] = Page
		local Button = Create("TextButton", {
			Name = Name,
			Size = UDim2.new(1, -2, 0, 34),
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			LayoutOrder = 999,
			Parent = TabBar,
		})
		local Pill = Create("Frame", {
			Name = "ActiveSurface",
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Theme.Ice,
			BackgroundTransparency = 1,
			Parent = Button,
		}, { Corner(8), Create("UIStroke", { Color = Theme.Ice, Thickness = 1, Transparency = 1 }) })
		local Bar = Create("Frame", {
			Name = "AccentBar",
			Size = UDim2.fromOffset(3, 16),
			Position = UDim2.new(0, 3, 0.5, -8),
			BackgroundColor3 = Theme.Accent1,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 3,
			Parent = Button,
		}, { Corner(2) })
		local Label = Create("TextLabel", {
			Size = UDim2.new(1, -16, 1, 0),
			Position = UDim2.fromOffset(10, 0),
			BackgroundTransparency = 1,
			Text = LabelText,
			Font = Enum.Font.GothamBold,
			TextSize = 10,
			TextColor3 = Theme.SubText,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 2,
			Parent = Button,
		})
		Buttons[Name] = { Pill = Pill, Bar = Bar, Label = Label, Button = Button, Index = 999 }
		Labels[Name] = LabelText
		Track(Button.MouseEnter:Connect(function()
			if CurrentTab ~= Name then Tween(Pill, 0.12, { BackgroundTransparency = 0.82 }) end
		end))
		Track(Button.MouseLeave:Connect(function()
			if CurrentTab ~= Name then Tween(Pill, 0.12, { BackgroundTransparency = 1 }) end
		end))
		Track(Button.MouseButton1Click:Connect(function() SwitchTab(Name) end))
		return true
	end

	-- Create Oscar's destination inside Frosted now; the feature pack fills this page later.
	local OscarPage = Create("Frame", {
		Name = "OscarV6Page",
		BackgroundTransparency = 1,
		Visible = false,
	})
	FrostedSharedEnvironment.FrostedOscarPage = OscarPage
	FrostedSharedEnvironment.FrostedOscarTabReady = FrostedSharedEnvironment.FrostedRegisterExternalTab("OscarV6", "★  OSCAR'S TOOLS", OscarPage)

end

-- Hero banner (mirrors the reference "info" card: eyebrow, huge number, detail
-- lines, a title block bottom-left and a round portrait on the right)
local Hero = {}
local PreviewCard = Create("Frame", {
	Name = "HeroCard",
	Size = UDim2.new(1, -24, 0, 156),
	Position = UDim2.fromOffset(12, 4),
	BackgroundColor3 = Color3.new(1, 1, 1),
	ClipsDescendants = true,
	Parent = Body,
}, {
	Corner(14),
	Create("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(150, 26, 48)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(70, 30, 52)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(16, 96, 68)),
		}),
		Rotation = 14,
	}),
	Create("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 1, Transparency = 0.9 }),
})

-- dark scrim on the left so the text stays readable (like the photo banner)
Create("Frame", {
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = Color3.new(0, 0, 0),
	BorderSizePixel = 0,
	Parent = PreviewCard,
}, {
	Create("UIGradient", {
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.3),
			NumberSequenceKeypoint.new(0.6, 0.72),
			NumberSequenceKeypoint.new(1, 1),
		}),
	}),
})

-- string lights along the top edge
Create("Frame", {
	Size = UDim2.new(1, 0, 0, 1),
	Position = UDim2.fromOffset(0, 4),
	BackgroundColor3 = Color3.new(0, 0, 0),
	BackgroundTransparency = 0.5,
	BorderSizePixel = 0,
	Parent = PreviewCard,
})
do
	local Bulbs = {}
	local BulbColors = { Theme.Accent1, Theme.Gold, Theme.Pine, Color3.fromRGB(90, 165, 255) }
	local Count = 22
	for Index = 1, Count do
		Bulbs[Index] = Create("Frame", {
			Name = "Bulb",
			Size = UDim2.fromOffset(7, 9),
			Position = UDim2.new((Index - 0.5) / Count, -3, 0, 5 + (Index % 2) * 3),
			BackgroundColor3 = BulbColors[(Index - 1) % #BulbColors + 1],
			BorderSizePixel = 0,
			Parent = PreviewCard,
		}, { Create("UICorner", { CornerRadius = UDim.new(1, 0) }) })
	end
	local Clock, AnimClock = 0, 0
	Track(RunService.Heartbeat:Connect(function(Delta)
		if not Main.Visible then return end
		AnimClock += Delta
		if AnimClock < 1 / 15 then return end
		Clock += AnimClock
		AnimClock = 0
		for Index, Bulb in ipairs(Bulbs) do
			Bulb.BackgroundTransparency = 0.04 + (math.sin(Clock * 3 + Index * 1.7) + 1) * 0.2
		end
	end))
end

-- candy-cane stripe along the bottom edge
do
	local Keys, Stripes = {}, 10
	for Index = 0, Stripes - 1 do
		local Color = Index % 2 == 0 and Theme.Accent1 or Color3.new(1, 1, 1)
		table.insert(Keys, ColorSequenceKeypoint.new(Index == 0 and 0 or Index / Stripes + 0.001, Color))
		table.insert(Keys, ColorSequenceKeypoint.new(Index == Stripes - 1 and 1 or (Index + 1) / Stripes - 0.001, Color))
	end
	Create("Frame", {
		Name = "CandyStripe",
		Size = UDim2.new(1, 0, 0, 4),
		Position = UDim2.new(0, 0, 1, -4),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		Parent = PreviewCard,
	}, { Create("UIGradient", { Color = ColorSequence.new(Keys) }) })
end

local function HeroText(Props)
	Props.BackgroundTransparency = 1
	Props.Font = Props.Font or Enum.Font.Gotham
	Props.TextXAlignment = Props.TextXAlignment or Enum.TextXAlignment.Left
	Props.TextTruncate = Enum.TextTruncate.AtEnd
	Props.TextColor3 = Props.TextColor3 or Theme.Text
	Props.Parent = PreviewCard
	return Create("TextLabel", Props)
end

HeroText({
	Size = UDim2.new(1, -190, 0, 16),
	Position = UDim2.fromOffset(18, 16),
	Text = "NPCS DRESSED",
	Font = Enum.Font.GothamBold,
	TextSize = 13,
	TextColor3 = Color3.new(1, 1, 1),
})

Hero.Count = HeroText({
	Size = UDim2.new(1, -190, 0, 50),
	Position = UDim2.fromOffset(16, 30),
	Text = "x0",
	Font = Enum.Font.GothamBlack,
	TextSize = 46,
	TextColor3 = Color3.new(1, 1, 1),
})
Create("UIGradient", {
	Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(255, 205, 220)),
	Parent = Hero.Count,
})

Hero.Line = HeroText({
	Size = UDim2.new(1, -190, 0, 16),
	Position = UDim2.fromOffset(18, 82),
	Text = "No avatar  \u{D7}  FriendlyFolder",
	TextSize = 13,
	TextColor3 = Color3.fromRGB(214, 218, 232),
})

local HeroNote = HeroText({
	Size = UDim2.new(1, -190, 0, 16),
	Position = UDim2.fromOffset(18, 100),
	Text = "Ready \u{2014} type a username and press Apply",
	Font = Enum.Font.GothamMedium,
	TextSize = 13,
	TextColor3 = Theme.Warn,
})

Hero.Folder = HeroText({
	Size = UDim2.new(1, -190, 0, 22),
	Position = UDim2.fromOffset(18, 118),
	Text = "FriendlyFolder",
	Font = Enum.Font.GothamBold,
	TextSize = 20,
	TextColor3 = Color3.new(1, 1, 1),
})

Hero.Sub = HeroText({
	Size = UDim2.new(1, -190, 0, 14),
	Position = UDim2.fromOffset(18, 137),
	Text = "",
	TextSize = 12,
	TextColor3 = Color3.fromRGB(214, 218, 232),
})

-- portrait + caption on the right
local Thumb
do
	local Ring = Create("Frame", {
		Size = UDim2.fromOffset(88, 88),
		Position = UDim2.new(1, -134, 0, 14),
		BackgroundColor3 = Theme.Background,
		Parent = PreviewCard,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		Create("UIStroke", { Color = Color3.fromRGB(255, 232, 170), Thickness = 3 }),
	})

	Thumb = Create("ImageLabel", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Image = "",
		ScaleType = Enum.ScaleType.Crop,
		Parent = Ring,
	}, { Create("UICorner", { CornerRadius = UDim.new(1, 0) }) })

	Create("TextLabel", {
		Size = UDim2.fromOffset(26, 26),
		Position = UDim2.new(1, -22, 1, -24),
		BackgroundColor3 = Theme.Accent1,
		Text = "\u{1F384}",
		TextSize = 14,
		TextColor3 = Color3.new(1, 1, 1),
		ZIndex = 3,
		Parent = Ring,
	}, {
		Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		Create("UIStroke", { Color = Theme.Background, Thickness = 2 }),
	})
end

local PreviewName = Create("TextLabel", {
	Size = UDim2.fromOffset(150, 20),
	Position = UDim2.new(1, -165, 0, 108),
	BackgroundTransparency = 1,
	Text = "No avatar applied",
	Font = Enum.Font.GothamBold,
	TextSize = 16,
	TextTruncate = Enum.TextTruncate.AtEnd,
	TextColor3 = Color3.new(1, 1, 1),
	Parent = PreviewCard,
})

local PreviewId = Create("TextLabel", {
	Size = UDim2.fromOffset(150, 16),
	Position = UDim2.new(1, -165, 0, 128),
	BackgroundTransparency = 1,
	Text = "Enter a username below",
	Font = Enum.Font.Gotham,
	TextSize = 12,
	TextTruncate = Enum.TextTruncate.AtEnd,
	TextColor3 = Color3.fromRGB(200, 205, 222),
	Parent = PreviewCard,
})

-- Big action button: dark ring, gold ring, gold gradient fill (as in the reference)
local ApplyButton = Create("TextButton", {
	Name = "ApplyButton",
	Size = UDim2.new(1, -24, 0, 66),
	Position = UDim2.fromOffset(12, 166),
	BackgroundColor3 = Color3.fromRGB(8, 8, 12),
	Text = "",
	AutoButtonColor = false,
	Parent = Body,
}, {
	Corner(20),
	Create("UIScale", { Name = "PressScale" }),
	Create("UIStroke", {
		Color = Theme.Gold,
		Thickness = 3,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	}),
})

local ApplyInner = Create("Frame", {
	Size = UDim2.new(1, -10, 1, -10),
	Position = UDim2.fromOffset(5, 5),
	BackgroundColor3 = Color3.new(1, 1, 1),
	ClipsDescendants = true,
	Parent = ApplyButton,
}, {
	Corner(15),
	Create("UIGradient", { Color = ColorSequence.new(Theme.Gold, Theme.GoldDeep), Rotation = 0 }),
})
Create("Frame", {
	Size = UDim2.fromOffset(42, 42),
	Position = UDim2.fromOffset(12, 8),
	BackgroundColor3 = Color3.fromRGB(176, 118, 22),
	Parent = ApplyInner,
}, {
	Create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	Create("UIStroke", { Color = Color3.fromRGB(255, 240, 200), Thickness = 2 }),
	Create("TextLabel", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "GO",
		Font = Enum.Font.GothamBlack,
		TextSize = 15,
		TextColor3 = Color3.fromRGB(58, 28, 6),
	}),
})

local ApplyTitle = Create("TextLabel", {
	Size = UDim2.new(1, -230, 0, 24),
	Position = UDim2.fromOffset(68, 7),
	BackgroundTransparency = 1,
	Text = "APPLY AVATAR",
	Font = Enum.Font.GothamBlack,
	TextSize = 18,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = Color3.fromRGB(58, 28, 6),
	Parent = ApplyInner,
})

local ApplySub = Create("TextLabel", {
	Size = UDim2.new(1, -230, 0, 16),
	Position = UDim2.fromOffset(68, 31),
	BackgroundTransparency = 1,
	Text = "Type a username below",
	Font = Enum.Font.Gotham,
	TextSize = 12,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextTruncate = Enum.TextTruncate.AtEnd,
	TextColor3 = Color3.fromRGB(96, 56, 14),
	Parent = ApplyInner,
})

local ApplyPill = Create("Frame", {
	Size = UDim2.fromOffset(150, 32),
	Position = UDim2.new(1, -164, 0.5, -16),
	BackgroundColor3 = Color3.fromRGB(122, 70, 20),
	Parent = ApplyInner,
}, { Create("UICorner", { CornerRadius = UDim.new(1, 0) }) })

local ApplyPillLabel = Create("TextLabel", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Text = "PRESS TO APPLY",
	Font = Enum.Font.GothamBold,
	TextSize = 12,
	TextColor3 = Color3.fromRGB(255, 214, 120),
	Parent = ApplyPill,
})

do
	local Scale = ApplyButton.PressScale
	local InnerGradient = ApplyInner:FindFirstChildOfClass("UIGradient")
	local PillAnimClock = 0
	Track(RunService.Heartbeat:Connect(function(Delta)
		if not Main.Visible then return end
		PillAnimClock += Delta
		if PillAnimClock < 1 / 15 then return end
		PillAnimClock = 0
		InnerGradient.Offset = Vector2.new(math.sin(os.clock() * 1.6) * 0.3, 0)
	end))
	ApplyButton.MouseEnter:Connect(function()
		Tween(ApplyPill, 0.15, { BackgroundColor3 = Color3.fromRGB(150, 88, 24) })
	end)
	ApplyButton.MouseLeave:Connect(function()
		Tween(ApplyPill, 0.15, { BackgroundColor3 = Color3.fromRGB(122, 70, 20) })
		Tween(Scale, 0.15, { Scale = 1 })
	end)
	ApplyButton.MouseButton1Down:Connect(function()
		Tween(Scale, 0.08, { Scale = 0.98 })
	end)
	ApplyButton.MouseButton1Up:Connect(function()
		Tween(Scale, 0.12, { Scale = 1 }, Enum.EasingStyle.Back)
	end)
	ApplyButton.MouseButton1Click:Connect(function()
		local Ripple = Create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(0, 0),
			BackgroundColor3 = Color3.new(1, 1, 1),
			BackgroundTransparency = 0.45,
			Parent = ApplyInner,
		}, { Create("UICorner", { CornerRadius = UDim.new(1, 0) }) })
		Tween(Ripple, 0.5, { Size = UDim2.fromOffset(640, 640), BackgroundTransparency = 1 })
		task.delay(0.55, function()
			Ripple:Destroy()
		end)
	end)
end

-- Status row (accent bar, icon tile, title + tag, message, time top-right)
local StatusRow = Create("Frame", {
	Name = "StatusRow",
	Size = UDim2.new(1, -24, 0, 54),
	Position = UDim2.fromOffset(12, 238),
	BackgroundColor3 = Theme.Card,
	ClipsDescendants = true,
	Parent = Body,
}, { Corner(12) })

local StatusBar = Create("Frame", {
	Size = UDim2.new(0, 4, 1, 0),
	BackgroundColor3 = Theme.Accent1,
	BorderSizePixel = 0,
	Parent = StatusRow,
})

Create("Frame", {
	Size = UDim2.fromOffset(34, 34),
	Position = UDim2.fromOffset(16, 10),
	BackgroundColor3 = Theme.Background,
	Parent = StatusRow,
}, {
	Corner(9),
	Create("UIStroke", { Color = Theme.Pine, Thickness = 1.5, Transparency = 0.2 }),
	Create("TextLabel", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "\u{2744}",
		TextSize = 17,
		TextColor3 = Theme.Ice,
	}),
})

Create("TextLabel", {
	Size = UDim2.fromOffset(60, 16),
	Position = UDim2.fromOffset(62, 8),
	BackgroundTransparency = 1,
	Text = "AVATAR",
	Font = Enum.Font.GothamBold,
	TextSize = 12,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = Theme.SubText,
	Parent = StatusRow,
})

local StatusChip = Create("Frame", {
	Size = UDim2.fromOffset(92, 18),
	Position = UDim2.fromOffset(116, 7),
	BackgroundColor3 = Theme.Background,
	Parent = StatusRow,
}, { Corner(9) })

local StatusDot = Create("Frame", {
	Size = UDim2.fromOffset(6, 6),
	Position = UDim2.fromOffset(8, 6),
	BackgroundColor3 = Theme.SubText,
	Parent = StatusChip,
}, { Corner(3) })

local StatusLabel = Create("TextLabel", {
	Size = UDim2.new(1, -22, 1, 0),
	Position = UDim2.fromOffset(19, 0),
	BackgroundTransparency = 1,
	Text = "Idle",
	Font = Enum.Font.GothamBold,
	TextSize = 10,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = Theme.Text,
	Parent = StatusChip,
})

local ActivityLabel = Create("TextLabel", {
	Size = UDim2.new(1, -170, 0, 20),
	Position = UDim2.fromOffset(62, 27),
	BackgroundTransparency = 1,
	Text = "Idle \u{2014} enter a username and press Apply",
	Font = Enum.Font.GothamMedium,
	TextSize = 15,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextTruncate = Enum.TextTruncate.AtEnd,
	TextColor3 = Theme.Text,
	Parent = StatusRow,
})

local TimeLabel = Create("TextLabel", {
	Size = UDim2.fromOffset(80, 16),
	Position = UDim2.new(1, -94, 0, 9),
	BackgroundTransparency = 1,
	Text = os.date("%H:%M:%S"),
	Font = Enum.Font.Gotham,
	TextSize = 12,
	TextXAlignment = Enum.TextXAlignment.Right,
	TextColor3 = Theme.Muted,
	Parent = StatusRow,
})

local function StampTime()
	TimeLabel.Text = os.date("%H:%M:%S")
end

local StatusMessages = {
	Idle = "Ready \u{2014} type a username and press Apply",
	Loading = "Loading avatar\u{2026}",
	Applied = "Applied \u{2014} NPCs are wearing it",
	Restored = "Originals restored",
	["Not found"] = "User not found \u{2014} check the name",
	["Load failed"] = "Couldn't load that avatar",
}

local function SetStatus(Text, Color)
	StatusLabel.Text = Text
	HeroNote.Text = StatusMessages[Text] or Text
	HeroNote.TextColor3 = Color or Theme.Warn
	Tween(StatusDot, 0.25, { BackgroundColor3 = Color or Theme.SubText })
	Tween(StatusBar, 0.25, { BackgroundColor3 = Color or Theme.Accent1 })
	StampTime()
end

-- Username input
local InputFrame = Create("Frame", {
	Size = UDim2.new(1, -354, 0, 40),
	Position = UDim2.fromOffset(12, 322),
	BackgroundColor3 = Theme.Card,
	Parent = Body,
}, { Corner(10) })

InputFrame:FindFirstChildOfClass("UIStroke"):Destroy()
local InputStroke = Create("UIStroke", {
	Color = Theme.Accent1,
	Thickness = 1.5,
	Transparency = 0.8,
	Parent = InputFrame,
})

local UsernameBox = Create("TextBox", {
	Size = UDim2.new(1, -24, 1, 0),
	Position = UDim2.fromOffset(12, 0),
	BackgroundTransparency = 1,
	Text = "",
	PlaceholderText = "Roblox username or user ID",
	PlaceholderColor3 = Theme.Muted,
	ClearTextOnFocus = false,
	Font = Enum.Font.GothamMedium,
	TextSize = 14,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = Theme.Text,
	Parent = InputFrame,
})

Track(UsernameBox.Focused:Connect(function()
	Tween(InputStroke, 0.2, { Transparency = 0 })
end))
Track(UsernameBox.FocusLost:Connect(function()
	Tween(InputStroke, 0.2, { Transparency = 0.8 })
end))

-- Buttons
local function MakeButton(Parent, Text, Position, Size, Primary)
	local Button = Create("TextButton", {
		Size = Size,
		Position = Position,
		BackgroundColor3 = Primary and Color3.new(1, 1, 1) or Theme.Card,
		Text = Text,
		Font = Enum.Font.GothamBold,
		TextSize = Primary and 14 or 12,
		TextColor3 = Theme.Text,
		AutoButtonColor = false,
		Parent = Parent,
	}, {
		Corner(10),
		Create("UIScale", { Name = "PressScale" }),
	})

	local Stroke = Create("UIStroke", {
		Color = Primary and Color3.new(1, 1, 1) or Theme.Accent1,
		Thickness = 1.5,
		Transparency = Primary and 1 or 0.85,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = Button,
	})

	if Primary then
		AccentGradient(0).Parent = Button
		Stroke.Color = Theme.Ice
	end

	Button.ClipsDescendants = true
	Button.MouseButton1Click:Connect(function()
		local Ripple = Create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(0, 0),
			BackgroundColor3 = Theme.Ice,
			BackgroundTransparency = 0.5,
			Parent = Button,
		}, { Create("UICorner", { CornerRadius = UDim.new(1, 0) }) })
		Tween(Ripple, 0.45, { Size = UDim2.fromOffset(420, 420), BackgroundTransparency = 1 })
		task.delay(0.5, function()
			Ripple:Destroy()
		end)
	end)

	local Scale = Button.PressScale

	Button.MouseEnter:Connect(function()
		Tween(Stroke, 0.15, { Transparency = Primary and 0.55 or 0.3 })
		if not Primary then
			Tween(Button, 0.15, { BackgroundColor3 = Theme.CardHover })
		end
	end)
	Button.MouseLeave:Connect(function()
		Tween(Stroke, 0.15, { Transparency = Primary and 1 or 0.85 })
		Tween(Scale, 0.15, { Scale = 1 })
		if not Primary then
			Tween(Button, 0.15, { BackgroundColor3 = Theme.Card })
		end
	end)
	Button.MouseButton1Down:Connect(function()
		Tween(Scale, 0.08, { Scale = 0.96 })
	end)
	Button.MouseButton1Up:Connect(function()
		Tween(Scale, 0.12, { Scale = 1 }, Enum.EasingStyle.Back)
	end)

	return Button
end

local MyAvatarButton = MakeButton(Body, "\u{1F464}  My Avatar", UDim2.new(1, -330, 0, 322), UDim2.fromOffset(150, 40), false)
local RestoreButton = MakeButton(Body, "\u{21BA}  Restore Originals", UDim2.new(1, -174, 0, 322), UDim2.fromOffset(162, 40), false)

-- Recent chips
Create("TextLabel", {
	Size = UDim2.new(1, -24, 0, 14),
	Position = UDim2.fromOffset(14, 372),
	BackgroundTransparency = 1,
	Text = "RECENT",
	Font = Enum.Font.GothamBold,
	TextSize = 10,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = Theme.SubText,
	Parent = Body,
})

local ChipRow = Create("Frame", {
	Size = UDim2.new(1, -24, 0, 28),
	Position = UDim2.fromOffset(12, 388),
	BackgroundTransparency = 1,
	Parent = Body,
}, {
	Create("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		Padding = UDim.new(0, 6),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}),
})

local EmptyHistory = Create("TextLabel", {
	Size = UDim2.new(1, 0, 1, 0),
	BackgroundTransparency = 1,
	Text = "Nothing yet \u{2014} apply someone!",
	Font = Enum.Font.Gotham,
	TextSize = 12,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = Theme.Muted,
	Parent = ChipRow,
})

-- Toggles
local function MakeToggle(Text, Y, Default, Callback, ParentFrame, Side)
	local Row = Create("Frame", {
		Size = Side and UDim2.new(0.5, -17, 0, 34) or UDim2.new(1, -24, 0, 34),
		Position = Side == "R" and UDim2.new(0.5, 5, 0, Y) or UDim2.fromOffset(12, Y),
		BackgroundColor3 = Theme.Card,
		Parent = ParentFrame or Body,
	}, { Corner(10) })

	Create("TextLabel", {
		Size = UDim2.new(1, -70, 1, 0),
		Position = UDim2.fromOffset(12, 0),
		BackgroundTransparency = 1,
		Text = Text,
		Font = Enum.Font.GothamMedium,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextColor3 = Theme.Text,
		Parent = Row,
	})

	local Switch = Create("TextButton", {
		Size = UDim2.fromOffset(42, 20),
		Position = UDim2.new(1, -54, 0.5, -10),
		BackgroundColor3 = Theme.Background,
		Text = "",
		AutoButtonColor = false,		Parent = Row,
	}, { Corner(10) })

	local Knob = Create("Frame", {
		Size = UDim2.fromOffset(14, 14),
		Position = UDim2.fromOffset(3, 3),
		BackgroundColor3 = Theme.SubText,
		Parent = Switch,
	}, { Corner(7) })

	local Value = Default

	local function Render(Animate)
		local KnobPos = Value and UDim2.fromOffset(25, 3) or UDim2.fromOffset(3, 3)
		local SwitchColor = Value and Theme.Pine or Theme.Background
		local KnobColor = Value and Color3.new(1, 1, 1) or Theme.SubText

		if Animate then
			Tween(Knob, 0.2, { Position = KnobPos, BackgroundColor3 = KnobColor }, Enum.EasingStyle.Back)
			Tween(Switch, 0.2, { BackgroundColor3 = SwitchColor })
		else
			Knob.Position = KnobPos
			Knob.BackgroundColor3 = KnobColor
			Switch.BackgroundColor3 = SwitchColor
		end
	end

	Render(false)

	Switch.MouseButton1Click:Connect(function()
		Value = not Value
		Render(true)
		Callback(Value)
	end)

	return Row
end

-- Footer
local FooterLabel = Create("TextLabel", {
	Size = UDim2.new(1, -24, 0, 14),
	Position = UDim2.new(0, 12, 1, -22),
	BackgroundTransparency = 1,
	Text = "",
	Font = Enum.Font.Gotham,
	TextSize = 10,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = Theme.Muted,
	Parent = Body,
})

local function UpdateFooter()
	local Total = CountNPCs()
	local Festive = State.GetTheme and State.GetTheme() == "Christmas"
	FooterLabel.Text = "V7  \u{2022}  " .. (Festive == false and "Frosted edition" or "Christmas edition  \u{2744}") .. "  \u{2022}  by Gerald Broflovski"
	Hero.Count.Text = "x" .. (State.Current and Total or 0)
	Hero.Sub.Text = string.format("%d NPC(s)  \u{B7}  %s to hide/show", Total, Config.ToggleKey.Name)
end

-- Toast notifications
local Toast = Create("Frame", {
	Size = UDim2.new(1, -40, 0, 34),
	Position = UDim2.new(0, 20, 1, 50),
	BackgroundColor3 = Theme.Card,
	ZIndex = 10,
	Parent = Main,
}, {
	Corner(10),
	Create("UIStroke", { Color = Theme.Accent1, Thickness = 1.5, Transparency = 0.4 }),
})

local ToastLabel = Create("TextLabel", {
	Size = UDim2.new(1, -16, 1, 0),
	Position = UDim2.fromOffset(8, 0),
	BackgroundTransparency = 1,
	Text = "",
	Font = Enum.Font.GothamMedium,
	TextSize = 12,
	TextColor3 = Theme.Text,
	ZIndex = 11,
	TextTruncate = Enum.TextTruncate.AtEnd,
	Parent = Toast,
})

local ToastId = 0
local ToastTween
-- Toast slide positions (offset from the bottom of Main): shown = -78, hidden = 50.
local function ShowToast(Text, Color, Duration)
	local Message = tostring(Text or "")
	if not Message:find("%S") then return end -- never show a blank toast
	ToastId += 1
	local MyId = ToastId
	local Hold = math.clamp((tonumber(Duration) or 2.6) * (State.ToastDurationMult or 1), 0.5, 60)
	-- V6 notification customizer: position (bottom/top) and style (solid/accent/minimal).
	local ShownPos, HiddenPos
	if State.ToastTop then
		ShownPos, HiddenPos = UDim2.new(0, 20, 0, TITLE_H + 8), UDim2.new(0, 20, 0, -50)
	else
		ShownPos, HiddenPos = UDim2.new(0, 20, 1, -78), UDim2.new(0, 20, 1, 50)
	end
	-- Cancel the previous slide first so its half-finished position can be read.
	if ToastTween then ToastTween:Cancel() end
	local AlreadyShown = Toast.Position.Y.Scale == ShownPos.Y.Scale and math.abs(Toast.Position.Y.Offset - ShownPos.Y.Offset) <= 8
	ToastLabel.Text = Message
	ToastLabel.TextColor3 = Color or Theme.Text
	StampTime()
	local ToastStroke = Toast:FindFirstChildOfClass("UIStroke")
	local Style = State.ToastStyle or "Solid"
	Toast.BackgroundColor3 = Style == "Accent" and Theme.Accent2 or Theme.Card
	Toast.BackgroundTransparency = Style == "Minimal" and 0.4 or 0
	if ToastStroke then
		ToastStroke.Thickness = Style == "Accent" and 2.5 or 1.5
		Tween(ToastStroke, 0.2, { Color = Color or Theme.Accent1, Transparency = Style == "Minimal" and 0.8 or (Style == "Accent" and 0 or 0.4) })
	end
	if State.PlayUISound then State.PlayUISound("Notify") end
	-- Entrance: start off-screen and slide in. (It used to be placed at the visible
	-- position first, so the tween had nothing to animate.) A toast already on screen is kept.
	if not AlreadyShown then
		Toast.Position = HiddenPos
	end
	ToastTween = Tween(Toast, 0.28, { Position = ShownPos }, Enum.EasingStyle.Quint)
	task.delay(Hold, function()
		-- Only the newest toast may hide the bar; older timers are ignored.
		if MyId == ToastId and Toast.Parent then
			if ToastTween then ToastTween:Cancel() end
			ToastTween = Tween(Toast, 0.28, { Position = HiddenPos }, Enum.EasingStyle.Quint)
			task.delay(0.3, function()
				if MyId == ToastId and ToastLabel.Parent then ToastLabel.Text = "" end
			end)
		end
	end)
end

--------------------------------------------------------------------
-- GUI ACTIONS
--------------------------------------------------------------------
local SetBusy
local RebuildSaved, UpdateStar, RebuildPresets, RebuildFaces, UpdateSwatches

local function UpdatePreview(UserId, Name)
	PreviewName.Text = "@" .. Name
	PreviewId.Text = "UserId: " .. tostring(UserId)
	ApplySub.Text = string.format("@%s  \u{B7}  %d NPC(s)", Name, CountNPCs())
	Hero.Line.Text = string.format("@%s  \u{D7}  FriendlyFolder", Name)

	task.spawn(function()
		local Ok, Image = pcall(Players.GetUserThumbnailAsync, Players, UserId,
			Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
		if Ok and Image and Thumb.Parent then
			Thumb.Image = Image
		end
	end)
end

local RebuildHistory

local function AddHistory(Name)
	for Index, Existing in ipairs(State.History) do
		if Existing:lower() == Name:lower() then
			table.remove(State.History, Index)
			break
		end
	end
	table.insert(State.History, 1, Name)
	while #State.History > Config.MaxHistory do
		table.remove(State.History)
	end
	RebuildHistory()
end

local RunApply

function RebuildHistory()
	for _, Child in ipairs(ChipRow:GetChildren()) do
		if Child:IsA("TextButton") then
			Child:Destroy()
		end
	end

	EmptyHistory.Visible = #State.History == 0

	for Index, Name in ipairs(State.History) do
		local Chip = Create("TextButton", {
			Size = UDim2.fromOffset(math.clamp(#Name * 7 + 20, 50, 110), 28),
			BackgroundColor3 = Theme.Card,
			Text = Name,
			Font = Enum.Font.GothamMedium,
			TextSize = 11,
			TextColor3 = Theme.Text,
			TextTruncate = Enum.TextTruncate.AtEnd,
			AutoButtonColor = false,
			LayoutOrder = Index,
			Parent = ChipRow,
		}, {
			Corner(14),
			Create("UIStroke", { Color = Theme.Accent2, Thickness = 1, Transparency = 0.6 }),
		})

		Chip.MouseEnter:Connect(function()
			Tween(Chip, 0.15, { BackgroundColor3 = Theme.CardHover })
		end)
		Chip.MouseLeave:Connect(function()
			Tween(Chip, 0.15, { BackgroundColor3 = Theme.Card })
		end)
		Chip.MouseButton1Click:Connect(function()
			UsernameBox.Text = Name
			RunApply(Name)
		end)
	end
end

function SetBusy(Busy)
	State.Busy = Busy
	ApplyTitle.Text = Busy and "WORKING..." or "APPLY AVATAR"
	ApplyPillLabel.Text = Busy and "PLEASE WAIT" or "PRESS TO APPLY"
	if Busy then
		SetStatus("Loading", Theme.Warn)
	end
end

function RunApply(Query, KnownUserId, KnownName, WaitForCompletion)
	if State.Busy then
		return
	end

	SetBusy(true)

	task.spawn(function()
		-- Guard the whole async job so State.Busy can never get stuck after an unexpected error.
		local Done, JobErr = xpcall(function()
			local UserId, Name, Err = KnownUserId, KnownName, nil
			if not UserId then
				UserId, Name, Err = ResolveUser(Query)
			end

			if not UserId then
				SetBusy(false)
				SetStatus("Not found", Theme.Bad)
				ShowToast("\u{2716}  " .. (Err or "Lookup failed"), Theme.Bad)
				return
			end

			local Model = LoadAppearance(UserId)
			if not Model then
				SetBusy(false)
				SetStatus("Load failed", Theme.Bad)
				ShowToast("\u{2716}  Couldn't load that avatar", Theme.Bad)
				return
			end

			local PreviousCurrent = State.Current
			State.Current = { UserId = UserId, Name = Name, Model = Model }

			local Count = ApplyToAll()
			State.PushUndo("avatar @" .. tostring(Name), function()
				if PreviousCurrent then
					State.Current = PreviousCurrent
					ApplyToAll()
				else
					State.Current = nil
					for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
						if State.IsTarget(NPC) then pcall(RestoreNPC, NPC) end
					end
				end
				UpdateFooter()
			end)

			UpdatePreview(UserId, Name)
			AddHistory(Name)
			UpdateFooter()
			UpdateStar()
			RebuildSaved()
			RebuildPresets()
			RebuildUserPresets()

			SetBusy(false)
			SetStatus("Applied", Theme.Good)
			ShowToast(string.format("\u{2714}  @%s applied to %d NPC(s)", Name, Count), Theme.Good)
		end, function(E) return SafeTraceback(tostring(E), 2) end)
		if not Done then
			warn("[Frosted NPC Avatar Changer] Apply job failed:\n" .. tostring(JobErr))
			SetBusy(false)
			SetStatus("Error", Theme.Bad)
			ShowToast("\u{2716}  Apply failed (see output)", Theme.Bad)
		end
	end)

	if WaitForCompletion then
		local Started = os.clock()
		while State.Busy and os.clock() - Started < 120 do
			task.wait(0.05)
		end
		if State.Busy then
			warn("[Frosted NPC Avatar Changer] Startup avatar apply exceeded the 120-second wait limit.")
		end
	end
end

Track(ApplyButton.MouseButton1Click:Connect(function()
	RunApply(UsernameBox.Text)
end))

Track(UsernameBox.FocusLost:Connect(function(EnterPressed)
	if EnterPressed then
		RunApply(UsernameBox.Text)
	end
end))

Track(MyAvatarButton.MouseButton1Click:Connect(function()
	UsernameBox.Text = LocalPlayer.Name
	RunApply(LocalPlayer.Name, LocalPlayer.UserId, LocalPlayer.Name)
end))

Track(RestoreButton.MouseButton1Click:Connect(function()
	if State.Busy then
		return
	end

	local Count = RestoreAll()
	State.Current = nil
	Hero.Line.Text = "No avatar  \u{D7}  FriendlyFolder"
	UpdateFooter()
	State.Skin = nil
	State.FaceTexture = nil
	State.FaceId = nil
	RebuildFaces()
	UpdateSwatches()

	PreviewName.Text = "No avatar applied"
	PreviewId.Text = "Originals restored"
	ApplySub.Text = "Type a username below"
	Thumb.Image = ""
	SetStatus("Restored", Theme.Accent2)
	UpdateStar()
	RebuildSaved()
	RebuildPresets()
	RebuildUserPresets()
	ShowToast(string.format("\u{21BA}  Restored %d NPC(s)", Count), Theme.Accent2)
end))

MakeToggle("Auto-apply to new NPCs", 424, State.AutoApply, function(Value)
	State.AutoApply = Value
	ShowToast(Value and "Auto-apply enabled" or "Auto-apply disabled")
end, nil, "L")

MakeToggle("Girl torso mesh (R6 only)", 424, State.GirlTorso, function(Value)
	State.GirlTorso = Value
	if State.Current then
		ApplyToAll()
	end
	ShowToast(Value and "Girl torso mesh on" or "Girl torso mesh off")
end, nil, "R")

--------------------------------------------------------------------
-- SAVED AVATARS UI
--------------------------------------------------------------------
-- Star button on the preview card (quick save / unsave)
local StarButton = Create("TextButton", {
	Size = UDim2.fromOffset(30, 30),
	Position = UDim2.new(1, -40, 0, 14),
	BackgroundColor3 = Theme.Background,
	BackgroundTransparency = 0.25,
	ZIndex = 4,
	Text = "\u{2606}",
	Font = Enum.Font.GothamBold,
	TextSize = 20,
	TextColor3 = Theme.SubText,
	AutoButtonColor = false,
	Parent = PreviewCard,
}, { Corner(10) })

Track(StarButton.MouseEnter:Connect(function()
	Tween(StarButton, 0.15, { BackgroundColor3 = Theme.CardHover })
end))
Track(StarButton.MouseLeave:Connect(function()
	Tween(StarButton, 0.15, { BackgroundColor3 = Theme.Background })
end))

function UpdateStar()
	local Index = State.Current and FindSaved(State.Current.UserId)
	local IsSaved = Index ~= nil and Index ~= false
	StarButton.Text = IsSaved and "\u{2605}" or "\u{2606}"
	Tween(StarButton, 0.2, { TextColor3 = IsSaved and Theme.Warn or Theme.SubText })
end

-- Header
local SavedCount = Create("TextLabel", {
	Size = UDim2.new(1, -170, 0, 14),
	Position = UDim2.fromOffset(14, 14),
	BackgroundTransparency = 1,
	Text = "SAVED AVATARS  (0)",
	Font = Enum.Font.GothamBold,
	TextSize = 10,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = Theme.SubText,
	Parent = SavedPage,
})

local SaveCurrentButton = MakeButton(
	SavedPage, "\u{2605}  Save Current",
	UDim2.new(1, -142, 0, 6), UDim2.fromOffset(130, 30), true
)
SaveCurrentButton.TextSize = 12

-- List
local SavedList = Create("ScrollingFrame", {
	Size = UDim2.new(1, -24, 1, -90),
	Position = UDim2.fromOffset(12, 44),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 3,
	ScrollBarImageColor3 = Theme.Accent1,
	CanvasSize = UDim2.new(),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	Parent = SavedPage,
}, {
	Create("UIListLayout", {
		Padding = UDim.new(0, 6),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}),
})

local SavedEmpty = Create("TextLabel", {
	Size = UDim2.new(1, -40, 0, 70),
	Position = UDim2.fromOffset(20, 110),
	BackgroundTransparency = 1,
	Text = "No saved avatars yet\nApply someone, then tap \u{2605} or \u{201C}Save Current\u{201D}",
	Font = Enum.Font.Gotham,
	TextSize = 12,
	TextWrapped = true,
	TextColor3 = Theme.Muted,
	Parent = SavedPage,
})

local ClearButton = MakeButton(
	SavedPage, "\u{1F5D1}  Clear All",
	UDim2.new(0, 12, 1, -40), UDim2.new(1, -24, 0, 32), false
)

local ThumbCache = {}
local function LoadThumb(Image, UserId)
	if ThumbCache[UserId] then
		Image.Image = ThumbCache[UserId]
		return
	end
	task.spawn(function()
		local Ok, Result = pcall(Players.GetUserThumbnailAsync, Players, UserId,
			Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
		if Ok and Result then
			ThumbCache[UserId] = Result
			if Image.Parent then
				Image.Image = Result
			end
		end
	end)
end

function RebuildSaved()
	for _, Child in ipairs(SavedList:GetChildren()) do
		if Child:IsA("Frame") then
			Child:Destroy()
		end
	end

	SavedCount.Text = string.format("SAVED AVATARS  (%d)", #SavedAvatars)
	SavedEmpty.Visible = #SavedAvatars == 0

	for Index, Entry in ipairs(SavedAvatars) do
		local Active = State.Current ~= nil and State.Current.UserId == Entry.UserId

		local Row = Create("Frame", {
			Size = UDim2.new(1, -6, 0, 56),
			BackgroundColor3 = Theme.Card,
			LayoutOrder = Index,
			Parent = SavedList,
		}, {
			Corner(10),
			Create("UIStroke", {
				Color = Theme.Accent1,
				Thickness = 1.5,
				Transparency = Active and 0.1 or 1,
			}),
		})

		local Img = Create("ImageLabel", {
			Size = UDim2.fromOffset(40, 40),
			Position = UDim2.fromOffset(8, 8),
			BackgroundColor3 = Theme.Background,
			ScaleType = Enum.ScaleType.Crop,
			Parent = Row,
		}, { Corner(8) })
		LoadThumb(Img, Entry.UserId)

		Create("TextLabel", {
			Size = UDim2.new(1, -182, 0, 18),
			Position = UDim2.fromOffset(58, 10),
			BackgroundTransparency = 1,
			Text = "@" .. Entry.Name,
			Font = Enum.Font.GothamBold,
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			TextColor3 = Theme.Text,
			Parent = Row,
		})

		Create("TextLabel", {
			Size = UDim2.new(1, -182, 0, 14),
			Position = UDim2.fromOffset(58, 30),
			BackgroundTransparency = 1,
			Text = Active and "\u{25CF} Currently applied" or ("ID " .. tostring(Entry.UserId)),
			Font = Enum.Font.Gotham,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = Active and Theme.Good or Theme.SubText,
			Parent = Row,
		})

		local ApplySavedButton = MakeButton(
			Row, "Apply",
			UDim2.new(1, -112, 0.5, -14), UDim2.fromOffset(60, 28), false
		)
		local DeleteButton = MakeButton(
			Row, "\u{2715}",
			UDim2.new(1, -46, 0.5, -14), UDim2.fromOffset(36, 28), false
		)
		DeleteButton.TextColor3 = Theme.Bad

		ApplySavedButton.MouseButton1Click:Connect(function()
			UsernameBox.Text = Entry.Name
			RunApply(nil, Entry.UserId, Entry.Name)
		end)

		DeleteButton.MouseButton1Click:Connect(function()
			local Found = FindSaved(Entry.UserId)
			if Found then
				table.remove(SavedAvatars, Found)
			end
			PersistSaved()
			UpdateStar()
			RebuildSaved()
			ShowToast("\u{2716}  Removed @" .. Entry.Name, Theme.Bad)
		end)
	end
end

local function SaveCurrent(AllowRemove)
	if not State.Current then
		ShowToast("\u{2716}  Apply an avatar first", Theme.Bad)
		return
	end

	local Current = State.Current
	local Index = FindSaved(Current.UserId)
	local Suffix = CanPersist and "" or "  (this session only)"

	if Index then
		if AllowRemove then
			table.remove(SavedAvatars, Index)
			PersistSaved()
			ShowToast("\u{2606}  Unsaved @" .. Current.Name, Theme.SubText)
		else
			ShowToast("\u{2605}  @" .. Current.Name .. " is already saved", Theme.Warn)
		end
	else
		table.insert(SavedAvatars, 1, {
			UserId = Current.UserId,
			Name = Current.Name,
			SavedAt = os.time(),
		})
		PersistSaved()
		ShowToast("\u{2605}  Saved @" .. Current.Name .. Suffix, Theme.Warn)
	end

	UpdateStar()
	RebuildSaved()
end

Track(StarButton.MouseButton1Click:Connect(function()
	SaveCurrent(true)
end))

Track(SaveCurrentButton.MouseButton1Click:Connect(function()
	SaveCurrent(false)
end))

-- Clear all (two-click confirm)
local ClearArmed = false
Track(ClearButton.MouseButton1Click:Connect(function()
	if #SavedAvatars == 0 then
		ShowToast("Nothing to clear")
		return
	end

	if not ClearArmed then
		ClearArmed = true
		ClearButton.Text = "\u{26A0}  Click again to confirm"
		task.delay(2.5, function()
			if ClearArmed and ClearButton.Parent then
				ClearArmed = false
				ClearButton.Text = "\u{1F5D1}  Clear All"
			end
		end)
		return
	end

	ClearArmed = false
	ClearButton.Text = "\u{1F5D1}  Clear All"
	table.clear(SavedAvatars)
	PersistSaved()
	UpdateStar()
	RebuildSaved()
	ShowToast("\u{1F5D1}  Cleared all saved avatars", Theme.Bad)
end))

RebuildSaved()
UpdateStar()

if not CanPersist then
	warn("[NPC Avatar Changer] writefile/readfile not available - saved avatars last for this session only.")
end

--------------------------------------------------------------------
-- PRESETS UI
--------------------------------------------------------------------
local SoundBox
local PresetNames = {}
local PresetLabels = {
	[137918450876923] = "Non-binary",
	[83272436408100] = "Male",
	[86083087737884] = "Woman",
}

Create("TextLabel", {
	Size = UDim2.new(1, -24, 0, 14),
	Position = UDim2.fromOffset(14, 14),
	BackgroundTransparency = 1,
	Text = "DAMAGED SOUND PRESETS  \u{2014}  one tap to set the hit sound",
	Font = Enum.Font.GothamBold,
	TextSize = 10,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = Theme.SubText,
	Parent = PresetsPage,
})

local PresetList = Create("Frame", {
	Size = UDim2.new(1, -24, 1, -50),
	Position = UDim2.fromOffset(12, 38),
	BackgroundTransparency = 1,
	Parent = PresetsPage,
}, {
	Create("UIListLayout", {
		Padding = UDim.new(0, 8),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}),
})

function RebuildPresets()
	for _, Child in ipairs(PresetList:GetChildren()) do
		if Child:IsA("Frame") then
			Child:Destroy()
		end
	end

	for Index, UserId in ipairs(Config.Presets) do
		local Name = PresetNames[UserId]
		local Active = State.Current ~= nil and State.Current.UserId == UserId

		local Row = Create("Frame", {
			Size = UDim2.new(1, 0, 0, 96),
			BackgroundColor3 = Theme.Card,
			LayoutOrder = Index,
			Parent = PresetList,
		}, {
			Corner(12),
			Create("UIStroke", {
				Color = Theme.Accent1,
				Thickness = 1.5,
				Transparency = Active and 0.1 or 1,
			}),
		})

		local Img = Create("ImageLabel", {
			Size = UDim2.fromOffset(64, 64),
			Position = UDim2.fromOffset(12, 16),
			BackgroundColor3 = Theme.Background,
			ScaleType = Enum.ScaleType.Crop,
			Parent = Row,
		}, {
			Corner(10),
			Create("UIStroke", { Color = Theme.Accent2, Thickness = 1.5, Transparency = 0.5 }),
		})
		LoadThumb(Img, UserId)

		Create("TextLabel", {
			Size = UDim2.new(1, -100, 0, 20),
			Position = UDim2.fromOffset(88, 14),
			BackgroundTransparency = 1,
			Text = PresetLabels[UserId] or (Name and ("@" .. Name) or ("Preset #" .. Index)),
			Font = Enum.Font.GothamBold,
			TextSize = 15,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			TextColor3 = Theme.Text,
			Parent = Row,
		})

		Create("TextLabel", {
			Size = UDim2.new(1, -100, 0, 14),
			Position = UDim2.fromOffset(88, 35),
			BackgroundTransparency = 1,
			Text = State.DamagedSoundId == IdStr(UserId) and "\u{25CF} Selected sound" or ("Sound ID: " .. tostring(UserId)),
			Font = Enum.Font.Gotham,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = Active and Theme.Good or Theme.SubText,
			Parent = Row,
		})

		local PresetButton = MakeButton(
			Row, "\u{2726}  Use Sound Preset",
			UDim2.fromOffset(88, 56), UDim2.new(1, -100, 0, 28), true
		)
		PresetButton.TextSize = 12

		PresetButton.MouseButton1Click:Connect(function()
			local SoundId = IdStr(UserId)
			SoundBox.Text = SoundId
			State.DamagedSoundId = SoundId
			RebuildPresets()
			ShowToast((PresetLabels[UserId] or ("Preset #" .. Index)) .. " damaged sound selected", Theme.Good)
		end)
	end
end

-- Resolve preset usernames in the background
for _, UserId in ipairs(Config.Presets) do
	task.spawn(function()
		local Ok, Name = pcall(Players.GetNameFromUserIdAsync, Players, UserId)
		if Ok and Name then
			PresetNames[UserId] = Name
		end
		if PresetsPage.Parent then
			RebuildPresets()
		end
	end)
end

RebuildPresets()

--------------------------------------------------------------------

--------------------------------------------------------------------
-- ORIGINAL USER PRESETS UI
--------------------------------------------------------------------
local UserPresetNames = {}

Create("TextLabel", {
	Size = UDim2.new(1, -24, 0, 14),
	Position = UDim2.fromOffset(14, 14),
	BackgroundTransparency = 1,
	Text = "YOUR ORIGINAL USER PRESETS",
	Font = Enum.Font.GothamBold,
	TextSize = 10,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = Theme.SubText,
	Parent = UserPresetsPage,
})

local UserPresetList = Create("ScrollingFrame", {
	Size = UDim2.new(1, -24, 1, -50),
	Position = UDim2.fromOffset(12, 38),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 3,
	ScrollBarImageColor3 = Theme.Accent1,
	CanvasSize = UDim2.new(),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	Parent = UserPresetsPage,
}, {
	Create("UIListLayout", {
		Padding = UDim.new(0, 8),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}),
})

function RebuildUserPresets()
	for _, Child in ipairs(UserPresetList:GetChildren()) do
		if Child:IsA("Frame") then
			Child:Destroy()
		end
	end

	for Index, UserId in ipairs(Config.UserPresets) do
		local Name = UserPresetNames[UserId]
		local Active = State.Current ~= nil and State.Current.UserId == UserId

		local Row = Create("Frame", {
			Size = UDim2.new(1, 0, 0, 96),
			BackgroundColor3 = Theme.Card,
			LayoutOrder = Index,
			Parent = UserPresetList,
		}, {
			Corner(12),
			Create("UIStroke", {
				Color = Theme.Accent1,
				Thickness = 1.5,
				Transparency = Active and 0.1 or 1,
			}),
		})

		local Img = Create("ImageLabel", {
			Size = UDim2.fromOffset(64, 64),
			Position = UDim2.fromOffset(12, 16),
			BackgroundColor3 = Theme.Background,
			ScaleType = Enum.ScaleType.Crop,
			Parent = Row,
		}, {
			Corner(10),
			Create("UIStroke", { Color = Theme.Accent2, Thickness = 1.5, Transparency = 0.5 }),
		})
		LoadThumb(Img, UserId)

		Create("TextLabel", {
			Size = UDim2.new(1, -100, 0, 20),
			Position = UDim2.fromOffset(88, 14),
			BackgroundTransparency = 1,
			Text = Name and ("@" .. Name) or ("User Preset #" .. Index),
			Font = Enum.Font.GothamBold,
			TextSize = 15,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			TextColor3 = Theme.Text,
			Parent = Row,
		})

		Create("TextLabel", {
			Size = UDim2.new(1, -100, 0, 14),
			Position = UDim2.fromOffset(88, 35),
			BackgroundTransparency = 1,
			Text = Active and "\u{25CF} Currently applied" or ("User ID: " .. tostring(UserId)),
			Font = Enum.Font.Gotham,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = Active and Theme.Good or Theme.SubText,
			Parent = Row,
		})

		local ApplyUserPresetButton = MakeButton(
			Row, "\u{2726}  Apply User Preset",
			UDim2.fromOffset(88, 56), UDim2.new(1, -100, 0, 28), true
		)
		ApplyUserPresetButton.TextSize = 12

		ApplyUserPresetButton.MouseButton1Click:Connect(function()
			local Resolved = UserPresetNames[UserId]
			local DisplayName = Resolved or ("User " .. tostring(UserId))
			UsernameBox.Text = Resolved or tostring(UserId)
			RunApply(nil, UserId, DisplayName)
		end)
	end
end

for _, UserId in ipairs(Config.UserPresets) do
	task.spawn(function()
		local Ok, Name = pcall(Players.GetNameFromUserIdAsync, Players, UserId)
		if Ok and Name then
			UserPresetNames[UserId] = Name
		end
		if UserPresetsPage.Parent then
			RebuildUserPresets()
		end
	end)
end

RebuildUserPresets()

-- CLASSIC FACES (Roblox-made classic faces only, no accessories)
--------------------------------------------------------------------
local function SectionLabel(Parent, Text, Y)
	local Label = Create("TextLabel", {
		Size = UDim2.new(1, -24, 0, 14),
		Position = UDim2.fromOffset(18, Y),
		BackgroundTransparency = 1,
		Text = Text,
		Font = Enum.Font.GothamBlack,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = Theme.Text,
		Parent = Parent,
	})
	-- V6 design language: every section heading carries a small accent marker.
	Create("Frame", {
		Name = "SectionMarker",
		Size = UDim2.fromOffset(3, 12),
		Position = UDim2.fromOffset(-8, 1),
		BackgroundColor3 = Theme.Accent1,
		BorderSizePixel = 0,
		Parent = Label,
	}, { Corner(2) })
	return Label
end

do
	local REPO = "https://raw.githubusercontent.com/synpixel/roblox-classic-faces/main/"
	local FACE_STORAGE_FOLDER = "HahaNoMoreNestedFaces"
	local LIST_FILE = FACE_STORAGE_FOLDER .. "/NPCAvatarChanger_ClassicList.json"
	local FAV_FILE = FACE_STORAGE_FOLDER .. "/NPCAvatarChanger_FaceFavs.json"

	-- Keep face-giver downloads and data in the executor workspace folder.
	-- Android uses .nomedia to stop gallery apps indexing the PNG files.
	pcall(function()
		if not isfolder(FACE_STORAGE_FOLDER) then
			makefolder(FACE_STORAGE_FOLDER)
		end
		if type(writefile) == "function" then
			local NoMediaFile = FACE_STORAGE_FOLDER .. "/.nomedia"
			if not isfile(NoMediaFile) then
				writefile(NoMediaFile, "")
			end
		end
	end)
	local PER_PAGE = 12

	-- Backup list, used only if the full online list can't be downloaded
	local BACKUP = [[
7699174=Silly Fun;2493587489=Knights of Redcliff: Paladin;20722130=Shiny Teeth;66330265=O_o;30265169=Robot Smile
23932048=Awkward....;14861743=:P;21311601=Sigmund;66330310=Singing;823012694=Sneaky Steve;406001308=Smug
10907541=Mr. Chuckles;7074595=O.o;7132035=Mysterious;7074729=Glee;362051644=Cheerful Hello;15177601=>:3
406001052=XD 2.0;376813144=Chill McCool;30394850=Awesome Face;14812981=D:;15471035=:/;116042990=I Didn't Eat That Cookie
150182378=Awkward Eyeroll;141728790=Tired Face;20010377=Yawn;14127194=WHAAAaaa!;7131886=I Am Not Amused
277950647=Furious George;7075142=Fang;238983378=Sly Guy Face;22828351=Wink-Blink;26619096=Sick Day;10831558=$.$
150182501=Awkward Grin;27134344=Goofball;244160766=Just Trouble;7317793=Good Intentioned;30394438=Friendly Cyclops
141728899=Drill Sergeant;7074991=Fearless;10770432=Retro Smiley;159199178=Classic Alien Face;7074661=Classic Goof
7076110=Chubs;16101765=Tango;236399287=Happy Wink;10860397=Silence;10678423=Bad Dog;255827175=Serious Scar Face
147144673=Bluffing;25321961=Friendly Grin;110288809=Daring Beard;11611321=Love;8329682=ZOMG;32873408=Starface
10907545=I wuv u;7076076=Hmmm...;1016186364=Up To Something;7074944=Uh Oh;398675764=Nouveau George;10527010=Commando
23219981=Nervous
]]

	do -- Scope face browser locals to stay within Luau's 200-register limit.
	local Faces, Favs, Textures = {}, {}, {}
	local FacePresets = {}
	local PRESET_FILE = FACE_STORAGE_FOLDER .. "/NPCAvatarChanger_FacePresets.json"
	local Page, FavOnly, FullList = 1, false, false

	local function SaveFacePresets()
		local Out = {}
		for _, Preset in ipairs(FacePresets) do
			table.insert(Out, {
				Name = Preset.Name,
				Normal = Preset.Normal or 0,
				Damaged = Preset.Damaged or 0,
				Dead = Preset.Dead or 0,
			})
		end
		pcall(function()
			if type(writefile) == "function" then
				writefile(PRESET_FILE, HttpService:JSONEncode(Out))
			end
		end)
	end

	local function LoadFacePresets()
		local Ok, Data = pcall(function()
			if isfile(PRESET_FILE) then
				return HttpService:JSONDecode(readfile(PRESET_FILE))
			end
		end)
		if Ok and type(Data) == "table" then
			for _, Item in ipairs(Data) do
				if type(Item) == "table" and type(Item.Name) == "string" then
					table.insert(FacePresets, {
						Name = Item.Name:sub(1, 24),
						Normal = tonumber(Item.Normal) or 0,
						Damaged = tonumber(Item.Damaged) or 0,
						Dead = tonumber(Item.Dead) or 0,
					})
				end
			end
		end
		if #FacePresets == 0 then
			FacePresets[1] = { Name = "Mine", Normal = 8560971, Damaged = 7131886, Dead = 10907551 }
			SaveFacePresets()
		end
	end
	LoadFacePresets()

	local function Download(Url)
		local Ok, Result = pcall(function()
			return game:HttpGet(Url)
		end)
		return Ok and Result or nil
	end

	local function ReadJson(File)
		local Ok, Data = pcall(function()
			if isfile(File) then
				return HttpService:JSONDecode(readfile(File))
			end
		end)		return Ok and type(Data) == "table" and Data or nil
	end

	local function SortFaces()
		table.sort(Faces, function(A, B)
			return A.Name:lower() < B.Name:lower()
		end)
	end

	for Id, Name in BACKUP:gmatch("(%d+)=([^;\n]+)") do
		table.insert(Faces, { Id = tonumber(Id), Name = Name })
	end
	SortFaces()
	for _, Id in ipairs(ReadJson(FAV_FILE) or {}) do
		Favs[tostring(Id)] = true
	end

	-- Returns a texture for a classic face (yields)
	local function GetTexture(Id)
		local Key = IdStr(Id)
		if Textures[Key] then
			return Textures[Key]
		end
		local Texture
		pcall(function()
			if not isfolder(FACE_STORAGE_FOLDER) then
				makefolder(FACE_STORAGE_FOLDER)
			end
			local NoMediaFile = FACE_STORAGE_FOLDER .. "/.nomedia"
			if type(writefile) == "function" and not isfile(NoMediaFile) then
				writefile(NoMediaFile, "")
			end
			local File = FACE_STORAGE_FOLDER .. "/" .. Key .. ".png"
			if not isfile(File) then
				local Data = Download(REPO .. "classic-faces/" .. Key .. ".png")
				if Data and Data:sub(2, 4) == "PNG" then
					writefile(File, Data)
				end
			end
			if isfile(File) then
				Texture = CustomAsset(File)
			end
		end)
		if not Texture then
			pcall(function()
				for _, Object in ipairs(getobjects("rbxassetid://" .. Key)) do
					local Decal = Object:IsA("Decal") and Object or Object:FindFirstChildWhichIsA("Decal", true)
					if Decal and Decal.Texture ~= "" then
						Texture = Decal.Texture
					end
					Object:Destroy()
				end
			end)
		end
		Textures[Key] = Texture
		return Texture
	end

	local function ApplyFaceToAll()
		local Count = 0
		for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
			if NPC:IsA("Model") and NPC:FindFirstChild("Head") then
				local Ok = pcall(function()
					Snapshot(NPC)
					RefreshLock(NPC)
				end)
				if Ok then Count += 1 end
			end
		end
		return Count
	end

	local function ApplyFacePreset(Preset)
		task.spawn(function()
			local function ResolveFace(Id)
				if not Id or Id <= 0 then return nil end
				return GetTexture(Id)
			end
			local NormalValue = tonumber(Preset.Normal) or 0
			local DamagedValue = tonumber(Preset.Damaged) or 0
			local DeadValue = tonumber(Preset.Dead) or 0
			local NormalId = NormalValue > 0 and NormalValue or nil
			local DamagedId = DamagedValue > 0 and DamagedValue or nil
			local DeadId = DeadValue > 0 and DeadValue or nil
			local NormalTexture = ResolveFace(NormalId)
			local DamagedTexture = ResolveFace(DamagedId)
			local DeadTexture = ResolveFace(DeadId)
			-- Fall back to the Roblox asset URI if the local face cache is unavailable.
			NormalTexture = NormalTexture or (NormalId and ("rbxassetid://" .. IdStr(NormalId)))
			DamagedTexture = DamagedTexture or (DamagedId and ("rbxassetid://" .. IdStr(DamagedId)))
			DeadTexture = DeadTexture or (DeadId and ("rbxassetid://" .. IdStr(DeadId)))
			if (NormalId and not NormalTexture) or (DamagedId and not DamagedTexture) or (DeadId and not DeadTexture) then
				ShowToast("Couldn't resolve the face assets in this preset", Theme.Bad)
				return
			end
			State.FaceId, State.FaceTexture = NormalId, NormalTexture
			State.DamagedFaceId, State.DamagedFaceTexture = DamagedId, DamagedTexture
			State.DeadFaceId, State.DeadFaceTexture = DeadId, DeadTexture
			local Count = ApplyFaceToAll()
			RebuildFaces()
			ShowToast(string.format("Applied face preset: %s (%d NPCs)", Preset.Name, Count), Theme.Good)
		end)
	end

	local ActiveFaceSlot = "Normal"
	local function ApplyFace(Entry)
		task.spawn(function()
			ShowToast("Loading " .. Entry.Name .. "...")
			local Texture = GetTexture(Entry.Id)
			if not Texture then
				ShowToast("Couldn't download that face. Check your connection.", Theme.Bad)
				return
			end
			if ActiveFaceSlot == "Damaged" then
				State.DamagedFaceTexture, State.DamagedFaceId = Texture, Entry.Id
			elseif ActiveFaceSlot == "Dead" then
				State.DeadFaceTexture, State.DeadFaceId = Texture, Entry.Id
			else
				State.FaceTexture, State.FaceId = Texture, Entry.Id
			end
			local Count = ApplyFaceToAll()
			RebuildFaces()
			ShowToast(string.format("%s set as %s face (%d NPCs)", Entry.Name, ActiveFaceSlot:lower(), Count), Theme.Good)
		end)
	end

	local SearchFrame = Create("Frame", {
		Size = UDim2.new(1, -324, 0, 36),
		Position = UDim2.fromOffset(12, 6),
		BackgroundColor3 = Theme.Card,
		Parent = FacesPage,
	}, { Corner(12) })

	local Search = Create("TextBox", {
		Size = UDim2.new(1, -20, 1, 0),
		Position = UDim2.fromOffset(10, 0),
		BackgroundTransparency = 1,
		Text = "",
		PlaceholderText = "Search classic faces",
		PlaceholderColor3 = Theme.SubText,
		ClearTextOnFocus = false,
		Font = Enum.Font.GothamMedium,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = Theme.Text,
		Parent = SearchFrame,
	})

	local FavButton = MakeButton(FacesPage, "Favorites", UDim2.new(1, -92, 0, 6), UDim2.fromOffset(80, 36), false)

	local SlotButtons = {}
	for Index, Slot in ipairs({ "Normal", "Damaged", "Dead" }) do
		local Button = MakeButton(FacesPage, Slot .. " face", UDim2.fromOffset(12 + (Index - 1) * 116, 48), UDim2.fromOffset(108, 30), Slot == "Normal")
		Button.TextSize = 10
		SlotButtons[Slot] = Button
		Button.MouseButton1Click:Connect(function()
			ActiveFaceSlot = Slot
			for Name, OtherButton in pairs(SlotButtons) do
				OtherButton.BackgroundColor3 = Name == ActiveFaceSlot and Theme.Accent1 or Theme.Card
			end
			RebuildFaces()
		end)
	end

	local Grid = Create("Frame", {
		Size = UDim2.fromOffset(356, 274),
		Position = UDim2.new(0.5, -178, 0, 84),
		BackgroundTransparency = 1,
		Parent = FacesPage,
	}, {
		Create("UIGridLayout", {
			CellSize = UDim2.fromOffset(84, 100),
			CellPadding = UDim2.fromOffset(6, 6),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})

	local PrevButton = MakeButton(FacesPage, "Previous", UDim2.fromOffset(12, 368), UDim2.fromOffset(86, 30), false)
	local NextButton = MakeButton(FacesPage, "Next", UDim2.new(1, -98, 0, 368), UDim2.fromOffset(86, 30), false)
	local PageLabel = Create("TextLabel", {
		Size = UDim2.new(1, -208, 0, 30),
		Position = UDim2.fromOffset(104, 368),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 11,
		TextWrapped = true,
		TextColor3 = Theme.SubText,
		Text = "",
		Parent = FacesPage,
	})
	local ResetButton = MakeButton(FacesPage, "Restore original faces", UDim2.fromOffset(12, 404), UDim2.new(1, -24, 0, 30), true)



	-- FACE PRESET CREATOR: visual picker + three-slot preview
	local PresetPanel = Create("Frame", {
		Name = "FacePresetEditor", Size = UDim2.new(1, -24, 1, -24),
		Position = UDim2.fromOffset(12, 12), BackgroundColor3 = Theme.Panel or Theme.Card,
		Visible = true, ZIndex = 20, Parent = FacePresetsPage,
	}, { Corner(14), Create("UIStroke", { Color = Theme.Accent1, Thickness = 1.5 }) })

	Create("TextLabel", {
		Size = UDim2.new(1, -24, 0, 28), Position = UDim2.fromOffset(12, 6),
		BackgroundTransparency = 1, Text = "FACE PRESET CREATOR",
		Font = Enum.Font.GothamBold, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = Theme.Text, ZIndex = 21, Parent = PresetPanel,
	})

	local CreatorLeft = Create("Frame", {
		Size = UDim2.new(0, 222, 1, -42), Position = UDim2.fromOffset(10, 38),
		BackgroundTransparency = 1, ZIndex = 21, Parent = PresetPanel,
	})
	local CreatorRight = Create("Frame", {
		Size = UDim2.new(1, -244, 1, -42), Position = UDim2.new(0, 234, 0, 38),
		BackgroundTransparency = 1, ZIndex = 21, Parent = PresetPanel,
	})

	local PresetNameBox = Create("TextBox", {
		Size = UDim2.new(1, 0, 0, 29), Position = UDim2.fromOffset(0, 0),
		BackgroundColor3 = Theme.Card, Text = "", PlaceholderText = "Preset name",
		ClearTextOnFocus = false, Font = Enum.Font.GothamMedium, TextSize = 12,
		TextColor3 = Theme.Text, PlaceholderColor3 = Theme.SubText, ZIndex = 22,
		Parent = CreatorLeft,
	}, { Corner(8) })

	local Draft = { Name = "Mine", Normal = State.FaceId or 8560971,
		Damaged = State.DamagedFaceId or 7131886, Dead = State.DeadFaceId or 10907551 }
	local ActiveDraftSlot = "Normal"
	local DraftFields = {}
	local SlotButtons = {}
	local PreviewImages = {}
	local PreviewSerials = { Normal = 0, Damaged = 0, Dead = 0 }

	local SlotRow = Create("Frame", {
		Size = UDim2.new(1, 0, 0, 28), Position = UDim2.fromOffset(0, 34),
		BackgroundTransparency = 1, ZIndex = 21, Parent = CreatorLeft,
	}, { Create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }) })

	local function RefreshDraftPreview(Slot)
		local Image = PreviewImages[Slot]
		if not Image then return end
		PreviewSerials[Slot] += 1
		local Serial = PreviewSerials[Slot]
		local Id = tonumber(Draft[Slot]) or 0
		Image.Image = Id > 0 and ("rbxthumb://type=Asset&id=" .. tostring(Id) .. "&w=150&h=150") or ""
		if Id > 0 then
			task.spawn(function()
				local Texture = GetTexture(Id)
				if Image.Parent and PreviewSerials[Slot] == Serial and Texture then
					Image.Image = Texture
				end
			end)
		end
	end

	local function RefreshDraftFields()
		PresetNameBox.Text = Draft.Name or ""
		for _, Slot in ipairs({ "Normal", "Damaged", "Dead" }) do
			if DraftFields[Slot] then DraftFields[Slot].Text = tostring(Draft[Slot] or 0) end
			RefreshDraftPreview(Slot)
		end
		for Slot, Button in pairs(SlotButtons) do
			Button.BackgroundColor3 = Slot == ActiveDraftSlot and Theme.Accent1 or Theme.Card
		end
	end

	local function SetDraftSlot(Slot, Id)
		Draft[Slot] = math.max(0, math.floor(tonumber(Id) or 0))
		if DraftFields[Slot] then DraftFields[Slot].Text = tostring(Draft[Slot]) end
		RefreshDraftPreview(Slot)
	end

	for _, Slot in ipairs({ "Normal", "Damaged", "Dead" }) do
		local Button = MakeButton(SlotRow, Slot, UDim2.new(), UDim2.new(1/3, -4, 1, 0), Slot == ActiveDraftSlot)
		Button.Size = UDim2.new(1/3, -4, 1, 0)
		Button.Position = UDim2.new()
		Button.TextSize = 10
		SlotButtons[Slot] = Button
		Button.MouseButton1Click:Connect(function()
			ActiveDraftSlot = Slot
			RefreshDraftFields()
		end)
	end

	local PreviewRow = Create("Frame", {
		Size = UDim2.new(1, 0, 0, 88), Position = UDim2.fromOffset(0, 68),
		BackgroundTransparency = 1, ZIndex = 21, Parent = CreatorLeft,
	}, { Create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }) })
	for _, Slot in ipairs({ "Normal", "Damaged", "Dead" }) do
		local Card = Create("Frame", {
			Size = UDim2.new(1/3, -4, 1, 0), BackgroundColor3 = Theme.Card,
			ZIndex = 22, Parent = PreviewRow,
		}, { Corner(8) })
		Create("TextLabel", {
			Size = UDim2.new(1, -4, 0, 16), Position = UDim2.fromOffset(2, 2),
			BackgroundTransparency = 1, Text = Slot, Font = Enum.Font.GothamBold,
			TextSize = 9, TextColor3 = Theme.SubText, ZIndex = 23, Parent = Card,
		})
		PreviewImages[Slot] = Create("ImageLabel", {
			Size = UDim2.fromOffset(56, 56), Position = UDim2.new(0.5, -28, 0, 22),
			BackgroundColor3 = Color3.fromRGB(245, 205, 48), Image = "",
			ScaleType = Enum.ScaleType.Fit, ZIndex = 23, Parent = Card,
		}, { Corner(12) })
	end

	Create("TextLabel", {
		Size = UDim2.new(1, 0, 0, 16), Position = UDim2.fromOffset(0, 160),
		BackgroundTransparency = 1, Text = "Selected slot asset ID",
		Font = Enum.Font.GothamBold, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = Theme.Text, ZIndex = 22, Parent = CreatorLeft,
	})
	local IdField = Create("TextBox", {
		Size = UDim2.new(1, -58, 0, 28), Position = UDim2.fromOffset(0, 178),
		BackgroundColor3 = Theme.Card, Text = "", PlaceholderText = "0 = empty",
		ClearTextOnFocus = false, Font = Enum.Font.GothamMedium, TextSize = 12,
		TextColor3 = Theme.Text, PlaceholderColor3 = Theme.SubText, ZIndex = 22,
		Parent = CreatorLeft,
	}, { Corner(7) })
	local SetIdButton = MakeButton(CreatorLeft, "Set", UDim2.new(1, -52, 0, 178), UDim2.fromOffset(52, 28), true)
	SetIdButton.ZIndex = 23
	local function SyncIdField()
		IdField.Text = tostring(Draft[ActiveDraftSlot] or 0)
	end
	local function CommitIdField()
		local Raw = IdField.Text:match("^%s*(.-)%s*$")
		local Id = Raw == "" and 0 or tonumber(Raw)
		if not Id or Id < 0 or Id % 1 ~= 0 then
			ShowToast("Enter a valid non-negative face asset ID", Theme.Warn)
			SyncIdField()
			return
		end
		SetDraftSlot(ActiveDraftSlot, Id)
	end
	SetIdButton.MouseButton1Click:Connect(CommitIdField)
	IdField.FocusLost:Connect(CommitIdField)

	local ActionRow1 = Create("Frame", {
		Size = UDim2.new(1, 0, 0, 29), Position = UDim2.fromOffset(0, 212),
		BackgroundTransparency = 1, ZIndex = 21, Parent = CreatorLeft,
	})
	local UseCurrent = MakeButton(ActionRow1, "Use current", UDim2.fromOffset(0, 0), UDim2.new(0.5, -3, 1, 0), false)
	local ClearSlot = MakeButton(ActionRow1, "Clear slot", UDim2.new(0.5, 3, 0, 0), UDim2.new(0.5, -3, 1, 0), false)
	UseCurrent.TextSize, ClearSlot.TextSize = 10, 10
	local ActionRow2 = Create("Frame", {
		Size = UDim2.new(1, 0, 0, 30), Position = UDim2.fromOffset(0, 246),
		BackgroundTransparency = 1, ZIndex = 21, Parent = CreatorLeft,
	})
	local SavePreset = MakeButton(ActionRow2, "Save preset", UDim2.fromOffset(0, 0), UDim2.new(0.5, -3, 1, 0), true)
	local ApplyDraft = MakeButton(ActionRow2, "Apply draft", UDim2.new(0.5, 3, 0, 0), UDim2.new(0.5, -3, 1, 0), false)
	SavePreset.TextSize, ApplyDraft.TextSize = 10, 10

	local SavedLabel = Create("TextLabel", {
		Size = UDim2.new(1, 0, 0, 18), Position = UDim2.fromOffset(0, 281),
		BackgroundTransparency = 1, Text = "SAVED FACE PRESETS",
		Font = Enum.Font.GothamBold, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = Theme.SubText, ZIndex = 22, Parent = CreatorLeft,
	})
	local PresetList = Create("ScrollingFrame", {
		Size = UDim2.new(1, 0, 1, -305), Position = UDim2.fromOffset(0, 301),
		BackgroundColor3 = Theme.Card, BorderSizePixel = 0, ScrollBarThickness = 4,
		CanvasSize = UDim2.fromOffset(0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ZIndex = 22, Parent = CreatorLeft,
	}, { Corner(8), Create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }) })

	local FaceSearch = Create("TextBox", {
		Size = UDim2.new(1, 0, 0, 29), Position = UDim2.fromOffset(0, 0),
		BackgroundColor3 = Theme.Card, Text = "", PlaceholderText = "Search faces by name...",
		ClearTextOnFocus = false, Font = Enum.Font.GothamMedium, TextSize = 11,
		TextColor3 = Theme.Text, PlaceholderColor3 = Theme.SubText, ZIndex = 22,
		Parent = CreatorRight,
	}, { Corner(8) })
	local FacePickerGrid = Create("ScrollingFrame", {
		Size = UDim2.new(1, 0, 1, -35), Position = UDim2.fromOffset(0, 35),
		BackgroundColor3 = Theme.Card, BorderSizePixel = 0, ScrollBarThickness = 4,
		CanvasSize = UDim2.fromOffset(0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ZIndex = 22, Parent = CreatorRight,
	}, { Corner(8), Create("UIGridLayout", {
		CellSize = UDim2.fromOffset(78, 88), CellPadding = UDim2.fromOffset(5, 5),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}) })

	local function RebuildCreatorFaces()
		for _, Child in ipairs(FacePickerGrid:GetChildren()) do
			if Child:IsA("GuiObject") and not Child:IsA("UIGridLayout") then Child:Destroy() end
		end
		local Query = FaceSearch.Text:lower()
		local Count = 0
		for _, Entry in ipairs(Faces) do
			if Entry.Name:lower():find(Query, 1, true) then
				Count += 1
				local Id = tonumber(Entry.Id)
				local Tile = Create("TextButton", {
					BackgroundColor3 = (Draft[ActiveDraftSlot] == Id) and Theme.Accent1 or Theme.Panel or Theme.CardHover,
					Text = "", AutoButtonColor = true, LayoutOrder = Count,
					ZIndex = 23, Parent = FacePickerGrid,
				}, { Corner(8), Create("UIStroke", { Color = Draft[ActiveDraftSlot] == Id and Theme.Good or Theme.Ice, Transparency = Draft[ActiveDraftSlot] == Id and 0 or 0.75, Thickness = Draft[ActiveDraftSlot] == Id and 2 or 1 }) })
				local Thumb = Create("ImageLabel", {
					Size = UDim2.fromOffset(54, 54), Position = UDim2.new(0.5, -27, 0, 4),
					BackgroundColor3 = Color3.fromRGB(245, 205, 48), Image = "",
					ScaleType = Enum.ScaleType.Fit, ZIndex = 24, Parent = Tile,
				}, { Corner(12) })
				Create("TextLabel", {
					Size = UDim2.new(1, -4, 0, 24), Position = UDim2.fromOffset(2, 61),
					BackgroundTransparency = 1, Text = Entry.Name, Font = Enum.Font.GothamMedium,
					TextSize = 9, TextWrapped = true, TextTruncate = Enum.TextTruncate.AtEnd,
					TextColor3 = Theme.Text, ZIndex = 24, Parent = Tile,
				})
				Tile.MouseButton1Click:Connect(function()
					SetDraftSlot(ActiveDraftSlot, Id)
					SyncIdField()
					RebuildCreatorFaces()
				end)
				task.spawn(function()
					local Texture = GetTexture(Id)
					if Thumb.Parent then
						Thumb.Image = Texture or ("rbxthumb://type=Asset&id=" .. tostring(Id) .. "&w=150&h=150")
					end
				end)
			end
		end
		if Count == 0 then
			Create("TextLabel", {
				Size = UDim2.new(1, -12, 0, 36), BackgroundTransparency = 1,
				Text = "No matching faces. Try another search.", Font = Enum.Font.Gotham,
				TextSize = 11, TextColor3 = Theme.SubText, ZIndex = 24, Parent = FacePickerGrid,
			})
		end
	end

	local function FillDraft(Preset)
		Draft = { Name = Preset.Name or "", Normal = tonumber(Preset.Normal) or 0,
			Damaged = tonumber(Preset.Damaged) or 0, Dead = tonumber(Preset.Dead) or 0 }
		RefreshDraftFields()
		SyncIdField()
		RebuildCreatorFaces()
	end

	State.RebuildFacePresetList = function()
		for _, Child in ipairs(PresetList:GetChildren()) do
			if Child:IsA("GuiObject") and not Child:IsA("UIListLayout") then Child:Destroy() end
		end
		for Index, Preset in ipairs(FacePresets) do
			local Row = Create("Frame", {
				Size = UDim2.new(1, -6, 0, 30), BackgroundTransparency = 1,
				LayoutOrder = Index, ZIndex = 23, Parent = PresetList,
			})
			local Load = Create("TextButton", {
				Size = UDim2.new(1, -108, 1, 0), BackgroundColor3 = Theme.Panel or Theme.CardHover,
				Text = Preset.Name, Font = Enum.Font.GothamMedium, TextSize = 10,
				TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 24, Parent = Row,
			}, { Corner(6) })
			Load.MouseButton1Click:Connect(function() FillDraft(Preset) end)
			local ApplySaved = Create("TextButton", {
				Size = UDim2.fromOffset(50, 30), Position = UDim2.new(1, -104, 0, 0),
				BackgroundColor3 = Theme.Accent1, Text = "Apply", Font = Enum.Font.GothamBold,
				TextSize = 9, TextColor3 = Color3.new(1, 1, 1), ZIndex = 24, Parent = Row,
			}, { Corner(6) })
			ApplySaved.MouseButton1Click:Connect(function()
				ApplyFacePreset(Preset)
			end)
			local Delete = Create("TextButton", {
				Size = UDim2.fromOffset(50, 30), Position = UDim2.new(1, -50, 0, 0),
				BackgroundColor3 = Theme.CardHover, Text = "Delete", Font = Enum.Font.GothamBold,
				TextSize = 9, TextColor3 = Theme.Bad, ZIndex = 24, Parent = Row,
			}, { Corner(6) })
			Delete.MouseButton1Click:Connect(function()
				table.remove(FacePresets, Index)
				SaveFacePresets()
				State.RebuildFacePresetList()
				ShowToast("Preset deleted", Theme.Warn)
			end)
		end
	end

	UseCurrent.MouseButton1Click:Connect(function()
		FillDraft({ Name = Draft.Name, Normal = State.FaceId or 0,
			Damaged = State.DamagedFaceId or 0, Dead = State.DeadFaceId or 0 })
		ShowToast("Copied current face slots", Theme.Good)
	end)
	ClearSlot.MouseButton1Click:Connect(function()
		SetDraftSlot(ActiveDraftSlot, 0)
		SyncIdField()
		RebuildCreatorFaces()
	end)
	SavePreset.MouseButton1Click:Connect(function()
		Draft.Name = PresetNameBox.Text:match("^%s*(.-)%s*$")
		if Draft.Name == "" then
			ShowToast("Enter a preset name first", Theme.Warn)
			return
		end
		Draft.Name = Draft.Name:sub(1, 24)
		if (Draft.Normal or 0) == 0 and (Draft.Damaged or 0) == 0 and (Draft.Dead or 0) == 0 then
			ShowToast("Choose at least one face before saving", Theme.Warn)
			return
		end
		local Replaced = false
		for Index, Existing in ipairs(FacePresets) do
			if Existing.Name:lower() == Draft.Name:lower() then
				FacePresets[Index] = { Name = Draft.Name, Normal = Draft.Normal, Damaged = Draft.Damaged, Dead = Draft.Dead }
				Replaced = true
				break
			end
		end
		if not Replaced then
			table.insert(FacePresets, { Name = Draft.Name, Normal = Draft.Normal, Damaged = Draft.Damaged, Dead = Draft.Dead })
		end
		SaveFacePresets()
		State.RebuildFacePresetList()
		ShowToast((Replaced and "Updated " or "Created ") .. Draft.Name, Theme.Good)
	end)
	ApplyDraft.MouseButton1Click:Connect(function()
		local Preset = { Name = PresetNameBox.Text ~= "" and PresetNameBox.Text or "Custom draft",
			Normal = Draft.Normal or 0, Damaged = Draft.Damaged or 0, Dead = Draft.Dead or 0 }
		ApplyFacePreset(Preset)
	end)
	PresetNameBox:GetPropertyChangedSignal("Text"):Connect(function() Draft.Name = PresetNameBox.Text end)
	FaceSearch:GetPropertyChangedSignal("Text"):Connect(RebuildCreatorFaces)

	RefreshDraftFields()
	SyncIdField()
	State.RebuildFacePresetList()
	RebuildCreatorFaces()
	end -- Face browser scope.

	local DurationBox = Create("TextBox", {
		Size = UDim2.fromOffset(150, 28), Position = UDim2.fromOffset(12, 440),
		BackgroundColor3 = Theme.Card, Text = tostring(State.DamagedFaceDuration),
		PlaceholderText = "Duration (seconds)", ClearTextOnFocus = false,
		Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = Theme.Text,
		Parent = FacesPage,
	}, { Corner(8) })
	SoundBox = Create("TextBox", {
		Size = UDim2.new(1, -174, 0, 28), Position = UDim2.fromOffset(174, 440),
		BackgroundColor3 = Theme.Card, Text = State.DamagedSoundId,
		PlaceholderText = "Damaged sound ID (Roblox Creator Store)", ClearTextOnFocus = false,
		Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = Theme.Text,
		Parent = FacesPage,
	}, { Corner(8) })
	Track(DurationBox.FocusLost:Connect(function()
		local Value = tonumber(DurationBox.Text)
		if Value then
			State.DamagedFaceDuration = math.clamp(Value, 0.1, 60)
			DurationBox.Text = tostring(State.DamagedFaceDuration)
		else
			DurationBox.Text = tostring(State.DamagedFaceDuration)
		end
	end))
	Track(SoundBox.FocusLost:Connect(function()
		local Id = SoundBox.Text:match("%d+")
		State.DamagedSoundId = Id or ""
		SoundBox.Text = State.DamagedSoundId
		if State.DamagedSoundId == "" then
			ShowToast("Damaged sound disabled", Theme.Accent1)
			return
		end
		local Checking = State.DamagedSoundId
		ShowToast("Damaged sound ID saved (checking...)", Theme.Accent1)
		task.spawn(function()
			local Probe = Instance.new("Sound")
			local Failed, Reason = false, nil
			local Ok, Err = pcall(function()
				Probe.SoundId = "rbxassetid://" .. Checking
				game:GetService("ContentProvider"):PreloadAsync({ Probe }, function(_, Fetch)
					if Fetch ~= Enum.AssetFetchStatus.Success then
						Failed, Reason = true, tostring(Fetch)
					end
				end)
			end)
			pcall(function() Probe:Destroy() end) -- probe is unparented; destroy is best-effort
			if State.DamagedSoundId ~= Checking then return end -- user changed it meanwhile
			if not Ok then
				warn("[Frosted NPC Avatar Changer] Damaged sound check error: " .. tostring(Err))
				ShowToast("Could not check the sound ID", Theme.Warn)
			elseif Failed then
				warn("[Frosted NPC Avatar Changer] Damaged sound " .. Checking .. " failed to load: " .. tostring(Reason))
				ShowToast("Sound " .. Checking .. " failed to load (invalid, private or not permitted)", Theme.Bad)
			else
				ShowToast("Damaged sound " .. Checking .. " loaded OK", Theme.Good)
			end
		end)
	end))

	function RebuildFaces()
		for _, Child in ipairs(Grid:GetChildren()) do
			if Child:IsA("GuiObject") then
				Child:Destroy()
			end
		end

		local Query = Search.Text:lower()
		local List = {}
		for _, Entry in ipairs(Faces) do
			if (not FavOnly or Favs[IdStr(Entry.Id)]) and Entry.Name:lower():find(Query, 1, true) then
				table.insert(List, Entry)
			end
		end

		local Pages = math.max(1, math.ceil(#List / PER_PAGE))
		Page = math.clamp(Page, 1, Pages)
		PageLabel.Text = string.format("Page %d of %d\n%d faces%s", Page, Pages, #List, FullList and "" or " (backup list)")

		for Index = (Page - 1) * PER_PAGE + 1, math.min(Page * PER_PAGE, #List) do
			local Entry = List[Index]
			local Key = IdStr(Entry.Id)

			local Tile = Create("TextButton", {
				BackgroundColor3 = Theme.Card,
				Text = "",
				AutoButtonColor = false,
				LayoutOrder = Index,
				Parent = Grid,
			}, {
				Corner(12),
				Create("UIScale", {}),
				Create("UIStroke", {
					ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
					Color = ((ActiveFaceSlot == "Normal" and State.FaceId == Entry.Id)
						or (ActiveFaceSlot == "Damaged" and State.DamagedFaceId == Entry.Id)
						or (ActiveFaceSlot == "Dead" and State.DeadFaceId == Entry.Id)) and Theme.Good or Theme.Ice,
					Thickness = ((ActiveFaceSlot == "Normal" and State.FaceId == Entry.Id)
						or (ActiveFaceSlot == "Damaged" and State.DamagedFaceId == Entry.Id)
						or (ActiveFaceSlot == "Dead" and State.DeadFaceId == Entry.Id)) and 2.5 or 1,
					Transparency = ((ActiveFaceSlot == "Normal" and State.FaceId == Entry.Id)
						or (ActiveFaceSlot == "Damaged" and State.DamagedFaceId == Entry.Id)
						or (ActiveFaceSlot == "Dead" and State.DeadFaceId == Entry.Id)) and 0 or 0.75,
				}),
			})

			local Picture = Create("ImageLabel", {
				Size = UDim2.fromOffset(68, 68),
				Position = UDim2.fromOffset(8, 6),
				BackgroundColor3 = Color3.fromRGB(245, 205, 48),
				ScaleType = Enum.ScaleType.Fit,
				Image = "",
				Parent = Tile,
			}, { Corner(20) })

			Create("TextLabel", {
				Size = UDim2.new(1, -8, 0, 22),
				Position = UDim2.fromOffset(4, 76),
				BackgroundTransparency = 1,
				Text = Entry.Name,
				Font = Enum.Font.GothamMedium,
				TextSize = 10,
				TextWrapped = true,
				TextTruncate = Enum.TextTruncate.AtEnd,
				TextColor3 = Theme.Text,
				Parent = Tile,
			})

			local Star = Create("TextButton", {
				Size = UDim2.fromOffset(24, 24),
				Position = UDim2.new(1, -24, 0, 0),
				BackgroundTransparency = 1,
				Text = Favs[Key] and "\u{2605}" or "\u{2606}",
				Font = Enum.Font.GothamBold,
				TextSize = 18,
				TextColor3 = Favs[Key] and Theme.Warn or Theme.Ice,
				TextStrokeTransparency = 0.3,
				ZIndex = 3,
				Parent = Tile,
			})

			Star.MouseButton1Click:Connect(function()
				Favs[Key] = not Favs[Key] or nil
				local Out = {}
				for Id in pairs(Favs) do
					table.insert(Out, Id)
				end
				pcall(function()
					writefile(FAV_FILE, HttpService:JSONEncode(Out))
				end)
				RebuildFaces()
			end)
			Tile.MouseEnter:Connect(function()
				Tween(Tile.UIScale, 0.12, { Scale = 1.05 })
			end)
			Tile.MouseLeave:Connect(function()
				Tween(Tile.UIScale, 0.12, { Scale = 1 })
			end)
			Tile.MouseButton1Click:Connect(function()
				ApplyFace(Entry)
			end)

			task.spawn(function()
				local Texture = GetTexture(Entry.Id)
				if Picture.Parent then
					Picture.Image = Texture or ("rbxthumb://type=Asset&id=" .. Key .. "&w=150&h=150")
				end
			end)
		end
	end

	Track(Search:GetPropertyChangedSignal("Text"):Connect(function()
		Page = 1
		RebuildFaces()
	end))
	Track(FavButton.MouseButton1Click:Connect(function()
		FavOnly = not FavOnly
		Page = 1
		FavButton.Text = FavOnly and "All faces" or "Favorites"
		RebuildFaces()
	end))
	Track(PrevButton.MouseButton1Click:Connect(function()
		Page -= 1
		RebuildFaces()
	end))
	Track(NextButton.MouseButton1Click:Connect(function()
		Page += 1
		RebuildFaces()
	end))
	Track(ResetButton.MouseButton1Click:Connect(function()
		State.FaceTexture, State.FaceId = nil, nil
		State.DamagedFaceTexture, State.DamagedFaceId = nil, nil
		State.DeadFaceTexture, State.DeadFaceId = nil, nil
		for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
			pcall(function()
				ClearLock(NPC)
				RestoreFace(NPC)
				RefreshLock(NPC)
			end)
		end
		RebuildFaces()
		ShowToast("Original faces restored", Theme.Accent1)
	end))

	-- Load the full classic face list (cached after the first run)
	task.spawn(function()
		local List = ReadJson(LIST_FILE)
		if not List then
			local Raw = Download(REPO .. "classic-faces.json")
			local Ok, Data = pcall(function()
				return HttpService:JSONDecode(Raw)
			end)
			if Ok and type(Data) == "table" then
				List = {}
				for _, Item in ipairs(Data) do
					if Item.id and Item.name then
						table.insert(List, { Id = Item.id, Name = Item.name })
					end
				end
				pcall(function()
					writefile(LIST_FILE, HttpService:JSONEncode(List))
				end)
			end
		end
		if List and #List > 0 then
			Faces, FullList = List, true
			SortFaces()
			if FacesPage.Parent then
				RebuildFaces()
			end
		end
	end)

	RebuildFaces()
end

--------------------------------------------------------------------
-- COSMETIC HANDLES TAB
--------------------------------------------------------------------
SectionLabel(HandlesPage, "ACCESSORY HANDLE APPEARANCE", 12)

Create("TextLabel", {
	Size = UDim2.new(1, -28, 0, 42),
	Position = UDim2.fromOffset(14, 30),
	BackgroundTransparency = 1,
	Text = "Change the mesh and texture on existing decorative Accessory Handles. "
		.. "Arm attachments and welds are preserved. Tool Handles are not modified.",
	Font = Enum.Font.Gotham,
	TextSize = 11,
	TextWrapped = true,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextYAlignment = Enum.TextYAlignment.Top,
	TextColor3 = Theme.SubText,
	Parent = HandlesPage,
})

local function MakeHandleInput(LabelText, Placeholder, Y)
	Create("TextLabel", {
		Size = UDim2.new(1, -28, 0, 16),
		Position = UDim2.fromOffset(14, Y),
		BackgroundTransparency = 1,
		Text = LabelText,
		Font = Enum.Font.GothamBold,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = Theme.Text,
		Parent = HandlesPage,
	})

	local Frame = Create("Frame", {
		Size = UDim2.new(1, -24, 0, 38),
		Position = UDim2.fromOffset(12, Y + 18),
		BackgroundColor3 = Theme.Card,
		Parent = HandlesPage,
	}, { Corner(9) })

	local Stroke = Create("UIStroke", {
		Color = Theme.Accent1,
		Thickness = 1.2,
		Transparency = 0.82,
		Parent = Frame,
	})

	local Box = Create("TextBox", {
		Size = UDim2.new(1, -20, 1, 0),
		Position = UDim2.fromOffset(10, 0),
		BackgroundTransparency = 1,
		Text = "",
		PlaceholderText = Placeholder,
		PlaceholderColor3 = Theme.SubText,
		ClearTextOnFocus = false,
		Font = Enum.Font.GothamMedium,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = Theme.Text,
		Parent = Frame,
	})

	Track(Box.Focused:Connect(function()
		Tween(Stroke, 0.15, { Transparency = 0.15 })
	end))
	Track(Box.FocusLost:Connect(function()
		Tween(Stroke, 0.15, { Transparency = 0.82 })
	end))

	return Box
end

local HandleMeshBox = MakeHandleInput("MESH ID", "Numeric asset ID or rbxassetid://...", 86)
local HandleTextureBox = MakeHandleInput("TEXTURE ID", "Numeric asset ID or rbxassetid://...", 154)

local HandleApplyButton = MakeButton(
	HandlesPage,
	"Apply to NPCs",
	UDim2.fromOffset(12, 226),
	UDim2.new(1, -24, 0, 38),
	true
)

local HandleResetButton = MakeButton(
	HandlesPage,
	"Reset Handle appearance",
	UDim2.fromOffset(12, 272),
	UDim2.new(1, -24, 0, 36),
	false
)

local HandleStatus = Create("TextLabel", {
	Size = UDim2.new(1, -28, 0, 48),
	Position = UDim2.fromOffset(14, 320),
	BackgroundTransparency = 1,
	Text = "Edits existing Accessory.Handle objects on NPCs in FriendlyFolder.",
	Font = Enum.Font.Gotham,
	TextSize = 10,
	TextWrapped = true,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextYAlignment = Enum.TextYAlignment.Top,
	TextColor3 = Theme.SubText,
	Parent = HandlesPage,
})

Track(HandleApplyButton.MouseButton1Click:Connect(function()
	local MeshText = HandleMeshBox.Text:match("^%s*(.-)%s*$")
	local TextureText = HandleTextureBox.Text:match("^%s*(.-)%s*$")

	if MeshText ~= "" and not NormalizeAssetContent(MeshText) then
		ShowToast("Invalid mesh ID or Roblox asset URL", Theme.Bad)
		return
	end
	if TextureText ~= "" and not NormalizeAssetContent(TextureText) then
		ShowToast("Invalid texture ID or Roblox asset URL", Theme.Bad)
		return
	end
	if MeshText == "" and TextureText == "" then
		ShowToast("Enter a mesh ID, texture ID, or both", Theme.Warn)
		return
	end

	State.HandleMeshId = MeshText ~= "" and MeshText or nil
	State.HandleTextureId = TextureText ~= "" and TextureText or nil

	local Count = 0
	for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
		if NPC:IsA("Model") and State.IsTarget(NPC) then
			local Ok, Edited = pcall(ApplyHandleOverrides, NPC)
			if Ok then
				Count += Edited or 0
			end
		end
	end

	HandleStatus.Text = string.format("Updated %d existing decorative Handle(s).", Count)
	ShowToast(string.format("Updated %d decorative Handle(s)", Count), Theme.Accent2)
end))

Track(HandleResetButton.MouseButton1Click:Connect(function()
	State.HandleMeshId = nil
	State.HandleTextureId = nil
	HandleMeshBox.Text = ""
	HandleTextureBox.Text = ""

	local Count = 0
	for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
		if NPC:IsA("Model") and State.IsTarget(NPC) then
			local Ok, Edited = pcall(ApplyHandleOverrides, NPC)
			if Ok then
				Count += Edited or 0
			end
		end
	end

	HandleStatus.Text = "Restored the original mesh and texture on the current decorative Handles."
	ShowToast(string.format("Reset %d decorative Handle(s)", Count), Theme.Good)
end))

--------------------------------------------------------------------
-- TOOLS TAB
--------------------------------------------------------------------
SectionLabel(ToolsPage, "OPTIONS", 12)

MakeToggle("Lock appearance (anti-revert)", 30, State.Lock, function(Value)
	State.Lock = Value
	for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
		pcall(RefreshLock, NPC)
	end
	ShowToast(Value and "Lock on - colors & faces can't be reverted" or "Lock off")
end, ToolsPage)

MakeToggle("Hide accessories", 72, State.NoAccessories, function(Value)
	State.NoAccessories = Value
	if State.Current then
		ApplyToAll()
	end
	ShowToast(Value and "Accessories hidden" or "Accessories shown")
end, ToolsPage)

SectionLabel(ToolsPage, "SKIN TONE OVERRIDE", 118)

local SkinTones = {
	false,
	Color3.fromRGB(255, 219, 172),
	Color3.fromRGB(241, 194, 125),
	Color3.fromRGB(224, 172, 105),
	Color3.fromRGB(198, 134, 66),
	Color3.fromRGB(141, 85, 36),
	Color3.fromRGB(92, 58, 30),
	Color3.fromRGB(248, 217, 109),
	Color3.fromRGB(163, 162, 165),
}

local SwatchRow = Create("Frame", {
	Size = UDim2.new(1, -24, 0, 32),
	Position = UDim2.fromOffset(12, 136),
	BackgroundTransparency = 1,
	Parent = ToolsPage,
}, {
	Create("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		Padding = UDim.new(0, 6),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}),
})

local Swatches = {}

function UpdateSwatches()
	for _, Swatch in ipairs(Swatches) do
		local Active
		if Swatch.Color == nil then
			Active = State.Skin == nil
		else
			Active = State.Skin ~= nil and State.Skin == Swatch.Color
		end
		Tween(Swatch.Stroke, 0.2, { Transparency = Active and 0 or 0.85 })
	end
end

local function ApplySkin(Color)
	State.Skin = Color

	local Count = 0
	for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
		local Ok = State.IsTarget(NPC) and pcall(function()
			Snapshot(NPC)
			if Color == nil and State.Current then
				ApplyAppearanceReliable(NPC, State.Current.Model, 3)
			else
				if Color == nil then
					RestoreNPC(NPC)
				end
				RefreshLock(NPC)
			end
		end)
		if Ok then
			Count += 1
		end
	end
	UpdateSwatches()
	ShowToast(Color and string.format("Skin tone applied to %d NPC(s)", Count) or "Skin tone override off")
end

for Index, Tone in ipairs(SkinTones) do
	local Color = Tone or nil
	local Button = Create("TextButton", {
		Size = UDim2.fromOffset(32, 32),
		BackgroundColor3 = Color or Theme.Card,
		Text = Color and "" or "Off",
		Font = Enum.Font.GothamBold,
		TextSize = 10,
		TextColor3 = Theme.SubText,
		AutoButtonColor = false,
		LayoutOrder = Index,
		Parent = SwatchRow,
	}, { Create("UICorner", { CornerRadius = UDim.new(1, 0) }) })

	local Stroke = Create("UIStroke", {
		Color = Color3.new(1, 1, 1),
		Thickness = 2,
		Transparency = 0.85,
		Parent = Button,
	})

	table.insert(Swatches, { Color = Color, Stroke = Stroke })

	Button.MouseButton1Click:Connect(function()
		ApplySkin(Color)
	end)
end

UpdateSwatches()

SectionLabel(ToolsPage, "ACTIONS", 180)

local RandomButton = MakeButton(ToolsPage, "Random Avatar", UDim2.fromOffset(12, 198), UDim2.new(0.5, -17, 0, 36), false)
local ReapplyButton = MakeButton(ToolsPage, "Re-apply All", UDim2.new(0.5, 5, 0, 198), UDim2.new(0.5, -17, 0, 36), false)
local UnloadButton = MakeButton(ToolsPage, "Unload Script", UDim2.fromOffset(12, 242), UDim2.new(1, -24, 0, 36), false)
UnloadButton.TextColor3 = Theme.Bad

Create("TextLabel", {
	Size = UDim2.new(1, -28, 0, 60),
	Position = UDim2.fromOffset(14, 292),
	BackgroundTransparency = 1,
	Text = "Lock re-applies your colors and face the moment the game tries to change them, "
		.. "so NPCs don't flick back to their original look. Random Avatar copies a "
		.. "random Roblox account.",
	Font = Enum.Font.Gotham,
	TextSize = 11,
	TextWrapped = true,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextYAlignment = Enum.TextYAlignment.Top,
	TextColor3 = Theme.Muted,
	Parent = ToolsPage,
})


-- DECAL ADD: apply a classic Decal to a chosen body part on targeted NPCs.
do
	SectionLabel(DecalsPage, "DECAL TEXTURE", 12)
	Create("TextLabel", {
		Size = UDim2.new(1, -28, 0, 34), Position = UDim2.fromOffset(14, 38),
		BackgroundTransparency = 1, Text = "Enter a Roblox decal/texture asset ID, then choose the body part.",
		Font = Enum.Font.Gotham, TextSize = 11, TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Theme.SubText, Parent = DecalsPage,
	})
	local DecalIdBox = Create("TextBox", {
		Size = UDim2.new(1, -28, 0, 38), Position = UDim2.fromOffset(14, 78),
		BackgroundColor3 = Theme.Card, Text = "", PlaceholderText = "Decal ID (numbers only)",
		ClearTextOnFocus = false, Font = Enum.Font.Code, TextSize = 13,
		TextColor3 = Theme.Text, PlaceholderColor3 = Theme.Muted, Parent = DecalsPage,
	}, { Corner(9), Create("UIStroke", { Color = Theme.Accent1, Transparency = 0.75 }) })
	local PartChoices = {
		"ALL PARTS", "Head", "Torso", "UpperTorso", "LowerTorso",
		"Left Arm", "Right Arm", "Left Leg", "Right Leg",
		"LeftUpperArm", "RightUpperArm", "LeftLowerArm", "RightLowerArm",
		"LeftHand", "RightHand", "LeftUpperLeg", "RightUpperLeg",
		"LeftLowerLeg", "RightLowerLeg", "LeftFoot", "RightFoot",
	}
	local PartIndex = 1
	local PartButton = MakeButton(DecalsPage, "BODY PART: " .. PartChoices[PartIndex],
		UDim2.fromOffset(14, 126), UDim2.new(1, -28, 0, 36), false)
	Track(PartButton.MouseButton1Click:Connect(function()
		PartIndex = PartIndex % #PartChoices + 1
		PartButton.Text = "BODY PART: " .. PartChoices[PartIndex]
	end))
	local ApplyDecalButton = MakeButton(DecalsPage, "＋  APPLY DECAL",
		UDim2.fromOffset(14, 172), UDim2.new(1, -28, 0, 40), true)
	local DecalStatus = Create("TextLabel", {
		Size = UDim2.new(1, -28, 0, 64), Position = UDim2.fromOffset(14, 220),
		BackgroundTransparency = 1, Text = "Decals are applied locally to the NPCs selected by the current target mode.",
		Font = Enum.Font.Gotham, TextSize = 11, TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
		TextColor3 = Theme.SubText, Parent = DecalsPage,
	})
	Track(ApplyDecalButton.MouseButton1Click:Connect(function()
		local Id = DecalIdBox.Text:match("%d+")
		if not Id or Id == "" then
			DecalStatus.Text = "Enter a valid numeric decal/texture ID first."
			return
		end
		local Choice = PartChoices[PartIndex]
		local Applied, Skipped = 0, 0
		for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
			if NPC:IsA("Model") and State.IsTarget(NPC) then
				for _, Part in ipairs(NPC:GetDescendants()) do
					if Part:IsA("BasePart") and (Choice == "ALL PARTS" or Part.Name == Choice) then
						local Ok = pcall(function()
							local Existing = Part:FindFirstChild("FrostedAddedDecal")
							if Existing then Existing:Destroy() end
							local Decal = Instance.new("Decal")
							Decal.Name = "FrostedAddedDecal"
							Decal.Texture = "rbxassetid://" .. Id
							Decal.Face = Enum.NormalId.Front
							Decal.Parent = Part
						end)
						if Ok then Applied += 1 else Skipped += 1 end
					end
				end
			end
		end
		DecalStatus.Text = string.format("Applied decal %s to %d part(s). %d part(s) could not be updated. Decals are client-side.", Id, Applied, Skipped)
		ShowToast(string.format("Decal added to %d part(s)", Applied), Applied > 0 and Theme.Accent2 or Theme.Bad)
	end))
end

-- ANTI-TRANSPARENCY (Settings): while on, any body part of a friendly NPC that is see-through
-- (Transparency >= 0.5) is made solid again and the extra parts parented inside that limb are removed.
-- Accessories (including everything the avatar applier adds) are never changed or removed. HumanoidRootPart is never touched
-- (it is meant to be invisible). Client-side only; the UNDO button on the Control tab restores it.
do
	local LIMBS = {}
	for _, Name in ipairs({
		"Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg",
		"UpperTorso", "LowerTorso", "LeftUpperArm", "LeftLowerArm", "LeftHand", "RightUpperArm", "RightLowerArm", "RightHand",
		"LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot",
	}) do LIMBS[Name] = true end
	local THRESHOLD = 0.5
	local Enabled = false
	local LastToast = 0

	-- Returns limbs fixed, parts removed and an undo list for one NPC.
	local function Clean(NPC)
		local Fixed, Removed, UndoList = 0, 0, {}
		for _, Limb in ipairs(NPC:GetChildren()) do
			if LIMBS[Limb.Name] and Limb:IsA("BasePart") and Limb.Transparency >= THRESHOLD then
				table.insert(UndoList, { Limb = Limb, Transparency = Limb.Transparency })
				Limb.Transparency = 0
				Fixed += 1
				for _, Inner in ipairs(Limb:GetChildren()) do
					if Inner:IsA("BasePart") and Inner.Name ~= "Handle" then
						local Ok, Copy = pcall(function() return Inner:Clone() end)
						table.insert(UndoList, { Parent = Limb, Copy = Ok and Copy or nil })
						Inner:Destroy()
						Removed += 1
					end
				end
			end
		end
		return Fixed, Removed, UndoList
	end

	local function CleanAll(Announce)
		local TotalFixed, TotalRemoved, Everything = 0, 0, {}
		for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
			if NPC:IsA("Model") and State.IsTarget(NPC) then
				local Ok, Fixed, Removed, UndoList = pcall(Clean, NPC)
				if Ok then
					TotalFixed += Fixed
					TotalRemoved += Removed
					for _, Entry in ipairs(UndoList) do table.insert(Everything, Entry) end
				end
			end
		end
		if TotalFixed > 0 then
			State.PushUndo("Anti-Transparency", function()
				Enabled = false
				for _, Entry in ipairs(Everything) do
					if Entry.Limb and Entry.Limb.Parent then
						Entry.Limb.Transparency = Entry.Transparency
					elseif Entry.Copy and Entry.Parent and Entry.Parent.Parent then
						Entry.Copy.Parent = Entry.Parent
					end
				end
			end)
			if Announce or os.clock() - LastToast > 3 then -- a game that keeps re-hiding limbs must not spam toasts
				LastToast = os.clock()
				ShowToast(string.format("Anti-Transparency: %d limb(s) made solid, %d part(s) removed", TotalFixed, TotalRemoved), Theme.Good)
			end
		elseif Announce then
			ShowToast("Anti-Transparency is on: no transparent limbs found yet (watching)", Theme.Accent1)
		end
		return TotalFixed
	end

	SectionLabel(ToolsPage, "ANTI-TRANSPARENCY", 490)
	MakeToggle("Anti-Transparency (solid limbs, accessories untouched)", 508, false, function(Value)
		Enabled = Value
		if Value then
			CleanAll(true)
		else
			ShowToast("Anti-Transparency off")
		end
	end, ToolsPage)

	local Clock = 0
	Track(RunService.Heartbeat:Connect(function(Delta)
		if not Enabled then return end
		Clock += Delta
		if Clock < 0.5 then return end
		Clock = 0
		CleanAll(false)
	end))
end

-- AVATAR FIXES (Settings). Three switches, all on by default, all checked once a second:
--   Keep applied accessories: every accessory of the avatar you applied is put back if the game removes
--     it and made visible again if the game hides it. NPCs you pressed "Restore originals" on are left alone
--     until you apply an avatar to them again.
--   Accessories match heads: managed accessories on the head are re-welded to the head attachment and sized
--     to the head (a classic head mesh that is not the standard 1.25 carries its hats and hair with it).
--   Fix head meshes: a classic (Part) head whose SpecialMesh is not a Head mesh, carries a mesh id or has a
--     degenerate scale is turned back into a normal head mesh. MeshPart heads are not touched.
State.Fixes = { KeepAccessories = true, MatchHead = true, HeadMesh = true, KeepClothes = false, PreservePastFaces = true, GiveRobloxianLimbs = false, RemoveOriginalAccessories = false }
do
	local Skipped = setmetatable({}, { __mode = "k" }) -- avatar accessories that can never attach to this rig
	local LastToast = 0
	local function Note(Text)
		if os.clock() - LastToast > 4 then
			LastToast = os.clock()
			ShowToast(Text, Theme.Good)
		end
	end

	local function KeepAccessories(NPC)
		local Appearance = State.Current and State.Current.Model
		if not Appearance or State.NoAccessories then return end
		local Have = {}
		for _, Child in ipairs(NPC:GetChildren()) do
			local Index = Child:IsA("Accessory") and Child:GetAttribute("FrostedApplierIndex")
			if Index then
				Have[Index] = true
				for _, Part in ipairs(Child:GetDescendants()) do
					local Original = Part:IsA("BasePart") and Part:GetAttribute("FrostedOrigTransparency")
					if Original ~= nil and Part.Transparency > Original then Part.Transparency = Original end
				end
			end
		end
		local Index, Restored = 0, 0
		for _, Source in ipairs(Appearance:GetChildren()) do
			if Source:IsA("Accessory") then
				Index += 1
				if not Have[Index] and not Skipped[Source] then
					local Accessory = AccessoryFit.Attach(NPC, Source, GetNPCScale(NPC))
					if Accessory then
						Accessory:SetAttribute("FrostedApplierIndex", Index)
						if AccessoryFit.Fit then pcall(AccessoryFit.Fit, NPC, Accessory) end
						Restored += 1
					else
						Skipped[Source] = true
					end
				end
			end
		end
		if Restored > 0 then Note(string.format("Put back %d missing accessory(ies) on %s", Restored, NPC.Name)) end
	end

	local function MatchHeads(NPC)
		for _, Accessory in ipairs(NPC:GetChildren()) do
			if Accessory:IsA("Accessory") and Accessory:GetAttribute("FrostedWatchdogAccessory") then
				local Handle = Accessory:FindFirstChild("Handle")
				local HandleAttachment = Handle and Handle:FindFirstChildWhichIsA("Attachment")
				local BodyAttachment = HandleAttachment and AccessoryFit.FindBodyAttachment(NPC, HandleAttachment.Name, Accessory)
				if BodyAttachment and BodyAttachment.Parent and BodyAttachment.Parent.Name == "Head" then
					if AccessoryFit.Fit then pcall(AccessoryFit.Fit, NPC, Accessory) end
					AccessoryFit.Verify(NPC, Accessory, true)
				end
			end
		end
	end

	-- What a converted head should measure: the head scale of the avatar you applied when it is a normal
	-- head mesh, otherwise the standard 1.25. (A head mesh Scale multiplies the head Part's Size, so the same
	-- Scale keeps the proportions when the NPC itself is resized.)
	local HeadOriginals = setmetatable({}, { __mode = "k" }) -- SpecialMesh -> its values before the fix
	local function ReferenceHeadScale()
		local Model = State.Current and State.Current.Model
		local AvatarHead = Model and Model:FindFirstChild("Head")
		local Mesh = AvatarHead and AvatarHead:FindFirstChildOfClass("SpecialMesh")
		if Mesh and Mesh.MeshType == Enum.MeshType.Head then
			local Scale = Mesh.Scale
			if Scale.X >= 0.2 and Scale.Y >= 0.2 and Scale.Z >= 0.2 and Scale.X <= 6 and Scale.Y <= 6 and Scale.Z <= 6 then return Scale end
		end
		return Vector3.new(1.25, 1.25, 1.25)
	end

	local function FixHeadMesh(NPC)
		local Head = NPC:FindFirstChild("Head")
		if not Head or not Head:IsA("Part") then return 0 end
		local Mesh = Head:FindFirstChildOfClass("SpecialMesh")
		if not Mesh then return 0 end
		local Wrong = Mesh.MeshType ~= Enum.MeshType.Head or Mesh.MeshId ~= ""
		local Scale = Mesh.Scale
		local Degenerate = Scale.X < 0.2 or Scale.Y < 0.2 or Scale.Z < 0.2 or Scale.X > 6 or Scale.Y > 6 or Scale.Z > 6
		if not (Wrong or Degenerate) then return 0 end
		if not HeadOriginals[Mesh] then
			HeadOriginals[Mesh] = { MeshType = Mesh.MeshType, MeshId = Mesh.MeshId, Scale = Mesh.Scale, Offset = Mesh.Offset }
		end
		Mesh.MeshId = ""
		Mesh.MeshType = Enum.MeshType.Head
		Mesh.Scale = ReferenceHeadScale()
		Mesh.Offset = Vector3.new(0, 0, 0)
		return 1
	end
	function State.RevertHeadMeshes()
		for Mesh, Original in pairs(HeadOriginals) do
			if Mesh.Parent then
				pcall(function()
					Mesh.MeshType = Original.MeshType
					Mesh.MeshId = Original.MeshId
					Mesh.Scale = Original.Scale
					Mesh.Offset = Original.Offset
				end)
			end
			HeadOriginals[Mesh] = nil
		end
	end

	local Clock = 0
	Track(RunService.Heartbeat:Connect(function(Delta)
		local Fixes = State.Fixes
		if not (Fixes.KeepAccessories or Fixes.MatchHead or Fixes.HeadMesh) then return end
		Clock += Delta
		if Clock < 1 then return end
		Clock = 0
		local MeshFixed = 0
		for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
			if NPC:IsA("Model") and State.IsTarget(NPC) and not State.Restored[NPC] then
				if Fixes.HeadMesh then
					local Ok, Count = pcall(FixHeadMesh, NPC)
					if Ok then MeshFixed += Count end
				end
				if Fixes.KeepAccessories then pcall(KeepAccessories, NPC) end
				if Fixes.MatchHead then pcall(MatchHeads, NPC) end
			end
		end
		if MeshFixed > 0 then Note(string.format("Fixed %d head mesh(es)", MeshFixed)) end
	end))

	SectionLabel(ToolsPage, "AVATAR FIXES", 552)
	MakeToggle("Always show applied accessories (unless restored)", 570, State.Fixes.KeepAccessories, function(Value)
		State.Fixes.KeepAccessories = Value
		ShowToast(Value and "Applied accessories will always appear" or "Accessories can be removed by the game again")
	end, ToolsPage)
	MakeToggle("Accessories match their heads", 612, State.Fixes.MatchHead, function(Value)
		State.Fixes.MatchHead = Value
		ShowToast(Value and "Head accessories will be re-welded and sized to the head" or "Head matching off")
	end, ToolsPage)
	MakeToggle("Fix incorrect head meshes", 654, State.Fixes.HeadMesh, function(Value)
		State.Fixes.HeadMesh = Value
		if not Value then State.RevertHeadMeshes() end
		ShowToast(Value and "Classic heads will be turned back into head meshes" or "Head mesh fix off: original head meshes put back")
	end, ToolsPage)
	MakeToggle("Keep Clothes (preserve original NPC clothing)", 696, State.Fixes.KeepClothes, function(Value)
		State.Fixes.KeepClothes = Value
		ShowToast(Value and "Original NPC clothes will be kept; avatar clothes are used if none exist" or "Avatar clothing will replace original NPC clothes")
	end, ToolsPage)
	MakeToggle("Preserve Past Faces on Re-Apply", 738, State.Fixes.PreservePastFaces, function(Value)
		State.Fixes.PreservePastFaces = Value
		ShowToast(Value and "Current NPC faces will be preserved on re-apply" or "Re-apply will restore the NPC's original face")
	end, ToolsPage)
	MakeToggle("Give Robloxian Limbs to Creatures", 780, State.Fixes.GiveRobloxianLimbs, function(Value)
		State.Fixes.GiveRobloxianLimbs = Value
		ShowToast(Value and "Missing standard R6 limbs will be added on avatar apply" or "Robloxian limb fallback disabled")
	end, ToolsPage)
	MakeToggle("Remove Original NPC Accessories", 822, State.Fixes.RemoveOriginalAccessories, function(Value)
		State.Fixes.RemoveOriginalAccessories = Value
		ShowToast(Value and "Original NPC accessories will be removed on avatar apply" or "Original NPC accessories will be kept")
	end, ToolsPage)
end

-- NPC INSPECTOR: lightweight diagnostics and optional visual highlighting.
local InspectorHighlights = {}
local InspectorEnabled = false
local InspectorStatus = Create("TextLabel", {
	Size = UDim2.new(1, -28, 0, 42),
	Position = UDim2.fromOffset(14, 356),
	BackgroundTransparency = 1,
	Text = "NPC scan has not been run yet.",
	Font = Enum.Font.Gotham,
	TextSize = 11,
	TextWrapped = true,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextYAlignment = Enum.TextYAlignment.Top,
	TextColor3 = Theme.SubText,
	Parent = ToolsPage,
})

local function ClearInspectorHighlights()
	for NPC, Highlight in pairs(InspectorHighlights) do
		if Highlight and Highlight.Parent then Highlight:Destroy() end
		InspectorHighlights[NPC] = nil
	end
end

local function ScanFriendlyNPCs()
	local Total, Valid, MissingHumanoid, MissingHead = 0, 0, 0, 0
	for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
		if NPC:IsA("Model") and State.IsTarget(NPC) then
			Total += 1
			local Humanoid = NPC:FindFirstChildOfClass("Humanoid")
			local Head = NPC:FindFirstChild("Head")
			if Humanoid and Head then
				Valid += 1
			else
				if not Humanoid then MissingHumanoid += 1 end
				if not Head then MissingHead += 1 end
			end
			if InspectorEnabled and not InspectorHighlights[NPC] then
				local Highlight = Instance.new("Highlight")
				Highlight.Name = "FrostedNPCInspectorHighlight"
				Highlight.Adornee = NPC
				Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				Highlight.FillColor = Color3.fromRGB(70, 190, 235)
				Highlight.OutlineColor = Color3.fromRGB(220, 245, 255)
				Highlight.FillTransparency = 0.78
				Highlight.OutlineTransparency = 0.12
				Highlight.Parent = NPC
				InspectorHighlights[NPC] = Highlight
			end
		end
	end
	for NPC, Highlight in pairs(InspectorHighlights) do
		if not NPC or not NPC.Parent or not State.IsTarget(NPC) then
			if Highlight and Highlight.Parent then Highlight:Destroy() end
			InspectorHighlights[NPC] = nil
		end
	end
	InspectorStatus.Text = string.format(
		"SCAN RESULTS  •  %d target(s)  •  %d ready  •  %d missing Humanoid  •  %d missing Head",
		Total, Valid, MissingHumanoid, MissingHead
	)
	ShowToast(string.format("Scanned %d friendly NPC(s)", Total), Theme.Accent2)
end

local InspectorHighlightToggle = MakeButton(
	ToolsPage, "◎  HIGHLIGHT NPCs: OFF",
	UDim2.fromOffset(12, 408), UDim2.new(0.5, -17, 0, 34), false
)
local InspectorScanButton = MakeButton(
	ToolsPage, "⌕  SCAN NPCs",
	UDim2.new(0.5, 5, 0, 408), UDim2.new(0.5, -17, 0, 34), true
)
Track(InspectorHighlightToggle.MouseButton1Click:Connect(function()
	InspectorEnabled = not InspectorEnabled
	InspectorHighlightToggle.Text = InspectorEnabled and "◎  HIGHLIGHT NPCs: ON" or "◎  HIGHLIGHT NPCs: OFF"
	if InspectorEnabled then
		ScanFriendlyNPCs()
	else
		ClearInspectorHighlights()
		ShowToast("NPC highlights cleared", Theme.Accent2)
	end
end))
Track(InspectorScanButton.MouseButton1Click:Connect(ScanFriendlyNPCs))

-- EXTRA QUICK TOOLS: random skin tone and reversible NPC nameplate control.
local RandomSkinButton = MakeButton(
	ToolsPage, "🎲  RANDOM SKIN TONE",
	UDim2.fromOffset(12, 450), UDim2.new(0.5, -17, 0, 34), false
)
Track(RandomSkinButton.MouseButton1Click:Connect(function()
	local Tone = SkinTones[math.random(2, #SkinTones)]
	if Tone then ApplySkin(Tone) end
end))

local NameplateOriginals = {}
local NameplatesHidden = false
local NameplateButton = MakeButton(
	ToolsPage, "NAMEPLATES: VISIBLE",
	UDim2.new(0.5, 5, 0, 450), UDim2.new(0.5, -17, 0, 34), false
)

local function SetNameplatesHidden(Hide)
	NameplatesHidden = Hide
	local Changed = 0
	for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
		if NPC:IsA("Model") and State.IsTarget(NPC) then
			local Humanoid = NPC:FindFirstChildOfClass("Humanoid")
			if Humanoid then
				if Hide then
					if not NameplateOriginals[Humanoid] then
						NameplateOriginals[Humanoid] = {
							DisplayDistanceType = Humanoid.DisplayDistanceType,
							HealthDisplayType = Humanoid.HealthDisplayType,
						}
					end
					Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
					Humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
				else
					local Original = NameplateOriginals[Humanoid]
					if Original then
						Humanoid.DisplayDistanceType = Original.DisplayDistanceType
						Humanoid.HealthDisplayType = Original.HealthDisplayType
						NameplateOriginals[Humanoid] = nil
					end
				end
				Changed += 1
			end
		end
	end
	NameplateButton.Text = Hide and "NAMEPLATES: HIDDEN" or "NAMEPLATES: VISIBLE"
	ShowToast(string.format("%s for %d NPC(s)", Hide and "Hid nameplates" or "Restored nameplates", Changed), Theme.Accent2)
end

Track(NameplateButton.MouseButton1Click:Connect(function()
	SetNameplatesHidden(not NameplatesHidden)
end))

local Rolling = false
Track(RandomButton.MouseButton1Click:Connect(function()
	if State.Busy or Rolling then
		return
	end
	Rolling = true
	ShowToast("Finding a random avatar...")

	task.spawn(function()
		-- any Roblox account; math.random(1, 3e9) overflows, so use the float form
		local Found
		for _ = 1, 25 do
			local UserId = math.floor(1 + math.random() * 7.5e9)
			local Ok, Name = pcall(Players.GetNameFromUserIdAsync, Players, UserId)
			if Ok and Name then
				Found = { UserId, Name }
				break
			end
		end
		Rolling = false

		if Found then
			UsernameBox.Text = Found[2]
			RunApply(nil, Found[1], Found[2])
		else
			ShowToast("Couldn't find one, tap again", Theme.Bad)
		end
	end)
end))

Track(ReapplyButton.MouseButton1Click:Connect(function()
	local Count = 0
	if State.Current then
		Count = ApplyToAll()
	else
		for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
			local Ok = pcall(function()
				Snapshot(NPC)
				RefreshLock(NPC)
			end)
			if Ok then
				Count += 1
			end
		end
	end
	ShowToast(string.format("\u{21BA}  Re-applied to %d NPC(s)", Count), Theme.Accent2)
end))

Track(UnloadButton.MouseButton1Click:Connect(function()
	Env.NPCAvatarChangerCleanup()
end))

-- Minimize / close / hotkey
local Minimized = false
Track(MinimizeButton.MouseButton1Click:Connect(function()
	Minimized = not Minimized
	if Minimized then
		ContentHidden = true
		ApplyTabVisibility()
		Tween(Main, 0.25, { Size = UDim2.fromOffset(WIDTH, TITLE_H) }, Enum.EasingStyle.Quint)
	else
		Tween(Main, 0.3, { Size = UDim2.fromOffset(WIDTH, HEIGHT) }, Enum.EasingStyle.Quint)
		task.delay(0.12, function()
			ContentHidden = false
			ApplyTabVisibility()
		end)
	end
end))

local function Unload()
	if ClearInspectorHighlights then ClearInspectorHighlights() end
	if NameplateOriginals then
		for Humanoid, Original in pairs(NameplateOriginals) do
			if Humanoid and Humanoid.Parent then
				pcall(function()
					Humanoid.DisplayDistanceType = Original.DisplayDistanceType
					Humanoid.HealthDisplayType = Original.HealthDisplayType
				end)
			end
			NameplateOriginals[Humanoid] = nil
		end
	end
	for NPC in pairs(Locks) do
		ClearLock(NPC)
	end
	DamageSound.Clear()
	for _, Connection in ipairs(Connections) do
		pcall(function()
			Connection:Disconnect()
		end)
	end
	table.clear(Connections)
	if Gui then
		Gui:Destroy()
	end
	Env.NPCAvatarChangerCleanup = nil
end

Env.NPCAvatarChangerCleanup = Unload

Track(CloseButton.MouseButton1Click:Connect(function()
	local Closing = Tween(Main.OpenScale, 0.2, { Scale = 0.85 }, Enum.EasingStyle.Back, Enum.EasingDirection.In)
	Closing.Completed:Wait()
	Unload()
end))

Track(UserInputService.InputBegan:Connect(function(Input, Processed)
	if Processed then
		return
	end
	if Input.KeyCode == Config.ToggleKey and not State.RebindingKey then
		Main.Visible = not Main.Visible
	end
end))

--------------------------------------------------------------------
-- NPC FOLDER WATCHERS
--------------------------------------------------------------------
Track(FriendlyFolder.ChildAdded:Connect(function(NPC)
	UpdateFooter()
	if not State.IsTarget(NPC) then return end -- "selected" mode never touches new spawns
	if State.AutoApply and State.Current then
		task.spawn(function()
			ApplyAppearanceReliable(NPC, State.Current.Model, 3)
		end)
	elseif State.AutoApply and (State.Skin or State.FaceTexture or State.HandleMeshId or State.HandleTextureId) then
		task.spawn(function()
			NPC:WaitForChild("Head", 5)
			pcall(function()
				Snapshot(NPC)
				RefreshLock(NPC)
				ApplyHandleOverrides(NPC)
			end)
		end)
	end
end))

Track(FriendlyFolder.ChildRemoved:Connect(UpdateFooter))

--------------------------------------------------------------------
-- STARTUP
--------------------------------------------------------------------
UpdateFooter()
RebuildHistory()
Tween(Main.OpenScale, 0.45, { Scale = State.EffectiveScale() }, Enum.EasingStyle.Back)

if Camera then
	Track(Camera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
		FitScale = ComputeFit()
		Main.OpenScale.Scale = State.EffectiveScale()
	end))
end

--------------------------------------------------------------------
-- V6 FEATURES: Tool Changer, Size, Effects, Name Tags
--------------------------------------------------------------------
xpcall(function()
	local Features = { Scale = 1, Effect = "Off", Gear = nil, EmptyHands = false,
		Tags = false, TagText = "", TagColor = Theme.Ice, Rainbow = false }
	local BaseScale = setmetatable({}, { __mode = "k" })
	local ToolSwaps = setmetatable({}, { __mode = "k" }) -- NPC -> { Added, Hidden }

	local function EachNPC(Callback)
		local Count = 0
		for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
			if NPC:IsA("Model") and State.IsTarget(NPC) then
				local Ok, Result = pcall(Callback, NPC)
				if Ok and Result ~= false then
					Count += 1
				end
			end
		end
		return Count
	end

	local function Title(Page, Text, Sub)
		-- V7 page header: larger heading with an accent bar, muted subtitle, hairline divider.
		local Heading = SectionLabel(Page, Text, 5)
		Heading.TextSize = 16
		Heading.Size = UDim2.new(1, -40, 0, 20)
		Heading.Position = UDim2.fromOffset(20, 5)
		local Marker = Heading:FindFirstChild("SectionMarker")
		if Marker then
			Marker.Size = UDim2.fromOffset(4, 18)
			Marker.Position = UDim2.fromOffset(-10, 1)
		end
		Create("Frame", {
			Name = "HeaderDivider", Size = UDim2.new(1, -28, 0, 1), Position = UDim2.fromOffset(14, 58),
			BackgroundColor3 = Theme.Ice, BackgroundTransparency = 0.9, BorderSizePixel = 0, Parent = Page,
		})
		Create("TextLabel", {
			Size = UDim2.new(1, -40, 0, 30),
			Position = UDim2.fromOffset(20, 26),
			BackgroundTransparency = 1,
			Text = Sub,
			Font = Enum.Font.Gotham,
			TextSize = 11,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = Theme.SubText,
			Parent = Page,
		})
	end

	local function Input(Page, Placeholder, Position, Size)
		local Box = Create("TextBox", {
			Size = Size,
			Position = Position,
			BackgroundColor3 = Theme.Card,
			Text = "",
			PlaceholderText = Placeholder,
			PlaceholderColor3 = Theme.Muted,
			ClearTextOnFocus = false,
			Font = Enum.Font.GothamMedium,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = Theme.Text,
			Parent = Page,
		}, {
			Corner(10),
			Create("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }),
		})
		local Stroke = Create("UIStroke", {
			Color = Theme.Accent1,
			Thickness = 1.5,
			Transparency = 0.85,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Parent = Box,
		})
		Track(Box.Focused:Connect(function()
			Tween(Stroke, 0.15, { Transparency = 0.1 })
		end))
		Track(Box.FocusLost:Connect(function()
			Tween(Stroke, 0.15, { Transparency = 0.85 })
		end))
		return Box
	end

	-- Accessory ID inserter dock. It is created here (right after the helpers, before any
	-- other V6 section can fail) and docked to the BOTTOM of the Accessories page with
	-- scale/anchor sizing, so it never depends on the y-position of other controls, never
	-- overlaps the browser rows above it, and stays inside the page at every window scale.
	-- The real click handler is connected later in the Accessories section; until then the
	-- button reports that the browser is not ready instead of silently doing nothing.
	local AccessoryIdDock = Create("Frame", {
		Name = "AccessoryIdDock",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 12, 1, -4),
		Size = UDim2.new(1, -24, 0, 36),
		BackgroundTransparency = 1,
		ZIndex = 20,
		Parent = TabPages.Accessories,
	})
	local AccessoryIdBox = Input(AccessoryIdDock, "Accessory asset ID...", UDim2.fromOffset(0, 3), UDim2.new(1, -128, 0, 30))
	AccessoryIdBox.Name = "AccessoryIdBox"
	AccessoryIdBox.ZIndex = 21
	local InsertAccessoryIdButton = MakeButton(AccessoryIdDock, "＋ INSERT ID", UDim2.new(1, -120, 0, 3), UDim2.fromOffset(120, 30), true)
	InsertAccessoryIdButton.Name = "InsertAccessoryIdButton"
	InsertAccessoryIdButton.ZIndex = 21
	local AccessoryIdHandlerReady = false
	Track(InsertAccessoryIdButton.MouseButton1Click:Connect(function()
		if not AccessoryIdHandlerReady then
			ShowToast("Accessory browser is not ready yet", Theme.Warn)
		end
	end))

	---------------- SIZE ----------------
	-- Appearance code must run at the NPC's normal scale
	local function AtBaseScale(NPC, Callback, ...)
		local Base = BaseScale[NPC]
		if not Base then
			return Callback(NPC, ...)
		end
		local Now = NPC:GetScale()
		NPC:ScaleTo(Base)
		local Ok, Result = pcall(Callback, NPC, ...)
		NPC:ScaleTo(Now)
		if not Ok then
			error(Result, 0)
		end
		return Result
	end
	local OldApply, OldRestore = ApplyAppearance, RestoreNPC
	ApplyAppearance = function(NPC, Appearance)
		return AtBaseScale(NPC, OldApply, Appearance)
	end
	RestoreNPC = function(NPC)
		return AtBaseScale(NPC, OldRestore)
	end

	-- Scale catalog accessories independently because Model:ScaleTo may not
	-- resize accessory parts that were added after the model's first scale operation.
	local function ScaleCatalogAccessory(Accessory, Factor)
		if not Accessory or Factor <= 0 then return false end
		-- Use the accessory's mesh-bearing part as the scaling origin when possible;
		-- do not assume the Handle's dimensions represent the visible mesh.
		local OriginPart
		for _, Object in ipairs(Accessory:GetDescendants()) do
			if Object:IsA("MeshPart") then
				OriginPart = Object
				break
			elseif Object:IsA("BasePart") and not OriginPart then
				OriginPart = Object
			end
		end
		if not OriginPart then return false end
		local Origin = OriginPart.CFrame
		local Ok = pcall(function()
			-- Scale physical mesh parts and their relative placement around the mesh origin.
			for _, Part in ipairs(Accessory:GetDescendants()) do
				if Part:IsA("BasePart") then
					local Relative = Origin:ToObjectSpace(Part.CFrame)
					if Part:IsA("MeshPart") or not Part:FindFirstChildWhichIsA("DataModelMesh") then
						Part.Size = Part.Size * Factor
					end
					Part.CFrame = Origin * CFrame.new(Relative.Position * Factor) * (Relative - Relative.Position)
				end
			end
			-- Scale mesh geometry and attachment frames, including accessories
			-- that were already parented and welded before ChildAdded fired.
			for _, Object in ipairs(Accessory:GetDescendants()) do
				if Object:IsA("Attachment") then
					Object.CFrame = CFrame.new(Object.Position * Factor) * (Object.CFrame - Object.Position)
				elseif Object:IsA("DataModelMesh") then
					-- Scale the actual mesh geometry (SpecialMesh, BlockMesh,
					-- CylinderMesh), not merely the Handle's BasePart.Size.
					Object.Scale = Object.Scale * Factor
					Object.Offset = Object.Offset * Factor
				elseif Object:IsA("JointInstance") then
					-- The body-side weld frame must remain fixed; scale the
					-- accessory-side frame so the Handle stays aligned.
					local Part0InAccessory = Object.Part0 and Object.Part0:IsDescendantOf(Accessory)
					local Part1InAccessory = Object.Part1 and Object.Part1:IsDescendantOf(Accessory)
					if Part0InAccessory then
						Object.C0 = CFrame.new(Object.C0.Position * Factor) * (Object.C0 - Object.C0.Position)
					end
					if Part1InAccessory then
						Object.C1 = CFrame.new(Object.C1.Position * Factor) * (Object.C1 - Object.C1.Position)
					end
				end
			end
			local Point = Accessory.AttachmentPoint
			Accessory.AttachmentPoint = CFrame.new(Point.Position * Factor) * (Point - Point.Position)
		end)
		return Ok
	end

	-- Where the NPC's body really is, per accessory: the body part the accessory's Handle
	-- attachment lands on. Roblox R15 parts carry an OriginalSize value, so Size / OriginalSize
	-- is that part's true proportion (model scale x body scales). Without it, fall back to the
	-- model scale. Returns the factor and where it came from, for diagnostics.
	-- With the "accessories match heads" setting on, a classic head whose SpecialMesh is scaled away
	-- from the standard 1.25 carries its hats and hair with it. 1 when off or not a classic head.
	function AccessoryFit.HeadFactor(Body)
		if not (State.Fixes and State.Fixes.MatchHead) or not Body or Body.Name ~= "Head" then return 1 end
		local Mesh = Body:FindFirstChildOfClass("SpecialMesh")
		if not Mesh or Mesh.MeshType ~= Enum.MeshType.Head then return 1 end
		local Average = (Mesh.Scale.X + Mesh.Scale.Y + Mesh.Scale.Z) / 3
		if Average <= 0 then return 1 end
		return math.clamp(Average / 1.25, 0.2, 5)
	end

	function AccessoryFit.TargetScale(NPC, Accessory)
		local Handle = Accessory:FindFirstChild("Handle")
		local HandleAttachment = Handle and Handle:FindFirstChildWhichIsA("Attachment")
		local BodyAttachment = HandleAttachment and AccessoryFit.FindBodyAttachment(NPC, HandleAttachment.Name, Accessory)
		local Body = BodyAttachment and BodyAttachment.Parent
		local HeadFactor = AccessoryFit.HeadFactor(Body)
		if Body then
			local Original = Body:FindFirstChild("OriginalSize")
			if Original and Original:IsA("Vector3Value") then
				local O, S = Original.Value, Body.Size
				if O.X > 0 and O.Y > 0 and O.Z > 0 then
					local Factor = ((S.X / O.X) * (S.Y / O.Y) * (S.Z / O.Z)) ^ (1 / 3)
					return math.clamp(Factor * HeadFactor, 0.05, 20), "body part " .. Body.Name .. " Size/OriginalSize" .. (HeadFactor ~= 1 and " x head mesh" or "")
				end
			end
		end
		return math.clamp(NPC:GetScale() * HeadFactor, 0.05, 20), "model scale (no OriginalSize on the attach part)"
	end

	-- Measure first, then correct only the difference, then verify. Accessories that were not
	-- recorded as unscaled (native game accessories) are never touched.
	function AccessoryFit.Fit(NPC, Accessory)
		local Natural = Accessory:GetAttribute("FrostedNaturalGeom")
		local Now = AccessoryFit.Geometry(Accessory)
		if typeof(Natural) ~= "Vector3" or not Now then
			return false, "no recorded natural geometry (not a managed accessory)"
		end
		if Natural.X == 0 or Natural.Y == 0 or Natural.Z == 0 then
			return false, "degenerate natural geometry"
		end
		local Current = math.abs((Now.X / Natural.X) * (Now.Y / Natural.Y) * (Now.Z / Natural.Z)) ^ (1 / 3)
		if Current <= 0 then return false, "accessory measures as zero size" end
		local Target, Source = AccessoryFit.TargetScale(NPC, Accessory)
		local Factor = Target / Current
		if math.abs(Factor - 1) <= 0.01 then
			Accessory:SetAttribute("FrostedAccessoryScale", Target)
			return true, "already fits"
		end
		if not ScaleCatalogAccessory(Accessory, Factor) then
			return false, "scaling errored"
		end
		local After = AccessoryFit.Geometry(Accessory)
		local Measured = After and math.abs((After.X / Natural.X) * (After.Y / Natural.Y) * (After.Z / Natural.Z)) ^ (1 / 3) or 0
		Accessory:SetAttribute("FrostedAccessoryScale", Target)
		if math.abs(Measured / Target - 1) > 0.05 then
			warn(string.format("[Frosted NPC Avatar Changer] %s on %s: measured scale %.3f, wanted %.3f (%s)",
				Accessory.Name, NPC.Name, Measured, Target, Source))
			return false, "scale did not verify"
		end
		if State.OwnerDebug then
			print(string.format("[Frosted debug] %s on %s: scaled x%.3f (measured %.3f -> %.3f, from %s)",
				Accessory.Name, NPC.Name, Factor, Current, Measured, Source))
		end
		return true, string.format("scaled x%.3f (measured %.3f -> %.3f, from %s)", Factor, Current, Measured, Source)
	end

	local function ResizeNPC(NPC)
		Snapshot(NPC)
		BaseScale[NPC] = BaseScale[NPC] or NPC:GetScale()
		pcall(function() NPC:SetAttribute("FrostedBaseScale", BaseScale[NPC]) end)
		NPC:ScaleTo(BaseScale[NPC] * Features.Scale)
		-- Model:ScaleTo may or may not have already scaled accessories, so do not assume:
		-- measure each managed accessory and correct only the remaining difference.
		for _, Accessory in ipairs(NPC:GetChildren()) do
			if Accessory:IsA("Accessory") and Accessory:GetAttribute("FrostedWatchdogAccessory") then
				local Fitted, Info = AccessoryFit.Fit(NPC, Accessory)
				if not Fitted then
					warn("[Frosted NPC Avatar Changer] Accessory fit failed for " .. Accessory.Name .. " on " .. NPC.Name .. ": " .. tostring(Info))
				end
				local VState, VDetail = AccessoryFit.Verify(NPC, Accessory, true)
				if VState == "repaired" then
					warn("[Frosted NPC Avatar Changer] Repaired attachment of " .. Accessory.Name .. " on " .. NPC.Name .. ": " .. VDetail)
				end
			end
		end
	end

	local SizePage = TabPages.Size
	Title(SizePage, "NPC SIZE", "Resize every friendly NPC. Only you see it.")
	local SizeLabel = Create("TextLabel", {
		Size = UDim2.new(1, -24, 0, 60),
		Position = UDim2.fromOffset(12, 62),
		BackgroundColor3 = Theme.Card,
		Text = "1.0x",
		Font = Enum.Font.FredokaOne,
		TextSize = 34,
		TextColor3 = Theme.Ice,
		Parent = SizePage,
	}, { Corner(14) })

	local function SetSize(Value)
		Features.Scale = math.clamp(math.floor(Value * 100 + 0.5) / 100, 0.3, 6)
		SizeLabel.Text = Features.Scale .. "x"
		local Count = EachNPC(ResizeNPC)
		ShowToast(string.format("Size %sx on %d NPC(s)", tostring(Features.Scale), Count), Theme.Good)
	end

	local Sizes = { { "Tiny", 0.5 }, { "Small", 0.75 }, { "Normal", 1 }, { "Big", 1.5 }, { "Giant", 2.5 }, { "Titan", 4 } }
	for Index, Item in ipairs(Sizes) do
		local X = (Index - 1) % 2
		local Y = math.floor((Index - 1) / 2)
		local Button = MakeButton(SizePage, Item[1] .. "  " .. Item[2] .. "x",
			UDim2.new(X * 0.5, X == 0 and 12 or 4, 0, 134 + Y * 48), UDim2.new(0.5, -16, 0, 40), false)
		Track(Button.MouseButton1Click:Connect(function()
			SetSize(Item[2])
		end))
	end
	local Smaller = MakeButton(SizePage, "- 0.1", UDim2.fromOffset(12, 290), UDim2.new(0.5, -16, 0, 40), true)
	local Larger = MakeButton(SizePage, "+ 0.1", UDim2.new(0.5, 4, 0, 290), UDim2.new(0.5, -16, 0, 40), true)
	Track(Smaller.MouseButton1Click:Connect(function()
		SetSize(Features.Scale - 0.1)
	end))
	Track(Larger.MouseButton1Click:Connect(function()
		SetSize(Features.Scale + 0.1)
	end))

	---------------- EFFECTS ----------------
	local function ClearEffect(NPC)
		for _, Object in ipairs(NPC:GetDescendants()) do
			if Object.Name == "FrostFX" then
				Object:Destroy()
			end
		end
	end

	local function Emitter(Parent, Color, Speed, Rate, Gravity, Size)
		local Effect = Instance.new("ParticleEmitter")
		Effect.Name = "FrostFX"
		Effect.Texture = "rbxasset://textures/particles/sparkles_main.dds"
		Effect.Color = ColorSequence.new(Color)
		Effect.Size = NumberSequence.new(Size, 0)
		Effect.Speed = NumberRange.new(Speed)
		Effect.Rate = Rate
		Effect.Lifetime = NumberRange.new(1, 2)
		Effect.SpreadAngle = Vector2.new(180, 180)
		Effect.Acceleration = Vector3.new(0, Gravity, 0)
		Effect.LightEmission = 0.8
		Effect.Parent = Parent
	end

	local function AddEffect(NPC)
		ClearEffect(NPC)
		local Root = NPC:FindFirstChild("HumanoidRootPart") or NPC:FindFirstChild("Torso")
		local Name = Features.Effect
		if Name == "Off" or not Root then
			return
		end
		if Name == "Snowfall" then
			local Head = NPC:FindFirstChild("Head") or Root
			Emitter(Head, Color3.new(1, 1, 1), 2, 25, -5, 0.4)
		elseif Name == "Sparkles" then
			Emitter(Root, Theme.Warn, 3, 20, 0, 0.6)
		elseif Name == "Frost Aura" then
			Emitter(Root, Theme.Accent1, 1, 40, 3, 1.2)
		elseif Name == "Blue Fire" then
			local Fire = Instance.new("Fire")
			Fire.Name = "FrostFX"
			Fire.Color = Theme.Accent1
			Fire.SecondaryColor = Theme.Accent2
			Fire.Parent = Root
		else
			local Glow = Instance.new("Highlight")
			Glow.Name = "FrostFX"
			Glow.FillColor = Theme.Accent1
			Glow.FillTransparency = 0.75
			Glow.OutlineColor = Theme.Ice
			Glow.DepthMode = Enum.HighlightDepthMode.Occluded
			Glow:SetAttribute("Rainbow", Name == "Rainbow Glow")
			Glow.Parent = NPC
		end
	end

	local EffectsPage = TabPages.Effects
	Title(EffectsPage, "AURA EFFECTS", "Pick one aura for all friendly NPCs.")
	local Effects = { "Snowfall", "Sparkles", "Frost Aura", "Blue Fire", "Ice Glow", "Rainbow Glow", "Off" }
	for Index, Name in ipairs(Effects) do
		local Button = MakeButton(EffectsPage, Name, UDim2.fromOffset(12, 62 + (Index - 1) * 48),
			UDim2.new(1, -24, 0, 40), Name == "Off")
		Track(Button.MouseButton1Click:Connect(function()
			Features.Effect = Name
			local Count = EachNPC(AddEffect)
			ShowToast(string.format("%s on %d NPC(s)", Name, Count), Theme.Good)
		end))
	end

	---------------- NAME TAGS ----------------
	local OldDisplay = setmetatable({}, { __mode = "k" })
	local TagWatchers = setmetatable({}, { __mode = "k" })

	local function ClearTag(NPC)
		local Watchers = TagWatchers[NPC]
		if Watchers then
			for _, Connection in ipairs(Watchers) do
				pcall(function() Connection:Disconnect() end)
			end
			TagWatchers[NPC] = nil
		end
		for _, Object in ipairs(NPC:GetDescendants()) do
			if Object.Name == "FrostTag" and Object:IsA("BillboardGui") then
				Object:Destroy()
			end
		end
		local Humanoid = NPC:FindFirstChildOfClass("Humanoid")
		if Humanoid and OldDisplay[Humanoid] then
			Humanoid.DisplayDistanceType = OldDisplay[Humanoid]
			OldDisplay[Humanoid] = nil
		end
	end

	local function AddTag(NPC)
		ClearTag(NPC)
		local Head = NPC:FindFirstChild("Head")
		if not Features.Tags then
			return
		end
		if not (Head and Head:IsA("BasePart")) then
			-- Keep a lightweight watcher alive while the NPC is between heads.
			local Watchers = {}
			TagWatchers[NPC] = Watchers
			table.insert(Watchers, NPC.ChildAdded:Connect(function(Child)
				if Child.Name == "Head" or Child:IsA("Humanoid") then
					task.defer(AddTag, NPC)
				end
			end))
			table.insert(Watchers, NPC.ChildRemoved:Connect(function(Child)
				if Child.Name == "Head" or Child:IsA("Humanoid") then
					task.defer(AddTag, NPC)
				end
			end))
			return
		end
		local Humanoid = NPC:FindFirstChildOfClass("Humanoid")
		if Humanoid then
			if OldDisplay[Humanoid] == nil then
				OldDisplay[Humanoid] = Humanoid.DisplayDistanceType
			end
			Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
		end
		local Text = Features.TagText
		if Text == "" then
			Text = State.Current and ("@" .. State.Current.Name) or NPC.Name
		end
		local Tag = Create("BillboardGui", {
			Name = "FrostTag",
			Adornee = Head,
			Size = UDim2.fromOffset(180, 30),
			StudsOffset = Vector3.new(0, Head.Size.Y * 0.5 + 0.65, 0),
			MaxDistance = 120,
			AlwaysOnTop = false,
			LightInfluence = 0,
			Parent = Head,
		}, {
			Create("TextLabel", {
				Name = "TagText",
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Text = Text,
				Font = Enum.Font.FredokaOne,
				TextScaled = true,
				TextColor3 = Features.TagColor,
				TextStrokeTransparency = 0.2,
				TextStrokeColor3 = Color3.new(0, 0, 0),
			}, {
				Create("UITextSizeConstraint", { MinTextSize = 10, MaxTextSize = 18 }),
			}),
		})

		local Watchers = {}
		TagWatchers[NPC] = Watchers
		local function RefreshHead()
			if not NPC.Parent then return end
			task.defer(function()
				if NPC.Parent then AddTag(NPC) end
			end)
		end
		table.insert(Watchers, NPC.ChildAdded:Connect(function(Child)
			if Child.Name == "Head" or Child:IsA("Humanoid") then
				RefreshHead()
			end
		end))
		table.insert(Watchers, NPC.ChildRemoved:Connect(function(Child)
			if Child == Head or Child == Humanoid then
				RefreshHead()
			end
		end))
		table.insert(Watchers, Head:GetPropertyChangedSignal("Size"):Connect(function()
			if Tag.Parent == Head then
				Tag.StudsOffset = Vector3.new(0, Head.Size.Y * 0.5 + 0.65, 0)
			end
		end))
	end

	local TagsPage = TabPages.Tags
	Title(TagsPage, "NAME TAGS", "Floating names above NPCs. Leave the box empty to use the avatar's username.")
	MakeToggle("Show name tags", 62, false, function(Value)
		Features.Tags = Value
		EachNPC(AddTag)
	end, TagsPage)
	MakeToggle("Rainbow text", 104, false, function(Value)
		Features.Rainbow = Value
		EachNPC(AddTag)
	end, TagsPage)
	local TagBox = Input(TagsPage, "Custom name", UDim2.fromOffset(12, 150), UDim2.new(1, -24, 0, 38))
	Track(TagBox.FocusLost:Connect(function()
		Features.TagText = TagBox.Text:sub(1, 30)
		EachNPC(AddTag)
	end))
	SectionLabel(TagsPage, "TEXT COLOR", 200)
	local Colors = { Theme.Ice, Color3.new(1, 1, 1), Theme.Accent1, Theme.Good, Theme.Warn, Theme.Bad, Color3.fromRGB(196, 140, 255), Color3.fromRGB(255, 150, 215) }
	for Index, Color in ipairs(Colors) do
		local Swatch = Create("TextButton", {
			Size = UDim2.fromOffset(36, 36),
			Position = UDim2.fromOffset(12 + (Index - 1) * 45, 218),
			BackgroundColor3 = Color,
			Text = "",
			Parent = TagsPage,
		}, { Corner(18) })
		Track(Swatch.MouseButton1Click:Connect(function()
			Features.TagColor = Color
			EachNPC(AddTag)
		end))
	end

	---------------- TOOL CHANGER ----------------
	-- The new gear takes the EXACT CFrame (position + rotation) of the Handle it
	-- replaces, is welded to that Handle so it follows every animation, and the
	-- whole old weapon is hidden. A watchdog re-applies it if the game re-equips.
	Features.CopyHandle = true
	Features.GearRot = CFrame.new()
	Features.GearOffset = Vector3.zero
	Features.GearSize = 1

	local GearNoticeAt = setmetatable({}, { __mode = "k" })
	local function NotifyGear(NPC, Message, Color, Cooldown)
		local Now = os.clock()
		if NPC and Now - (GearNoticeAt[NPC] or 0) < (Cooldown or 4) then
			return
		end
		if NPC then GearNoticeAt[NPC] = Now end
		local Text = "Tool Changer" .. (NPC and " • " .. NPC.Name or "") .. ": " .. Message
		task.spawn(function()
			for Attempt = 1, 4 do
				local Ok = pcall(function()
					StarterGui:SetCore("SendNotification", {
						Title = "Frosted NPC Avatar Changer",
						Text = Text:sub(1, 240),
						Duration = 5,
					})
				end)
				if Ok then return end
				task.wait(0.45)
			end
			warn("[Tool Changer] " .. Text)
		end)
	end

	local function RestoreTools(NPC)
		local Swap = ToolSwaps[NPC]
		if not Swap then
			return false
		end
		for _, Object in ipairs(Swap.Added) do
			pcall(function()
				Object:Destroy()
			end)
		end
		for Object, Old in pairs(Swap.Hidden) do
			pcall(function()
				if type(Old) == "boolean" then
					Object.Enabled = Old
				else
					Object.Transparency = Old
				end
			end)
		end
		ToolSwaps[NPC] = nil
		return true
	end

	-- Real arm / hand parts only ("Handle" must NOT count as a hand)
	local function IsArm(Part)
		if not Part then
			return false
		end
		local Name = Part.Name
		return Name == "Left Arm" or Name == "Right Arm" or Name == "LeftHand" or Name == "RightHand"
			or Name:find("^Left.*Arm$") ~= nil or Name:find("^Right.*Arm$") ~= nil
	end

	local BodyParts = {}
	for _, Name in ipairs({
		"Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg", "HumanoidRootPart",
		"UpperTorso", "LowerTorso", "LeftUpperArm", "LeftLowerArm", "LeftHand",
		"RightUpperArm", "RightLowerArm", "RightHand", "LeftUpperLeg", "LeftLowerLeg",
		"LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot",
	}) do
		BodyParts[Name] = true
	end
	local function HasGripAttachment(Handle)
		for _, Child in ipairs(Handle:GetChildren()) do
			if Child:IsA("Attachment") and Child.Name:find("Grip") then
				return true
			end
		end
		return false
	end

	-- Handles inside Tools, jointed to an arm / hand, or accessories held in a grip
	local function FindHandles(NPC)
		local Found, ArmJointed = {}, {}
		for _, Joint in ipairs(NPC:GetDescendants()) do
			if Joint:IsA("JointInstance") or Joint:IsA("WeldConstraint") then
				local A, B = Joint.Part0, Joint.Part1
				if IsArm(A) and B then
					ArmJointed[B] = true
				end
				if IsArm(B) and A then
					ArmJointed[A] = true
				end
			end
		end
		for _, Object in ipairs(NPC:GetDescendants()) do
			if Object:IsA("BasePart") and Object.Name == "Handle" and not Object:FindFirstAncestor("FrostTool") then
				local Tool = Object:FindFirstAncestorOfClass("Tool")
				if Tool then
					table.insert(Found, Object)
				elseif Object:FindFirstAncestorOfClass("Accessory") then
					-- cosmetic accessories (hats, shoulder pads) are left alone
					if HasGripAttachment(Object) then
						table.insert(Found, Object)
					end
				elseif ArmJointed[Object] or IsArm(Object.Parent) then
					table.insert(Found, Object)
				end
			end
		end
		return Found
	end

	-- Every part / decal of the old weapon, so none of it is left visible
	local function OldWeapon(NPC, Handle, Tool)
		local Set, List = {}, {}
		local function Add(Object)
			if not Set[Object] and not Object:FindFirstAncestor("FrostTool") then
				Set[Object] = true
				if Object:IsA("BasePart") or Object:IsA("Decal") or Object:IsA("ParticleEmitter")
					or Object:IsA("Trail") or Object:IsA("Beam") or Object:IsA("Light")
					or Object:IsA("Fire") or Object:IsA("Smoke") or Object:IsA("Sparkles") then
					table.insert(List, Object)
				end
			end
		end

		if Tool then
			for _, Object in ipairs(Tool:GetDescendants()) do
				Add(Object)
			end
		else
			local Queue, Seen = { Handle }, { [Handle] = true }
			while #Queue > 0 do
				local Part = table.remove(Queue)
				Add(Part)
				for _, Child in ipairs(Part:GetDescendants()) do
					Add(Child)
				end
				local Ok, Joints = pcall(function()
					return Part:GetJoints()
				end)
				for _, Joint in ipairs(Ok and Joints or {}) do
					local Ok2, A, B = pcall(function()
						return Joint.Part0, Joint.Part1
					end)
					if Ok2 then
						local Other = A == Part and B or A
						if Other and Other ~= Part and not Seen[Other] and Other:IsA("BasePart")
							and Other:IsDescendantOf(NPC) and not BodyParts[Other.Name]
							and not IsArm(Other) and #List < 80 then
							Seen[Other] = true
							table.insert(Queue, Other)
						end
					end
				end
			end
		end
		Add(Handle)
		return List
	end

	local Templates = {}
	local function LoadGear(Id)
		if Templates[Id] then
			return Templates[Id]
		end
		local Ok, Objects = pcall(function()
			return getobjects("rbxassetid://" .. Id)
		end)
		if not Ok or type(Objects) ~= "table" then
			return nil
		end
		for _, Object in ipairs(Objects) do
			local Handle = Object:FindFirstChild("Handle", true)
			if Handle and Handle:IsA("BasePart") then
				local Tool = Object:IsA("Tool") and Object or Object:FindFirstChildWhichIsA("Tool", true)
				local Parts = {}
				for _, Part in ipairs(Object:GetDescendants()) do
					if Part:IsA("BasePart") and Part ~= Handle then
						table.insert(Parts, { Part = Part, Offset = Handle.CFrame:ToObjectSpace(Part.CFrame) })
					end
				end
				local Grip = Tool and Tool.Grip or CFrame.new()
				-- Prefer a real grip attachment when the catalog asset provides one.
				-- Tool.Grip remains the fallback for classic gear without attachments.
				local GripAttachment
				for _, Child in ipairs(Handle:GetDescendants()) do
					if Child:IsA("Attachment") and Child.Name:lower():find("grip") then
						if not GripAttachment or Child.Name == "RightGripAttachment"
							or Child.Name == "GripAttachment" then
							GripAttachment = Child
						end
						if Child.Name == "RightGripAttachment" then
							break
						end
					end
				end
				if GripAttachment then
					Grip = Handle.CFrame:ToObjectSpace(GripAttachment.WorldCFrame)
				end
				Templates[Id] = {
					Handle = Handle,
					Parts = Parts,
					Grip = Grip,
					GripSource = GripAttachment and "attachment" or (Tool and "tool" or "default"),
				}
				return Templates[Id]
			end
		end
		return nil
	end

	local function Clean(Source)
		Source.Archivable = true
		local Part = Source:Clone()
		for _, Child in ipairs(Part:GetDescendants()) do
			if Child:IsA("LuaSourceContainer") or Child:IsA("JointInstance") or Child:IsA("WeldConstraint")
				or Child:IsA("Sound") or Child:IsA("TouchTransmitter") or Child:IsA("BasePart") then
				Child:Destroy()
			end
		end
		Part.Anchored = false
		Part.CanCollide = false
		Part.CanTouch = false
		Part.CanQuery = false
		Part.Massless = true
		return Part
	end

	-- Builds the gear at Target, scales it around its Handle, then welds every
	-- piece to Anchor (welds are made last, once everything is in place)
	local function Attach(Template, Anchor, Target, Parent, Scale)
		local Model = Instance.new("Model")
		Model.Name = "FrostTool"

		local Core = Clean(Template.Handle)
		Core.Name = "Handle"
		-- ScaleTo scales around the PrimaryPart's pivot. Cloned gear can carry a custom
		-- PivotOffset, which would shift the scaled gear away from the grip point.
		pcall(function()
			Core.PivotOffset = CFrame.new()
		end)
		Core.CFrame = Target
		Core.Parent = Model
		Model.PrimaryPart = Core

		local Pieces = { Core }
		for _, Data in ipairs(Template.Parts) do
			local Part = Clean(Data.Part)
			Part.CFrame = Target * Data.Offset
			Part.Parent = Model
			table.insert(Pieces, Part)
		end

		Model:ScaleTo(Scale)
		-- Exact replacement-handle dimensions: preserve the original Handle's
		-- X/Y/Z size instead of only matching its longest side.
		if Anchor.Name == "Handle" and Anchor:IsA("BasePart") then
			Core.Size = Anchor.Size
		end
		Model.Parent = Parent

		for _, Part in ipairs(Pieces) do
			local Weld = Instance.new("WeldConstraint")
			Weld.Name = "FrostWeld"
			Weld.Part0 = Anchor
			Weld.Part1 = Part
			Weld.Parent = Part
		end
		return Model
	end

	-- longest side of what the handle looks like
	local function Length(Part)
		local Size = Part.Size
		local Mesh = Part:FindFirstChildOfClass("SpecialMesh")
		if Mesh and Mesh.MeshType ~= Enum.MeshType.FileMesh then
			Size *= Mesh.Scale
		end
		return math.max(Size.X, Size.Y, Size.Z)
	end

	local function HandleFit(Handle)
		local Template = Templates[Features.Gear]
		local Scale = Length(Handle) / math.max(Length(Template.Handle), 0.05)
		return math.clamp(Scale * Features.GearSize, 0.05, 20)
	end

	-- the arm / hand that is holding this handle
	local function HoldingArm(NPC, Handle)
		for _, Joint in ipairs(NPC:GetDescendants()) do
			if Joint:IsA("JointInstance") or Joint:IsA("WeldConstraint") then
				local A, B = Joint.Part0, Joint.Part1
				if B == Handle and IsArm(A) then
					return A
				elseif A == Handle and IsArm(B) then
					return B
				end
			end
		end
		if IsArm(Handle.Parent) then
			return Handle.Parent
		end
		return NPC:FindFirstChild("RightHand") or NPC:FindFirstChild("Right Arm")
	end

	-- Exact frame the ORIGINAL tool is held at, read from the joint between the arm and
	-- its Handle (Weld / Motor6D: Part0.CFrame * C0 == Part1.CFrame * C1). Unlike the
	-- standard hand frame, this also matches NPCs that hold tools with custom grips.
	local function OriginalHold(NPC, Handle)
		-- 1) Read the actual arm-to-handle joint. This captures custom NPC grips.
		for _, Joint in ipairs(NPC:GetDescendants()) do
			if Joint:IsA("JointInstance") then
				local A, B = Joint.Part0, Joint.Part1
				if B == Handle and IsArm(A) then
					return Handle.CFrame * Joint.C1, "joint"
				elseif A == Handle and IsArm(B) then
					return Handle.CFrame * Joint.C0, "joint"
				end
			end
		end

		-- 2) Match named grip attachments on the hand and old Handle.
		local Arm = HoldingArm(NPC, Handle)
		if Arm then
			local Candidates = { "RightGripAttachment", "LeftGripAttachment", "GripAttachment" }
			for _, Name in ipairs(Candidates) do
				local HandlePoint = Handle:FindFirstChild(Name, true)
				local HandPoint = Arm:FindFirstChild(Name, true)
				if HandlePoint and HandlePoint:IsA("Attachment")
					and HandPoint and HandPoint:IsA("Attachment") then
					return HandPoint.WorldCFrame, "attachment"
				end
			end
		end
		return nil, "fallback"
	end

	-- where Roblox puts the grip when a tool is equipped normally
	local function HandFrame(Arm)
		local Side = Arm.Name:find("Left") and "Left" or "Right"
		local Point = Arm:FindFirstChild(Side .. "GripAttachment")
		if Point then
			return Arm.CFrame * Point.CFrame
		end
		return Arm.CFrame * CFrame.new(0, -Arm.Size.Y / 2, 0) * CFrame.Angles(-math.pi / 2, 0, 0)
	end

	local function GripAt(Value, Scale)
		return Value.Rotation + Value.Position * Scale
	end

	-- Preserve the source gear's exact held orientation.
	-- Some tools are intentionally upside-down or angled because of their original
	-- Handle / joint position; a generic up-vector correction would flip those tools.
	-- The replacement's catalog Grip is aligned to the original grip frame instead.
	local function CorrectGearFacing(Hold, OriginalHandle, Template)
		return Hold, false
	end

	-- Estimate the complete catalog gear bounds before touching the ally's current tool.
	local function TemplateBounds(Template, Scale)
		local Min = Vector3.new(math.huge, math.huge, math.huge)
		local Max = Vector3.new(-math.huge, -math.huge, -math.huge)
		local Sources = { { Part = Template.Handle, Offset = CFrame.new() } }
		for _, Data in ipairs(Template.Parts) do
			table.insert(Sources, Data)
		end
		for _, Data in ipairs(Sources) do
			local Part, Offset = Data.Part, Data.Offset
			local Half = Part.Size * Scale * 0.5
			for X = -1, 1, 2 do
				for Y = -1, 1, 2 do
					for Z = -1, 1, 2 do
						local ScaledOffset = CFrame.new(Offset.Position * Scale) * Offset.Rotation
						local Point = ScaledOffset:PointToWorldSpace(Vector3.new(Half.X * X, Half.Y * Y, Half.Z * Z))
						Min = Vector3.new(math.min(Min.X, Point.X), math.min(Min.Y, Point.Y), math.min(Min.Z, Point.Z))
						Max = Vector3.new(math.max(Max.X, Point.X), math.max(Max.Y, Point.Y), math.max(Max.Z, Point.Z))
					end
				end
			end
		end
		return (Min + Max) * 0.5, Max - Min
	end

	-- A geometry-based quality score: compares the gear's overall size and center
	-- against the actual ally arm/hand that will hold it. This is not image recognition.
	local function ScoreArmFit(BoundsCenterWorld, BoundsSize, Arm)
		if not Arm or not Arm:IsA("BasePart") then
			return 70, "arm unavailable"
		end
		local ArmSize = Arm.Size
		local GearLongest = math.max(BoundsSize.X, BoundsSize.Y, BoundsSize.Z)
		local ArmLongest = math.max(ArmSize.X, ArmSize.Y, ArmSize.Z, 0.05)
		local SizeRatio = GearLongest / ArmLongest
		local SizeScore = math.clamp(100 - math.max(0, SizeRatio - 3) * 12, 25, 100)
		local LocalCenter = Arm.CFrame:PointToObjectSpace(BoundsCenterWorld)
		local Distance = LocalCenter.Magnitude
		local Reach = ArmSize.Magnitude * 0.75 + BoundsSize.Magnitude * 0.5
		local PositionScore = math.clamp(100 - math.max(0, Distance - Reach) * 30, 0, 100)
		local Score = math.floor(SizeScore * 0.65 + PositionScore * 0.35 + 0.5)
		local Grade = Score >= 85 and "excellent" or Score >= 65 and "good"
			or Score >= 40 and "fair" or "poor"
		return Score, Grade
	end

	-- hides one piece of the old weapon: parts / decals go invisible, effects switch off
	local function HideOld(Swap, Object)
		if Swap.Hidden[Object] ~= nil then
			return
		end
		pcall(function()
			if Object:IsA("BasePart") or Object:IsA("Decal") then
				Swap.Hidden[Object] = Object.Transparency
				Object.Transparency = 1
			else
				Swap.Hidden[Object] = Object.Enabled
				Object.Enabled = false
			end
		end)
	end

	local function SwapTools(NPC, Silent)
		RestoreTools(NPC)
		local Template = Features.Gear and Templates[Features.Gear]
		if not Template then
			return false
		end
		Snapshot(NPC)

		local Swap = { Added = {}, Hidden = {}, Seen = {}, Skipped = {}, Trackers = {}, Silent = Silent == true }
		ToolSwaps[NPC] = Swap

		local NPCScale = NPC:GetScale()
		local Pose = CFrame.new(Features.GearOffset * NPCScale) * Features.GearRot
		local Handles = FindHandles(NPC)
		local Failed = 0

		local function RegisterReplacement(Model, Anchor, Tool, Arm, FitScore)
			if not Model or not Model.PrimaryPart then return end
			table.insert(Swap.Added, Model)
			local Core = Model.PrimaryPart
			local Parts = {}
			local ObjectChecks = {}
			local VisualProperties = {
				"Material", "Color", "Transparency", "Reflectance", "CastShadow",
				"MeshId", "TextureID", "TextureId", "Scale", "Offset", "VertexColor",
				"Face", "Enabled", "Texture", "Brightness", "LightEmission", "LightInfluence",
				"Rate", "Lifetime", "Speed", "Size", "RotSpeed", "ZOffset",
				"StudsPerTileU", "StudsPerTileV", "Color3",
			}
			for _, Object in ipairs(Model:GetDescendants()) do
				local Snapshot = {
					Object = Object,
					Parent = Object.Parent,
					Name = Object.Name,
					ClassName = Object.ClassName,
					Properties = {},
				}
				for _, Property in ipairs(VisualProperties) do
					local Ok, Value = pcall(function() return Object[Property] end)
					if Ok then Snapshot.Properties[Property] = Value end
				end
				if Object:IsA("Attachment") then
					Snapshot.CFrame = Object.CFrame
				elseif Object:IsA("BasePart") then
					local Weld
					for _, Child in ipairs(Object:GetChildren()) do
						if Child:IsA("WeldConstraint") and Child.Part0 == Anchor and Child.Part1 == Object then
							Weld = Child
							break
						end
					end
					table.insert(Parts, {
						Part = Object,
						Size = Object.Size,
						Relative = Core.CFrame:ToObjectSpace(Object.CFrame),
						Weld = Weld,
					})
				end
				table.insert(ObjectChecks, Snapshot)
			end
			Swap.Trackers[Model] = {
				Anchor = Anchor,
				AnchorParent = Anchor.Parent,
				ModelParent = Model.Parent,
				AnchorSize = Anchor.Size,
				ExpectedPivot = Anchor.CFrame:ToObjectSpace(Model:GetPivot()),
				Core = Core,
				CoreSize = Core.Size,
				Parts = Parts,
				ObjectChecks = ObjectChecks,
				OriginalTool = Tool,
				Arm = Arm,
				NPC = NPC,
				ArmSize = Arm and Arm.Size or nil,
				FitScore = FitScore,
			}
		end

		for _, Handle in ipairs(Handles) do
			Swap.Seen[Handle] = true
			local Tool = Handle:FindFirstAncestorOfClass("Tool")
			local Scale = HandleFit(Handle)

			-- Copy mode preserves the original Handle frame; grip mode aligns the
			-- replacement's grip point with the original joint / attachment frame.
			local Target = Handle.CFrame
			local Arm = HoldingArm(NPC, Handle)
			local LocalCenter, BoundsSize = TemplateBounds(Template, Scale)
			if not Features.CopyHandle then
				local Hold, HoldSource = OriginalHold(NPC, Handle)
				if not Hold then
					if Tool then
						Hold = Handle.CFrame * GripAt(Tool.Grip, NPCScale)
					elseif Arm then
						Hold = HandFrame(Arm)
					else
						Hold = Handle.CFrame
					end
					HoldSource = "fallback"
				end

				-- The original tool's joint is the preferred reference, but some NPC
				-- rigs have stale / unusual grip offsets. Compare it with the actual
				-- hand grip frame and use the hand-aligned candidate only when its
				-- geometry fit is clearly better. This preserves legitimate custom grips.
				if Arm and HoldSource ~= "fallback" then
					local HandHold = HandFrame(Arm)
					local OriginalCandidate = CorrectGearFacing(Hold, Handle, Template)
					local HandCandidate = CorrectGearFacing(HandHold, Handle, Template)
					local OriginalTarget = OriginalCandidate * GripAt(Template.Grip, Scale):Inverse() * Pose
					local HandTarget = HandCandidate * GripAt(Template.Grip, Scale):Inverse() * Pose
					local OriginalFit = ScoreArmFit(
						(OriginalTarget * CFrame.new(LocalCenter * Scale)).Position,
						BoundsSize * Scale, Arm
					)
					local HandFit = ScoreArmFit(
						(HandTarget * CFrame.new(LocalCenter * Scale)).Position,
						BoundsSize * Scale, Arm
					)
					if HandFit >= OriginalFit + 8 then
						Hold = HandCandidate
						HoldSource = "hand-alignment"
					else
						Hold = OriginalCandidate
					end
				else
					Hold = CorrectGearFacing(Hold, Handle, Template)
				end
				Target = Hold * GripAt(Template.Grip, Scale):Inverse()
			end

			local FinalTarget = Target * Pose
			local FitScore, FitGrade = ScoreArmFit((FinalTarget * CFrame.new(LocalCenter * Scale)).Position, BoundsSize * Scale, Arm)
			if FitScore < 25 then
				Swap.Skipped[Handle] = true
				Failed += 1
				if not Silent then
					NotifyGear(NPC, "fit check rejected gear (" .. FitGrade .. ", " .. FitScore .. "/100); original kept", Theme.Warn, 5)
				end
			else
				local Ok, Model = pcall(Attach, Template, Handle, FinalTarget, Handle, Scale)
				if Ok and Model then
					RegisterReplacement(Model, Handle, Tool, Arm, FitScore)
					for _, Object in ipairs(OldWeapon(NPC, Handle, Tool)) do
						HideOld(Swap, Object)
					end
					if not Silent and FitScore < 55 then
						NotifyGear(NPC, "arm fit is " .. FitGrade .. " (" .. FitScore .. "/100)", Theme.Warn, 5)
					end
				else
					Failed += 1
				end
			end
		end

		if #Handles == 0 and Features.EmptyHands then
			local Arm = NPC:FindFirstChild("RightHand") or NPC:FindFirstChild("Right Arm")
			if Arm then
				local Scale = math.clamp(NPCScale * Features.GearSize, 0.05, 20)
				local Target = HandFrame(Arm) * GripAt(Template.Grip, Scale):Inverse() * Pose
				local Ok, Model = pcall(Attach, Template, Arm, Target, NPC, Scale)
				if Ok and Model then
					local BoundsFrame, BoundsSize = Model:GetBoundingBox()
					local FitScore, FitGrade = ScoreArmFit(BoundsFrame.Position, BoundsSize, Arm)
					RegisterReplacement(Model, Arm, nil, Arm, FitScore)
					if not Silent and FitScore < 55 then
						NotifyGear(NPC, "empty-hand fit is " .. FitGrade .. " (" .. FitScore .. "/100)", Theme.Warn, 5)
					end
				else
					Failed += 1
				end
			end
		end

		if Failed > 0 then
			if not Silent and next(Swap.Skipped) == nil then
				NotifyGear(NPC, tostring(Failed) .. " replacement(s) failed to build", Theme.Bad)
			end
		elseif #Swap.Added > 0 then
			-- Only notify the initial/manual apply; watchdog repairs notify separately.
			if not Silent then NotifyGear(NPC, tostring(#Swap.Added) .. " replacement(s) applied", Theme.Good, 1.5) end
		end
		return #Swap.Added > 0
	end

	-- Nanobot watchdog: every 1.5 seconds, inspect each active replacement.
	-- Healthy gear is left completely untouched; only detected faults trigger a rebuild.
	-- A per-NPC lock prevents overlapping repair attempts if a rebuild yields or errors.
	local WatchClock = 0
	local Repairing = setmetatable({}, { __mode = "k" })
	local function CheckReplacement(Model, Check)
		if not Model or not Model.Parent or not Model:IsDescendantOf(workspace) then
			return false, "replacement removed"
		end
		if not Check then
			return false, "replacement tracker missing"
		end
		if Model.Parent ~= Check.ModelParent then
			return false, "replacement was reparented"
		end
		if not Check.Anchor or not Check.Anchor.Parent
			or not Check.Core or not Check.Core.Parent then
			return false, "anchor or core missing"
		end
		if Model.PrimaryPart ~= Check.Core then
			return false, "primary part changed"
		end
		if Check.Arm then
			if not Check.Arm.Parent or not Check.Arm:IsDescendantOf(Check.NPC) then
				return false, "ally holding arm missing"
			end
			if Check.ArmSize and (Check.Arm.Size - Check.ArmSize).Magnitude > 0.05 then
				return false, "ally arm size changed"
			end
			-- Do not score live arm-to-gear distance here. Attack / reload animations
			-- can move the arm away from the gear's initial hold pose temporarily.
			-- Initial fit is checked during SwapTools; the watchdog only verifies
			-- stable gear integrity and the continued existence/size of the arm.
		end
		if Check.Anchor.Parent ~= Check.AnchorParent then
			return false, "original Handle reparented"
		end
		local AnchorDelta = Check.Anchor.Size - Check.AnchorSize
		if math.abs(AnchorDelta.X) > 0.015 or math.abs(AnchorDelta.Y) > 0.015
			or math.abs(AnchorDelta.Z) > 0.015 then
			return false, "original Handle resized"
		end
		local SizeDelta = Check.Core.Size - Check.CoreSize
		if math.abs(SizeDelta.X) > 0.015 or math.abs(SizeDelta.Y) > 0.015
			or math.abs(SizeDelta.Z) > 0.015 then
			return false, "replacement Handle size changed"
		end
		-- Never compare/reposition the replacement against the live Handle during
		-- watchdog scans. The Handle follows ally attack/reload animation poses;
		-- the replacement is welded to it, so the weld and structure checks below
		-- are the reliable integrity checks without fighting the animation.
		-- Only validate the parts we created and registered. Some NPC/gear
		-- systems can insert extra visual BaseParts into the replacement model;
		-- those additions are not evidence that our welded gear is broken.
		for _, PartCheck in ipairs(Check.Parts or {}) do
			local Part = PartCheck.Part
			if Part and Part.Parent and Part:IsDescendantOf(Model) then
				if Part.Anchored or Part.CanCollide or Part.CanTouch
					or Part.CanQuery or not Part.Massless then
					return false, "gear part physics flags changed"
				end
			end
		end
		if Check.Core.Anchored or Check.Core.CanCollide or Check.Core.CanTouch
			or Check.Core.CanQuery or not Check.Core.Massless then
			return false, "replacement Handle physics flags changed"
		end
		local ExpectedObjects = Check.ObjectChecks or {}
		local ActualObjects = Model:GetDescendants()
		if #ActualObjects ~= #ExpectedObjects then
			return false, "replacement structure changed"
		end
		for _, ObjectCheck in ipairs(ExpectedObjects) do
			local Object = ObjectCheck.Object
			if not Object or not Object.Parent or not Object:IsDescendantOf(Model) then
				return false, "replacement component removed"
			end
			if Object.Parent ~= ObjectCheck.Parent or Object.Name ~= ObjectCheck.Name
				or Object.ClassName ~= ObjectCheck.ClassName then
				return false, "replacement component reparented or renamed"
			end
			if ObjectCheck.CFrame and Object:IsA("Attachment") then
				local Delta = Object.CFrame:ToObjectSpace(ObjectCheck.CFrame)
				local _, Angle = Delta:ToAxisAngle()
				if Delta.Position.Magnitude > 0.015 or math.abs(Angle) > math.rad(1) then
					return false, "gear attachment shifted"
				end
			end
			for Property, Expected in pairs(ObjectCheck.Properties) do
				local Ok, Current = pcall(function() return Object[Property] end)
				if not Ok or Current ~= Expected then
					return false, "gear visual property changed (" .. Property .. ")"
				end
			end
		end

		for _, PartCheck in ipairs(Check.Parts or {}) do
			local Part = PartCheck.Part
			if not Part or not Part.Parent or not Part:IsDescendantOf(Model) then
				return false, "gear piece missing"
			end
			local Delta = Part.Size - PartCheck.Size
			if math.abs(Delta.X) > 0.015 or math.abs(Delta.Y) > 0.015
				or math.abs(Delta.Z) > 0.015 then
				return false, "gear piece resized"
			end
			if Part.Anchored or Part.CanCollide or Part.CanTouch or Part.CanQuery or not Part.Massless then
				return false, "gear physics settings changed"
			end
			-- Avoid frozen-CFrame geometry comparisons while the ally is animated;
			-- validate that each part and its weld still exist and remain connected.
			local Weld = PartCheck.Weld
			if not Weld or not Weld.Parent or not Weld.Enabled or Weld.Part0 ~= Check.Anchor or Weld.Part1 ~= Part then
				return false, "weld missing or disconnected"
			end
		end
		return true
	end

	Track(RunService.Heartbeat:Connect(function(Delta)
		if not Features.Gear then return end
		WatchClock += Delta
		if WatchClock < 1.5 then return end
		WatchClock = 0

		for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
			if not NPC:IsA("Model") then continue end
			local Swap = ToolSwaps[NPC]
			local Broken, Reason = Swap == nil, "replacement state missing"
			if Swap then
				local CurrentHandles = FindHandles(NPC)
				local EmptyHandArm = NPC:FindFirstChild("RightHand") or NPC:FindFirstChild("Right Arm")
				local HasUnprocessedHandle = false
				for _, Handle in ipairs(CurrentHandles) do
					if not Swap.Skipped[Handle] then
						HasUnprocessedHandle = true
						break
					end
				end
				if #Swap.Added == 0 and (HasUnprocessedHandle or (Features.EmptyHands and EmptyHandArm and #CurrentHandles == 0 and not next(Swap.Skipped))) then
					Broken, Reason = true, "replacement missing"
				end
				-- Skipped handles stay skipped until a deliberate reapply. Do not
				-- rerun arm-fit preflight during watchdog scans: attack / reload
				-- animations move the arm and can temporarily change the fit score.
				for _, Model in ipairs(Swap.Added) do
					local Valid, Why = CheckReplacement(Model, Swap.Trackers and Swap.Trackers[Model])
					if not Valid then
						Broken, Reason = true, Why
						break
					end
				end
				if not Broken then
					for Handle in pairs(Swap.Seen) do
						if not Handle.Parent or not Handle:IsDescendantOf(NPC) then
							Broken, Reason = true, "original Handle removed"
							break
						end
					end
				end
				if not Broken then
					for _, Handle in ipairs(FindHandles(NPC)) do
						if not Swap.Seen[Handle] then
							Broken, Reason = true, "new Handle detected"
							break
						end
					end
				end
				if not Broken then
					local SourceChanged = false
					for Object, Old in pairs(Swap.Hidden) do
						pcall(function()
							if type(Old) == "boolean" then
								if Object.Enabled then Object.Enabled = false; SourceChanged = true end
							elseif Object.Transparency < 1 then
								Object.Transparency = 1
								SourceChanged = true
							end
						end)
					end
					if SourceChanged then
						NotifyGear(NPC, "original gear visibility corrected", Theme.Warn, 8)
					end
				end
			end

			-- No fault: do not rebuild, touch the gear, or send a notification.
			if Broken and not Repairing[NPC] then
				Repairing[NPC] = true
				local Repaired = false
				local Ok, Result = pcall(function()
					-- Rebuild only this NPC's gear; keep the normal apply toast suppressed.
					Repaired = SwapTools(NPC, true)
				end)
				Repairing[NPC] = nil
				if not Ok then
					NotifyGear(NPC, "repair error: " .. tostring(Result):sub(1, 70), Theme.Bad, 6)
				elseif Repaired then
					NotifyGear(NPC, "detected " .. tostring(Reason) .. " • nanobot repair complete", Theme.Good, 4)
				else
					NotifyGear(NPC, tostring(Reason) .. " • repair needs attention", Theme.Bad, 6)
				end
			end
		end
	end))

	-- CHANGELOG PAGE (shown on navigation page 2)
	local ChangelogScroll = Create("ScrollingFrame", {
		Name = "ChangelogEntries",
		Size = UDim2.new(1, -24, 1, -16),
		Position = UDim2.fromOffset(12, 8),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 4,
		ScrollBarImageColor3 = Theme.Ice,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		Parent = ChangelogPage,
	}, {
		Create("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }),
	})
	local function ChangelogEntry(Version, Date, Details, Order)
		local Card = Create("Frame", {
			Name = "Changelog_" .. Version:gsub("[^%w]", ""),
			Size = UDim2.new(1, -8, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundColor3 = Theme.Card,
			BorderSizePixel = 0,
			LayoutOrder = Order,
			Parent = ChangelogScroll,
		}, {
			Corner(12),
			Create("UIStroke", { Color = Theme.Ice, Thickness = 1, Transparency = 0.88 }),
		})
		Create("TextLabel", {
			Size = UDim2.new(1, -24, 0, 24),
			Position = UDim2.fromOffset(12, 8),
			BackgroundTransparency = 1,
			Text = Version .. "  •  " .. Date,
			Font = Enum.Font.GothamBold,
			TextSize = 13,
			TextColor3 = Theme.Ice,
			TextXAlignment = Enum.TextXAlignment.Left,
			Parent = Card,
		})
		Create("TextLabel", {
			Size = UDim2.new(1, -24, 0, 0),
			Position = UDim2.fromOffset(12, 36),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Text = Details,
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextColor3 = Theme.Text,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top,
			Parent = Card,
		})
		local Padding = Create("UIPadding", {
			PaddingBottom = UDim.new(0, 10),
			Parent = Card,
		})
	end
	ChangelogEntry("V7 \u{2022} NPC Browser, Diagnostics & Share Codes", "New",
		"\u{2022} NPC BROWSER tab: live list of friendly NPCs with a filter, plus a detail panel (health, rig, distance, height, accessories, tools, shirt / pants / face IDs). Actions: focus camera, highlight, add or remove from targets, go to NPC, copy name and path. EnemyFolder is not listed.\n\u{2022} DIAGNOSTICS tab: which executor functions are available (files, clipboard, HTTP, hidden GUI, custom assets), live FPS / NPC / GUI numbers and a copyable report.\n\u{2022} APPEARANCE: export your whole look as a share code and import one from a friend. Import only accepts known settings.\n\u{2022} New Studio look on every tab (window rim, title-bar breadcrumb, card outlines, focus-highlighted inputs) and the Classic Shirt / Pants catalog on the Clothing tab.\n\u{2022} STATUS BAR along the bottom: NPC count, target mode, auto-apply, FPS and undo state, plus your interface key.\n\u{2022} APPEARANCE: choose your own show / hide key.\n\u{2022} NPC Browser: target all shown / clear targets, numbered duplicates. Diagnostics: executor name and a real file save test.\n\u{2022} Page headers redesigned on the tabs that use the shared header.\n\u{2022} SETTINGS: Anti-Transparency makes see-through limbs solid again and removes extra parts inside them; accessories from the avatar applier are never touched (undo on the Control tab).\n\u{2022} SETTINGS (now scrolls): AVATAR FIXES - always show applied accessories (until you restore originals), accessories match their heads, fix incorrect head meshes. All on by default.\n\u{2022} V6 file is unchanged. Nothing was removed.", -4)
	ChangelogEntry("V6 \u{2022} Appearance Studio & New Design Language", "New",
		"\u{2022} New APPEARANCE tab with 12 customization features, a live preview, APPLY & SAVE and RESET ALL. Settings autosave where the executor allows files.\n\u{2022} Themes: Christmas, Slate, Midnight, Ocean, Rose, Forest, Ember. Accent colour picker. Animated backgrounds (Aurora / Particles / Pulse).\n\u{2022} Custom cursor, button animation styles, GUI blur, UI scaling, corner roundness, notification customizer (time / position / style) and optional interface sounds.\n\u{2022} Sidebar customization (labels, indicator, row size, headers, transparency, page transition, remember last tab) and saveable profile presets.\n\u{2022} New design language on every tab: accent section markers, consistent cards, unified button / toggle / input animation, faster or slower transitions on request.\n\u{2022} Clothing tint now uses the shared colour picker. Nothing was removed.", -3)
	ChangelogEntry("MAJOR \u{2022} Control Center, Themes & Announcements", "New",
		"\u{2022} New CONTROL tab: switch between the Christmas and Slate themes (also the \u{25D0} button in the title bar; your choice is remembered).\n\u{2022} Sidebar grouped into AVATAR / BUILD / SYSTEM with an accent bar on the active tab. Settings moved into the SYSTEM group.\n\u{2022} Global search in the title bar finds tabs and tools.\n\u{2022} Target NPCs: change only the allies you tick instead of everyone.\n\u{2022} One-step UNDO for avatar, accessory and clothing changes.\n\u{2022} Backup: export/import your saved presets and settings.\n\u{2022} Owner tab can compose the announcement.json for the global announcement banner.", -2)
	ChangelogEntry("Accessories \u{2022} Attachments, Preset Delete & Owner Tools", "New",
		"\u{2022} Accessories now attach only to real body attachments (never to another accessory's Handle); wrong welds are detected and rebuilt.\n\u{2022} Accessory presets can be deleted (two-step confirm); the built-in WCRS preset is protected.\n\u{2022} Accessories page: REPAIR ATTACHMENTS, RE-FIT SIZE and REMOVE ALL buttons for everyone.\n\u{2022} OWNER tab (code) now holds only the sensitive tools: diagnostics dump, debug logging and erasing saved presets.", -1)
	ChangelogEntry("Reliability \u{2022} Inserter, Sound, Toasts & Recovery", "New",
		"\u{2022} Accessory ID inserter now lives in a bottom dock on the Accessories page, built before other sections can fail, never overlapping other controls; insert handler is error-guarded.\n\u{2022} Damaged sound now plays independently of the appearance lock, restarts on repeated hits, preloads and reports load failures.\n\u{2022} Toasts slide in properly, ignore blank text and stale timers.\n\u{2022} Failed avatar applies restore only the affected NPC from its snapshot; Apply can no longer stay stuck on WORKING; accessory equips isolate each NPC.", 0)
	ChangelogEntry("Avatar Changer • Unparented Template Fix", "Latest",
		"• Allows avatar models returned by Roblox's user-avatar model API to be used as unparented templates.\n• Removes invalid Parent checks that rejected valid loaded avatar models before applying them to NPCs.\n• Keeps NPC validation, retry handling, and stale-request cancellation.", 1)
	ChangelogEntry("Tool Changer • Preserve Original Gear Orientation", "Previous",
		"• Removes generic upside-down auto-rotation that could incorrectly flip tools whose original Handle / joint position is intentionally angled.\n• Aligns the replacement catalog Grip to the original held frame without forcing a universal upward-facing direction.\n• Preserves intentional tool orientation while retaining the existing hand-alignment comparison.", 1)
	ChangelogEntry("Watchdog • Attack Animation Stability", "Latest",
		"• Stops rechecking live arm-to-gear distance and skipped-handle fit scores during watchdog scans.\n• Keeps fit assessment during initial apply or deliberate reapply, while preserving structural, weld, size, physics, visual, and relative-position integrity checks.\n• Prevents normal attack / reload movement from triggering unnecessary nanobot rebuilds.", 1)
	ChangelogEntry("Tool Changer • Initial Grip Position Correction", "Previous",
		"• Compares the original tool's grip reference against the NPC's actual hand grip frame during initial placement.\n• Uses hand alignment only when its geometry fit is clearly better, preserving valid custom grip positions.\n• Applies to initial gear placement; existing copy-handle mode remains unchanged.", 1)
	ChangelogEntry("Watchdog • Deep Structure & Visual Scan", "Previous",
		"• Records every replacement descendant and checks for missing, added, renamed, or reparented components.\n• Monitors visual properties, mesh/texture settings, attachments, and component state in addition to existing weld, size, physics, and alignment checks.\n• Any detected integrity change triggers the existing targeted nanobot rebuild; healthy gear remains untouched.", 1)
	ChangelogEntry("Startup • Full Frosted Boot Console", "New",
		"• Replaces the old compact card with a full-screen Frosted terminal layout, background grid, animated scan line, large branding, and redesigned progress console.", 2)
	ChangelogEntry("Watchdog • Expanded Integrity Scan", "Previous",
		"• Detects unexpected gear parts and changes to CanQuery, Massless, collision, touch, and anchoring flags.\n• Checks the replacement Handle's physics flags as well as every attached part.\n• Keeps the 1.5-second scan and repairs only when an integrity fault is detected.", 1)
	ChangelogEntry("Startup • Frosted Loading Screen", "New",
		"• Previous gradient accent, animated border, clearer build label, and smoother progress presentation.", 3)
	ChangelogEntry("Tool Changer • Automatic Position Correction", "Previous",
		"• Detects small and moderate replacement-gear position drift during watchdog scans.\n• Moves gear back to its saved position relative to the original Handle without rebuilding healthy gear.\n• Preserves current rotation and rebuilds only when gear is severely displaced.", 3)
	ChangelogEntry("Tool Changer • Automatic Facing Correction", "Previous",
		"• Detects when replacement gear's up direction is strongly opposite to the original held gear.\n• Rotates only the replacement around its grip point to correct an upside-down pose.\n• Leaves gear orientation unchanged when the original pose does not clearly indicate an upward-facing direction.", 4)
	ChangelogEntry("Tool Changer • Nanobot Watchdog", "Previous",
		"• Scans ally gear every 1.5 seconds.\n• Repairs detected replacement, weld, alignment, and arm-fit faults automatically.\n• Leaves healthy gear untouched and stays idle when no errors are found.\n• Prevents overlapping repair attempts per NPC.\n• Uses CoreGui notifications for repair results.", 2)
	ChangelogEntry("Tool Changer • Fit Assessment", "Previous",
		"• Checks replacement gear bounds against the ally's holding arm before swapping.\n• Rechecks arm fit during watchdog scans.\n• Keeps the original gear when the preflight fit check rejects a replacement.", 2)
	ChangelogEntry("Name Tags & Avatar Changer", "Previous",
		"• Reattaches name tags when NPC heads are replaced and adjusts their height when head size changes.\n• Adds retry handling for incomplete NPC spawns and cancels stale appearance requests.", 3)

	-- PERSONAL FEEDBACK COMPOSER
	-- This prepares a message for the user to copy into ChatGPT; it does not
	-- transmit anything automatically or expose a webhook / external endpoint.
	Title(FeedbackPage, "SEND FEEDBACK", "Write what happened, prepare a clear message, then paste it into your ChatGPT conversation.")
	local FeedbackInput = Create("TextBox", {
		Name = "FeedbackInput",
		Size = UDim2.new(1, -24, 0, 112),
		Position = UDim2.fromOffset(12, 64),
		BackgroundColor3 = Theme.Card,
		Text = "",
		PlaceholderText = "Describe the issue, suggestion, or change you want...",
		PlaceholderColor3 = Theme.Muted,
		ClearTextOnFocus = false,
		MultiLine = true,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		Font = Enum.Font.Gotham,
		TextSize = 12,
		TextColor3 = Theme.Text,
		Parent = FeedbackPage,
	}, {
		Corner(10),
		Create("UIPadding", {
			PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10),
			PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8),
		}),
	})
	local FormalFeedback = true
	local FormalToggle = MakeToggle("Formal message (clear, polite format)", 184, true, function(Value)
		FormalFeedback = Value
	end, FeedbackPage)
	local PrepareFeedback = MakeButton(FeedbackPage, "Prepare Feedback", UDim2.fromOffset(12, 226), UDim2.new(1, -24, 0, 36), true)
	local FeedbackOutput = Create("TextBox", {
		Name = "PreparedFeedback",
		Size = UDim2.new(1, -24, 0, 126),
		Position = UDim2.fromOffset(12, 270),
		BackgroundColor3 = Theme.Card,
		Text = "",
		PlaceholderText = "Your prepared feedback will appear here.",
		PlaceholderColor3 = Theme.Muted,
		ClearTextOnFocus = false,
		MultiLine = true,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		TextEditable = false,
		Font = Enum.Font.Gotham,
		TextSize = 11,
		TextColor3 = Theme.Text,
		Parent = FeedbackPage,
	}, {
		Corner(10),
		Create("UIPadding", {
			PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10),
			PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8),
		}),
	})
	local CopyFeedback = MakeButton(FeedbackPage, "Copy Message", UDim2.fromOffset(12, 406), UDim2.new(1, -24, 0, 34), false)
	local FeedbackHint = Create("TextLabel", {
		Size = UDim2.new(1, -24, 0, 28),
		Position = UDim2.fromOffset(12, 444),
		BackgroundTransparency = 1,
		Text = "Personal tool • Nothing is sent automatically. Paste the prepared message into ChatGPT.",
		Font = Enum.Font.Gotham,
		TextSize = 10,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = Theme.SubText,
		Parent = FeedbackPage,
	})
	PrepareFeedback.MouseButton1Click:Connect(function()
		local Message = FeedbackInput.Text:gsub("^%s+", ""):gsub("%s+$", "")
		if Message == "" then
			ShowToast("Write your feedback first", Theme.Warn)
			return
		end
		if FormalFeedback then
			FeedbackOutput.Text = "Hello ChatGPT,\n\nI would like to provide feedback regarding the Frosted NPC Avatar Changer.\n\nFeedback:\n" .. Message .. "\n\nPlease review the details above and help identify an appropriate solution. Thank you."
		else
			FeedbackOutput.Text = Message
		end
		ShowToast(FormalFeedback and "Formal feedback prepared" or "Feedback prepared", Theme.Good)
	end)
	CopyFeedback.MouseButton1Click:Connect(function()
		if FeedbackOutput.Text == "" then
			ShowToast("Prepare your feedback first", Theme.Warn)
			return
		end
		local Copied = false
		local Ok = pcall(function()
			if type(setclipboard) == "function" then
				setclipboard(FeedbackOutput.Text)
				Copied = true
			elseif type(toclipboard) == "function" then
				toclipboard(FeedbackOutput.Text)
				Copied = true
			end
		end)
		if Ok and Copied then
			ShowToast("Feedback copied • paste it into ChatGPT", Theme.Good)
		else
			FeedbackOutput:CaptureFocus()
			FeedbackOutput.CursorPosition = #FeedbackOutput.Text + 1
			FeedbackOutput.SelectionStart = 1
			ShowToast("Select the prepared text and copy it manually", Theme.Warn, 5)
		end
	end)


	local ClothingPage = TabPages.Clothing
	Title(ClothingPage, "NPC CLOTHING ADDER", "Apply any shirt and pants IDs; future friendly NPC spawns will keep that outfit. EnemyFolder is excluded.")

	local AutoClothingShirtId = 17417478832
	local AutoClothingPantsId = 17417459614
	local PresetLabel = Create("TextLabel", {
		Size = UDim2.new(1, -210, 0, 30), Position = UDim2.fromOffset(12, 62),
		BackgroundTransparency = 1, Text = "CLOTHING PRESETS",
		Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = Theme.Ice,
		TextXAlignment = Enum.TextXAlignment.Left, Parent = ClothingPage,
	})
	local ShirtBox = Input(ClothingPage, "Shirt ID", UDim2.fromOffset(12, 98), UDim2.new(1, -24, 0, 34))
	local PantsBox = Input(ClothingPage, "Pants ID", UDim2.fromOffset(12, 140), UDim2.new(1, -24, 0, 34))
	ShirtBox.Text = tostring(AutoClothingShirtId)
	PantsBox.Text = tostring(AutoClothingPantsId)

	-- Custom preset slots are session-local; users can save the IDs currently in the boxes
	-- and load them again without changing the existing Apply workflow.
	local ClothingPresets = {}
	local ClothingPresetFile = "FrostedClothingPresets_" .. tostring(LocalPlayer.UserId) .. ".json"
	local function SaveClothingPresets()
		if type(writefile) ~= "function" then return false end
		local Ok = pcall(function()
			local ToSave = {}
			for Slot = 1, 3 do
				local Preset = ClothingPresets[Slot]
				if type(Preset) == "table" and tonumber(Preset.Shirt) and tonumber(Preset.Pants) then
					ToSave[tostring(Slot)] = { Shirt = tonumber(Preset.Shirt), Pants = tonumber(Preset.Pants) }
				end
			end
			writefile(ClothingPresetFile, HttpService:JSONEncode({ Version = 1, Slots = ToSave }))
		end)
		return Ok
	end
	local function LoadClothingPresets()
		if type(isfile) ~= "function" or type(readfile) ~= "function" then return end
		local Exists = false
		pcall(function() Exists = isfile(ClothingPresetFile) end)
		if not Exists then return end
		local Ok, Data = pcall(function() return HttpService:JSONDecode(readfile(ClothingPresetFile)) end)
		if not Ok or type(Data) ~= "table" or type(Data.Slots) ~= "table" then return end
		for Slot = 1, 3 do
			local Preset = Data.Slots[tostring(Slot)]
			if type(Preset) == "table" and tonumber(Preset.Shirt) and tonumber(Preset.Pants) then
				ClothingPresets[Slot] = { Shirt = tonumber(Preset.Shirt), Pants = tonumber(Preset.Pants) }
			end
		end
	end
	LoadClothingPresets()
	local SavePresetButtons, LoadPresetButtons = {}, {}
	for Slot = 1, 3 do
		local X = UDim2.new((Slot - 1) / 3, 12, 0, 278)
		local W = UDim2.new(1 / 3, -20, 0, 32)
		SavePresetButtons[Slot] = MakeButton(ClothingPage, "SAVE SLOT " .. Slot, X, W, false)
		LoadPresetButtons[Slot] = MakeButton(ClothingPage, "LOAD SLOT " .. Slot,
			UDim2.new((Slot - 1) / 3, 12, 0, 316), W, false)
	end
	local PresetButton = MakeButton(ClothingPage, "LOAD WCRS PRESET", UDim2.fromOffset(12, 236), UDim2.new(1, -24, 0, 34), false)
	local ApplyButton = MakeButton(ClothingPage, "WEAR OUTFIT", UDim2.fromOffset(12, 184), UDim2.new(1, -24, 0, 42), true)
	Create("TextLabel", {
		Size = UDim2.new(1, -24, 0, 48), Position = UDim2.fromOffset(12, 356),
		BackgroundTransparency = 1,
		Text = "Enter IDs or choose items from the catalog, then press WEAR OUTFIT to dress friendly NPCs. Wearing an outfit also keeps it applied to future friendly NPCs. Save and load custom outfit slots below.",
		Font = Enum.Font.Gotham, TextSize = 10, TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
		TextColor3 = Theme.SubText, Parent = ClothingPage,
	})

	local AutoClothingEnabled = false
	local ClothingApplyTokens = setmetatable({}, { __mode = "k" })
	local ClothingWatchers = setmetatable({}, { __mode = "k" })
	local ClothingPropertyWatchers = setmetatable({}, { __mode = "k" })
	local ClothingTemplateCache = {}
	local ClothingResolving = {}

	local function ClothingOn()
		return AutoClothingEnabled and not State.ClothingAutoOff
	end

	-- Accept both classic clothing catalog item IDs and raw template/texture IDs.
	-- Catalog items are resolved through the executor's getobjects API (never
	-- game:GetObjects, which caused the Roblox notification/error in earlier builds).
	-- Raw texture IDs are assigned directly, matching Dominion Outfit Fix.
	local function ResolveClothingTemplate(IsShirt)
		local Class = IsShirt and "Shirt" or "Pants"
		local Property = IsShirt and "ShirtTemplate" or "PantsTemplate"
		local AssetId = math.floor(tonumber(IsShirt and AutoClothingShirtId or AutoClothingPantsId) or 0)
		if AssetId <= 0 then
			return nil, "invalid " .. Class .. " ID"
		end

		local Key = Class .. ":" .. tostring(AssetId)
		if ClothingTemplateCache[Key] then
			return ClothingTemplateCache[Key]
		end

		-- These are the exact texture IDs used by the working Dominion Outfit Fix.
		-- MarketplaceService can describe them as classic-clothing assets, but they
		-- are already valid ShirtTemplate/PantsTemplate values and must not be
		-- sent through catalog-item extraction.
		local KnownTextureId = (IsShirt and AssetId == 17417478832)
			or (not IsShirt and AssetId == 17417459614)
		if KnownTextureId then
			local Template = "rbxassetid://" .. tostring(AssetId)
			ClothingTemplateCache[Key] = Template
			return Template
		end

		-- Try object extraction first instead of relying on GetProductInfo to
		-- identify the catalog type. Some executors/games return incomplete product
		-- metadata, which previously caused catalog IDs to be mistaken for texture IDs.
		if type(getobjects) == "function" then
			local LoadOk, Objects = pcall(getobjects, "rbxassetid://" .. tostring(AssetId))
			if LoadOk and type(Objects) == "table" then
				local Template
				local ExtractOk = pcall(function()
					for _, Object in ipairs(Objects) do
						if typeof(Object) == "Instance" then
							local Clothing = Object:IsA(Class) and Object or Object:FindFirstChildWhichIsA(Class, true)
							if Clothing then
								local Value = Clothing[Property]
								local Digits = type(Value) == "string" and Value:match("%d+")
								if Digits and tonumber(Digits) > 0 then
									Template = "rbxassetid://" .. Digits
									break
								end
							end
						end
					end
				end)
				for _, Object in ipairs(Objects) do
					pcall(function() if typeof(Object) == "Instance" then Object:Destroy() end end)
				end
				if ExtractOk and Template then
					ClothingTemplateCache[Key] = Template
					return Template
				end
			end
		end

		-- If object extraction did not find clothing, check metadata. A confirmed
		-- classic-clothing catalog item must never be assigned as its own texture ID.
		local InfoOk, ProductInfo = pcall(function()
			return game:GetService("MarketplaceService"):GetProductInfo(AssetId, Enum.InfoType.Asset)
		end)
		if InfoOk and type(ProductInfo) == "table" then
			local AssetTypeId = tonumber(ProductInfo.AssetTypeId)
			if AssetTypeId == (IsShirt and 11 or 12) then
				return nil, "catalog item found, but its texture could not be extracted; executor getobjects failed"
			elseif AssetTypeId == 11 or AssetTypeId == 12 then
				return nil, "wrong catalog clothing type for " .. Class
			end
		end

		-- No classic-clothing object was found: treat the supplied ID as a raw
		-- texture ID, matching the standalone Dominion Outfit Fix.
		local Template = "rbxassetid://" .. tostring(AssetId)
		ClothingTemplateCache[Key] = Template
		return Template
	end

	local function ApplyAutoClothing(NPC)
		if not NPC or not NPC:IsA("Model") or NPC.Parent ~= FriendlyFolder then
			return false, "NPC is not in FriendlyFolder"
		end
		local Humanoid = NPC:FindFirstChildOfClass("Humanoid") or NPC:WaitForChild("Humanoid", 10)
		if not Humanoid or not NPC.Parent or NPC.Parent ~= FriendlyFolder then
			return false, "Humanoid was not ready"
		end
		NPC:WaitForChild("Head", 5)

		-- Resolve before touching the NPC: a failure here must never strip its clothes.
		local ShirtTemplate, ShirtWhy = ResolveClothingTemplate(true)
		local PantsTemplate, PantsWhy = ResolveClothingTemplate(false)
		if not ShirtTemplate or not PantsTemplate then
			return false, "template not resolved (shirt: " .. tostring(ShirtWhy) .. "; pants: " .. tostring(PantsWhy) .. ")"
		end
		if not NPC.Parent or NPC.Parent ~= FriendlyFolder then return false, "NPC left FriendlyFolder" end

		local Step = "start"
		local Ok, Err = pcall(function()
			Step = "snapshot"
			Snapshot(NPC)
			for _, Spec in ipairs({
				{ Class = "Shirt", Property = "ShirtTemplate", Template = ShirtTemplate, Name = "FrostedClientShirt" },
				{ Class = "Pants", Property = "PantsTemplate", Template = PantsTemplate, Name = "FrostedClientPants" },
			}) do
				-- Keep one managed instance; remove the game's own (and any duplicates).
				local Managed
				for _, Child in ipairs(NPC:GetChildren()) do
					if Child:IsA(Spec.Class) then
						if Child.Name == Spec.Name and not Managed then
							Managed = Child
						else
							Step = "remove old " .. Spec.Class
							Child:Destroy()
						end
					end
				end
				if not Managed then
					Step = "create " .. Spec.Class
					Managed = Instance.new(Spec.Class)
					Managed.Name = Spec.Name
				end
				if Managed[Spec.Property] ~= Spec.Template then
					Step = "assign " .. Spec.Property
					Managed[Spec.Property] = Spec.Template
				end
				if Managed.Parent ~= NPC then
					Step = "parent " .. Spec.Class
					Managed.Parent = NPC
				end
				Step = "verify " .. Spec.Property
				if Managed[Spec.Property] ~= Spec.Template then
					error(Spec.Property .. " read back as '" .. tostring(Managed[Spec.Property]) .. "'")
				end
			end
		end)
		if not Ok then
			local Message = "step '" .. Step .. "': " .. tostring(Err)
			warn("[Frosted NPC Avatar Changer] Client clothing failed for " .. NPC:GetFullName() .. " - " .. Message)
			return false, Message
		end
		return true
	end

	local function QueueAutoClothing(NPC)
		if not ClothingOn() or not NPC or not NPC:IsA("Model") or not State.IsTarget(NPC) then return end

		-- The game may overwrite the template on an instance or replace/remove the instance.
		-- Only a template that differs from the resolved one triggers a reapply, so our own
		-- writes can never loop.
		local function WatchClothingInstance(Child)
			if not (Child:IsA("Shirt") or Child:IsA("Pants")) then return end
			if ClothingPropertyWatchers[Child] then return end
			ClothingPropertyWatchers[Child] = true
			local IsShirt = Child:IsA("Shirt")
			local Property = IsShirt and "ShirtTemplate" or "PantsTemplate"
			Child:GetPropertyChangedSignal(Property):Connect(function()
				if not ClothingOn() or NPC.Parent ~= FriendlyFolder then return end
				local Expected = ClothingTemplateCache[(IsShirt and "Shirt:" or "Pants:") ..
					tostring(math.floor(IsShirt and AutoClothingShirtId or AutoClothingPantsId))]
				if Expected and Child[Property] == Expected then return end
				task.delay(0.15, function()
					if ClothingOn() and NPC.Parent == FriendlyFolder then
						QueueAutoClothing(NPC)
					end
				end)
			end)
		end

		for _, Child in ipairs(NPC:GetChildren()) do
			WatchClothingInstance(Child)
		end

		if not ClothingWatchers[NPC] then
			local function Requeue(Delay)
				task.delay(Delay, function()
					if ClothingOn() and NPC.Parent == FriendlyFolder then
						QueueAutoClothing(NPC)
					end
				end)
			end
			ClothingWatchers[NPC] = {
				NPC.ChildAdded:Connect(function(Child)
					if Child:IsA("Shirt") or Child:IsA("Pants") then
						WatchClothingInstance(Child)
						if Child.Name ~= "FrostedClientShirt" and Child.Name ~= "FrostedClientPants" then
							Requeue(0.25)
						end
					end
				end),
				-- Our own clothing being deleted by the game also needs a reapply.
				NPC.ChildRemoved:Connect(function(Child)
					if Child.Name == "FrostedClientShirt" or Child.Name == "FrostedClientPants" then
						Requeue(0.25)
					end
				end),
			}
		end

		local Token = {}
		ClothingApplyTokens[NPC] = Token
		task.spawn(function()
			-- The game can finish dressing the NPC after it is parented, so retry until one
			-- pass succeeds, then stop. Applying is idempotent, so extra passes are cheap.
			for _, Delay in ipairs({0.35, 1.1, 2.4}) do
				task.wait(Delay)
				if ClothingApplyTokens[NPC] ~= Token or not NPC.Parent or NPC.Parent ~= FriendlyFolder or not ClothingOn() then return end
				local Applied, ApplyError = ApplyAutoClothing(NPC)
				if not Applied then
					warn("[Frosted NPC Avatar Changer] Client clothing failed for " .. NPC:GetFullName() .. ": " .. tostring(ApplyError))
				end
			end
		end)
	end

	for Slot = 1, 3 do
		local CurrentSlot = Slot
		SavePresetButtons[CurrentSlot].MouseButton1Click:Connect(function()
			local ShirtId = tonumber(ShirtBox.Text:match("%d+"))
			local PantsId = tonumber(PantsBox.Text:match("%d+"))
			if not ShirtId or not PantsId then
				ShowToast("Enter valid Shirt and Pants IDs before saving", Theme.Warn)
				return
			end
			ClothingPresets[CurrentSlot] = { Shirt = ShirtId, Pants = PantsId }
			if not SaveClothingPresets() then
				ShowToast("Preset saved for this session only (file saving unavailable)", Theme.Warn, 5)
				return
			end
			PresetLabel.Text = "SAVED CUSTOM PRESET SLOT " .. CurrentSlot
			ShowToast("Clothing preset " .. CurrentSlot .. " saved permanently on this executor", Theme.Good)
		end)
		LoadPresetButtons[CurrentSlot].MouseButton1Click:Connect(function()
			local Preset = ClothingPresets[CurrentSlot]
			if not Preset then
				ShowToast("Preset slot " .. CurrentSlot .. " is empty", Theme.Warn)
				return
			end
			ShirtBox.Text = tostring(Preset.Shirt)
			PantsBox.Text = tostring(Preset.Pants)
			PresetLabel.Text = "CUSTOM PRESET SLOT " .. CurrentSlot .. " LOADED"
			ShowToast("Clothing preset " .. CurrentSlot .. " loaded", Theme.Good)
		end)
	end

	PresetButton.MouseButton1Click:Connect(function()
		AutoClothingShirtId = 17417478832
		AutoClothingPantsId = 17417459614
		ShirtBox.Text = tostring(AutoClothingShirtId)
		PantsBox.Text = tostring(AutoClothingPantsId)
		PresetLabel.Text = "PRESET: WCRS (GLOVES)"
		ShowToast("WCRS preset loaded", Theme.Good)
	end)

	ApplyButton.MouseButton1Click:Connect(function()
		local ShirtId = tonumber(ShirtBox.Text:match("%d+"))
		local PantsId = tonumber(PantsBox.Text:match("%d+"))
		if not ShirtId or not PantsId then
			ShowToast("Enter valid Shirt and Pants IDs", Theme.Warn)
			return
		end
		AutoClothingShirtId = ShirtId
		AutoClothingPantsId = PantsId
		task.spawn(function()
			-- Resolve first so a bad ID is reported instead of silently producing bare NPCs.
			local ShirtTemplate, ShirtWhy = ResolveClothingTemplate(true)
			local PantsTemplate, PantsWhy = ResolveClothingTemplate(false)
			if not ShirtTemplate or not PantsTemplate then
				ShowToast("Clothing ID could not be loaded: " .. tostring(not ShirtTemplate and ShirtWhy or PantsWhy):sub(1, 70), Theme.Bad)
				return
			end
			-- Keep copies of the current clothes so the outfit change can be undone.
			local SavedClothes = {}
			EachNPC(function(NPC)
				local List = {}
				for _, Child in ipairs(NPC:GetChildren()) do
					if Child:IsA("Shirt") or Child:IsA("Pants") then
						local CloneOk, Copy = pcall(function() return Child:Clone() end)
						if CloneOk and Copy then table.insert(List, Copy) end
					end
				end
				SavedClothes[NPC] = List
				return true
			end)
			State.ClothingAutoOff = false
			AutoClothingEnabled = true
			local Count = EachNPC(function(NPC)
				QueueAutoClothing(NPC)
				return true
			end)
			State.PushUndo("clothing outfit", function()
				State.ClothingAutoOff = true -- stop auto-clothing from re-applying the new outfit
				for NPC, List in pairs(SavedClothes) do
					if NPC.Parent then
						for _, Child in ipairs(NPC:GetChildren()) do
							if Child:IsA("Shirt") or Child:IsA("Pants") then Child:Destroy() end
						end
						for _, Copy in ipairs(List) do Copy.Parent = NPC end
					end
				end
			end)
			ShowToast("Clothing queued for " .. tostring(Count) .. " friendly NPC(s); auto-apply enabled", Count > 0 and Theme.Good or Theme.Warn)
		end)
	end)

	-- Keep the selected outfit on every friendly NPC that spawns after this script starts.
	Track(FriendlyFolder.ChildAdded:Connect(function(NPC)
		if not NPC:IsA("Model") then return end
		-- Give the game time to finish parenting and styling the new NPC, then reapply.
		task.delay(0.25, function()
			QueueAutoClothing(NPC)
		end)
	end))

	----------------------------------------------------------------
	-- CLASSIC CLOTHING CATALOG: browse Classic Shirts / Classic Pants from the Roblox catalog and
	-- pick one for the Shirt ID / Pants ID boxes above. Selecting only fills the boxes; the
	-- existing APPLY button still does the applying.
	----------------------------------------------------------------
	do
		local KINDS = {
			Shirt = { AssetType = 11, Box = ShirtBox, Label = "SHIRTS" },
			Pants = { AssetType = 12, Box = PantsBox, Label = "PANTS" },
		}
		local Cache = {}          -- "Shirt|" / "Pants|keyword" -> list of { Id, Name }
		local Kind, Token, Query = "Shirt", 0, ""
		local Modal

		local BrowseButton = MakeButton(ClothingPage, "\u{1F6CD}  BROWSE CATALOG", UDim2.new(1, -184, 0, 62), UDim2.fromOffset(172, 26), false)

		local function HttpGet(Url)
			local Env = (getgenv and getgenv()) or _G
			local Syn = Env.syn
			local Request = Env.request or Env.http_request or (type(Syn) == "table" and Syn.request) or request
			local Err
			if type(Request) == "function" then
				local Ok, Response = pcall(Request, { Url = Url, Method = "GET", Headers = { ["Accept"] = "application/json" } })
				if Ok and type(Response) == "table" then
					local Code = tonumber(Response.StatusCode or Response.Status or 0) or 0
					local Body = Response.Body or Response.body
					if type(Body) == "string" and Response.Success ~= false and (Code == 0 or (Code >= 200 and Code < 300)) then return Body end
					Err = "HTTP " .. tostring(Code)
				elseif Ok and type(Response) == "string" then
					return Response
				else
					Err = tostring(Response)
				end
			end
			local Ok, Body = pcall(function() return game:HttpGet(Url) end)
			if Ok and type(Body) == "string" then return Body end
			Ok, Body = pcall(function() return HttpService:GetAsync(Url) end)
			if Ok and type(Body) == "string" then return Body end
			return nil, Err or tostring(Body)
		end

		local function FetchItems(Which, Keyword)
			local Key = Which .. "|" .. Keyword
			if Cache[Key] then return Cache[Key] end

			-- Use Roblox's official in-client catalog search first. Roblox currently
			-- has a classic-clothing keyword-filter bug unless a price bound is set.
			local EngineError = "not attempted"
			local EngineOk, EngineItems = pcall(function()
				local Params = CatalogSearchParams.new()
				local WantedType = Which == "Shirt" and Enum.AvatarAssetType.Shirt or Enum.AvatarAssetType.Pants
				Params.AssetTypes = { WantedType }
				Params.Limit = 30
				Params.MaxPrice = 100000
				if Keyword ~= "" then Params.SearchKeyword = Keyword end

				local Pages = game:GetService("AvatarEditorService"):SearchCatalogAsync(Params)
				local Results, Seen = {}, {}
				local PageCount = 0
				repeat
					PageCount += 1
					for _, Item in ipairs(Pages:GetCurrentPage()) do
						local Id = tonumber(Item.Id or Item.AssetId or Item.id)
						local Name = Item.Name or Item.name
						-- SearchCatalogAsync already filters by Params.AssetTypes. Do not
						-- compare Item.AssetType to a string here: Roblox may return an
						-- EnumItem or numeric asset type, which would discard valid Pants.
						if Id and type(Name) == "string" and not Seen[Id] then
							Seen[Id] = true
							table.insert(Results, { Id = Id, Name = Name })
						end
					end
					if Pages.IsFinished or PageCount >= 3 then break end
					Pages:AdvanceToNextPageAsync()
					task.wait(0.1)
				until Pages.IsFinished
				return Results
			end)
			if EngineOk and type(EngineItems) == "table" and #EngineItems > 0 then
				Cache[Key] = EngineItems
				return EngineItems
			end
			EngineError = EngineOk and "Roblox catalog search returned no matching classic clothing items" or tostring(EngineItems)

			-- Keep the HTTP routes as secondary fallbacks for supported environments.
			local function SearchEndpoint(Version)
				local Results, Seen, Cursor, LastError = {}, {}, nil, nil
				for _ = 1, 3 do
					local Url
					if Version == 2 then
						Url = string.format("https://catalog.roblox.com/v2/search/items/details?assetTypeIds=%d&limit=120", KINDS[Which].AssetType)
					else
						local Subcategory = Which == "Shirt" and 56 or 57
						Url = string.format("https://catalog.roblox.com/v1/search/items/details?Category=3&Subcategory=%d&Limit=30", Subcategory)
					end
					if Keyword ~= "" then Url ..= (Version == 2 and "&keyword=" or "&Keyword=") .. HttpService:UrlEncode(Keyword) end
					if Cursor then Url ..= (Version == 2 and "&cursor=" or "&Cursor=") .. HttpService:UrlEncode(Cursor) end
					local Body, Why = HttpGet(Url)
					if not Body then LastError = Why break end
					local Ok, Data = pcall(HttpService.JSONDecode, HttpService, Body)
					if not Ok or type(Data) ~= "table" or type(Data.data) ~= "table" then LastError = "catalog returned invalid data" break end
					for _, Item in ipairs(Data.data) do
						local Id, Name = tonumber(Item.Id or Item.id), Item.Name or Item.name
						if Id and type(Name) == "string" and not Seen[Id] then
							Seen[Id] = true
							table.insert(Results, { Id = Id, Name = Name })
						end
					end
					Cursor = Data.nextPageCursor
					if type(Cursor) ~= "string" or Cursor == "" then break end
					task.wait(0.15)
				end
				if #Results > 0 then return Results end
				return nil, LastError or "no items found"
			end

			local Results, V2Error = SearchEndpoint(2)
			if not Results then
				local Fallback, V1Error = SearchEndpoint(1)
				if Fallback then
					Results = Fallback
				else
					return nil, "Roblox catalog search: " .. EngineError .. " | HTTP V2: " .. tostring(V2Error) .. " | HTTP V1: " .. tostring(V1Error)
				end
			end
			Cache[Key] = Results
			return Results
		end

		local function Build()
			if Modal and Modal.Parent then return Modal end
			Modal = Create("Frame", {
				Name = "ClothingCatalog", Size = UDim2.new(1, -PAGE_X - 8, 1, -TITLE_H - 10), Position = UDim2.fromOffset(PAGE_X, TITLE_H + 4),
				BackgroundColor3 = Theme.Background, BorderSizePixel = 0, Active = true, ZIndex = 40, Visible = false, Parent = Main,
			}, { Corner(14), Create("UIStroke", { Color = Theme.Accent1, Thickness = 1, Transparency = 0.5 }) })
			local function Z(Props) Props.ZIndex = 41 return Props end
			Create("TextLabel", Z({ Size = UDim2.new(1, -120, 0, 22), Position = UDim2.fromOffset(14, 10), BackgroundTransparency = 1,
				Text = "CLASSIC CLOTHING CATALOG", Font = Enum.Font.GothamBlack, TextSize = 15, TextColor3 = Theme.Text,
				TextXAlignment = Enum.TextXAlignment.Left, Parent = Modal }))
			Create("TextLabel", Z({ Size = UDim2.new(1, -120, 0, 14), Position = UDim2.fromOffset(14, 32), BackgroundTransparency = 1,
				Text = "Tap an item to put its ID in the Shirt / Pants box. Press APPLY on the Clothing tab to wear it.", Font = Enum.Font.Gotham,
				TextSize = 10, TextColor3 = Theme.SubText, TextXAlignment = Enum.TextXAlignment.Left, Parent = Modal }))
			local Close = MakeButton(Modal, "DONE", UDim2.new(1, -88, 0, 10), UDim2.fromOffset(76, 28), true)
			Close.ZIndex = 41
			local ShirtTab = MakeButton(Modal, "SHIRTS", UDim2.fromOffset(14, 56), UDim2.fromOffset(100, 28), true)
			local PantsTab = MakeButton(Modal, "PANTS", UDim2.fromOffset(120, 56), UDim2.fromOffset(100, 28), false)
			ShirtTab.ZIndex, PantsTab.ZIndex = 41, 41
			local Search = Input(Modal, "Search classic items (press Enter)", UDim2.fromOffset(228, 53), UDim2.new(1, -242, 0, 34))
			Search.ZIndex = 41
			local Status = Create("TextLabel", Z({ Size = UDim2.new(1, -28, 0, 14), Position = UDim2.fromOffset(14, 94), BackgroundTransparency = 1,
				Text = "", Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = Theme.Ice, TextXAlignment = Enum.TextXAlignment.Left, Parent = Modal }))
			local Scroll = Create("ScrollingFrame", Z({ Size = UDim2.new(1, -20, 1, -144), Position = UDim2.fromOffset(10, 112), BackgroundTransparency = 1,
				BorderSizePixel = 0, ScrollBarThickness = 3, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), Parent = Modal }), {
				Create("UIGridLayout", { CellSize = UDim2.fromOffset(104, 132), CellPadding = UDim2.fromOffset(8, 8), SortOrder = Enum.SortOrder.LayoutOrder }),
				Create("UIPadding", { PaddingLeft = UDim.new(0, 4), PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 6) }),
			})
			local Footer = Create("TextLabel", Z({ Size = UDim2.new(1, -28, 0, 22), Position = UDim2.new(0, 14, 1, -28), BackgroundTransparency = 1,
				Text = "", Font = Enum.Font.Code, TextSize = 10, TextColor3 = Theme.SubText, TextXAlignment = Enum.TextXAlignment.Left, Parent = Modal }))

			local function RefreshFooter()
				Footer.Text = "SHIRT ID: " .. (ShirtBox.Text ~= "" and ShirtBox.Text or "-") .. "    PANTS ID: " .. (PantsBox.Text ~= "" and PantsBox.Text or "-")
			end
			local function Render(Items)
				for _, Child in ipairs(Scroll:GetChildren()) do
					if Child:IsA("GuiObject") then Child:Destroy() end
				end
				for Index, Item in ipairs(Items) do
					local Picked = tostring(KINDS[Kind].Box.Text):match("%d+") == tostring(Item.Id)
					local Card = Create("TextButton", {
						LayoutOrder = Index, BackgroundColor3 = Picked and Theme.CardHover or Theme.Card, Text = "", AutoButtonColor = false,
						BorderSizePixel = 0, ZIndex = 41, Parent = Scroll,
					}, { Corner(10), Create("UIStroke", { Name = "Rim", Color = Picked and Theme.Accent1 or Theme.Ice, Thickness = 1, Transparency = Picked and 0.2 or 0.9 }) })
					Create("ImageLabel", { Size = UDim2.fromOffset(84, 84), Position = UDim2.fromOffset(10, 6), BackgroundTransparency = 1, ZIndex = 42,
						Image = "rbxthumb://type=Asset&id=" .. Item.Id .. "&w=150&h=150", Parent = Card })
					Create("TextLabel", { Size = UDim2.new(1, -10, 0, 32), Position = UDim2.fromOffset(5, 92), BackgroundTransparency = 1, ZIndex = 42,
						Text = Item.Name, Font = Enum.Font.GothamMedium, TextSize = 10, TextColor3 = Theme.Text, TextWrapped = true,
						TextTruncate = Enum.TextTruncate.AtEnd, TextYAlignment = Enum.TextYAlignment.Top, Parent = Card })
					Card.MouseButton1Click:Connect(function()
						KINDS[Kind].Box.Text = tostring(Item.Id)
						ShowToast(Kind .. " selected: " .. Item.Name:sub(1, 32), Theme.Good)
						RefreshFooter()
						for _, Other in ipairs(Scroll:GetChildren()) do
							if Other:IsA("TextButton") then
								local Rim = Other:FindFirstChild("Rim")
								Tween(Other, 0.12, { BackgroundColor3 = Other == Card and Theme.CardHover or Theme.Card })
								if Rim then Tween(Rim, 0.12, { Transparency = Other == Card and 0.2 or 0.9, Color = Other == Card and Theme.Accent1 or Theme.Ice }) end
							end
						end
					end)
				end
			end
			local function Load()
				Token += 1
				local Mine = Token
				local Which, Keyword = Kind, Query
				Status.Text = "Loading classic " .. KINDS[Which].Label:lower() .. "..."
				task.spawn(function()
					local Items, Why = FetchItems(Which, Keyword)
					if Mine ~= Token or not Modal.Parent then return end
					if not Items then
						Render({})
						Status.Text = "Could not load the catalog: " .. tostring(Why):sub(1, 80) .. ". You can still type an ID by hand."
						return
					end
					Render(Items)
					Status.Text = string.format("%d classic %s%s  \u{2022}  tap to select", #Items, KINDS[Which].Label:lower(), Keyword ~= "" and (" for \"" .. Keyword .. "\"") or "")
				end)
			end
			local function SetKind(Which)
				Kind = Which
				for _, Pair in ipairs({ { ShirtTab, "Shirt" }, { PantsTab, "Pants" } }) do
					local Active = Pair[2] == Which
					local Grad = Pair[1]:FindFirstChildOfClass("UIGradient")
					if Grad then Grad.Enabled = Active end
					Pair[1].BackgroundColor3 = Active and Color3.new(1, 1, 1) or Theme.Card
				end
				Load()
			end
			ShirtTab.MouseButton1Click:Connect(function() if Kind ~= "Shirt" then SetKind("Shirt") end end)
			PantsTab.MouseButton1Click:Connect(function() if Kind ~= "Pants" then SetKind("Pants") end end)
			Search.FocusLost:Connect(function(Enter)
				if not Enter then return end
				local New = Search.Text:gsub("^%s+", ""):gsub("%s+$", "")
				if New ~= Query then Query = New Load() end
			end)
			Close.MouseButton1Click:Connect(function() Modal.Visible = false end)
			local Show = Instance.new("BindableEvent")
			Show.Name = "Show"
			Show.Parent = Modal
			Show.Event:Connect(function() RefreshFooter() SetKind(Kind) end)
			return Modal
		end

		BrowseButton.MouseButton1Click:Connect(function()
			local Window = Build()
			Window.Visible = true
			local Show = Window:FindFirstChild("Show")
			if Show then Show:Fire() end
		end)
		-- Leaving the Clothing tab closes the browser so it never covers another page.
		Track(ClothingPage:GetPropertyChangedSignal("Visible"):Connect(function()
			if Modal and not ClothingPage.Visible then Modal.Visible = false end
		end))
	end

	----------------------------------------------------------------
	-- V7 NPC BROWSER: live list of friendly NPCs with a detail panel and per-NPC actions.
	-- Reads only; the actions are camera focus, highlight, teleport, add-to-targets, copy name.
	----------------------------------------------------------------
	do
		local Page = TabPages.NPCs
		local Camera = function() return workspace.CurrentCamera end
		Title(Page, "NPC BROWSER", "Every friendly NPC, live. Pick one to inspect it, focus the camera, highlight it or add it to your targets.")

		local Search = Input(Page, "Filter by name...", UDim2.fromOffset(12, 64), UDim2.fromOffset(262, 32))
		local Count = Create("TextLabel", {
			Size = UDim2.fromOffset(262, 14), Position = UDim2.fromOffset(14, 100), BackgroundTransparency = 1, Text = "",
			Font = Enum.Font.Code, TextSize = 10, TextColor3 = Theme.SubText, TextXAlignment = Enum.TextXAlignment.Left, Parent = Page,
		})
		local List = Create("ScrollingFrame", {
			Size = UDim2.new(0, 262, 1, -150), Position = UDim2.fromOffset(12, 120), BackgroundColor3 = Theme.Card, BorderSizePixel = 0,
			ScrollBarThickness = 3, ScrollBarImageColor3 = Theme.Ice, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), Parent = Page,
		}, {
			Corner(10),
			Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 3) }),
			Create("UIPadding", { PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 5), PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 8) }),
		})

		local Detail = Create("Frame", {
			Size = UDim2.new(1, -298, 0, 250), Position = UDim2.fromOffset(286, 64), BackgroundColor3 = Theme.Card, BorderSizePixel = 0, Parent = Page,
		}, { Corner(12) })
		local DetailTitle = Create("TextLabel", {
			Size = UDim2.new(1, -24, 0, 22), Position = UDim2.fromOffset(12, 10), BackgroundTransparency = 1, Text = "No NPC selected",
			Font = Enum.Font.GothamBlack, TextSize = 15, TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = Detail,
		})
		local DetailBody = Create("TextLabel", {
			Size = UDim2.new(1, -24, 1, -44), Position = UDim2.fromOffset(12, 38), BackgroundTransparency = 1,
			Text = "Select an NPC from the list.", Font = Enum.Font.Code, TextSize = 11, TextColor3 = Theme.SubText, TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = Detail,
		})

		local FocusButton = MakeButton(Page, "FOCUS CAMERA", UDim2.fromOffset(286, 326), UDim2.new(0.5, -155, 0, 34), true)
		local HighlightButton = MakeButton(Page, "HIGHLIGHT: OFF", UDim2.new(0.5, -5, 0, 326), UDim2.new(0.5, -149, 0, 34), false)
		local TargetButton = MakeButton(Page, "ADD TO TARGETS", UDim2.fromOffset(286, 368), UDim2.new(0.5, -155, 0, 34), false)
		local GoButton = MakeButton(Page, "GO TO NPC", UDim2.new(0.5, -5, 0, 368), UDim2.new(0.5, -149, 0, 34), false)
		local CopyButton = MakeButton(Page, "COPY NAME + PATH", UDim2.fromOffset(286, 410), UDim2.new(0.5, -155, 0, 34), false)
		local RefreshButton = MakeButton(Page, "REFRESH LIST", UDim2.new(0.5, -5, 0, 410), UDim2.new(0.5, -149, 0, 34), false)
		local TargetShownButton = MakeButton(Page, "TARGET ALL SHOWN", UDim2.fromOffset(286, 452), UDim2.new(0.5, -155, 0, 34), false)
		local ClearTargetsButton = MakeButton(Page, "CLEAR TARGETS", UDim2.new(0.5, -5, 0, 452), UDim2.new(0.5, -149, 0, 34), false)
		Create("TextLabel", {
			Size = UDim2.new(1, -298, 0, 44), Position = UDim2.fromOffset(286, 496), BackgroundTransparency = 1, TextWrapped = true,
			Text = "Camera focus and highlight are local to you and are undone when you leave this tab or the NPC disappears. EnemyFolder is not listed.",
			Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = Theme.Muted, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = Page,
		})

		local Selected, Filter, Focusing, Highlight, OriginalSubject = nil, "", false, nil, nil
		local Visible = {} -- NPCs currently shown by the filter

		local function Humanoid(NPC) return NPC and NPC:FindFirstChildOfClass("Humanoid") end

		local function StopFocus()
			if not Focusing then return end
			Focusing = false
			local Cam = Camera()
			local Own = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			if Cam then Cam.CameraSubject = (OriginalSubject and OriginalSubject.Parent) and OriginalSubject or Own end
			FocusButton.Text = "FOCUS CAMERA"
		end
		local function StopHighlight()
			if Highlight then Highlight:Destroy() Highlight = nil end
			HighlightButton.Text = "HIGHLIGHT: OFF"
		end

		local function Describe(NPC)
			local Hum = Humanoid(NPC)
			local Root = NPC:FindFirstChild("HumanoidRootPart") or NPC.PrimaryPart
			local Acc, Tools, Shirt, Pants = 0, 0, "-", "-"
			for _, Child in ipairs(NPC:GetChildren()) do
				if Child:IsA("Accessory") then Acc += 1
				elseif Child:IsA("Tool") then Tools += 1
				elseif Child:IsA("Shirt") then Shirt = tostring(Child.ShirtTemplate):match("%d+") or "set"
				elseif Child:IsA("Pants") then Pants = tostring(Child.PantsTemplate):match("%d+") or "set" end
			end
			local Face = "-"
			local Head = NPC:FindFirstChild("Head")
			local Decal = Head and Head:FindFirstChildOfClass("Decal")
			if Decal then Face = tostring(Decal.Texture):match("%d+") or "set" end
			local Distance = "-"
			local Own = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			if Root and Own then Distance = string.format("%.0f studs", (Root.Position - Own.Position).Magnitude) end
			local Scale = Hum and Hum:FindFirstChild("BodyHeightScale")
			local Lines = {
				string.format("Health      %s", Hum and string.format("%.0f / %.0f", Hum.Health, Hum.MaxHealth) or "no Humanoid"),
				string.format("Rig         %s", Hum and tostring(Hum.RigType):gsub("Enum.HumanoidRigType.", "") or "-"),
				string.format("Distance    %s", Distance),
				string.format("Height      %s", Scale and string.format("x%.2f", Scale.Value) or "default"),
				string.format("Accessories %d    Tools %d", Acc, Tools),
				string.format("Shirt ID    %s", Shirt),
				string.format("Pants ID    %s", Pants),
				string.format("Face ID     %s", Face),
				string.format("Targeted    %s", State.Targets[NPC] and "yes" or "no"),
				"Path        " .. NPC:GetFullName():gsub("^Workspace%.", ""),
			}
			return table.concat(Lines, "\n")
		end

		local function RefreshDetail()
			if not Selected or not Selected.Parent then
				if Selected then StopFocus() StopHighlight() end
				Selected = nil
				DetailTitle.Text = "No NPC selected"
				DetailBody.Text = "Select an NPC from the list."
				return
			end
			DetailTitle.Text = Selected.Name
			local Ok, Text = pcall(Describe, Selected)
			DetailBody.Text = Ok and Text or ("Could not read this NPC: " .. tostring(Text))
			TargetButton.Text = State.Targets[Selected] and "REMOVE FROM TARGETS" or "ADD TO TARGETS"
		end

		local function RefreshList()
			for _, Child in ipairs(List:GetChildren()) do
				if Child:IsA("TextButton") then Child:Destroy() end
			end
			local Entries = {}
			for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
				if NPC:IsA("Model") then table.insert(Entries, NPC) end
			end
			table.sort(Entries, function(A, B)
				local NA, NB = A.Name:lower(), B.Name:lower()
				if NA ~= NB then return NA < NB end
				return A:GetFullName() < B:GetFullName()
			end)
			local Shown = 0
			local Seen = {}
			Visible = {}
			for _, NPC in ipairs(Entries) do
				local Key = NPC.Name:lower()
				Seen[Key] = (Seen[Key] or 0) + 1
				local Label = Seen[Key] > 1 and string.format("%s #%d", NPC.Name, Seen[Key]) or NPC.Name
				if Filter == "" or Label:lower():find(Filter, 1, true) then
					Shown += 1
					table.insert(Visible, NPC)
					local Active = NPC == Selected
					local Row = Create("TextButton", {
						Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = Theme.CardHover, BackgroundTransparency = Active and 0.15 or 0.7,
						BorderSizePixel = 0, AutoButtonColor = false, LayoutOrder = Shown, Parent = List,
						Text = (State.Targets[NPC] and "\u{25CF} " or "") .. Label, Font = Enum.Font.GothamMedium, TextSize = 11,
						TextColor3 = Active and Theme.Text or Theme.SubText, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
					}, { Corner(7), Create("UIPadding", { PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 9) }) })
					Row.MouseButton1Click:Connect(function() -- not tracked: the row (and this connection) is destroyed on every rebuild
						if Selected ~= NPC then StopFocus() StopHighlight() end
						Selected = NPC
						RefreshList()
						RefreshDetail()
					end)
				end
			end
			Count.Text = string.format("%d shown  \u{2022}  %d friendly NPC(s)", Shown, #Entries)
		end

		Track(Search:GetPropertyChangedSignal("Text"):Connect(function()
			Filter = Search.Text:lower():gsub("^%s+", ""):gsub("%s+$", "")
			RefreshList()
		end))
		Track(RefreshButton.MouseButton1Click:Connect(function() RefreshList() RefreshDetail() end))

		Track(FocusButton.MouseButton1Click:Connect(function()
			if Focusing then StopFocus() return end
			local Hum = Humanoid(Selected)
			local Cam = Camera()
			if not Hum or not Cam then ShowToast("Select an NPC with a Humanoid first", Theme.Warn) return end
			OriginalSubject = Cam.CameraSubject
			Cam.CameraSubject = Hum
			Focusing = true
			FocusButton.Text = "STOP FOCUS"
		end))
		Track(HighlightButton.MouseButton1Click:Connect(function()
			if Highlight then StopHighlight() return end
			if not Selected then ShowToast("Select an NPC first", Theme.Warn) return end
			Highlight = Create("Highlight", { Name = "FrostedBrowserHighlight", FillColor = Theme.Accent1, FillTransparency = 0.6,
				OutlineColor = Theme.Ice, Adornee = Selected, Parent = Selected })
			HighlightButton.Text = "HIGHLIGHT: ON"
		end))
		Track(TargetButton.MouseButton1Click:Connect(function()
			if not Selected then ShowToast("Select an NPC first", Theme.Warn) return end
			State.Targets[Selected] = (not State.Targets[Selected]) or nil
			local Any = false
			for _, NPC in ipairs(FriendlyFolder:GetChildren()) do if State.Targets[NPC] then Any = true break end end
			State.TargetMode = Any and "selected" or "all"
			ShowToast(State.TargetMode == "selected" and "Target list updated (selected-only mode)" or "No targets left: changing all friendly NPCs", Theme.Accent1)
			RefreshList()
			RefreshDetail()
		end))
		local function AfterTargetChange()
			local Any = false
			for _, NPC in ipairs(FriendlyFolder:GetChildren()) do if State.Targets[NPC] then Any = true break end end
			State.TargetMode = Any and "selected" or "all"
			RefreshList()
			RefreshDetail()
		end
		Track(TargetShownButton.MouseButton1Click:Connect(function()
			if #Visible == 0 then ShowToast("No NPCs match the filter", Theme.Warn) return end
			for _, NPC in ipairs(Visible) do State.Targets[NPC] = true end
			AfterTargetChange()
			ShowToast(string.format("%d NPC(s) targeted (selected-only mode)", #Visible), Theme.Accent1)
		end))
		Track(ClearTargetsButton.MouseButton1Click:Connect(function()
			table.clear(State.Targets)
			AfterTargetChange()
			ShowToast("Targets cleared: changing all friendly NPCs", Theme.Accent1)
		end))
		Track(GoButton.MouseButton1Click:Connect(function()
			local Root = Selected and (Selected:FindFirstChild("HumanoidRootPart") or Selected.PrimaryPart)
			local Own = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			if not Root or not Own then ShowToast("Cannot teleport: NPC or your character is missing", Theme.Warn) return end
			Own.CFrame = Root.CFrame * CFrame.new(0, 0, 5)
			ShowToast("Moved next to " .. Selected.Name, Theme.Good)
		end))
		Track(CopyButton.MouseButton1Click:Connect(function()
			if not Selected then ShowToast("Select an NPC first", Theme.Warn) return end
			local Env = (getgenv and getgenv()) or _G
			local Clip = Env.setclipboard or Env.toclipboard or setclipboard
			if type(Clip) ~= "function" then ShowToast("This executor has no clipboard function", Theme.Warn) return end
			local Ok = pcall(Clip, Selected.Name .. "  |  " .. Selected:GetFullName())
			ShowToast(Ok and "Copied" or "Copy failed", Ok and Theme.Good or Theme.Bad)
		end))

		Track(FriendlyFolder.ChildAdded:Connect(function() if Page.Visible then task.defer(RefreshList) end end))
		Track(FriendlyFolder.ChildRemoved:Connect(function(Child)
			if Child == Selected then StopFocus() StopHighlight() Selected = nil RefreshDetail() end
			if Page.Visible then task.defer(RefreshList) end
		end))
		-- Live detail refresh, only while this tab is open and an NPC is selected.
		local Clock = 0
		Track(RunService.Heartbeat:Connect(function(Delta)
			if not Page.Visible then return end
			Clock += Delta
			if Clock < 0.5 then return end
			Clock = 0
			if Selected then RefreshDetail() end
		end))
		Track(Page:GetPropertyChangedSignal("Visible"):Connect(function()
			if Page.Visible then RefreshList() RefreshDetail() else StopFocus() StopHighlight() end
		end))
		Track(Gui.Destroying:Connect(function() StopFocus() StopHighlight() end))
		RefreshList()
	end

	----------------------------------------------------------------
	-- V7 DIAGNOSTICS: which executor functions exist, live performance numbers and a copyable report.
	----------------------------------------------------------------
	do
		local Page = TabPages.Diagnostics
		Title(Page, "DIAGNOSTICS", "What this executor supports, live numbers, and a report you can copy when something does not work.")
		local Env = (getgenv and getgenv()) or _G
		local Syn = Env.syn
		local function Has(...)
			for _, Name in ipairs({ ... }) do
				local Value = Env[Name]
				if Name == "syn.request" then Value = type(Syn) == "table" and Syn.request or nil end
				if type(Value) == "function" then return true end
			end
			return false
		end
		local Checks = {
			{ "File saving", "Appearance, presets, theme", Has("writefile") and Has("readfile") and Has("isfile") },
			{ "Folders", "Face downloads", Has("makefolder") and Has("isfolder") },
			{ "Clipboard", "Copy buttons", Has("setclipboard", "toclipboard") },
			{ "HTTP request", "Catalogs, announcements", Has("request", "http_request", "syn.request") },
			{ "Hidden GUI parent", "Safer GUI placement", Has("gethui") },
			{ "Custom assets", "Welcome video, jumpscare image", Has("getcustomasset", "getsynasset") },
			{ "Global env", "Shared state", Has("getgenv") },
			{ "AvatarEditorService present", "Catalog search", (pcall(function() return game:GetService("AvatarEditorService") end)) },
		}
		local Supported = 0
		for _, Check in ipairs(Checks) do if Check[3] then Supported += 1 end end

		local CapCard = Create("Frame", { Size = UDim2.new(0.5, -18, 0, 262), Position = UDim2.fromOffset(12, 64), BackgroundColor3 = Theme.Card, BorderSizePixel = 0, Parent = Page }, { Corner(12) })
		Create("TextLabel", { Size = UDim2.new(1, -24, 0, 20), Position = UDim2.fromOffset(12, 10), BackgroundTransparency = 1,
			Text = string.format("EXECUTOR SUPPORT  (%d/%d)", Supported, #Checks), Font = Enum.Font.GothamBlack, TextSize = 12, TextColor3 = Theme.Text,
			TextXAlignment = Enum.TextXAlignment.Left, Parent = CapCard })
		for Index, Check in ipairs(Checks) do
			local Y = 36 + (Index - 1) * 27
			Create("TextLabel", { Size = UDim2.fromOffset(20, 22), Position = UDim2.fromOffset(12, Y), BackgroundTransparency = 1, Text = Check[3] and "\u{2713}" or "\u{2717}",
				Font = Enum.Font.GothamBlack, TextSize = 14, TextColor3 = Check[3] and Theme.Good or Theme.Bad, Parent = CapCard })
			Create("TextLabel", { Size = UDim2.new(1, -44, 0, 22), Position = UDim2.fromOffset(34, Y), BackgroundTransparency = 1,
				Text = Check[1] .. "  \u{2022}  " .. Check[2], Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = Check[3] and Theme.Text or Theme.SubText,
				TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = CapCard })
		end

		local LiveCard = Create("Frame", { Size = UDim2.new(0.5, -18, 0, 262), Position = UDim2.new(0.5, 6, 0, 64), BackgroundColor3 = Theme.Card, BorderSizePixel = 0, Parent = Page }, { Corner(12) })
		Create("TextLabel", { Size = UDim2.new(1, -24, 0, 20), Position = UDim2.fromOffset(12, 10), BackgroundTransparency = 1, Text = "LIVE", Font = Enum.Font.GothamBlack,
			TextSize = 12, TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = LiveCard })
		local LiveText = Create("TextLabel", { Size = UDim2.new(1, -24, 1, -42), Position = UDim2.fromOffset(12, 36), BackgroundTransparency = 1, Text = "",
			Font = Enum.Font.Code, TextSize = 11, TextColor3 = Theme.SubText, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top, Parent = LiveCard })

		local Frames, Elapsed, FPS, GuiObjects, ObjectClock = 0, 0, 0, 0, 99
		local ExecutorName = "unknown"
		pcall(function()
			local Identify = Env.identifyexecutor
			if type(Identify) == "function" then ExecutorName = tostring((Identify())) end
		end)
		-- Real write / read / compare / delete round trip, run only when you press a button.
		local function FileTest()
			if not (Has("writefile") and Has("readfile") and Has("isfile")) then return "not supported" end
			local Name, Token = "FrostedDiagnosticTest.tmp", tostring(os.clock())
			local Ok, Result = pcall(function()
				Env.writefile(Name, Token)
				local Back = Env.readfile(Name)
				if type(Env.delfile) == "function" then pcall(Env.delfile, Name) end
				return Back == Token
			end)
			if not Ok then return "failed: " .. tostring(Result):sub(1, 40) end
			return Result and "ok" or "read back a different value"
		end
		local function BuildReport()
			local Lines = { "Frosted NPC Avatar Changer V7 diagnostics", string.format("Executor %s  |  Place %s  |  FPS %d", ExecutorName, tostring(game.PlaceId), FPS),
				"File round trip: " .. FileTest() }
			for _, Check in ipairs(Checks) do table.insert(Lines, string.format("[%s] %s", Check[3] and "ok" or "missing", Check[1])) end
			table.insert(Lines, "Theme: " .. tostring(State.GetTheme and State.GetTheme() or "?"))
			table.insert(Lines, "Target mode: " .. tostring(State.TargetMode))
			table.insert(Lines, "NPCs: " .. tostring(#FriendlyFolder:GetChildren()))
			return table.concat(Lines, "\n")
		end
		local function RefreshLive()
			local Targets = 0
			for _, NPC in ipairs(FriendlyFolder:GetChildren()) do if State.Targets[NPC] then Targets += 1 end end
			ObjectClock += 1
			if ObjectClock >= 4 then ObjectClock = 0 GuiObjects = #Gui:GetDescendants() end -- every ~2s: this call builds a large table
			local Memory = "n/a"
			pcall(function() Memory = string.format("%.0f MB", game:GetService("Stats"):GetTotalMemoryUsageMb()) end)
			LiveText.Text = table.concat({
				"FPS            " .. FPS,
				"Friendly NPCs  " .. #FriendlyFolder:GetChildren(),
				"Targeted       " .. Targets .. (State.TargetMode == "selected" and "  (selected-only)" or "  (all NPCs)"),
				"GUI objects    " .. GuiObjects,
				"Client memory  " .. Memory,
				"Theme          " .. tostring(State.GetTheme and State.GetTheme() or "?"),
				"UI scale       " .. string.format("%.2f", State.EffectiveScale and State.EffectiveScale() or 1),
				"Undo available " .. (State.Undo and State.Undo.Label or "none"),
			}, "\n")
		end
		Track(RunService.Heartbeat:Connect(function(Delta)
			Frames += 1
			Elapsed += Delta
			if Elapsed < 0.5 then return end
			FPS = math.floor(Frames / Elapsed + 0.5)
			Frames, Elapsed = 0, 0
			if Page.Visible then pcall(RefreshLive) end
		end))
		Track(Page:GetPropertyChangedSignal("Visible"):Connect(function() if Page.Visible then RefreshLive() end end))

		local ReportBox = Create("TextBox", {
			Size = UDim2.new(1, -24, 0, 120), Position = UDim2.fromOffset(12, 372), BackgroundColor3 = Theme.Card, BorderSizePixel = 0, ClearTextOnFocus = false,
			MultiLine = true, TextEditable = false, TextWrapped = true, Text = "", PlaceholderText = "Press BUILD REPORT.", PlaceholderColor3 = Theme.Muted,
			Font = Enum.Font.Code, TextSize = 10, TextColor3 = Theme.SubText, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = Page,
		}, { Corner(10), Create("UIPadding", { PaddingTop = UDim.new(0, 6), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }) })
		local BuildButton = MakeButton(Page, "BUILD REPORT", UDim2.fromOffset(12, 334), UDim2.new(0.5, -18, 0, 32), true)
		local CopyReport = MakeButton(Page, "COPY REPORT", UDim2.new(0.5, 6, 0, 334), UDim2.new(0.5, -18, 0, 32), false)
		local function SafeReport()
			local Ok, Text = pcall(BuildReport)
			return Ok and Text or ("Report failed: " .. tostring(Text))
		end
		Track(BuildButton.MouseButton1Click:Connect(function() ReportBox.Text = SafeReport() end))
		Track(CopyReport.MouseButton1Click:Connect(function()
			ReportBox.Text = SafeReport()
			local Clip = Env.setclipboard or Env.toclipboard
			if type(Clip) ~= "function" then ShowToast("No clipboard here: select the text above and copy it by hand", Theme.Warn) return end
			local Ok = pcall(Clip, ReportBox.Text)
			ShowToast(Ok and "Report copied" or "Copy failed", Ok and Theme.Good or Theme.Bad)
		end))
		RefreshLive()
	end

	local GearPage = TabPages.Gear
	local Search = Input(GearPage, "Search gear", UDim2.fromOffset(12, 6), UDim2.new(1, -24, 0, 34))
	local Grid = Create("Frame", {
		Size = UDim2.fromOffset(356, 270),
		Position = UDim2.new(0.5, -178, 0, 46),
		BackgroundTransparency = 1,
		Parent = GearPage,
	}, {
		Create("UIGridLayout", { CellSize = UDim2.fromOffset(114, 86), CellPadding = UDim2.fromOffset(6, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
	})
	local Prev = MakeButton(GearPage, "Previous", UDim2.fromOffset(12, 322), UDim2.fromOffset(90, 30), false)
	local Next = MakeButton(GearPage, "Next", UDim2.new(1, -102, 0, 322), UDim2.fromOffset(90, 30), false)
	local PageText = Create("TextLabel", {
		Size = UDim2.new(1, -212, 0, 30),
		Position = UDim2.fromOffset(106, 322),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 11,
		TextColor3 = Theme.SubText,
		Text = "Loading gear list...",
		Parent = GearPage,
	})
	local IdBox = Input(GearPage, "Gear ID", UDim2.fromOffset(12, 358), UDim2.fromOffset(122, 32))
	local UseId = MakeButton(GearPage, "Use ID", UDim2.fromOffset(140, 358), UDim2.fromOffset(66, 32), true)
	local Restore = MakeButton(GearPage, "Restore", UDim2.fromOffset(212, 358), UDim2.fromOffset(74, 32), false)
	local PoseButton = MakeButton(GearPage, "Pose", UDim2.fromOffset(292, 358), UDim2.fromOffset(76, 32), false)

	local function Reapply()
		local Count = EachNPC(function(NPC)
			return SwapTools(NPC, true)
		end)
		ShowToast("Tool Changer • applied to " .. tostring(Count) .. " NPC(s)", Count > 0 and Theme.Good or Theme.Warn)
		return Count
	end

	MakeToggle("Copy replaced handle position", 396, Features.CopyHandle, function(Value)
		Features.CopyHandle = Value
		Reapply()
		ShowToast(Value and "Gear sits exactly on the replaced handle" or "Gear aligned to the hand grip", Theme.Good)
	end, GearPage)

	MakeToggle("Also give to empty hands", 436, Features.EmptyHands, function(Value)
		Features.EmptyHands = Value
		Reapply()
	end, GearPage)

	---------------- POSE PANEL ----------------
	local PosePanel = Create("Frame", {
		Name = "PosePanel",
		Size = UDim2.fromOffset(356, 424),
		Position = UDim2.new(0.5, -178, 0, 76),
		BackgroundColor3 = Theme.Card,
		ZIndex = 5,
		Visible = false,
		Parent = GearPage,
	}, { Corner(14) })

	SectionLabel(PosePanel, "POSE & SIZE", 16)
	local PoseDone = MakeButton(PosePanel, "Done", UDim2.new(1, -86, 0, 8), UDim2.fromOffset(74, 28), true)
	PoseDone.TextSize = 12

	Create("TextLabel", {
		Size = UDim2.new(1, -28, 0, 30),
		Position = UDim2.fromOffset(14, 44),
		BackgroundTransparency = 1,
		Text = "Fine-tune how the gear sits on the replaced handle. Every tap applies instantly.",
		Font = Enum.Font.Gotham,
		TextSize = 11,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		TextColor3 = Theme.SubText,
		Parent = PosePanel,
	})

	local PoseInfo = Create("TextLabel", {
		Size = UDim2.new(1, -24, 0, 50),
		Position = UDim2.fromOffset(12, 318),
		BackgroundColor3 = Theme.Background,
		BackgroundTransparency = 0.35,
		Text = "",
		Font = Enum.Font.Code,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextColor3 = Theme.Ice,
		Parent = PosePanel,
	}, {
		Corner(8),
		Create("UIPadding", { PaddingLeft = UDim.new(0, 10) }),
	})

	local function RefreshInfo()
		local RX, RY, RZ = Features.GearRot:ToOrientation()
		local Offset = Features.GearOffset
		PoseInfo.Text = string.format(
			"Rotation  %d / %d / %d deg\nOffset    %.2f / %.2f / %.2f studs\nSize      %d%%  -  %s",
			math.floor(math.deg(RX) + 0.5), math.floor(math.deg(RY) + 0.5), math.floor(math.deg(RZ) + 0.5),
			Offset.X, Offset.Y, Offset.Z,
			math.floor(Features.GearSize * 100 + 0.5),
			Features.CopyHandle and "copying handle" or "hand grip"
		)
	end

	local function PoseChanged()
		RefreshInfo()
		Reapply()
	end

	SectionLabel(PosePanel, "ROTATE  (90 degrees per tap)", 84)
	local RotButtons = { { "Tilt  X", 90, 0, 0 }, { "Turn  Y", 0, 90, 0 }, { "Roll  Z", 0, 0, 90 } }
	for Index, Item in ipairs(RotButtons) do
		local Button = MakeButton(PosePanel, Item[1], UDim2.fromOffset(12 + (Index - 1) * 113, 104), UDim2.fromOffset(106, 34), false)
		Track(Button.MouseButton1Click:Connect(function()
			Features.GearRot = Features.GearRot * CFrame.Angles(math.rad(Item[2]), math.rad(Item[3]), math.rad(Item[4]))
			PoseChanged()
		end))
	end

	SectionLabel(PosePanel, "MOVE  (0.25 stud per tap)", 150)
	local Moves = {
		{ "X  -", Vector3.new(-0.25, 0, 0) }, { "Y  -", Vector3.new(0, -0.25, 0) }, { "Z  -", Vector3.new(0, 0, -0.25) },
		{ "X  +", Vector3.new(0.25, 0, 0) }, { "Y  +", Vector3.new(0, 0.25, 0) }, { "Z  +", Vector3.new(0, 0, 0.25) },
	}
	for Index, Item in ipairs(Moves) do
		local Column = (Index - 1) % 3
		local Row = math.floor((Index - 1) / 3)
		local Button = MakeButton(PosePanel, Item[1], UDim2.fromOffset(12 + Column * 113, 170 + Row * 40), UDim2.fromOffset(106, 34), false)
		Track(Button.MouseButton1Click:Connect(function()
			local Offset = Features.GearOffset + Item[2]
			Features.GearOffset = Vector3.new(
				math.floor(Offset.X * 100 + 0.5) / 100,
				math.floor(Offset.Y * 100 + 0.5) / 100,
				math.floor(Offset.Z * 100 + 0.5) / 100
			)
			PoseChanged()
		end))
	end

	SectionLabel(PosePanel, "SIZE", 256)
	local SizeButtons = { { "Smaller", 0.9 }, { "Match handle", false }, { "Bigger", 1.1 } }
	for Index, Item in ipairs(SizeButtons) do
		local Button = MakeButton(PosePanel, Item[1], UDim2.fromOffset(12 + (Index - 1) * 113, 276), UDim2.fromOffset(106, 34), false)
		Track(Button.MouseButton1Click:Connect(function()
			Features.GearSize = Item[2] and math.clamp(Features.GearSize * Item[2], 0.2, 5) or 1
			PoseChanged()
		end))
	end

	local ResetPose = MakeButton(PosePanel, "Reset pose", UDim2.fromOffset(12, 376), UDim2.new(1, -24, 0, 36), false)
	Track(ResetPose.MouseButton1Click:Connect(function()
		Features.GearRot = CFrame.new()
		Features.GearOffset = Vector3.zero
		Features.GearSize = 1
		PoseChanged()
		ShowToast("Pose reset", Theme.Accent1)
	end))

	local PoseOpen = false
	local function SetPose(Open)
		PoseOpen = Open
		if Open then
			RefreshInfo()
			PosePanel.Position = UDim2.new(0.5, -178, 0, 76)
			PosePanel.Visible = true
			Tween(PosePanel, 0.28, { Position = UDim2.new(0.5, -178, 0, 46) }, Enum.EasingStyle.Quint)
		else
			Tween(PosePanel, 0.2, { Position = UDim2.new(0.5, -178, 0, 76) }, Enum.EasingStyle.Quint)
			task.delay(0.2, function()
				if not PoseOpen then
					PosePanel.Visible = false
				end
			end)
		end
	end
	Track(PoseButton.MouseButton1Click:Connect(function()
		SetPose(not PoseOpen)
	end))
	Track(PoseDone.MouseButton1Click:Connect(function()
		SetPose(false)
	end))

	---------------- EQUIP ----------------
	local Render
	local function Equip(Id, Name)
		task.spawn(function()
			ShowToast("Loading " .. Name .. "...")
			if not LoadGear(Id) then
				ShowToast("That gear can't be loaded by this executor", Theme.Bad)
				return
			end
			Features.Gear = Id
			local Count = Reapply()
			if Render then
				Render()
			end
			if Count == 0 then
				ShowToast("No tool or empty hand found. Turn on 'empty hands' below.", Theme.Warn)
			else
				ShowToast(string.format("%s on %d NPC(s)", Name, Count), Theme.Good)
			end
		end)
	end

	Track(UseId.MouseButton1Click:Connect(function()
		local Id = IdBox.Text:match("%d+")
		if Id then
			Equip(Id, "Gear " .. Id)
		else
			ShowToast("Type a gear ID first", Theme.Warn)
		end
	end))
	Track(Restore.MouseButton1Click:Connect(function()
		Features.Gear = nil
		EachNPC(RestoreTools)
		if Render then
			Render()
		end
		ShowToast("Original tools restored", Theme.Accent1)
	end))

	local Gears, Page = {}, 1
	local Backup = "999864737=Big Bag of Bucks;189910805=Snow Storm Cloud;11999279=XLS Mark II Pulse Laser Pistol;21294489=Jade Katana;95354259=Forbidden Box;2588272910=Lightning Guard General Sword;86692539=RGC 2012 Gladius;103359953=Shadow Sword;160198363=Dynamically Lit Sword;34398938=Birthday Pinata;81847365=Potato Cannon;321582427=Lightning Horn;18776718=Golden Katana;101078326=Candy Cane Launcher;602146440=Pizza Sword;15397778=First Aid Kit;32356064=Rocket Launcher;33382537=Slingshot;68603324=Venomshank;16895215=Darkheart;10468915=Brigand's Sword;24346755=Frying Pan;11885154=Rolling Pin;57902859=Ice Cream"
	local function AddGear(Id, Name)
		table.insert(Gears, { Id = Id, Name = Name })
	end

	function Render()
		for _, Child in ipairs(Grid:GetChildren()) do
			if Child:IsA("GuiButton") then
				Child:Destroy()
			end
		end
		local Query, List = Search.Text:lower(), {}
		for _, Gear in ipairs(Gears) do
			if Gear.Name:lower():find(Query, 1, true) then
				table.insert(List, Gear)
			end
		end
		local Pages = math.max(1, math.ceil(#List / 9))
		Page = math.clamp(Page, 1, Pages)
		PageText.Text = string.format("Page %d/%d  (%d)", Page, Pages, #List)
		for Index = (Page - 1) * 9 + 1, math.min(Page * 9, #List) do
			local Gear = List[Index]
			local Selected = Features.Gear == Gear.Id
			local Tile = Create("TextButton", {
				BackgroundColor3 = Selected and Theme.CardHover or Theme.Card,
				Text = "",
				AutoButtonColor = false,
				LayoutOrder = Index,
				Parent = Grid,
			}, {
				Corner(12),
				Create("UIStroke", {
					Color = Selected and Theme.Good or Theme.Ice,
					Thickness = Selected and 2 or 1,
					Transparency = Selected and 0 or 0.8,
					ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				}),
			})
			Tile.MouseEnter:Connect(function()
				Tween(Tile, 0.12, { BackgroundColor3 = Theme.CardHover })
			end)
			Tile.MouseLeave:Connect(function()
				Tween(Tile, 0.12, { BackgroundColor3 = Selected and Theme.CardHover or Theme.Card })
			end)
			Create("ImageLabel", {
				Size = UDim2.fromOffset(52, 52),
				Position = UDim2.new(0.5, -26, 0, 3),
				BackgroundTransparency = 1,
				Image = "rbxthumb://type=Asset&id=" .. Gear.Id .. "&w=150&h=150",
				Parent = Tile,
			})
			Create("TextLabel", {
				Size = UDim2.new(1, -8, 0, 28),
				Position = UDim2.fromOffset(4, 56),
				BackgroundTransparency = 1,
				Text = Gear.Name,
				Font = Enum.Font.GothamMedium,
				TextSize = 10,
				TextWrapped = true,
				TextTruncate = Enum.TextTruncate.AtEnd,
				TextColor3 = Theme.Text,
				Parent = Tile,
			})
			Tile.MouseButton1Click:Connect(function()
				Equip(Gear.Id, Gear.Name)
			end)
		end
	end

	Track(Search:GetPropertyChangedSignal("Text"):Connect(function()
		Page = 1
		Render()
	end))
	Track(Prev.MouseButton1Click:Connect(function()
		Page -= 1
		Render()
	end))
	Track(Next.MouseButton1Click:Connect(function()
		Page += 1
		Render()
	end))

	task.spawn(function()
		pcall(function()
			local Raw = game:HttpGet("https://raw.githubusercontent.com/DigitalityScripts/roblox-scripts/main/Catalog%20Gears%20List")
			for Key, Id in Raw:gmatch("([^\n]-)%s*=%s*{%s*ID%s*=%s*(%d+)") do
				local Name = Key:match("%[%s*\"(.*)\"%s*%]") or Key:match("%[%s*'(.*)'%s*%]") or Key:match("^%s*(.-)%s*$")
				AddGear(Id, Name)
			end
		end)
		if #Gears == 0 then
			for Id, Name in Backup:gmatch("(%d+)=([^;]+)") do
				AddGear(Id, Name)
			end
		end
		table.sort(Gears, function(A, B)
			return A.Name:lower() < B.Name:lower()
		end)
		if GearPage.Parent then
			Render()
		end
	end)

	---------------- SHARED ----------------
	local function ClearExtras(IncludeTags)
		Features.Effect, Features.Gear, Features.Scale = "Off", nil, 1
		SizeLabel.Text = "1x"
		if Render then
			pcall(Render)
		end
		EachNPC(function(NPC)
			RestoreTools(NPC)
			ClearEffect(NPC)
			if IncludeTags then
				ClearTag(NPC)
			end
			if BaseScale[NPC] then
				NPC:ScaleTo(BaseScale[NPC])
			end
		end)
	end

	local OldRestoreAll, OldUnload = RestoreAll, Unload
	RestoreAll = function()
		-- Restore must win: stop the clothing watchers from re-dressing NPCs until Apply is pressed again.
		State.ClothingAutoOff = true
		ClearExtras()
		return OldRestoreAll()
	end
	Unload = function()
		pcall(ClearExtras, true)
		OldUnload()
	end
	Env.NPCAvatarChangerCleanup = Unload

	Track(FriendlyFolder.ChildAdded:Connect(function(NPC)
		task.wait(1.5)
		if not NPC.Parent or not State.IsTarget(NPC) then
			return
		end
		if Features.Scale ~= 1 then
			pcall(ResizeNPC, NPC)
		end
		pcall(AddEffect, NPC)
		pcall(AddTag, NPC)
		pcall(SwapTools, NPC)
	end))

	local RainbowUpdateClock = 0
	Track(RunService.Heartbeat:Connect(function(Delta)
		if not (Features.Rainbow or Features.Effect == "Rainbow Glow") then return end
		RainbowUpdateClock += Delta
		if RainbowUpdateClock < 0.1 then return end
		RainbowUpdateClock = 0
		local Color = Color3.fromHSV((os.clock() * 0.2) % 1, 0.65, 1)
		for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
			local Glow = NPC:FindFirstChild("FrostFX")
			if Glow and Glow:IsA("Highlight") and Glow:GetAttribute("Rainbow") then
				Glow.FillColor, Glow.OutlineColor = Color, Color
			end
			local Head = NPC:FindFirstChild("Head")
			local Tag = Head and Head:FindFirstChild("FrostTag")
			local Label = Tag and Tag:FindFirstChildOfClass("TextLabel")
			if Label and Features.Rainbow then
				Label.TextColor3 = Color
			end
		end
	end))
-- Cosmetic accessories page. The catalog request is restricted to Roblox hair
-- accessories (asset type 41); unrelated accessory types are never displayed.
do
	local AccessoriesPage = TabPages.Accessories
	Title(AccessoriesPage, "NPC ACCESSORIES", "Browse hair, neck, and front cosmetics. EnemyFolder is excluded.")

	local SearchBox = Input(AccessoriesPage, "Search cosmetic items...", UDim2.fromOffset(12, 6), UDim2.new(1, -68, 0, 34))
	local PresetsButton = MakeButton(AccessoriesPage, "P", UDim2.new(1, -48, 0, 6), UDim2.fromOffset(36, 34), true)
	PresetsButton.Name = "AccessoryPresetsButton"
	local CategoryBar = Create("ScrollingFrame", {Size = UDim2.new(1, -24, 0, 30), Position = UDim2.fromOffset(12, 46), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2, ScrollingDirection = Enum.ScrollingDirection.X, AutomaticCanvasSize = Enum.AutomaticSize.X, CanvasSize = UDim2.new(0, 0, 0, 0), Parent = AccessoriesPage})
	Create("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 6), Parent = CategoryBar})
	local Grid = Create("Frame", {
		Size = UDim2.new(0.64, -18, 0, 150), Position = UDim2.fromOffset(12, 82),
		BackgroundTransparency = 1, Parent = AccessoriesPage,
	}, { Create("UIGridLayout", { CellSize = UDim2.new(0.5, -4, 0, 94), CellPadding = UDim2.fromOffset(8, 8), SortOrder = Enum.SortOrder.LayoutOrder }) })
	local PreviewPanel = Create("Frame", { Size = UDim2.new(0.36, -6, 0, 150), Position = UDim2.new(0.64, 0, 0, 82), BackgroundColor3 = Theme.Card, BorderSizePixel = 0, Parent = AccessoriesPage }, { Corner(10) })
	local PreviewTitle = Create("TextLabel", { Size = UDim2.new(1, -12, 0, 22), Position = UDim2.fromOffset(6, 4), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 10, Text = "LIVE NPC PREVIEW", TextColor3 = Theme.Ice, TextXAlignment = Enum.TextXAlignment.Center, Parent = PreviewPanel })
	local PreviewViewport = Create("ViewportFrame", { Size = UDim2.new(1, -12, 1, -34), Position = UDim2.fromOffset(6, 28), BackgroundColor3 = Theme.Background, BorderSizePixel = 0, Ambient = Color3.fromRGB(190, 205, 225), LightColor = Color3.fromRGB(255, 255, 255), LightDirection = Vector3.new(-1, -1, -1), Parent = PreviewPanel }, { Corner(8) })
	local Status = Create("TextLabel", {
		Size = UDim2.new(1, -24, 0, 22), Position = UDim2.fromOffset(12, 362), BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium, TextSize = 10, TextColor3 = Theme.SubText,
		Text = "Connecting to Roblox catalog...", TextXAlignment = Enum.TextXAlignment.Center,
		TextWrapped = true, Parent = AccessoriesPage,
	})
	-- Extended navigation: supports up to 12,700 catalog pages, with direct page jumping.
	local First = MakeButton(AccessoriesPage, "«", UDim2.fromOffset(12, 280), UDim2.fromOffset(38, 32), false)
	local Previous = MakeButton(AccessoriesPage, "‹", UDim2.fromOffset(54, 280), UDim2.fromOffset(38, 32), false)
	local PageInput = Input(AccessoriesPage, "Page #", UDim2.fromOffset(96, 280), UDim2.fromOffset(54, 32))
	local GoPage = MakeButton(AccessoriesPage, "GO", UDim2.fromOffset(154, 280), UDim2.fromOffset(38, 32), true)
	local Next = MakeButton(AccessoriesPage, "›", UDim2.fromOffset(196, 280), UDim2.fromOffset(38, 32), false)
	local Last = MakeButton(AccessoriesPage, "»", UDim2.fromOffset(238, 280), UDim2.fromOffset(38, 32), false)
	local ThemeButton = MakeButton(AccessoriesPage, "THEME: FROST", UDim2.fromOffset(286, 280), UDim2.fromOffset(112, 32), false)
	local LayoutButton = MakeButton(AccessoriesPage, "LAYOUT: SPLIT", UDim2.fromOffset(520, 280), UDim2.fromOffset(124, 32), false)
	local SplitLayout = true
	local BrowserThemes = {
		{ Name = "FROST", Card = Color3.fromRGB(19, 28, 43), Hover = Color3.fromRGB(35, 55, 76), Accent = Color3.fromRGB(105, 205, 245), Text = Color3.fromRGB(235, 246, 255) },
		{ Name = "CRIMSON", Card = Color3.fromRGB(39, 19, 28), Hover = Color3.fromRGB(67, 29, 43), Accent = Color3.fromRGB(255, 100, 125), Text = Color3.fromRGB(255, 238, 242) },
		{ Name = "EMERALD", Card = Color3.fromRGB(17, 36, 31), Hover = Color3.fromRGB(29, 62, 51), Accent = Color3.fromRGB(100, 230, 175), Text = Color3.fromRGB(232, 255, 245) },
	}
	local BrowserThemeIndex, BrowserTheme = 1, nil
	BrowserTheme = BrowserThemes[BrowserThemeIndex]
	local EquipButton = MakeButton(AccessoriesPage, "＋  GIVE SELECTED ACCESSORIES", UDim2.fromOffset(12, 320), UDim2.new(1, -24, 0, 38), true)
	-- AccessoryIdBox / InsertAccessoryIdButton live in AccessoryIdDock (bottom of this page,
	-- created right after the Input helper); only their handler is connected further below.
	local SelectedLabel = Create("TextLabel", {
		Size = UDim2.new(1, -24, 0, 20), Position = UDim2.fromOffset(12, 362), BackgroundTransparency = 1, Visible = false,
		Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = Theme.SubText,
		Text = "SELECT LIST: 0/8  •  click catalog items to add", TextXAlignment = Enum.TextXAlignment.Center,
		TextTruncate = Enum.TextTruncate.AtEnd, Parent = AccessoriesPage,
	})
	local SelectListButton = MakeButton(AccessoriesPage, "▤  SELECT LIST (0/8)", UDim2.fromOffset(12, 390), UDim2.fromOffset(156, 30), false)
	local SelectListPanel = Create("Frame", {
		Name = "AccessorySelectList", Size = UDim2.new(1, -48, 1, -78), Position = UDim2.fromOffset(24, 38),
		BackgroundColor3 = Theme.Card, BorderSizePixel = 0, Visible = false, ZIndex = 35, Parent = AccessoriesPage,
	}, { Corner(12), Create("UIStroke", { Color = Theme.Ice, Thickness = 1, Transparency = 0.3 }) })
	Create("TextLabel", {
		Size = UDim2.new(1, -60, 0, 32), Position = UDim2.fromOffset(14, 8), BackgroundTransparency = 1,
		Text = "ACCESSORY SELECT LIST  •  MAX 8", Font = Enum.Font.GothamBlack, TextSize = 15,
		TextColor3 = Theme.Ice, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 36, Parent = SelectListPanel,
	})
	local SelectListClose = MakeButton(SelectListPanel, "✕", UDim2.new(1, -44, 0, 8), UDim2.fromOffset(32, 28), false)
	SelectListClose.ZIndex = 37
	local SelectListScroll = Create("ScrollingFrame", {
		Size = UDim2.new(1, -28, 1, -58), Position = UDim2.fromOffset(14, 48),
		BackgroundColor3 = Theme.Background, BorderSizePixel = 0, ScrollBarThickness = 4,
		CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y, ZIndex = 36, Parent = SelectListPanel,
	}, { Corner(8) })
	Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6), Parent = SelectListScroll })
	Create("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), Parent = SelectListScroll })
	local RefreshSelectList
	local ChangelogButton = MakeButton(AccessoriesPage, "▤  FULL CHANGELOG", UDim2.fromOffset(176, 390), UDim2.fromOffset(156, 30), false)
	local ChangelogPanel = Create("Frame", {
		Name = "AccessoryChangelog", Size = UDim2.new(1, -48, 1, -70), Position = UDim2.fromOffset(24, 35),
		BackgroundColor3 = Theme.Card, BorderSizePixel = 0, Visible = false, ZIndex = 30, Parent = AccessoriesPage,
	}, { Corner(12), Create("UIStroke", { Color = Theme.Ice, Transparency = 0.35, Thickness = 1 }) })
	local ChangelogHeading = Create("TextLabel", {
		Size = UDim2.new(1, -64, 0, 34), Position = UDim2.fromOffset(14, 8), BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold, TextSize = 15, Text = "FROSTED  /  ACCESSORY BROWSER — COMPLETE CHANGELOG",
		TextColor3 = Theme.Ice, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 31, Parent = ChangelogPanel,
	})
	local ChangelogClose = MakeButton(ChangelogPanel, "✕", UDim2.new(1, -44, 0, 8), UDim2.fromOffset(32, 28), false)
	ChangelogClose.ZIndex = 32
	local ChangelogScroll = Create("ScrollingFrame", {
		Size = UDim2.new(1, -24, 1, -58), Position = UDim2.fromOffset(12, 48),
		BackgroundColor3 = Theme.Background, BorderSizePixel = 0, ScrollBarThickness = 5,
		CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y, ZIndex = 31, Parent = ChangelogPanel,
	}, { Corner(8) })
	local ChangelogText = Create("TextLabel", {
		Size = UDim2.new(1, -24, 0, 0), Position = UDim2.fromOffset(12, 12),
		AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
		Font = Enum.Font.Code, TextSize = 12, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top, TextColor3 = Theme.Text, ZIndex = 32,
		Text = [[FROSTED NPC AVATAR CHANGER — ACCESSORY BROWSER
COMPLETE DEVELOPMENT CHANGELOG
Build: Premium Command-Center Browser
Navigation capacity: 12,700 pages
Status: Catalog availability depends on Roblox catalog responses and client/API access.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
01 — CORE BROWSER AND CATALOG
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
• Added a dedicated accessory catalog browser to the NPC Avatar Changer.
• Added a searchable catalog so accessory names can be filtered without manually browsing every result.
• Added category filters for All, Hat, Hair, Face, Neck, Shoulder, Front, Back, Waist, Eyebrow, Eyelash and Layered clothing.
• Shoulder accessories use Roblox's ShoulderAccessory category. Pauldrons belong here; there is no separate Pauldron category.
• Added item selection and a selected-item information label.
• Kept the catalog focused on wearable avatar cosmetics. Weapon and tool asset types are not queried.
• Added catalog error reporting so failed catalog requests can show useful failure information.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
02 — CATALOG COVERAGE AND PAGINATION
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
• Expanded catalog retrieval beyond a single short result page.
• Added engine catalog page traversal using the returned pages and IsFinished state.
• Added HTTP catalog pagination using nextPageCursor.
• Added cursor URL encoding before requesting subsequent HTTP pages.
• Added duplicate-ID checks to prevent the same catalog item being inserted repeatedly.
• Added a delay between page requests to reduce aggressive request bursts.
• Added incremental category loading so completed categories can appear while later categories are still being fetched.
• Added direct page-number entry and a GO action.
• Added First, Previous, Next and Last navigation controls.
• Increased the browser's page-navigation ceiling to 12,700 pages.
• Four catalog entries are displayed per page; 12,700 pages is a navigation ceiling, not a guarantee that Roblox will return 50,800 items.
• The actual number of results depends on Roblox catalog availability, pagination limits, permissions and network/API responses.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
03 — ACCESSORY THUMBNAILS AND ITEM CARDS
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
• Increased catalog thumbnail requests to 420×420 for sharper source images.
• Kept thumbnails fitted inside their item cards to avoid unwanted cropping.
• Added a cleaner two-column item-card grid.
• Added animated card fade-in when catalog results are rendered.
• Added hover transitions to make item selection feel more responsive.
• Added selected-item highlighting.
• Kept item names readable beside their thumbnails.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
04 — LIVE NPC PREVIEW
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
• Added a dedicated live-preview viewport to the accessory browser.
• The preview uses a clone of an eligible NPC rather than modifying the real NPC.
• Added accessory loading for the currently selected catalog item.
• Added a preview camera positioned around the cloned NPC.
• Removed scripts and LocalScripts from the preview clone.
• Added status messages for missing NPCs, unavailable preview assets and non-accessory catalog items.
• Selecting a catalog item requests an updated preview.
• The preview is isolated in a ViewportFrame and does not equip the item on the real NPC.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
05 — THEMES AND LAYOUT
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
• Added the Frost theme with cool blue accents.
• Added the Crimson theme with red/pink accents.
• Added the Emerald theme with green accents.
• Added a theme-cycle button to switch between the available palettes.
• Added a Split layout with catalog cards and the NPC preview side by side.
• Added a Full layout that expands the catalog grid and hides the preview panel.
• Kept theme and layout controls inside the accessory browser.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
06 — NPC EQUIPPING AND SAFETY PRESERVATION
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
• Kept the existing eligible-NPC discovery logic.
• Preserved the EnemyFolder exclusion: NPCs under EnemyFolder are not eligible for accessory equipping.
• Added accessories to eligible NPCs through the Humanoid accessory workflow.
• Added attachment matching as a fallback when the client does not create an accessory joint.
• Added manual weld fallback for matching Handle and body attachments.
• Added a legacy rigid Hat/Hair fallback using the NPC Head and the accessory AttachmentPoint.
• Set accessory Handles to unanchored, non-colliding and massless when equipping.
• Replaced only accessories previously applied by this feature; original NPC accessories are preserved.
• Kept the existing equip button and selected-item workflow.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
07 — PERFORMANCE AND LOADING EXPERIENCE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
• Added in-memory per-category catalog caching to avoid repeating successful category fetches during the same session.
• Added fetch-generation tracking so an older fetch can be superseded by a newer one.
• Added incremental rendering after each category completes.
• Added catalog progress text showing the category currently being fetched and the number of loaded items.
• Kept a small pause between catalog operations to avoid blocking the interface with one uninterrupted request loop.
• Search, category selection and page navigation operate on the items currently loaded in memory.
• Large catalogs can still take time to finish fetching. The browser does not claim that all Roblox catalog items are instantly available.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
08 — INTERFACE POLISH
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
• Added a high-end command-center direction to the accessory browser.
• Added smooth tile hover and fade transitions.
• Added cleaner control grouping for navigation, themes, layout and search.
• Added a dedicated full changelog panel with vertical scrolling.
• Kept the changelog separate from the catalog grid so it does not consume accessory-card space.
• Preserved the existing Frosted NPC Avatar Changer interface and its other tool pages.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
KNOWN LIMITATIONS
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
• Roblox may restrict, omit, moderate or change catalog results.
• 12,700 is the browser's page-navigation limit, not a count of confirmed available pages.
• 420×420 is the requested thumbnail resolution; the final image quality depends on the Roblox thumbnail service.
• Live preview depends on the selected asset being loadable as an Accessory on the client.
• The browser has been source-checked, but this build still requires in-game testing for visual layout, preview behavior and catalog performance.

END OF CHANGELOG]], Parent = ChangelogScroll,
	})
	local CatalogItems, CurrentPage, SelectedAccessory = {}, 1, nil
	local SelectedAccessories = {}
	local AccessoryPresets = {}
	local AccessoryPresetFile = "FrostedAccessoryPresets_" .. tostring(LocalPlayer.UserId) .. ".json"

	-- Presets are stored in the executor's local file storage, separated by Roblox user.
	-- This survives script re-execution on the same device/executor; it is not cloud-synced.
	local function SaveAccessoryPresets()
		if type(writefile) ~= "function" then return false end
		local Ok = pcall(function()
			-- Built-in presets are re-created on every start, so they are never written to disk.
			local ToSave = {}
			for _, Preset in ipairs(AccessoryPresets) do
				if not Preset.Builtin then table.insert(ToSave, Preset) end
			end
			writefile(AccessoryPresetFile, HttpService:JSONEncode(ToSave))
		end)
		return Ok
	end

	local function LoadAccessoryPresets()
		if type(isfile) ~= "function" or type(readfile) ~= "function" then return end
		local Exists = false
		pcall(function() Exists = isfile(AccessoryPresetFile) end)
		if not Exists then return end
		local Ok, Saved = pcall(function()
			return HttpService:JSONDecode(readfile(AccessoryPresetFile))
		end)
		if not Ok or type(Saved) ~= "table" then return end
		for _, Preset in ipairs(Saved) do
			-- Older versions saved the built-in preset into the file; skip it so it cannot duplicate.
			if type(Preset) == "table" and type(Preset.Name) == "string" and Preset.Name ~= "WCRS Orden" then
				local Items = {}
				local SourceItems = type(Preset.Accessories) == "table" and Preset.Accessories or
					(type(Preset.Accessory) == "table" and { Preset.Accessory } or {})
				for _, Item in ipairs(SourceItems) do
					if type(Item) == "table" and tonumber(Item.Id) and type(Item.Name) == "string" then
						table.insert(Items, { Id = tonumber(Item.Id), Name = Item.Name:sub(1, 120),
							Category = type(Item.Category) == "string" and Item.Category or "Accessory" })
					end
				end
				if #Items > 0 then
					table.insert(AccessoryPresets, { Name = Preset.Name:sub(1, 60), Accessories = Items })
				end
			end
		end
	end

	LoadAccessoryPresets()

	-- Built-in WCRS Orden accessory set.
	-- Keep this out of the saved-preset loader to avoid duplicate entries.
	table.insert(AccessoryPresets, 1, {
		Name = "WCRS Orden",
		Builtin = true,
		Accessories = {
			{ Id = 12308676356, Name = "WCRS Orden Helmet", Category = "Accessory" },
			{ Id = 12309417998, Name = "WCRS Orden Goggles", Category = "Accessory" },
			{ Id = 12310114348, Name = "WCRS Orden Vest", Category = "Accessory" },
			{ Id = 16270492547, Name = "WCRS Orden Hoodie", Category = "Accessory" },
			{ Id = 12383310673, Name = "WCRS Orden Belt", Category = "Accessory" },
			{ Id = 6589575583, Name = "WCRS Orden Headset", Category = "Accessory" },
		},
	})

	local SelectedPresetIndex
	local PresetPanel = Create("Frame", {
		Name = "AccessoryPresetsPanel",
		Size = UDim2.new(1, -48, 1, -78),
		Position = UDim2.fromOffset(24, 38),
		BackgroundColor3 = Theme.Card,
		BorderSizePixel = 0,
		Visible = false,
		ZIndex = 40,
		Parent = AccessoriesPage,
	}, { Corner(12), Create("UIStroke", { Color = Theme.Ice, Thickness = 1, Transparency = 0.3 }) })
	Create("TextLabel", {
		Size = UDim2.new(1, -60, 0, 32), Position = UDim2.fromOffset(14, 8),
		BackgroundTransparency = 1, Text = "ACCESSORY PRESETS",
		Font = Enum.Font.GothamBlack, TextSize = 16, TextColor3 = Theme.Ice,
		TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 41, Parent = PresetPanel,
	})
	local PresetClose = MakeButton(PresetPanel, "✕", UDim2.new(1, -44, 0, 8), UDim2.fromOffset(32, 28), false)
	PresetClose.ZIndex = 42
	local PresetNameBox = Create("TextBox", {
		Size = UDim2.new(1, -150, 0, 34), Position = UDim2.fromOffset(14, 48),
		BackgroundColor3 = Theme.Background, BorderSizePixel = 0,
		PlaceholderText = "Name your preset...", Text = "",
		Font = Enum.Font.Gotham, TextSize = 12, TextColor3 = Theme.Text,
		PlaceholderColor3 = Theme.SubText, ClearTextOnFocus = false,
		ZIndex = 41, Parent = PresetPanel,
	}, { Corner(8), Create("UIStroke", { Color = Theme.Ice, Transparency = 0.7, Thickness = 1 }) })
	local SavePresetButton = MakeButton(PresetPanel, "SAVE SELECTED", UDim2.new(1, -126, 0, 48), UDim2.fromOffset(112, 34), true)
	SavePresetButton.ZIndex = 42
	local PresetHint = Create("TextLabel", {
		Size = UDim2.new(1, -28, 0, 26), Position = UDim2.fromOffset(14, 88),
		BackgroundTransparency = 1, Text = "Select a catalog accessory, name it, then save it here.",
		Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = Theme.SubText,
		TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 41, Parent = PresetPanel,
	})
	local PresetList = Create("ScrollingFrame", {
		Size = UDim2.new(1, -28, 1, -164), Position = UDim2.fromOffset(14, 120),
		BackgroundColor3 = Theme.Background, BorderSizePixel = 0,
		ScrollBarThickness = 4, CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y,
		ZIndex = 41, Parent = PresetPanel,
	}, { Corner(8) })
	Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6), Parent = PresetList })
	Create("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), Parent = PresetList })
	local ApplyPresetButton = MakeButton(PresetPanel, "EQUIP SELECTED PRESET", UDim2.fromOffset(14, 0), UDim2.new(1, -170, 0, 34), true)
	ApplyPresetButton.Position = UDim2.new(0, 14, 1, -42)
	ApplyPresetButton.ZIndex = 42
	local DeletePresetButton = MakeButton(PresetPanel, "DELETE", UDim2.new(1, -148, 1, -42), UDim2.fromOffset(134, 34), false)
	DeletePresetButton.ZIndex = 42
	local DeleteArmedFor
	local RefreshPresetList
	-- Used by the code-locked Owner tab: removes every user-saved preset and its save file.
	AccessoryFit.WipeSavedPresets = function()
		local Removed = 0
		for Index = #AccessoryPresets, 1, -1 do
			if not AccessoryPresets[Index].Builtin then
				table.remove(AccessoryPresets, Index)
				Removed += 1
			end
		end
		SelectedPresetIndex = nil
		local FileOk
		if type(isfile) == "function" and type(delfile) == "function" then
			FileOk = pcall(function()
				if isfile(AccessoryPresetFile) then delfile(AccessoryPresetFile) end
			end)
		else
			FileOk = SaveAccessoryPresets() -- no delfile: overwrite with the (now empty) user list
		end
		if RefreshPresetList then RefreshPresetList() end
		return Removed, FileOk
	end
	local ActiveCategory = "All"
	local CatalogCache, CatalogSeenIds = {}, {}
	local CatalogFetchGeneration = 0
	local RenderAccessories
	RefreshSelectList = function()
		for _, Child in ipairs(SelectListScroll:GetChildren()) do
			if Child:IsA("GuiObject") and not Child:IsA("UIListLayout") and not Child:IsA("UIPadding") then Child:Destroy() end
		end
		local Items = {}
		for _, Item in pairs(SelectedAccessories) do table.insert(Items, Item) end
		table.sort(Items, function(A, B) return tostring(A.Name):lower() < tostring(B.Name):lower() end)
		local Count = #Items
		SelectListButton.Text = "▤  SELECT LIST (" .. Count .. "/8)"
		SelectedLabel.Text = "SELECT LIST: " .. Count .. "/8  •  click catalog items to add/remove"
		if Count == 0 then
			Create("TextLabel", {				Size = UDim2.new(1, -8, 0, 38), BackgroundTransparency = 1,
				Text = "Your selected accessories will appear here. Click catalog tiles to add them.",
				Font = Enum.Font.Gotham, TextSize = 11, TextWrapped = true, TextColor3 = Theme.SubText,
				LayoutOrder = 1, ZIndex = 37, Parent = SelectListScroll,
			})
		end
		for Index, Item in ipairs(Items) do
			local Row = Create("Frame", {
				Size = UDim2.new(1, -8, 0, 42), BackgroundColor3 = Theme.Card,
				BorderSizePixel = 0, LayoutOrder = Index, ZIndex = 37, Parent = SelectListScroll,
			}, { Corner(8) })
			Create("TextLabel", {
				Size = UDim2.new(1, -56, 1, 0), Position = UDim2.fromOffset(10, 0),
				BackgroundTransparency = 1, Text = Index .. ".  " .. Item.Name,
				Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = Theme.Text,
				TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
				ZIndex = 38, Parent = Row,
			})
			local Remove = MakeButton(Row, "✕", UDim2.new(1, -38, 0, 7), UDim2.fromOffset(30, 28), false)
			Remove.ZIndex = 39
			Remove.MouseButton1Click:Connect(function()
				SelectedAccessories[tostring(Item.Id)] = nil
				if SelectedAccessory and tostring(SelectedAccessory.Id) == tostring(Item.Id) then
					SelectedAccessory = nil
					for _, Picked in pairs(SelectedAccessories) do SelectedAccessory = Picked break end
				end
				RefreshSelectList()
				RenderAccessories()
				if UpdateLivePreview then task.spawn(UpdateLivePreview) end
			end)
		end
	end
	Track(SelectListButton.MouseButton1Click:Connect(function()
		RefreshSelectList()
		SelectListPanel.Visible = true
	end))
	Track(SelectListClose.MouseButton1Click:Connect(function() SelectListPanel.Visible = false end))
	local CategoryButtons = {}
	for _, Name in ipairs({ "All", "Hat", "Hair", "Face", "Neck", "Shoulder", "Front", "Back", "Waist", "Eyebrow", "Eyelash", "Layered" }) do
		local Button = Create("TextButton", {
			Size = UDim2.fromOffset(Name == "All" and 48 or (#Name > 7 and 78 or 66), 28),
			BackgroundColor3 = Name == "All" and Theme.CardHover or Theme.Card,
			Text = Name, Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = Theme.Text,
			AutoButtonColor = false, Parent = CategoryBar,
		}, { Corner(8), Create("UIStroke", { Color = Theme.Ice, Transparency = Name == "All" and 0.35 or 0.82, Thickness = 1 }) })
		CategoryButtons[Name] = Button
	end
	local function ClearTiles()
		for _, Child in ipairs(Grid:GetChildren()) do
			if Child:IsA("GuiButton") then Child:Destroy() end
		end
	end
	RenderAccessories = function()
		ClearTiles()
		local Query, Filtered = SearchBox.Text:lower(), {}
		for _, Item in ipairs(CatalogItems) do
			if (ActiveCategory == "All" or Item.Category == ActiveCategory) and Item.Name:lower():find(Query, 1, true) then
				table.insert(Filtered, Item)
			end
		end
		local PageCount = math.clamp(math.max(1, math.ceil(#Filtered / 4)), 1, 12700)
		CurrentPage = math.clamp(CurrentPage, 1, PageCount)
		PageInput.Text = tostring(CurrentPage)
		Status.Text = string.format("%d cosmetics  •  Page %d / %d  •  Max 12,700 pages", #Filtered, CurrentPage, PageCount)
		PreviewPanel.BackgroundColor3 = BrowserTheme.Card
		PreviewViewport.BackgroundColor3 = BrowserTheme.Hover
		PreviewTitle.TextColor3 = BrowserTheme.Accent
		for Index = (CurrentPage - 1) * 4 + 1, math.min(CurrentPage * 4, #Filtered) do
			local Item = Filtered[Index]
			local IsSelected = SelectedAccessories[tostring(Item.Id)] ~= nil
			local Tile = Create("TextButton", { BackgroundColor3 = IsSelected and BrowserTheme.Hover or BrowserTheme.Card, BackgroundTransparency = 0.08, Text = "", AutoButtonColor = false, LayoutOrder = Index, Parent = Grid }, { Corner(10), Create("UIStroke", { Color = IsSelected and Theme.Good or BrowserTheme.Accent, Thickness = IsSelected and 2 or 1, Transparency = IsSelected and 0.05 or 0.7 }) })
			Tile.BackgroundTransparency = 1
			Tween(Tile, 0.18, { BackgroundTransparency = 0.08 })
			Tile.MouseEnter:Connect(function() Tween(Tile, 0.12, { BackgroundTransparency = 0 }) end)
			Tile.MouseLeave:Connect(function() Tween(Tile, 0.16, { BackgroundTransparency = 0.08 }) end)
			Create("ImageLabel", {
				Size = UDim2.fromOffset(72, 72), Position = UDim2.fromOffset(8, 10),
				BackgroundColor3 = Theme.CardHover, BackgroundTransparency = 0.15,
				Image = "rbxthumb://type=Asset&id=" .. tostring(Item.Id) .. "&w=420&h=420",
				ScaleType = Enum.ScaleType.Fit, Parent = Tile,
			}, { Corner(8) })
			Create("TextLabel", {
				Size = UDim2.new(1, -94, 1, -12), Position = UDim2.fromOffset(88, 6),
				BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, TextSize = 10,
				TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Center, Text = Item.Name,
				TextColor3 = BrowserTheme.Text, Parent = Tile,
			})
			Track(Tile.MouseButton1Click:Connect(function()
				local Key = tostring(Item.Id)
				if SelectedAccessories[Key] then
					SelectedAccessories[Key] = nil
					if SelectedAccessory and tostring(SelectedAccessory.Id) == Key then
						SelectedAccessory = nil
						for _, Picked in pairs(SelectedAccessories) do SelectedAccessory = Picked break end
					end
				else
					local Count = 0
					for _ in pairs(SelectedAccessories) do Count += 1 end
					if Count >= 8 then
					ShowToast("Select list is full (8/8). Remove one first.", Theme.Warn)
					return
					end
					SelectedAccessories[Key] = Item
					SelectedAccessory = Item
				end
				RefreshSelectList()
				RenderAccessories()
				if UpdateLivePreview then task.spawn(UpdateLivePreview) end
			end))
		end
		if #Filtered == 0 then Status.Text = #CatalogItems == 0 and "No catalog items loaded yet" or "No matches — try another search" end
	end
	for Name, Button in pairs(CategoryButtons) do
		Track(Button.MouseButton1Click:Connect(function()
			ActiveCategory, CurrentPage = Name, 1
			for OtherName, OtherButton in pairs(CategoryButtons) do
				local Active = OtherName == Name
				OtherButton.BackgroundColor3 = Active and Theme.CardHover or Theme.Card
				local Stroke = OtherButton:FindFirstChildOfClass("UIStroke")
				if Stroke then Stroke.Transparency = Active and 0.25 or 0.82 end
			end
			RenderAccessories()
		end))
	end
	local function FetchHairCatalog()
		Status.Text = "Connecting to Roblox catalog..."
		-- Whitelist wearable avatar cosmetics only. No weapon/tool asset types are queried.
		local Categories = {
			{ Name = "Hat", AssetType = 8, EnumType = Enum.AvatarAssetType.Hat },
			{ Name = "Hair", AssetType = 41, EnumType = Enum.AvatarAssetType.HairAccessory },
			{ Name = "Face", AssetType = 42, EnumType = Enum.AvatarAssetType.FaceAccessory },
			{ Name = "Neck", AssetType = 43, EnumType = Enum.AvatarAssetType.NeckAccessory },
			{ Name = "Shoulder", AssetType = 44, EnumType = Enum.AvatarAssetType.ShoulderAccessory },
			{ Name = "Front", AssetType = 45, EnumType = Enum.AvatarAssetType.FrontAccessory },
			{ Name = "Back", AssetType = 46, EnumType = Enum.AvatarAssetType.BackAccessory },
			{ Name = "Waist", AssetType = 47, EnumType = Enum.AvatarAssetType.WaistAccessory },
			{ Name = "Eyebrow", AssetType = 76, EnumType = Enum.AvatarAssetType.EyebrowAccessory },
			{ Name = "Eyelash", AssetType = 77, EnumType = Enum.AvatarAssetType.EyelashAccessory },
			{ Name = "Layered", AssetType = 64, EnumType = Enum.AvatarAssetType.TShirtAccessory },
			{ Name = "Layered", AssetType = 65, EnumType = Enum.AvatarAssetType.ShirtAccessory },
			{ Name = "Layered", AssetType = 66, EnumType = Enum.AvatarAssetType.PantsAccessory },
			{ Name = "Layered", AssetType = 67, EnumType = Enum.AvatarAssetType.JacketAccessory },
			{ Name = "Layered", AssetType = 68, EnumType = Enum.AvatarAssetType.SweaterAccessory },
			{ Name = "Layered", AssetType = 69, EnumType = Enum.AvatarAssetType.ShortsAccessory },
			{ Name = "Layered", AssetType = 70, EnumType = Enum.AvatarAssetType.LeftShoeAccessory },
			{ Name = "Layered", AssetType = 71, EnumType = Enum.AvatarAssetType.RightShoeAccessory },
			{ Name = "Layered", AssetType = 72, EnumType = Enum.AvatarAssetType.DressSkirtAccessory },
		}
		local LoadedAny, Errors = false, {}
		CatalogFetchGeneration += 1
		local ThisFetch = CatalogFetchGeneration
		table.clear(CatalogItems)
		table.clear(CatalogSeenIds)
		RenderAccessories()

		local function ReadHttpCatalog(AssetType)
			local Results, SeenIds = {}, {}
			local Cursor, PageNumber = nil, 0
			local Env = (getgenv and getgenv()) or _G
			local Syn = Env.syn
			local Request = Env.request or Env.http_request or (type(Syn) == "table" and Syn.request) or request
			local LastError
			-- Search v2 uses assetTypeIds and a maximum page size of 120.
			while PageNumber < 40 do
				PageNumber += 1
				local Url = string.format("https://catalog.roblox.com/v2/search/items/details?assetTypeIds=%d&limit=120", AssetType)
				if Cursor then Url ..= "&cursor=" .. HttpService:UrlEncode(Cursor) end
				local Body
				if type(Request) == "function" then
					local RequestOk, Response = pcall(Request, {
						Url = Url, Method = "GET",
						Headers = { ["Accept"] = "application/json" },
					})
					if RequestOk and type(Response) == "table" then
						local Code = tonumber(Response.StatusCode or Response.Status or 0)
						Body = Response.Body or Response.body
						if Response.Success == false or (Code > 0 and (Code < 200 or Code >= 300)) then
							LastError = "HTTP request returned " .. tostring(Code)
							Body = nil
						end
					elseif RequestOk and type(Response) == "string" then
						Body = Response
					else
						LastError = "request failed: " .. tostring(Response)
					end
				end
				if type(Body) ~= "string" then
					local HttpOk, HttpBody = pcall(function() return HttpService:GetAsync(Url) end)
					if HttpOk and type(HttpBody) == "string" then
						Body = HttpBody
					else
						LastError = "HttpService request unavailable: " .. tostring(HttpBody)
					end
				end
				if type(Body) ~= "string" then
					local HttpOk, HttpBody = pcall(function() return game:HttpGet(Url) end)
					if HttpOk and type(HttpBody) == "string" then
						Body = HttpBody
					else
						LastError = "HttpGet unavailable: " .. tostring(HttpBody) .. (LastError and ("; " .. LastError) or "")
					end
				end
				if type(Body) ~= "string" then break end
				local DecodeOk, Data = pcall(HttpService.JSONDecode, HttpService, Body)
				if not DecodeOk or type(Data) ~= "table" or type(Data.data) ~= "table" then
					LastError = "catalog returned invalid JSON"
					break
				end
				for _, Item in ipairs(Data.data) do
					local Id = tonumber(Item.Id or Item.id)
					if Id and not SeenIds[Id] then
						SeenIds[Id] = true
						table.insert(Results, Item)
					end
				end
				Cursor = Data.nextPageCursor
				if type(Cursor) ~= "string" or Cursor == "" then break end
				task.wait(0.2)
			end
			if #Results > 0 then return Results end
			return nil, LastError or "no catalog results returned"
		end
		for CategoryIndex, Category in ipairs(Categories) do
			if ThisFetch ~= CatalogFetchGeneration then return end
			Status.Text = string.format("Fetching %s  •  %d/%d categories  •  %d loaded", Category.Name, CategoryIndex, #Categories, #CatalogItems)
			task.wait()
			local CategoryItems, CategoryError = CatalogCache[Category.AssetType], nil
			local EngineOk, EngineResult
			if not CategoryItems then
			EngineOk, EngineResult = pcall(function()
				local Params = CatalogSearchParams.new()
				Params.AssetTypes = { Category.EnumType }
				Params.Limit = 120
				local Pages = game:GetService("AvatarEditorService"):SearchCatalogAsync(Params)
				local AllResults, SeenIds = {}, {}
				repeat
					for _, Item in ipairs(Pages:GetCurrentPage()) do
						local Id = tonumber(Item.Id or Item.id)
						if not Id or not SeenIds[Id] then
							if Id then SeenIds[Id] = true end
							table.insert(AllResults, Item)
						end
					end
					if Pages.IsFinished then break end
					Pages:AdvanceToNextPageAsync()
					task.wait(0.1)
				until Pages.IsFinished
				return AllResults
			end)
			if EngineOk and type(EngineResult) == "table" and #EngineResult > 0 then
				CategoryItems = EngineResult
			else
				CategoryError = "engine search: " .. tostring(EngineResult)
				local HttpItems, HttpError = ReadHttpCatalog(Category.AssetType)
				CategoryItems = HttpItems
				if not CategoryItems then CategoryError = CategoryError .. "; " .. tostring(HttpError) end
			end
			if type(CategoryItems) == "table" and #CategoryItems > 0 then CatalogCache[Category.AssetType] = CategoryItems end
			end

			if type(CategoryItems) == "table" then
				for _, Item in ipairs(CategoryItems) do
					local ItemId = tonumber(Item.Id or Item.id)
					local ItemName = Item.Name or Item.name
					if ItemId and type(ItemName) == "string" and not CatalogSeenIds[ItemId] then
						CatalogSeenIds[ItemId] = true
						table.insert(CatalogItems, { Id = ItemId, Name = ItemName, Category = Category.Name })
					end
				end
				LoadedAny = true
				if #CatalogItems > 0 then
					table.sort(CatalogItems, function(A, B) return A.Name:lower() < B.Name:lower() end)
					RenderAccessories()
				end
			else
				table.insert(Errors, Category.Name .. ": " .. tostring(CategoryError))
			end
		end

		if not LoadedAny then
			local Detail = table.concat(Errors, " | ")
			local FirstError = Errors[1] or "no results returned"
			Status.Text = "CATALOG OFFLINE  •  " .. string.sub(FirstError, 1, 105)
			warn("[Frosted NPC Avatar Changer] Catalog search failed. Full diagnostics: " .. (Detail ~= "" and Detail or "no results returned"))
			return
		end
		table.sort(CatalogItems, function(A, B) return A.Name:lower() < B.Name:lower() end)
		CurrentPage = 1
		RenderAccessories()
		if #Errors > 0 then
			Status.Text = string.format("%d cosmetics loaded • Some categories failed", #CatalogItems)
		else
			Status.Text = string.format("%d cosmetics loaded • Up to 12,700 pages available", #CatalogItems)
		end
	end

	local function IsUnderEnemyFolder(Object)
		local Parent = Object.Parent
		while Parent and Parent ~= NPCFolders do
			if Parent.Name == "EnemyFolder" then
				return true
			end
			Parent = Parent.Parent
		end
		return false
	end

	local function GetEligibleNPCs()
		-- The avatar changer's actual target list is FriendlyFolder. Scanning all
			-- NPCFolders descendants can incorrectly reject valid allies when the game
			-- nests their Models under another Humanoid Model.
		local Found = {}
		for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
			if NPC:IsA("Model") and NPC:FindFirstChildOfClass("Humanoid")
				and not IsUnderEnemyFolder(NPC) and State.IsTarget(NPC) then
				table.insert(Found, NPC)
			end
		end
		return Found
	end

	UpdateLivePreview = function()
		for _, Child in ipairs(PreviewViewport:GetChildren()) do Child:Destroy() end
		if not SelectedAccessory then PreviewTitle.Text = "LIVE NPC PREVIEW  •  SELECT ITEM" return end
		local NPC = GetEligibleNPCs()[1]
		if not NPC then PreviewTitle.Text = "NO ELIGIBLE NPC FOUND" return end
		local Ok, Objects = pcall(function() return getobjects("rbxassetid://" .. tostring(SelectedAccessory.Id)) end)
		if not Ok or type(Objects) ~= "table" then PreviewTitle.Text = "PREVIEW UNAVAILABLE" return end
		local SourceAccessory
		for _, Object in ipairs(Objects) do
			if Object:IsA("Accessory") then SourceAccessory = Object break end
			SourceAccessory = Object:FindFirstChildWhichIsA("Accessory", true)
			if SourceAccessory then break end
		end
		if not SourceAccessory then for _, Object in ipairs(Objects) do Object:Destroy() end PreviewTitle.Text = "NOT AN ACCESSORY" return end
		local CloneOk, PreviewNPC = pcall(function() NPC.Archivable = true return NPC:Clone() end)
		if not CloneOk or not PreviewNPC then for _, Object in ipairs(Objects) do Object:Destroy() end PreviewTitle.Text = "NPC CLONE UNAVAILABLE" return end
		for _, Descendant in ipairs(PreviewNPC:GetDescendants()) do
			if Descendant:IsA("Script") or Descendant:IsA("LocalScript") then Descendant:Destroy() end
		end
		local PreviewHumanoid = PreviewNPC:FindFirstChildOfClass("Humanoid")
		if PreviewHumanoid then pcall(function() PreviewHumanoid:AddAccessory(SourceAccessory:Clone()) end) end
		for _, Object in ipairs(Objects) do Object:Destroy() end
		local World = Instance.new("WorldModel")
		World.Parent = PreviewViewport
		PreviewNPC.Parent = World
		local Camera = Instance.new("Camera")
		Camera.Parent = PreviewViewport
		PreviewViewport.CurrentCamera = Camera
		local BoxCFrame, BoxSize = PreviewNPC:GetBoundingBox()
		local Focus = BoxCFrame.Position + Vector3.new(0, BoxSize.Y * 0.08, 0)
		local Distance = math.max(BoxSize.X, BoxSize.Y, BoxSize.Z) * 1.8 + 2
		Camera.CFrame = CFrame.lookAt(Focus + Vector3.new(Distance * 0.72, BoxSize.Y * 0.12, Distance), Focus)
		PreviewTitle.Text = "PREVIEW  •  " .. SelectedAccessory.Category:upper()
	end

	local PersistentAccessorySelections = {}
	AccessoryFit.ClearPersistent = function() table.clear(PersistentAccessorySelections) end
	AccessoryFit.Unpersist = function(Id) PersistentAccessorySelections[Id] = nil end
	AccessoryFit.IsPersistent = function(Id) return PersistentAccessorySelections[Id] ~= nil end

	-- One undo entry per equip batch (items equipped within 4s of each other, e.g. a preset).
	local AccessoryBatch
	State.RecordAccessory = function(Clone, NewPersistId)
		local Now = os.clock()
		if not AccessoryBatch or Now - AccessoryBatch.At > 4 or State.Undo ~= AccessoryBatch.Entry then
			local Batch = { Items = {}, Ids = {}, At = Now }
			AccessoryBatch = Batch
			State.PushUndo("accessories", function()
				-- Stop persistence first, otherwise the watcher would re-equip what we remove.
				for Id in pairs(Batch.Ids) do AccessoryFit.Unpersist(Id) end
				for _, Item in ipairs(Batch.Items) do
					if Item.Parent then Item:Destroy() end
				end
			end)
			Batch.Entry = State.Undo
		end
		AccessoryBatch.At = Now
		table.insert(AccessoryBatch.Items, Clone)
		if NewPersistId then AccessoryBatch.Ids[NewPersistId] = true end
	end
	local PersistentAccessoryHooks = setmetatable({}, { __mode = "k" })
	local PersistentAccessoryReapplying = setmetatable({}, { __mode = "k" })
	local HookPersistentAccessoryNPC

	local function EquipSelectedAccessory(AccessoryToEquip, Quiet)
		if type(AccessoryToEquip) == "table" and AccessoryToEquip[1] ~= nil then
			local Items = table.clone(AccessoryToEquip)
			task.spawn(function()
				local AppliedTotal = 0
				local ValidTotal = 0
				for _, Item in ipairs(Items) do
					if type(Item) == "table" and tonumber(Item.Id) then
						ValidTotal += 1
						local Completion = EquipSelectedAccessory(Item, true)
						if Completion then
							local Applied = Completion.Event:Wait()
							AppliedTotal += tonumber(Applied) or 0
						end
					end
				end
				ShowToast(string.format("Preset finished: %d/%d accessories attached", AppliedTotal, ValidTotal),
					AppliedTotal > 0 and Theme.Good or Theme.Warn)
			end)
			return
		end
		AccessoryToEquip = AccessoryToEquip or SelectedAccessory
		if not AccessoryToEquip then
			if not Quiet then ShowToast("Select a cosmetic accessory first", Theme.Warn) end
			return
		end
		local Completion = Quiet and Instance.new("BindableEvent") or nil
		task.spawn(function()
			local AppliedTotal = 0
			local WorkerOk, WorkerError = xpcall(function()
			if not Quiet then ShowToast("Loading " .. AccessoryToEquip.Name .. "...") end
			local Ok, Objects = pcall(function()
				return getobjects("rbxassetid://" .. tostring(AccessoryToEquip.Id))
			end)
			if not Ok or type(Objects) ~= "table" then
				if not Quiet then ShowToast("That accessory could not be loaded", Theme.Bad) end
				return
			end
			local SourceAccessory
			for _, Object in ipairs(Objects) do
				if Object:IsA("Accessory") then
					SourceAccessory = Object
					break
				end
				SourceAccessory = Object:FindFirstChildWhichIsA("Accessory", true)
				if SourceAccessory then
					break
				end
			end
			if not SourceAccessory then
				for _, Object in ipairs(Objects) do Object:Destroy() end
				if not Quiet then ShowToast("Catalog item was not an accessory", Theme.Bad) end
				return
			end

			local NewPersistId = (not PersistentAccessorySelections[tonumber(AccessoryToEquip.Id)]) and tonumber(AccessoryToEquip.Id) or nil
			PersistentAccessorySelections[tonumber(AccessoryToEquip.Id)] = AccessoryToEquip
			local Applied = 0
			for _, NPC in ipairs(GetEligibleNPCs()) do
				-- Each NPC is isolated: one failure is logged and its half-built accessory removed,
				-- and the remaining NPCs still receive the item.
				local PartialClone
				local NpcOk, NpcErr = xpcall(function()
					HookPersistentAccessoryNPC(NPC)
					local Humanoid = NPC:FindFirstChildOfClass("Humanoid")
					if Humanoid then
						-- Keep previously given catalog accessories so multiple items can be stacked.
						-- Skip this asset if it is already present on the NPC.
						local AlreadyEquipped = false
						for _, Existing in ipairs(NPC:GetChildren()) do
							if Existing:IsA("Accessory")
								and Existing:GetAttribute("FrostedCatalogAccessory")
								and tonumber(Existing:GetAttribute("FrostedCatalogAssetId")) == tonumber(AccessoryToEquip.Id) then
								AlreadyEquipped = true
								break
							end
						end
						if AlreadyEquipped then
							return
						end
						local Clone = SourceAccessory:Clone()
						PartialClone = Clone
						-- The NPC ChildAdded watchdog fits the accessory after parenting. The clone is
						-- pristine here, so its geometry is the reference "natural" size.
						Clone:SetAttribute("FrostedNaturalGeom", AccessoryFit.Geometry(Clone))
						Clone:SetAttribute("FrostedAccessoryScale", 1)
						Clone:SetAttribute("FrostedWatchdogAccessory", true)
						Clone:SetAttribute("FrostedCatalogAccessory", true)
						Clone:SetAttribute("FrostedCatalogAssetId", AccessoryToEquip.Id)
						Clone:SetAttribute("FrostedCatalogCategory", AccessoryToEquip.Category or "Accessory")
						local Handle = Clone:FindFirstChild("Handle")
						if Handle and Handle:IsA("BasePart") then
							Handle.Anchored = false
							Handle.CanCollide = false
							Handle.Massless = true
						end
						local AddOk = pcall(function()
							Humanoid:AddAccessory(Clone)
						end)
						local Attached = false
						if AddOk and Clone.Parent == NPC then
							task.wait()
							if Handle and Handle.Parent == Clone then
								for _, Joint in ipairs(NPC:GetDescendants()) do
									if (Joint:IsA("Weld") or Joint:IsA("WeldConstraint") or Joint:IsA("Motor6D"))
										and (Joint.Part0 == Handle or Joint.Part1 == Handle) then
										Attached = true
										break
									end
								end
							end
						end
						-- Client-side AddAccessory can parent an item without making its weld.
						-- Match Handle attachments explicitly when Roblox did not create one.
						if not Attached and Handle and Handle:IsA("BasePart") then
							for _, HandleAttachment in ipairs(Handle:GetChildren()) do
								if HandleAttachment:IsA("Attachment") then
									local BodyAttachment = AccessoryFit.FindBodyAttachment(NPC, HandleAttachment.Name, Clone)
								if BodyAttachment then
										Clone.Parent = NPC
										Handle.CFrame = BodyAttachment.Parent.CFrame * BodyAttachment.CFrame * HandleAttachment.CFrame:Inverse()
										local Weld = Instance.new("Weld")
										Weld.Name = "AccessoryWeld"
										Weld.Part0 = BodyAttachment.Parent
										Weld.Part1 = Handle
										Weld.C0 = BodyAttachment.CFrame
										Weld.C1 = HandleAttachment.CFrame
										Weld.Parent = Handle
										Attached = true
										break
									end
								end
							end
						end
						-- Legacy rigid hats may have no Handle Attachment; use their
						-- authored Accessory.AttachmentPoint on the NPC's head.
						if not Attached and Handle and Handle:IsA("BasePart") then
							local Head = NPC:FindFirstChild("Head")
							if Head and Head:IsA("BasePart") then
								local Offset = Clone.AttachmentPoint
							Handle.CFrame = Head.CFrame * Offset
								local Weld = Instance.new("Weld")
								Weld.Name = "AccessoryWeld"
								Weld.Part0 = Head
								Weld.Part1 = Handle
								Weld.C0 = Offset
								Weld.C1 = CFrame.identity
								Weld.Parent = Handle
								Clone.Parent = NPC
								Attached = true
							end
						end
						if Attached and Clone.Parent == NPC then
							Applied += 1
							pcall(State.RecordAccessory, Clone, NewPersistId)
						else
							Clone:Destroy()
						end
					end
				end, SafeTraceback)
				if not NpcOk then
					warn("[Frosted NPC Avatar Changer] Accessory failed on " .. NPC.Name .. ": " .. tostring(NpcErr))
					if PartialClone then
						pcall(function() PartialClone:Destroy() end) -- remove only the unfinished accessory
					end
				end
			end
			for _, Object in ipairs(Objects) do Object:Destroy() end
			AppliedTotal = Applied
			if not Quiet then
				ShowToast(string.format("%s equipped on %d NPC(s) (EnemyFolder excluded)", AccessoryToEquip.Name, Applied),
					Applied > 0 and Theme.Good or Theme.Warn)
			end
			end, SafeTraceback)
			if not WorkerOk then
				warn("[Frosted NPC Avatar Changer] Accessory equip failed: " .. tostring(WorkerError))
				if not Quiet then ShowToast("Accessory error: " .. tostring(WorkerError):sub(1, 110), Theme.Bad) end
			end
			if Completion then
				-- Deferred so the caller has already reached Completion.Event:Wait() even when
				-- this worker finished without yielding (otherwise the queue would hang forever).
				task.defer(function()
					Completion:Fire(AppliedTotal)
					task.defer(function() Completion:Destroy() end)
				end)
			end
		end)
		return Completion
	end

	-- Keep catalog cosmetics on eligible NPCs if the game removes them during
	-- an appearance refresh. This is client-side persistence while this script runs.
	HookPersistentAccessoryNPC = function(NPC)
		if PersistentAccessoryHooks[NPC] or not NPC:IsA("Model")
			or IsUnderEnemyFolder(NPC) or not NPC:FindFirstChildOfClass("Humanoid") then
			return
		end
		PersistentAccessoryHooks[NPC] = true
			local AccessoryScalePending = setmetatable({}, { __mode = "k" })
		local function MatchAccessoryToAlly(Accessory)
			if not Accessory:IsA("Accessory") or AccessoryScalePending[Accessory] then return end
			AccessoryScalePending[Accessory] = true
			task.spawn(function()
				local Ok, Err = xpcall(function()
					-- ChildAdded can fire before Humanoid:AddAccessory finishes creating
					-- the AccessoryWeld. Wait for the Handle and let Roblox finish attaching it.
					-- Wait for actual visible mesh geometry, not for Handle size.
					local Deadline = os.clock() + 3
					local HasMesh = false
					repeat
						for _, Object in ipairs(Accessory:GetDescendants()) do
							if Object:IsA("MeshPart") or Object:IsA("DataModelMesh") then
								HasMesh = true
								break
							end
						end
						if HasMesh then break end
						task.wait(0.1)
					until os.clock() >= Deadline or not Accessory.Parent
					if not HasMesh then
						warn("[Frosted NPC Avatar Changer] No visible mesh geometry found: " .. Accessory.Name)
						return
					end
					task.wait(0.15)
					if not Accessory.Parent or Accessory.Parent ~= NPC then return end
					-- Only accessories recorded as unscaled are fitted; native accessories that the
					-- game dressed the NPC with already match its body and must not be rescaled.
					if typeof(Accessory:GetAttribute("FrostedNaturalGeom")) ~= "Vector3" then return end
					local BaseOk = pcall(function()
						BaseScale[NPC] = BaseScale[NPC] or tonumber(NPC:GetAttribute("FrostedBaseScale")) or NPC:GetScale()
						NPC:SetAttribute("FrostedBaseScale", BaseScale[NPC])
					end)
					if not BaseOk then warn("[Frosted NPC Avatar Changer] Could not record base scale for " .. NPC.Name) end
					local Fitted, Info = AccessoryFit.Fit(NPC, Accessory)
					if not Fitted then
						warn("[Frosted NPC Avatar Changer] Accessory fit failed for " .. Accessory.Name .. " on " .. NPC.Name .. ": " .. tostring(Info))
					end
					local VState, VDetail = AccessoryFit.Verify(NPC, Accessory, true)
					if VState == "repaired" then
						warn("[Frosted NPC Avatar Changer] Repaired attachment of " .. Accessory.Name .. " on " .. NPC.Name .. ": " .. VDetail)
					end
				end, SafeTraceback)
				AccessoryScalePending[Accessory] = nil
				if not Ok then
					warn("[Frosted NPC Avatar Changer] Accessory watchdog failed: " .. tostring(Err))
				end
			end)
		end
		Track(NPC.ChildAdded:Connect(MatchAccessoryToAlly))
		for _, ExistingAccessory in ipairs(NPC:GetChildren()) do
			MatchAccessoryToAlly(ExistingAccessory)
		end
		Track(NPC.ChildRemoved:Connect(function(Child)
			if not Child:IsA("Accessory") or not Child:GetAttribute("FrostedCatalogAccessory") then return end
			local AssetId = tonumber(Child:GetAttribute("FrostedCatalogAssetId"))
			local Selection = AssetId and PersistentAccessorySelections[AssetId]
			if not Selection or PersistentAccessoryReapplying[NPC] then return end
			PersistentAccessoryReapplying[NPC] = true
			task.delay(0.35, function()
				PersistentAccessoryReapplying[NPC] = nil
				if NPC.Parent and NPC:IsDescendantOf(NPCFolders) and not IsUnderEnemyFolder(NPC) then
					EquipSelectedAccessory(Selection)
				end
			end)
		end))
	end

	-- Register existing NPCs and NPCs that spawn later.
	for _, NPC in ipairs(GetEligibleNPCs()) do
		HookPersistentAccessoryNPC(NPC)
	end
	Track(NPCFolders.DescendantAdded:Connect(function(Object)
		if Object:IsA("Model") then
			task.delay(0.4, function()
				if Object.Parent and Object:IsDescendantOf(NPCFolders)
					and Object:FindFirstChildOfClass("Humanoid") and not IsUnderEnemyFolder(Object) then
					HookPersistentAccessoryNPC(Object)
					for _, Selection in pairs(PersistentAccessorySelections) do
						EquipSelectedAccessory(Selection)
					end
				end
			end)
		end
	end))

	-- FriendlyFolder is the actual summon destination. Watch direct child spawns
	-- as well, then wait for the Humanoid/rig to finish being assembled before
	-- applying every remembered accessory to that newly summoned NPC.
	Track(FriendlyFolder.ChildAdded:Connect(function(NPC)
		if not NPC:IsA("Model") then return end
		task.spawn(function()
			local Humanoid = NPC:FindFirstChildOfClass("Humanoid")
				or NPC:WaitForChild("Humanoid", 10)
			if not Humanoid or not NPC.Parent or NPC.Parent ~= FriendlyFolder
				or IsUnderEnemyFolder(NPC) then
				return
			end
			HookPersistentAccessoryNPC(NPC)
			for _, Selection in pairs(PersistentAccessorySelections) do
				EquipSelectedAccessory(Selection)
			end
		end)
	end))

	RefreshPresetList = function()
		-- Safety-net the built-in preset at render time so it cannot be hidden
		-- by saved-preset loading or a later list refresh.
		local HasWCRSOrden = false
		for _, ExistingPreset in ipairs(AccessoryPresets) do
			if type(ExistingPreset) == "table" and ExistingPreset.Name == "WCRS Orden" then
				HasWCRSOrden = true
				break
			end
		end
		if not HasWCRSOrden then
			table.insert(AccessoryPresets, 1, {
				Name = "WCRS Orden",
				Builtin = true,
				Accessories = {
					{ Id = 12308676356, Name = "WCRS Orden Helmet", Category = "Accessory" },
					{ Id = 12309417998, Name = "WCRS Orden Goggles", Category = "Accessory" },
					{ Id = 12310114348, Name = "WCRS Orden Vest", Category = "Accessory" },
					{ Id = 16270492547, Name = "WCRS Orden Hoodie", Category = "Accessory" },
					{ Id = 12383310673, Name = "WCRS Orden Belt", Category = "Accessory" },
					{ Id = 6589575583, Name = "WCRS Orden Headset", Category = "Accessory" },
				},
			})
		end
		for _, Child in ipairs(PresetList:GetChildren()) do
			if Child:IsA("GuiButton") then Child:Destroy() end
		end
		for Index, Preset in ipairs(AccessoryPresets) do
			local IsActive = SelectedPresetIndex == Index
			local Button = Create("TextButton", {
				Name = "Preset_" .. tostring(Index),
				Size = UDim2.new(1, -4, 0, 48),
				BackgroundColor3 = IsActive and Theme.CardHover or Theme.Card,
				BorderSizePixel = 0, AutoButtonColor = false,
				Text = Preset.Name .. "   •   " .. tostring(#(Preset.Accessories or (Preset.Accessory and { Preset.Accessory } or {}))) .. " item(s)",
				Font = Enum.Font.GothamBold, TextSize = 11,
				TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left,
				LayoutOrder = Index, ZIndex = 42, Parent = PresetList,
			}, { Corner(8), Create("UIStroke", { Color = IsActive and Theme.Ice or Theme.SubText, Thickness = 1, Transparency = IsActive and 0.25 or 0.8 }) })
			Button.MouseButton1Click:Connect(function()
				SelectedPresetIndex = Index
				RefreshPresetList()
				local Items = Preset.Accessories or (Preset.Accessory and { Preset.Accessory } or {})
				table.clear(SelectedAccessories)
				SelectedAccessory = nil
				local LoadedSelectionCount = 0
				for _, Item in ipairs(Items) do
					if tonumber(Item.Id) and LoadedSelectionCount < 8 then
						SelectedAccessories[tostring(Item.Id)] = Item
						SelectedAccessory = Item
						LoadedSelectionCount += 1
					end
				end
				RefreshSelectList()
				RenderAccessories()
				PresetHint.Text = "Selected: " .. Preset.Name .. "  •  " .. tostring(#Items) .. " accessory/accessories"
			end)
		end
		if #AccessoryPresets == 0 then
			PresetHint.Text = "No presets yet. Select one or more accessories and save your first preset."
		end
	end
	Track(PresetsButton.MouseButton1Click:Connect(function()
		PresetPanel.Visible = true
		RefreshPresetList()
	end))
	Track(PresetClose.MouseButton1Click:Connect(function() PresetPanel.Visible = false end))
	Track(SavePresetButton.MouseButton1Click:Connect(function()
		local Items = {}
		for _, Item in pairs(SelectedAccessories) do
			table.insert(Items, { Id = Item.Id, Name = Item.Name, Category = Item.Category })
		end
		table.sort(Items, function(A, B) return tostring(A.Id) < tostring(B.Id) end)
		if #Items == 0 and SelectedAccessory then
			table.insert(Items, { Id = SelectedAccessory.Id, Name = SelectedAccessory.Name, Category = SelectedAccessory.Category })
		end
		if #Items == 0 then
			ShowToast("Select one or more catalog accessories first", Theme.Warn)
			return
		end
		local Name = PresetNameBox.Text:gsub("^%s+", ""):gsub("%s+$", "")
		if Name == "" then Name = #Items == 1 and Items[1].Name or (Items[1].Name .. " +" .. tostring(#Items - 1)) end
		table.insert(AccessoryPresets, { Name = Name, Accessories = Items })
		SelectedPresetIndex = #AccessoryPresets
		local Persisted = SaveAccessoryPresets()
		PresetNameBox.Text = ""
		RefreshPresetList()
		PresetHint.Text = "Saved " .. tostring(#Items) .. " accessory/accessories: " .. Name
		if Persisted then
			ShowToast("Preset saved on this device", Theme.Good)
		else
			ShowToast("Preset saved for this session; file storage unavailable", Theme.Warn)
		end
	end))
	-- Two-step delete: the first press arms the button for 4 seconds, the second confirms.
	Track(DeletePresetButton.MouseButton1Click:Connect(function()
		local Preset = SelectedPresetIndex and AccessoryPresets[SelectedPresetIndex]
		if not Preset then
			ShowToast("Select a preset to delete first", Theme.Warn)
			return
		end
		if Preset.Builtin then
			ShowToast("Built-in presets cannot be deleted", Theme.Warn)
			return
		end
		if DeleteArmedFor ~= Preset then
			DeleteArmedFor = Preset
			DeletePresetButton.Text = "CONFIRM DELETE?"
			task.delay(4, function()
				if DeleteArmedFor == Preset then
					DeleteArmedFor = nil
					DeletePresetButton.Text = "DELETE"
				end
			end)
			return
		end
		DeleteArmedFor = nil
		DeletePresetButton.Text = "DELETE"
		local Index = table.find(AccessoryPresets, Preset)
		if not Index then return end
		table.remove(AccessoryPresets, Index)
		SelectedPresetIndex = nil
		local Persisted = SaveAccessoryPresets()
		RefreshPresetList()
		PresetHint.Text = "Deleted preset: " .. Preset.Name
		if Persisted then
			ShowToast("Preset deleted", Theme.Good)
		else
			ShowToast("Preset deleted for this session; file storage unavailable", Theme.Warn)
		end
	end))
	Track(ApplyPresetButton.MouseButton1Click:Connect(function()
		local Preset = SelectedPresetIndex and AccessoryPresets[SelectedPresetIndex]
		if not Preset then
			ShowToast("Select a preset first", Theme.Warn)
			return
		end
		PresetPanel.Visible = false
		local Items = Preset.Accessories or (Preset.Accessory and { Preset.Accessory } or {})
		if #Items == 0 then
			ShowToast("This preset has no saved accessories", Theme.Warn)
			return
		end
		EquipSelectedAccessory(Items)
	end))
	RefreshPresetList()
	RefreshSelectList()

	Track(SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
		CurrentPage = 1
		RenderAccessories()
	end))
	local function GoToAccessoryPage(Value)
		local Requested = tonumber(Value)
		if not Requested then
			ShowToast("Enter a valid page number", Theme.Warn)
			PageInput.Text = tostring(CurrentPage)
			return
		end
		CurrentPage = math.clamp(math.floor(Requested), 1, 12700)
		RenderAccessories()
	end
	Track(First.MouseButton1Click:Connect(function()
		CurrentPage = 1
		RenderAccessories()
	end))
	Track(Previous.MouseButton1Click:Connect(function()
		CurrentPage = math.max(1, CurrentPage - 1)
		RenderAccessories()
	end))
	Track(GoPage.MouseButton1Click:Connect(function()
		GoToAccessoryPage(PageInput.Text)
	end))
	Track(PageInput.FocusLost:Connect(function(EnterPressed)
		if EnterPressed then GoToAccessoryPage(PageInput.Text) end
	end))
	Track(Next.MouseButton1Click:Connect(function()
		CurrentPage = math.min(12700, CurrentPage + 1)
		RenderAccessories()
	end))
	Track(Last.MouseButton1Click:Connect(function()
		local Query, Count = SearchBox.Text:lower(), 0
		for _, Item in ipairs(CatalogItems) do
			if (ActiveCategory == "All" or Item.Category == ActiveCategory) and Item.Name:lower():find(Query, 1, true) then
				Count += 1
			end
		end
		CurrentPage = math.clamp(math.ceil(Count / 4), 1, 12700)
		RenderAccessories()
	end))
	Track(ChangelogButton.MouseButton1Click:Connect(function()
		ChangelogPanel.Visible = true
		ChangelogPanel.BackgroundTransparency = 1
		Tween(ChangelogPanel, 0.18, { BackgroundTransparency = 0 })
	end))
	Track(ChangelogClose.MouseButton1Click:Connect(function() ChangelogPanel.Visible = false end))
	Track(EquipButton.MouseButton1Click:Connect(function()
		local Queue = {}
		for _, Item in pairs(SelectedAccessories) do table.insert(Queue, Item) end
		table.sort(Queue, function(A, B) return tostring(A.Name) < tostring(B.Name) end)
		if #Queue == 0 and SelectedAccessory then Queue[1] = SelectedAccessory end
		if #Queue == 0 then
			ShowToast("Select one or more catalog accessories first", Theme.Warn)
			return
		end
		-- Run the selected items through the sequential batch path so each
		-- accessory finishes attaching before the next one starts.
		EquipSelectedAccessory(Queue)
	end))
	AccessoryIdHandlerReady = true
	local AccessoryIdBusy = false
	Track(InsertAccessoryIdButton.MouseButton1Click:Connect(function()
		if AccessoryIdBusy then return end
		local AssetId = tonumber(AccessoryIdBox.Text:match("%d+"))
		if not AssetId or AssetId <= 0 or AssetId % 1 ~= 0 then
			ShowToast("Enter a valid accessory asset ID", Theme.Warn)
			return
		end
		local Key = tostring(AssetId)
		if SelectedAccessories[Key] then
			ShowToast("That accessory is already in the select list", Theme.Warn)
			return
		end
		local Count = 0
		for _ in pairs(SelectedAccessories) do Count += 1 end
		if Count >= 8 then
			ShowToast("Select list is full (8/8). Remove one first.", Theme.Warn)
			return
		end
		AccessoryIdBusy = true
		InsertAccessoryIdButton.Text = "CHECKING..."
		InsertAccessoryIdButton.Active = false
		task.spawn(function()
			-- The whole async body is guarded so a failure can never leave the button stuck on CHECKING...
			local Done, Err = xpcall(function()
				local Ok, Objects = pcall(function()
					return getobjects("rbxassetid://" .. Key)
				end)
				local SourceAccessory
				if Ok and type(Objects) == "table" then
					for _, Object in ipairs(Objects) do
						if Object:IsA("Accessory") then
							SourceAccessory = Object
							break
						end
						SourceAccessory = Object:FindFirstChildWhichIsA("Accessory", true)
						if SourceAccessory then break end
					end
				end
				local AccessoryName = SourceAccessory and SourceAccessory.Name or nil
				if type(Objects) == "table" then
					for _, Object in ipairs(Objects) do
						pcall(function() Object:Destroy() end) -- best-effort cleanup of the probe objects
					end
				end
				InsertAccessoryIdButton.Text = "＋ INSERT ID"
				InsertAccessoryIdButton.Active = true
				AccessoryIdBusy = false
				if not AccessoryName then
					-- Load failure reason is unknown from here: bad ID, not an Accessory, or no permission.
					ShowToast("Asset " .. Key .. " could not be loaded as an Accessory", Theme.Bad)
					return
				end
				-- Re-check: the list may have changed while the asset was loading.
				local Now = 0
				for _ in pairs(SelectedAccessories) do Now += 1 end
				if SelectedAccessories[Key] or Now >= 8 then
					ShowToast("Select list changed; accessory not added", Theme.Warn)
					return
				end
				local Item = { Id = AssetId, Name = AccessoryName, Category = "Accessory" }
				SelectedAccessories[Key] = Item
				SelectedAccessory = Item
				AccessoryIdBox.Text = ""
				RefreshSelectList()
				RenderAccessories()
				if UpdateLivePreview then task.spawn(UpdateLivePreview) end
				ShowToast("Inserted " .. AccessoryName .. " into the select list", Theme.Good)
			end, function(E) return SafeTraceback(tostring(E), 2) end)
			if not Done then
				warn("[Frosted NPC Avatar Changer] Accessory ID insert failed:\n" .. tostring(Err))
				InsertAccessoryIdButton.Text = "＋ INSERT ID"
				InsertAccessoryIdButton.Active = true
				AccessoryIdBusy = false
				ShowToast("Accessory insert failed", Theme.Bad)
			end
		end)
	end))
	Track(ThemeButton.MouseButton1Click:Connect(function()
		BrowserThemeIndex = BrowserThemeIndex % #BrowserThemes + 1
		BrowserTheme = BrowserThemes[BrowserThemeIndex]
		ThemeButton.Text = "THEME: " .. BrowserTheme.Name
		ThemeButton.BackgroundColor3 = BrowserTheme.Card
		ThemeButton.TextColor3 = BrowserTheme.Accent
		RenderAccessories()
		if UpdateLivePreview then task.spawn(UpdateLivePreview) end
	end))
	Track(LayoutButton.MouseButton1Click:Connect(function()
		SplitLayout = not SplitLayout
		PreviewPanel.Visible = SplitLayout
		-- Keep the catalog area above the ID row (y=240); 202px covered it.
		Grid.Size = SplitLayout and UDim2.new(0.64, -18, 0, 150) or UDim2.new(1, -24, 0, 150)
		Grid.ZIndex = 1
		PreviewPanel.ZIndex = 1
		LayoutButton.Text = SplitLayout and "LAYOUT: SPLIT" or "LAYOUT: FULL"
		RenderAccessories()
	end))
	-- Sits in the navigation row between THEME and LAYOUT (it used to overlap the equip button).
	local Refresh = MakeButton(AccessoriesPage, "↻  SEARCH", UDim2.fromOffset(406, 280), UDim2.fromOffset(104, 32), false)
	Track(Refresh.MouseButton1Click:Connect(FetchHairCatalog))	task.spawn(FetchHairCatalog)
end


-- ACCESSORY MAINTENANCE TOOLS: open to everyone (no code). They sit in the free band of the
-- Accessories page between the Select List row (y 390-420) and the ID dock at the bottom.
do
	local Page = TabPages.Accessories
	local Bar = Create("Frame", {
		Name = "AccessoryToolsBar",
		Position = UDim2.fromOffset(12, 430), Size = UDim2.new(1, -24, 0, 32),
		BackgroundTransparency = 1, Parent = Page,
	}, {
		Create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 8),
		}),
	})
	local function Tool(Text, Order, Primary)
		local Button = MakeButton(Bar, Text, UDim2.new(), UDim2.new(1 / 3, -6, 1, 0), Primary)
		Button.LayoutOrder = Order
		return Button
	end
	local RepairButton = Tool("REPAIR ATTACHMENTS", 1, true)
	local RefitButton = Tool("RE-FIT SIZE", 2, false)
	local RemoveButton = Tool("REMOVE ALL", 3, false)
	local Status = Create("TextLabel", {
		Name = "AccessoryToolsStatus",
		Position = UDim2.fromOffset(12, 468), Size = UDim2.new(1, -24, 0, 44),
		BackgroundTransparency = 1, Text = "Repair attachments, re-fit accessory size or remove catalog accessories on all friendly NPCs.",
		Font = Enum.Font.Gotham, TextSize = 10, TextWrapped = true, TextColor3 = Theme.SubText,
		TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = Page,
	})

	local function Run(Name, Callback)
		local Ok, Err = xpcall(Callback, function(E) return SafeTraceback(tostring(E), 2) end)
		if not Ok then
			warn("[Frosted NPC Avatar Changer] " .. Name .. " failed:\n" .. tostring(Err))
			Status.Text = Name .. " failed (see output)."
			ShowToast(Name .. " failed (see output)", Theme.Bad)
		end
	end
	local function Finish(Summary, Lines)
		print("[Frosted accessories] " .. Summary .. "\n" .. table.concat(Lines, "\n"))
		Status.Text = Summary .. (#Lines > 0 and "  Details are in the output." or "")
	end
	local function IsManaged(Accessory)
		return typeof(Accessory:GetAttribute("FrostedNaturalGeom")) == "Vector3"
	end

	Track(RepairButton.MouseButton1Click:Connect(function()
		Run("Attachment repair", function()
			local Lines, Checked, Repaired, Wrong = {}, 0, 0, 0
			EachNPC(function(NPC)
				for _, Accessory in ipairs(NPC:GetChildren()) do
					if Accessory:IsA("Accessory") then
						Checked += 1
						-- Only accessories this script created are rebuilt; the game's own are only reported.
						local VState, Detail = AccessoryFit.Verify(NPC, Accessory, IsManaged(Accessory))
						if VState == "repaired" then
							Repaired += 1
							table.insert(Lines, "REPAIRED " .. NPC.Name .. " / " .. Accessory.Name .. ": " .. Detail)
						elseif VState == "wrong" then
							Wrong += 1
							table.insert(Lines, "WRONG (not ours, untouched) " .. NPC.Name .. " / " .. Accessory.Name .. ": " .. Detail)
						end
					end
				end
				return true
			end)
			Finish(string.format("Checked %d accessories: %d repaired, %d wrong but not ours.", Checked, Repaired, Wrong), Lines)
			ShowToast(string.format("Attachments: %d checked, %d repaired", Checked, Repaired), Repaired > 0 and Theme.Good or Theme.Accent1)
		end)
	end))

	Track(RefitButton.MouseButton1Click:Connect(function()
		Run("Accessory re-fit", function()
			local Lines, Done, Failed = {}, 0, 0
			EachNPC(function(NPC)
				for _, Accessory in ipairs(NPC:GetChildren()) do
					if Accessory:IsA("Accessory") and IsManaged(Accessory) then
						local Fitted, Info = AccessoryFit.Fit(NPC, Accessory)
						AccessoryFit.Verify(NPC, Accessory, true)
						if Fitted then Done += 1 else Failed += 1 end
						table.insert(Lines, (Fitted and "ok " or "FAILED ") .. NPC.Name .. " / " .. Accessory.Name .. ": " .. tostring(Info))
					end
				end
				return true
			end)
			Finish(string.format("Re-fit %d accessories, %d failed.", Done, Failed), Lines)
			ShowToast(string.format("Re-fit %d accessories (%d failed)", Done, Failed), Failed > 0 and Theme.Warn or Theme.Good)
		end)
	end))

	local RemoveArmedAt = 0
	Track(RemoveButton.MouseButton1Click:Connect(function()
		Run("Accessory removal", function()
			if os.clock() - RemoveArmedAt > 4 then
				RemoveArmedAt = os.clock()
				RemoveButton.Text = "CONFIRM?"
				task.delay(4.1, function()
					if os.clock() - RemoveArmedAt > 4 then RemoveButton.Text = "REMOVE ALL" end
				end)
				return
			end
			RemoveArmedAt = 0
			RemoveButton.Text = "REMOVE ALL"
			-- Forget the persistent selections first, or the persistence hook would re-equip them.
			if AccessoryFit.ClearPersistent then AccessoryFit.ClearPersistent() end
			local Removed = 0
			EachNPC(function(NPC)
				for _, Accessory in ipairs(NPC:GetChildren()) do
					if Accessory:IsA("Accessory") and Accessory:GetAttribute("FrostedCatalogAccessory") then
						Accessory:Destroy()
						Removed += 1
					end
				end
				return true
			end)
			Finish("Removed " .. tostring(Removed) .. " catalog accessories from friendly NPCs.", {})
			ShowToast("Removed " .. tostring(Removed) .. " catalog accessories", Theme.Good)
		end)
	end))
end

-- GLOBAL ANNOUNCEMENT: a banner fed by announcement.json in the repo, so one edit on GitHub
-- reaches everyone running the script. This is display-only text: nothing fetched is ever
-- executed. (A client script cannot message other Roblox players in-game; this reaches script users.)
do
	local AnnouncementUrl = "https://raw.githubusercontent.com/epiczw2111/Burgergame/main/announcement.json"
	local SeenFile = "FrostedAnnouncementSeen.txt"
	local PollSeconds = 300
	local Levels = { info = Theme.Ice, warn = Theme.Warn, good = Theme.Good, bad = Theme.Bad }
	local Shown, Dismissed

	local Banner = Create("Frame", {
		Name = "AnnouncementBanner",
		Size = UDim2.new(1, -PAGE_X - 8, 0, 66), Position = UDim2.new(0, PAGE_X, 0, TITLE_H - 80),
		BackgroundColor3 = Theme.Card, BorderSizePixel = 0, Visible = false, ZIndex = 15, Parent = Main,
	}, { Corner(10), Create("UIStroke", { Name = "BannerStroke", Color = Theme.Ice, Thickness = 1, Transparency = 0.3 }) })
	local Stripe = Create("Frame", {
		Size = UDim2.new(0, 4, 1, -12), Position = UDim2.fromOffset(8, 6),
		BackgroundColor3 = Theme.Ice, BorderSizePixel = 0, ZIndex = 16, Parent = Banner,
	}, { Corner(2) })
	local BannerTitle = Create("TextLabel", {
		Size = UDim2.new(1, -60, 0, 18), Position = UDim2.fromOffset(20, 6), BackgroundTransparency = 1,
		Text = "", Font = Enum.Font.GothamBlack, TextSize = 12, TextColor3 = Theme.Text,
		TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 16, Parent = Banner,
	})
	local BannerText = Create("TextLabel", {
		Size = UDim2.new(1, -60, 1, -30), Position = UDim2.fromOffset(20, 26), BackgroundTransparency = 1,
		Text = "", Font = Enum.Font.Gotham, TextSize = 11, TextWrapped = true, RichText = false,
		TextColor3 = Theme.SubText, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
		ZIndex = 16, Parent = Banner,
	})
	local DismissButton = MakeButton(Banner, "\u{2715}", UDim2.new(1, -38, 0, 8), UDim2.fromOffset(28, 26), false)
	DismissButton.ZIndex = 17

	local function ReadSeen()
		local Value
		pcall(function() -- file functions are executor-only and may be missing or blocked
			if type(isfile) == "function" and isfile(SeenFile) then Value = readfile(SeenFile) end
		end)
		return Value
	end
	local function WriteSeen(Value)
		pcall(function()
			if type(writefile) == "function" then writefile(SeenFile, tostring(Value)) end
		end)
	end
	Dismissed = ReadSeen()

	local function Hide()
		Tween(Banner, 0.25, { Position = UDim2.new(0, PAGE_X, 0, TITLE_H - 80) }, Enum.EasingStyle.Quint)
		task.delay(0.28, function()
			-- Only hide if no newer announcement replaced this one meanwhile.
			if Banner.Parent and Banner.Position.Y.Offset <= TITLE_H - 70 then Banner.Visible = false end
		end)
	end
	local Previewing = false
	-- Used by the Owner tab to show a draft on THIS client only; it is never saved or published.
	State.PreviewAnnouncement = function(Title, Message, Level)
		local Color = Levels[tostring(Level or "info")] or Theme.Ice
		Previewing = true
		BannerTitle.Text = (Title ~= "" and Title or "Announcement (preview)")
		BannerTitle.TextColor3 = Color
		BannerText.Text = Message
		Stripe.BackgroundColor3 = Color
		Banner.BannerStroke.Color = Color
		Banner.Visible = true
		Tween(Banner, 0.35, { Position = UDim2.new(0, PAGE_X, 0, TITLE_H + 4) }, Enum.EasingStyle.Quint)
	end
	Track(DismissButton.MouseButton1Click:Connect(function()
		if Previewing then
			Previewing = false -- a preview must not mark the real announcement as seen
		elseif Shown then
			Dismissed = Shown
			WriteSeen(Shown)
		end
		Hide()
	end))

	local function Fetch()
		local Body, Err
		local Url = AnnouncementUrl .. "?t=" .. tostring(os.time()) -- avoids a stale CDN copy
		local Ok, Result = pcall(function() return game:HttpGet(Url) end)
		if Ok and type(Result) == "string" then
			Body = Result
		else
			Err = tostring(Result)
			local Request = Env.request or Env.http_request or (type(Syn) == "table" and Syn.request) or request
			if type(Request) == "function" then
				local Ok2, Response = pcall(Request, { Url = Url, Method = "GET" })
				if Ok2 and type(Response) == "table" and type(Response.Body) == "string" then
					Body, Err = Response.Body, nil
				else
					Err = Err .. "; request: " .. tostring(Response)
				end
			end
		end
		return Body, Err
	end

	local WarnedOnce = false
	local function Refresh()
		local Body, Err = Fetch()
		if not Body then
			if not WarnedOnce then
				WarnedOnce = true
				warn("[Frosted NPC Avatar Changer] Announcement not fetched: " .. tostring(Err))
			end
			return
		end
		local Ok, Data = pcall(function() return HttpService:JSONDecode(Body) end)
		if not Ok or type(Data) ~= "table" then
			if not WarnedOnce then
				WarnedOnce = true
				warn("[Frosted NPC Avatar Changer] announcement.json is not valid JSON")
			end
			return
		end
		local Id = Data.id ~= nil and tostring(Data.id) or nil
		local Expired = type(Data.expires) == "number" and Data.expires > 0 and os.time() > Data.expires
		if Data.enabled ~= true or not Id or type(Data.message) ~= "string" or Data.message:find("%S") == nil or Expired then
			if Shown then
				Shown = nil
				Hide() -- the announcement was switched off or expired
			end
			return
		end
		if Dismissed == Id or Shown == Id then return end
		Shown = Id
		local Color = Levels[tostring(Data.level or "info")] or Theme.Ice
		BannerTitle.Text = (type(Data.title) == "string" and Data.title:gsub("%c", " "):sub(1, 40)) or "Announcement"
		BannerTitle.TextColor3 = Color
		BannerText.Text = Data.message:gsub("%c", " "):sub(1, 260)
		Stripe.BackgroundColor3 = Color
		Banner.BannerStroke.Color = Color
		Banner.Visible = true
		Tween(Banner, 0.35, { Position = UDim2.new(0, PAGE_X, 0, TITLE_H + 4) }, Enum.EasingStyle.Quint)
	end

	task.spawn(function()
		while Main.Parent do
			local Ok, Err = pcall(Refresh)
			if not Ok then warn("[Frosted NPC Avatar Changer] Announcement refresh failed: " .. tostring(Err)) end
			task.wait(PollSeconds)
		end
	end)
end

-- CONTROL CENTER: switchable themes, global search, per-NPC targets, one-step undo and backup.
-- Page: TabPages.Control. Everything here is wrapped so a failure only disables its own widget.
do
	local Page = TabPages.Control
	local Palettes, ThemeOrder, CurrentTheme = {}, { "Christmas", "Slate" }, "Christmas"
	local ThemeFile = "FrostedTheme.txt"
	local ApplyingTheme = false

	----------------------------------------------------------------
	-- THEMES. Theme.* is updated in place, then every colour in the window that equals an old
	-- theme colour is swapped for the matching new one, so no page has to be rebuilt.
	----------------------------------------------------------------
	local Christmas = {}
	for Token, Value in pairs(Theme) do Christmas[Token] = Value end
	Christmas.HeroA = Color3.fromRGB(150, 26, 48)
	Christmas.HeroB = Color3.fromRGB(70, 30, 52)
	Christmas.HeroC = Color3.fromRGB(16, 96, 68)
	Palettes.Christmas = Christmas
	for Token, Value in pairs(Christmas) do Theme[Token] = Value end -- adds HeroA/B/C so recolouring can read them
	Palettes.Slate = {
		Background = Color3.fromRGB(15, 17, 23), Card = Color3.fromRGB(23, 26, 35), CardHover = Color3.fromRGB(36, 40, 54),
		Text = Color3.fromRGB(234, 238, 246), SubText = Color3.fromRGB(146, 155, 172),
		Accent1 = Color3.fromRGB(86, 128, 255), Accent2 = Color3.fromRGB(52, 88, 208),
		Ice = Color3.fromRGB(172, 188, 212), Pine = Color3.fromRGB(48, 166, 130),
		Gold = Color3.fromRGB(235, 178, 70), GoldDeep = Color3.fromRGB(226, 120, 58),
		Good = Color3.fromRGB(84, 206, 138), Bad = Color3.fromRGB(240, 102, 102), Warn = Color3.fromRGB(238, 194, 88),
		Muted = Color3.fromRGB(90, 98, 116),
		HeroA = Color3.fromRGB(36, 52, 92), HeroB = Color3.fromRGB(26, 34, 60), HeroC = Color3.fromRGB(22, 66, 80),
	}

	local function ColorKey(Color)
		return string.format("%d,%d,%d", math.floor(Color.R * 255 + 0.5), math.floor(Color.G * 255 + 0.5), math.floor(Color.B * 255 + 0.5))
	end

	-- Recolour every GUI object whose colour equals a key of Map (colour key -> new Color3).
	local function Recolor(Map, Festive)
		local function Swap(Object, Property)
			local New = Map[ColorKey(Object[Property])]
			if New then Object[Property] = New end
		end
		local function Process(Object)
			if Object:IsA("GuiObject") then
				if Object:GetAttribute("Swatch") then return end -- colour chips keep their exact colour
				Swap(Object, "BackgroundColor3")
				Swap(Object, "BorderColor3")
				if Object:IsA("TextLabel") or Object:IsA("TextButton") or Object:IsA("TextBox") then
					Swap(Object, "TextColor3")
					Swap(Object, "TextStrokeColor3")
					if Object:IsA("TextBox") then Swap(Object, "PlaceholderColor3") end
				elseif Object:IsA("ImageLabel") or Object:IsA("ImageButton") then
					Swap(Object, "ImageColor3")
				elseif Object:IsA("ScrollingFrame") then
					Swap(Object, "ScrollBarImageColor3")
				end
				if Festive ~= nil and (Object.Name == "Snow" or Object.Name == "Bulb" or Object.Name == "CandyStripe") then
					Object.Visible = Festive -- Christmas-only decoration
				end
			elseif Object:IsA("UIStroke") then
				if not (Object.Parent and Object.Parent:GetAttribute("Swatch")) then Swap(Object, "Color") end
			elseif Object:IsA("UIGradient") then
				local Keys, Changed = {}, false
				for Index, Keypoint in ipairs(Object.Color.Keypoints) do
					local New = Map[ColorKey(Keypoint.Value)]
					if New then Changed = true end
					Keys[Index] = ColorSequenceKeypoint.new(Keypoint.Time, New or Keypoint.Value)
				end
				if Changed then Object.Color = ColorSequence.new(Keys) end
			end
		end
		local Seen = 0
		for _, Object in ipairs(Gui:GetDescendants()) do
			local Ok, Err = pcall(Process, Object) -- an object can be destroyed mid-walk; skip it
			if not Ok and State.OwnerDebug then warn("[Frosted theme] skipped " .. Object.Name .. ": " .. tostring(Err)) end
			Seen += 1
			if Seen % 400 == 0 then task.wait() end -- keep the frame rate smooth on big windows
		end
	end

	local function ApplyTheme(Name)
		local Target = Palettes[Name]
		if not Target or ApplyingTheme or Name == CurrentTheme then return false end
		ApplyingTheme = true
		-- Map the colours actually in use right now (including a custom accent) to the new palette.
		local Map = {}
		for Token, New in pairs(Target) do
			local Old = Theme[Token]
			if typeof(Old) == "Color3" then Map[ColorKey(Old)] = New end
		end
		for Token, Value in pairs(Target) do Theme[Token] = Value end
		Recolor(Map, Name == "Christmas")
		CurrentTheme = Name
		ApplyingTheme = false
		if State.OnThemeApplied then pcall(State.OnThemeApplied, Name) end
		return true
	end

	local function SetTheme(Name, Silent)
		if not Palettes[Name] then return end
		local Ok, Err = pcall(ApplyTheme, Name)
		if not Ok then
			ApplyingTheme = false
			warn("[Frosted NPC Avatar Changer] Theme switch failed:\n" .. tostring(Err))
			ShowToast("Theme switch failed (see output)", Theme.Bad)
			return
		end
		pcall(function() -- storage is executor-only and may be missing
			if type(writefile) == "function" then writefile(ThemeFile, Name) end
		end)
		if not Silent then ShowToast("Theme: " .. Name, Theme.Accent1) end
		pcall(UpdateFooter)
	end
	State.Palettes, State.ThemeOrder, State.ColorKey = Palettes, ThemeOrder, ColorKey
	State.GetTheme = function() return CurrentTheme end
	State.SetTheme = SetTheme
	State.Recolor = function(Map) Recolor(Map, nil) end

	State.CycleTheme = function()
		for Index, Name in ipairs(ThemeOrder) do
			if Name == CurrentTheme then
				SetTheme(ThemeOrder[Index % #ThemeOrder + 1])
				return
			end
		end
	end

	-- Called once at the very end of startup (after every page and effect exists).
	State.ApplySavedTheme = function()
		local Saved
		pcall(function()
			if type(isfile) == "function" and isfile(ThemeFile) then Saved = readfile(ThemeFile) end
		end)
		if Saved and Palettes[Saved] and Saved ~= CurrentTheme then ApplyTheme(Saved) end
	end

	local ThemeButton = TitleButton("\u{25D0}", 110, Theme.Gold)
	Track(ThemeButton.MouseButton1Click:Connect(function() State.CycleTheme() end))

	----------------------------------------------------------------
	-- GLOBAL SEARCH (title bar). Matches tab names first, then any short button/label text.
	----------------------------------------------------------------
	local SearchBox = Create("TextBox", {
		Name = "GlobalSearch",
		Size = UDim2.fromOffset(250, 28), Position = UDim2.fromOffset(300, 9),
		BackgroundColor3 = Theme.Card, BorderSizePixel = 0, ClearTextOnFocus = false,
		Text = "", PlaceholderText = "Search tabs and tools...", PlaceholderColor3 = Theme.Muted,
		Font = Enum.Font.Gotham, TextSize = 12, TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left,
		Parent = TitleBar,
	}, { Corner(8), Create("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 8) }) })
	local Results = Create("Frame", {
		Name = "SearchResults",
		Size = UDim2.fromOffset(250, 0), Position = UDim2.fromOffset(300, TITLE_H - 4),
		AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = Theme.Card, BorderSizePixel = 0,
		Visible = false, ZIndex = 30, Parent = Main,
	}, {
		Corner(10),
		Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2) }),
		Create("UIPadding", { PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4) }),
		Create("UIStroke", { Color = Theme.Ice, Thickness = 1, Transparency = 0.8 }),
	})
	local SearchToken = 0

	local function TabLabel(Tab)
		local Button = TabBar:FindFirstChild(Tab)
		local Label = Button and Button:FindFirstChildOfClass("TextLabel")
		return Label and (Label.Text:gsub("^[^%w]+%s*", "")) or Tab
	end

	local function HideResults()
		Results.Visible = false
		for _, Child in ipairs(Results:GetChildren()) do
			if Child:IsA("TextButton") then Child:Destroy() end
		end
	end

	local function ShowResults(Found)
		HideResults()
		if #Found == 0 then return end
		for Index, Entry in ipairs(Found) do
			local Row = Create("TextButton", {
				Size = UDim2.new(1, 0, 0, 26), BackgroundColor3 = Theme.CardHover, BackgroundTransparency = 0.5,
				BorderSizePixel = 0, AutoButtonColor = false, LayoutOrder = Index, ZIndex = 31,
				Text = Entry.Text, Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = Theme.Text,
				TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = Results,
			}, { Corner(6), Create("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 6) }) })
			Track(Row.MouseButton1Click:Connect(function()
				SearchBox.Text = ""
				HideResults()
				SwitchTab(Entry.Tab)
			end))
		end
		Results.Visible = true
	end

	local function RunSearch(Query)
		Query = Query:lower():gsub("^%s+", ""):gsub("%s+$", "")
		if #Query < 2 then HideResults() return end
		local Found, Seen = {}, {}
		for Tab in pairs(TabPages) do
			if Tab ~= "Owner" and #Found < 8 then
				local Label = TabLabel(Tab)
				if Label:lower():find(Query, 1, true) then
					Seen[Tab .. "|" .. Label] = true
					table.insert(Found, { Tab = Tab, Text = "Open  " .. Label })
				end
			end
		end
		for Tab, TabPage in pairs(TabPages) do
			if Tab ~= "Owner" and Tab ~= "Changelog" then
				for _, Object in ipairs(TabPage:GetDescendants()) do
					if #Found >= 8 then break end
					if Object:IsA("TextButton") or Object:IsA("TextLabel") then
						local Text = Object.Text
						if #Text >= 3 and #Text <= 48 and Text:lower():find(Query, 1, true) then
							local Key = Tab .. "|" .. Text
							if not Seen[Key] then
								Seen[Key] = true
								table.insert(Found, { Tab = Tab, Text = TabLabel(Tab) .. "  \u{203A}  " .. Text })
							end
						end
					end
				end
			end
		end
		ShowResults(Found)
	end

	Track(SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
		SearchToken += 1
		local Mine = SearchToken
		task.delay(0.15, function() -- wait for typing to pause before scanning the pages
			if Mine == SearchToken then
				local Ok, Err = pcall(RunSearch, SearchBox.Text)
				if not Ok then warn("[Frosted NPC Avatar Changer] Search failed: " .. tostring(Err)) end
			end
		end)
	end))
	Track(SearchBox.FocusLost:Connect(function()
		task.delay(0.25, HideResults) -- let a click on a result register first
	end))

	----------------------------------------------------------------
	-- CONTROL PAGE
	----------------------------------------------------------------
	Title(Page, "CONTROL CENTER", "Theme, target NPCs, undo and backup.")
	local function Section(Text, Y)
		Create("TextLabel", {
			Size = UDim2.new(1, -24, 0, 16), Position = UDim2.fromOffset(12, Y), BackgroundTransparency = 1,
			Text = Text, Font = Enum.Font.GothamBlack, TextSize = 11, TextColor3 = Theme.Gold,
			TextXAlignment = Enum.TextXAlignment.Left, Parent = Page,
		})
	end

	-- Theme
	Section("THEME", 62)
	local ThemeButtons = {}
	for Index, Name in ipairs({ "Christmas", "Slate" }) do -- the full list lives on the APPEARANCE tab
		local Button = MakeButton(Page, Name:upper(), UDim2.new((Index - 1) / 2, Index == 1 and 12 or 4, 0, 82),
			UDim2.new(0.5, -16, 0, 32), false)
		Track(Button.MouseButton1Click:Connect(function() SetTheme(Name) end))
		ThemeButtons[Name] = Button
	end

	-- Undo (one step)
	Section("UNDO", 126)
	local UndoButton = MakeButton(Page, "UNDO LAST ACTION", UDim2.fromOffset(12, 146), UDim2.new(0.5, -16, 0, 32), true)
	local UndoInfo = Create("TextLabel", {
		Size = UDim2.new(0.5, -16, 0, 32), Position = UDim2.new(0.5, 4, 0, 146), BackgroundTransparency = 1,
		Text = "Nothing to undo.", Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = Theme.SubText,
		TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true, Parent = Page,
	})
	State.OnUndoChanged = function()
		UndoInfo.Text = State.Undo and ("Undo: " .. State.Undo.Label) or "Nothing to undo."
	end
	Track(UndoButton.MouseButton1Click:Connect(function()
		local Entry = State.Undo
		if not Entry then
			ShowToast("Nothing to undo", Theme.Warn)
			return
		end
		State.Undo = nil
		State.OnUndoChanged()
		local Ok, Err = xpcall(Entry.Fn, function(E) return SafeTraceback(tostring(E), 2) end)
		if Ok then
			ShowToast("Undid: " .. Entry.Label, Theme.Good)
		else
			warn("[Frosted NPC Avatar Changer] Undo failed:\n" .. tostring(Err))
			ShowToast("Undo failed (see output)", Theme.Bad)
		end
	end))

	-- Target NPCs
	Section("TARGET NPCS", 190)
	local ModeButton = MakeButton(Page, "TARGET: ALL FRIENDLY NPCS", UDim2.fromOffset(12, 210), UDim2.new(0.5, -16, 0, 32), true)
	local RefreshTargetsButton = MakeButton(Page, "REFRESH LIST", UDim2.new(0.5, 4, 0, 210), UDim2.new(0.5, -16, 0, 32), false)
	local TargetList = Create("ScrollingFrame", {
		Size = UDim2.new(1, -24, 0, 96), Position = UDim2.fromOffset(12, 250),
		BackgroundColor3 = Theme.Card, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = Theme.Ice,
		AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), Parent = Page,
	}, {
		Corner(8),
		Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 3) }),
		Create("UIPadding", { PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 5), PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 8) }),
	})

	local function SelectedCount()
		local Count = 0
		for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
			if State.Targets[NPC] then Count += 1 end
		end
		return Count
	end
	local function RefreshTargets()
		for _, Child in ipairs(TargetList:GetChildren()) do
			if Child:IsA("TextButton") then Child:Destroy() end
		end
		local Names = {}
		local Order = 0
		for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
			if NPC:IsA("Model") then
				Order += 1
				Names[NPC.Name] = (Names[NPC.Name] or 0) + 1
				local Label = Names[NPC.Name] > 1 and (NPC.Name .. " #" .. Names[NPC.Name]) or NPC.Name
				local Selected = State.Targets[NPC] == true
				local Row = Create("TextButton", {
					Size = UDim2.new(1, 0, 0, 24), BackgroundColor3 = Theme.CardHover, BackgroundTransparency = Selected and 0.2 or 0.7,
					BorderSizePixel = 0, AutoButtonColor = false, LayoutOrder = Order,
					Text = (Selected and "\u{2611}  " or "\u{2610}  ") .. Label, Font = Enum.Font.Gotham, TextSize = 11,
					TextColor3 = Selected and Theme.Text or Theme.SubText, TextXAlignment = Enum.TextXAlignment.Left,
					Parent = TargetList,
				}, { Corner(6), Create("UIPadding", { PaddingLeft = UDim.new(0, 8) }) })
				Track(Row.MouseButton1Click:Connect(function()
					State.Targets[NPC] = (not State.Targets[NPC]) or nil
					State.TargetMode = "selected"
					RefreshTargets()
				end))
			end
		end
		if State.TargetMode == "selected" then
			ModeButton.Text = "TARGET: SELECTED (" .. SelectedCount() .. ")  - TAP TO USE ALL"
		else
			ModeButton.Text = "TARGET: ALL FRIENDLY NPCS"
		end
	end
	Track(ModeButton.MouseButton1Click:Connect(function()
		State.TargetMode = State.TargetMode == "selected" and "all" or "selected"
		RefreshTargets()
		ShowToast(State.TargetMode == "selected" and "Only selected NPCs will be changed" or "All friendly NPCs will be changed", Theme.Accent1)
	end))
	Track(RefreshTargetsButton.MouseButton1Click:Connect(RefreshTargets))
	local TargetRefreshToken = 0
	local function QueueTargetRefresh()
		TargetRefreshToken += 1
		local Mine = TargetRefreshToken
		task.delay(0.3, function()
			if Mine == TargetRefreshToken and Page.Parent then pcall(RefreshTargets) end
		end)
	end
	Track(FriendlyFolder.ChildAdded:Connect(QueueTargetRefresh))
	Track(FriendlyFolder.ChildRemoved:Connect(QueueTargetRefresh))
	RefreshTargets()

	-- Backup: a bundle of the script's own save files. Import only ever writes to this fixed list.
	Section("BACKUP", 354)
	local BackupBox = Create("TextBox", {
		Size = UDim2.new(1, -24, 0, 62), Position = UDim2.fromOffset(12, 416),
		BackgroundColor3 = Theme.Card, BorderSizePixel = 0, ClearTextOnFocus = false, MultiLine = true, TextWrapped = true,
		Text = "", PlaceholderText = "Exported backup appears here. Paste a backup here, then press IMPORT.",
		PlaceholderColor3 = Theme.Muted, Font = Enum.Font.Code, TextSize = 10, TextColor3 = Theme.SubText,
		TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = Page,
	}, { Corner(8), Create("UIPadding", { PaddingTop = UDim.new(0, 5), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }) })
	local ExportButton = MakeButton(Page, "EXPORT BACKUP", UDim2.fromOffset(12, 374), UDim2.new(0.5, -16, 0, 34), true)
	local ImportButton = MakeButton(Page, "IMPORT BACKUP", UDim2.new(0.5, 4, 0, 374), UDim2.new(0.5, -16, 0, 34), false)
	local BackupFiles = {
		SAVE_FILE,
		"HahaNoMoreNestedFaces/NPCAvatarChanger_FacePresets.json",
		"HahaNoMoreNestedFaces/NPCAvatarChanger_FaceFavs.json",
		"HahaNoMoreNestedFaces/NPCAvatarChanger_ClassicList.json",
		"FrostedAccessoryPresets_" .. tostring(LocalPlayer.UserId) .. ".json",
		ThemeFile,
	}
	local Allowed = {}
	for _, Name in ipairs(BackupFiles) do Allowed[Name] = true end

	Track(ExportButton.MouseButton1Click:Connect(function()
		local Ok, Err = pcall(function()
			if type(isfile) ~= "function" or type(readfile) ~= "function" then
				ShowToast("File access is not available here", Theme.Warn)
				return
			end
			local Files, Count = {}, 0
			for _, Name in ipairs(BackupFiles) do
				local Exists, Content = pcall(function() return isfile(Name) and readfile(Name) or nil end)
				if Exists and type(Content) == "string" then
					Files[Name] = Content
					Count += 1
				end
			end
			local Text = HttpService:JSONEncode({ format = "FrostedBackup", version = 1, files = Files })
			BackupBox.Text = Text
			local Copy = setclipboard or toclipboard
			local Copied = type(Copy) == "function" and pcall(Copy, Text)
			ShowToast(string.format("Exported %d file(s)%s", Count, Copied and " and copied" or " (copy it from the box)"), Theme.Good)
		end)
		if not Ok then
			warn("[Frosted NPC Avatar Changer] Export failed: " .. tostring(Err))
			ShowToast("Export failed (see output)", Theme.Bad)
		end
	end))

	local ImportArmedAt = 0
	Track(ImportButton.MouseButton1Click:Connect(function()
		local Ok, Err = pcall(function()
			local Decoded
			local DecodeOk = pcall(function() Decoded = HttpService:JSONDecode(BackupBox.Text) end)
			if not DecodeOk or type(Decoded) ~= "table" or Decoded.format ~= "FrostedBackup" or type(Decoded.files) ~= "table" then
				ShowToast("That is not a Frosted backup", Theme.Bad)
				return
			end
			if type(writefile) ~= "function" then
				ShowToast("File access is not available here", Theme.Warn)
				return
			end
			if os.clock() - ImportArmedAt > 5 then
				ImportArmedAt = os.clock()
				ImportButton.Text = "PRESS AGAIN TO OVERWRITE"
				task.delay(5.1, function()
					if os.clock() - ImportArmedAt > 5 then ImportButton.Text = "IMPORT BACKUP" end
				end)
				return
			end
			ImportArmedAt = 0
			ImportButton.Text = "IMPORT BACKUP"
			local Written = 0
			for Name, Content in pairs(Decoded.files) do
				-- Only this script's own files, and .json files must still be valid JSON.
				if Allowed[Name] and type(Content) == "string" and #Content < 400000 then
					local Valid = true
					if Name:sub(-5) == ".json" then
						Valid = pcall(function() HttpService:JSONDecode(Content) end)
					end
					if Valid and pcall(writefile, Name, Content) then Written += 1 end
				end
			end
			ShowToast(string.format("Imported %d file(s). Re-run the script to load them.", Written), Written > 0 and Theme.Good or Theme.Warn)
		end)
		if not Ok then
			warn("[Frosted NPC Avatar Changer] Import failed: " .. tostring(Err))
			ShowToast("Import failed (see output)", Theme.Bad)
		end
	end))
	----------------------------------------------------------------
	-- ACCESSORY BLEND: tint catalog accessories to the NPC's torso / shirt / pants colour so they
	-- blend in. Torso uses the torso part colour. Shirt/Pants use the Shirt/Pants Color3 tint and
	-- are skipped while it is still the default white. Only accessories added by this script
	-- (FrostedCatalogAccessory) are touched; the game's own accessories never are. Turning a
	-- toggle off restores the original colours.
	----------------------------------------------------------------
	do
		State.AccessoryBlend = { Torso = false, Shirt = false, Pants = false }
		local Original = setmetatable({}, { __mode = "k" }) -- instance -> { Property = original value }
		local function Remember(Object, Property)
			local Saved = Original[Object]
			if not Saved then Saved = {} Original[Object] = Saved end
			if Saved[Property] == nil then Saved[Property] = Object[Property] end
		end
		local function IsDefault(Color)
			return Color.R > 0.995 and Color.G > 0.995 and Color.B > 0.995
		end
		local function TargetColor(NPC)
			local Blend = State.AccessoryBlend
			if Blend.Shirt then
				local Shirt = NPC:FindFirstChildOfClass("Shirt")
				if Shirt and not IsDefault(Shirt.Color3) then return Shirt.Color3 end
			end
			if Blend.Pants then
				local Pants = NPC:FindFirstChildOfClass("Pants")
				if Pants and not IsDefault(Pants.Color3) then return Pants.Color3 end
			end
			if Blend.Torso then
				local Torso = NPC:FindFirstChild("UpperTorso") or NPC:FindFirstChild("Torso")
				if Torso and Torso:IsA("BasePart") then return Torso.Color end
			end
			return nil
		end
		local function Restore(Accessory)
			for _, Object in ipairs(Accessory:GetDescendants()) do
				local Saved = Original[Object]
				if Saved then
					for Property, Value in pairs(Saved) do pcall(function() Object[Property] = Value end) end
					Original[Object] = nil
				end
			end
			Accessory:SetAttribute("FrostedBlend", nil)
		end
		local function Paint(Accessory, Color)
			local Key = string.format("%d,%d,%d", math.floor(Color.R * 255 + 0.5), math.floor(Color.G * 255 + 0.5), math.floor(Color.B * 255 + 0.5))
			if Accessory:GetAttribute("FrostedBlend") == Key then return end
			Accessory:SetAttribute("FrostedBlend", Key)
			for _, Object in ipairs(Accessory:GetDescendants()) do
				pcall(function()
					if Object:IsA("BasePart") then
						Remember(Object, "Color")
						Object.Color = Color
					elseif Object:IsA("SpecialMesh") then
						Remember(Object, "VertexColor")
						Object.VertexColor = Vector3.new(Color.R, Color.G, Color.B)
					elseif Object:IsA("SurfaceAppearance") then
						Remember(Object, "Color")
						Object.Color = Color
					end
				end)
			end
		end
		local function Refresh()
			for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
				if NPC:IsA("Model") and State.IsTarget(NPC) then
					local Color = TargetColor(NPC)
					for _, Accessory in ipairs(NPC:GetChildren()) do
						if Accessory:IsA("Accessory") and Accessory:GetAttribute("FrostedCatalogAccessory") then
							if Color then Paint(Accessory, Color)
							elseif Accessory:GetAttribute("FrostedBlend") then Restore(Accessory) end
						end
					end
				end
			end
		end
		local Clock = 0
		Track(RunService.Heartbeat:Connect(function(Delta)
			Clock += Delta
			if Clock < 0.5 then return end
			Clock = 0
			local Blend = State.AccessoryBlend
			if Blend.Torso or Blend.Shirt or Blend.Pants or next(Original) ~= nil then
				local Ok, Err = pcall(Refresh) -- also runs once after all toggles go off, to restore
				if not Ok then warn("[Frosted NPC Avatar Changer] Accessory blend failed: " .. tostring(Err)) end
			end
		end))

		Section("ACCESSORY BLEND  (tint accessories to match the NPC)", 490)
		local Specs = { { "Torso", "TORSO COLOR" }, { "Shirt", "SHIRT COLOR" }, { "Pants", "PANTS COLOR" } }
		for Index, Spec in ipairs(Specs) do
			local Button = MakeButton(Page, Spec[2] .. ": OFF", UDim2.new((Index - 1) / 3, Index == 1 and 12 or 3, 0, 510),
				UDim2.new(1 / 3, Index == 2 and -6 or -9, 0, 32), false)
			Track(Button.MouseButton1Click:Connect(function()
				State.AccessoryBlend[Spec[1]] = not State.AccessoryBlend[Spec[1]]
				Button.Text = Spec[2] .. (State.AccessoryBlend[Spec[1]] and ": ON" or ": OFF")
				Button.TextColor3 = State.AccessoryBlend[Spec[1]] and Theme.Good or Theme.Text
				local Ok, Err = pcall(Refresh)
				if not Ok then warn("[Frosted NPC Avatar Changer] Accessory blend failed: " .. tostring(Err)) end
				if State.AccessoryBlend[Spec[1]] and Spec[1] ~= "Torso" then
					ShowToast("Shirt/pants tint only applies if they are not the default colour", Theme.Warn)
				end
			end))
		end
	end
end

-- V6 COLOUR PICKER BUILDER: one reusable picker (saturation/value square + hue bar) used by the
-- Accent colour setting and the Clothing tint tool.
do
	local function IsPointer(Input)
		return Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch
	end

	-- Parent: container, Position: UDim2, Initial: Color3, OnChange(Color3). Returns { Holder, Set, Get }.
	function State.BuildColorPicker(Parent, Position, Initial, OnChange)
		local Hue, Sat, Val = Initial:ToHSV()
		Hue = math.min(Hue, 0.999)
		local Holder = Create("Frame", {
			Name = "ColorPicker", Size = UDim2.fromOffset(234, 112), Position = Position, BackgroundTransparency = 1, Parent = Parent,
		})
		local SV = Create("TextButton", {
			Name = "PickerSV", Size = UDim2.fromOffset(200, 112), BackgroundColor3 = Color3.fromHSV(Hue, 1, 1),
			BorderSizePixel = 0, ClipsDescendants = true, Text = "", AutoButtonColor = false, Parent = Holder,
		}, { Corner(8) })
		SV:SetAttribute("NoFx", true)
		Create("Frame", { -- white -> transparent, left to right
			Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Active = false, Parent = SV,
		}, { Create("UIGradient", { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) }) }) })
		Create("Frame", { -- transparent -> black, top to bottom
			Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, Active = false, Parent = SV,
		}, { Create("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) }) }) })
		local SVKnob = Create("Frame", {
			Size = UDim2.fromOffset(14, 14), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, ZIndex = 5, Parent = SV,
		}, { Create("UICorner", { CornerRadius = UDim.new(1, 0) }), Create("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 2 }) })

		local HueBar = Create("TextButton", {
			Name = "PickerHue", Size = UDim2.fromOffset(24, 112), Position = UDim2.fromOffset(208, 0), BackgroundColor3 = Color3.new(1, 1, 1),
			BorderSizePixel = 0, Text = "", AutoButtonColor = false, Parent = Holder,
		}, { Corner(8), Create("UIGradient", { Rotation = 90, Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromHSV(0, 1, 1)), ColorSequenceKeypoint.new(1 / 6, Color3.fromHSV(1 / 6, 1, 1)),
			ColorSequenceKeypoint.new(2 / 6, Color3.fromHSV(2 / 6, 1, 1)), ColorSequenceKeypoint.new(3 / 6, Color3.fromHSV(3 / 6, 1, 1)),
			ColorSequenceKeypoint.new(4 / 6, Color3.fromHSV(4 / 6, 1, 1)), ColorSequenceKeypoint.new(5 / 6, Color3.fromHSV(5 / 6, 1, 1)),
			ColorSequenceKeypoint.new(1, Color3.fromHSV(0, 1, 1)) }) }) })
		HueBar:SetAttribute("NoFx", true)
		local HueKnob = Create("Frame", {
			Size = UDim2.new(1, 6, 0, 6), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 5, Active = false, Parent = HueBar,
		}, { Corner(3), Create("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1 }) })

		local Picker = { Holder = Holder }
		local function Visuals()
			SV.BackgroundColor3 = Color3.fromHSV(Hue, 1, 1)
			SVKnob.Position = UDim2.fromScale(Sat, 1 - Val)
			HueKnob.Position = UDim2.new(0.5, 0, Hue, 0)
		end
		function Picker.Get() return Color3.fromHSV(Hue, Sat, Val) end
		function Picker.Set(Color)
			Hue, Sat, Val = Color:ToHSV()
			Hue = math.min(Hue, 0.999)
			Visuals()
		end
		Visuals()

		local Dragging
		local function Drag(Input)
			if Dragging == "SV" then
				Sat = math.clamp((Input.Position.X - SV.AbsolutePosition.X) / math.max(SV.AbsoluteSize.X, 1), 0, 1)
				Val = 1 - math.clamp((Input.Position.Y - SV.AbsolutePosition.Y) / math.max(SV.AbsoluteSize.Y, 1), 0, 1)
			elseif Dragging == "Hue" then
				Hue = math.clamp((Input.Position.Y - HueBar.AbsolutePosition.Y) / math.max(HueBar.AbsoluteSize.Y, 1), 0, 0.999)
			else
				return
			end
			Visuals()
			if OnChange then OnChange(Color3.fromHSV(Hue, Sat, Val)) end
		end
		Track(SV.InputBegan:Connect(function(Input) if IsPointer(Input) then Dragging = "SV" Drag(Input) end end))
		Track(HueBar.InputBegan:Connect(function(Input) if IsPointer(Input) then Dragging = "Hue" Drag(Input) end end))
		Track(UserInputService.InputChanged:Connect(function(Input)
			if Dragging and (Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch) then
				Drag(Input)
			end
		end))
		Track(UserInputService.InputEnded:Connect(function(Input) if IsPointer(Input) then Dragging = nil end end))
		return Picker
	end
end

-- V6 APPEARANCE ENGINE. All twelve cosmetic settings live in State.Appearance, are applied by
-- the functions in State.AppearanceApply, are saved to FrostedAppearance_V6.json (where the
-- executor supports files) and are edited from the APPEARANCE tab (built after this block).
do
	local Lighting = game:GetService("Lighting")
	local SETTINGS_FILE = "FrostedAppearance_V6.json"
	local PROFILES_FILE = "FrostedAppearanceProfiles_V6.json"
	local LEGACY_THEME_FILE = "FrostedTheme.txt"

	-- Version badge in the title bar
	Create("TextLabel", {
		Name = "VersionBadge", Size = UDim2.fromOffset(30, 18), Position = UDim2.new(1, -182, 0, 14), BackgroundColor3 = Theme.Accent2,
		Text = "V7", Font = Enum.Font.GothamBlack, TextSize = 10, TextColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Parent = TitleBar,
	}, { Corner(9) })

	local Files = {}
	function Files.Read(Name)
		local Text
		pcall(function() if type(isfile) == "function" and isfile(Name) then Text = readfile(Name) end end)
		return Text
	end
	function Files.Write(Name, Text)
		local Ok = false
		pcall(function() if type(writefile) == "function" then writefile(Name, Text) Ok = true end end)
		return Ok
	end
	State.AppearanceFiles = Files

	local function DeepCopy(Value)
		if type(Value) ~= "table" then return Value end
		local Copy = {}
		for Key, Item in pairs(Value) do Copy[Key] = DeepCopy(Item) end
		return Copy
	end

	local function Defaults()
		return {
			Theme = "Christmas",
			Accent = nil, -- { r, g, b } 0-255, or nil to use the theme's own accent
			Background = { Style = "Off", Speed = 1 },
			Cursor = { On = false, Style = "Dot", Size = 14, UseAccent = true },
			Buttons = { Style = "Press", Speed = 1 },
			Blur = { On = false, Size = 10 },
			Scale = 1,
			Corner = 1,
			ToggleKey = "RightShift",
			Notify = { Duration = 1, Position = "Bottom", Style = "Solid" },
			Sound = { On = false, Hover = false, Pack = "Classic", Volume = 0.5, Custom = { Click = "", Hover = "", Toggle = "", Notify = "" } },
			Sidebar = { Labels = "Full", Indicator = "Both", Groups = true, Size = "Normal", Opacity = 0, Transition = "Slide", Remember = false, LastTab = "Home" },
		}
	end

	-- Copy values from Src into Dst, keeping only keys that exist in Dst with the same type.
	local function Merge(Dst, Src)
		if type(Src) ~= "table" then return end
		for Key, Value in pairs(Src) do
			local Existing = Dst[Key]
			if Key == "Accent" then
				if type(Value) == "table" and type(Value[1]) == "number" and type(Value[2]) == "number" and type(Value[3]) == "number" then
					Dst.Accent = { math.clamp(Value[1], 0, 255), math.clamp(Value[2], 0, 255), math.clamp(Value[3], 0, 255) }
				end
			elseif type(Existing) == "table" and type(Value) == "table" then
				Merge(Existing, Value)
			elseif Existing ~= nil and type(Existing) == type(Value) then
				Dst[Key] = Value
			end
		end
	end

	local A = Defaults()
	State.Appearance = A
	local Apply = {}
	State.AppearanceApply = Apply

	local function Rebind()
		State.SidebarCfg = A.Sidebar
		State.UIScaleMult = math.clamp(A.Scale, 0.6, 1.5)
		State.AnimSpeed = math.clamp(A.Buttons.Speed, 0.25, 3) -- global transition speed (higher = slower)
		State.ToastDurationMult = math.clamp(A.Notify.Duration, 0.4, 3)
		State.ToastTop = A.Notify.Position == "Top"
		State.ToastStyle = A.Notify.Style
	end
	Rebind()

	local SaveToken = 0
	local function SaveNow()
		local Ok, Text = pcall(function() return HttpService:JSONEncode({ version = 1, settings = A }) end)
		return Ok and Files.Write(SETTINGS_FILE, Text)
	end
	local function Save()
		SaveToken += 1
		local Mine = SaveToken
		task.delay(0.6, function() if Mine == SaveToken then SaveNow() end end)
	end
	State.AppearanceSave, State.AppearanceSaveNow = Save, SaveNow

	-- Extra themes. Each palette uses 18 distinct colours so a live recolour never confuses two tokens.
	do
		local function C(R, G, B) return Color3.fromRGB(R, G, B) end
		local Extra = {
			Midnight = { Background = C(14, 12, 24), Card = C(24, 20, 40), CardHover = C(40, 33, 66), Text = C(240, 236, 252), SubText = C(160, 150, 190),
				Accent1 = C(150, 98, 255), Accent2 = C(104, 60, 200), Ice = C(190, 176, 230), Pine = C(64, 188, 160), Gold = C(244, 190, 90),
				GoldDeep = C(232, 130, 70), Good = C(96, 214, 150), Bad = C(244, 98, 120), Warn = C(244, 200, 100), Muted = C(96, 86, 130),
				HeroA = C(64, 36, 120), HeroB = C(36, 24, 72), HeroC = C(28, 60, 96) },
			Ocean = { Background = C(9, 18, 26), Card = C(14, 30, 42), CardHover = C(24, 50, 68), Text = C(230, 244, 250), SubText = C(136, 170, 186),
				Accent1 = C(32, 178, 214), Accent2 = C(14, 120, 168), Ice = C(170, 214, 230), Pine = C(46, 184, 140), Gold = C(240, 200, 90),
				GoldDeep = C(232, 138, 70), Good = C(80, 208, 150), Bad = C(240, 104, 104), Warn = C(240, 198, 96), Muted = C(78, 106, 122),
				HeroA = C(12, 84, 124), HeroB = C(10, 46, 76), HeroC = C(14, 92, 92) },
			Rose = { Background = C(24, 12, 18), Card = C(38, 20, 30), CardHover = C(60, 32, 48), Text = C(252, 238, 244), SubText = C(190, 150, 168),
				Accent1 = C(240, 92, 150), Accent2 = C(186, 50, 108), Ice = C(236, 190, 212), Pine = C(80, 190, 150), Gold = C(246, 196, 96),
				GoldDeep = C(236, 130, 84), Good = C(100, 212, 150), Bad = C(250, 100, 100), Warn = C(246, 200, 100), Muted = C(130, 92, 110),
				HeroA = C(140, 30, 78), HeroB = C(80, 22, 52), HeroC = C(84, 36, 100) },
			Forest = { Background = C(11, 20, 15), Card = C(18, 34, 25), CardHover = C(30, 56, 40), Text = C(234, 246, 238), SubText = C(146, 176, 154),
				Accent1 = C(72, 196, 110), Accent2 = C(36, 140, 74), Ice = C(184, 220, 196), Pine = C(60, 170, 150), Gold = C(232, 190, 84),
				GoldDeep = C(220, 128, 66), Good = C(112, 220, 132), Bad = C(236, 100, 100), Warn = C(236, 196, 92), Muted = C(84, 112, 92),
				HeroA = C(24, 96, 52), HeroB = C(16, 58, 36), HeroC = C(22, 80, 84) },
			Ember = { Background = C(20, 14, 10), Card = C(34, 24, 17), CardHover = C(56, 40, 28), Text = C(250, 242, 232), SubText = C(188, 164, 142),
				Accent1 = C(255, 138, 40), Accent2 = C(206, 90, 16), Ice = C(238, 206, 170), Pine = C(96, 186, 120), Gold = C(248, 206, 92),
				GoldDeep = C(232, 120, 56), Good = C(120, 214, 130), Bad = C(246, 92, 92), Warn = C(248, 204, 96), Muted = C(128, 104, 86),
				HeroA = C(140, 64, 14), HeroB = C(84, 38, 14), HeroC = C(110, 30, 40) },
		}
		for _, Name in ipairs({ "Midnight", "Ocean", "Rose", "Forest", "Ember" }) do
			State.Palettes[Name] = Extra[Name]
			table.insert(State.ThemeOrder, Name)
		end
	end

	----------------------------------------------------------------
	-- 1. THEMES and 2. ACCENT COLOUR
	----------------------------------------------------------------
	local function KeyOf(Color) return State.ColorKey(Color) end

	function Apply.Accent()
		local Base = State.Palettes[State.GetTheme()]
		if not Base then return end
		local New1, New2 = Base.Accent1, Base.Accent2
		if A.Accent then
			New1 = Color3.fromRGB(A.Accent[1], A.Accent[2], A.Accent[3])
			local H, S, V = New1:ToHSV()
			New2 = Color3.fromHSV(H, S, V * 0.68)
			-- never collide with another palette colour, or a later theme switch would recolour it too
			for Token, Colour in pairs(Base) do
				if Token ~= "Accent1" and Token ~= "Accent2" then
					if KeyOf(Colour) == KeyOf(New1) then New1 = Color3.fromRGB(math.clamp(A.Accent[1] + 2, 0, 255), A.Accent[2], A.Accent[3]) end
					if KeyOf(Colour) == KeyOf(New2) then New2 = Color3.fromHSV(H, S, V * 0.66) end
				end
			end
		end
		local Map = {}
		if KeyOf(Theme.Accent1) ~= KeyOf(New1) then Map[KeyOf(Theme.Accent1)] = New1 end
		if KeyOf(Theme.Accent2) ~= KeyOf(New2) then Map[KeyOf(Theme.Accent2)] = New2 end
		Theme.Accent1, Theme.Accent2 = New1, New2
		if next(Map) ~= nil then State.Recolor(Map) end
	end

	State.OnThemeApplied = function()
		if A.Accent then Apply.Accent() end
	end

	function Apply.Theme(Silent)
		if not State.Palettes[A.Theme] then A.Theme = State.GetTheme() return end
		if State.GetTheme() ~= A.Theme then State.SetTheme(A.Theme, Silent) end
	end

	----------------------------------------------------------------
	-- 3. ANIMATED BACKGROUNDS (behind every page, inside the window)
	----------------------------------------------------------------
	local BG = { Holder = nil, Items = {}, Style = "Off", Clock = 0, Tick = 0 }
	local function BuildBackground()
		if BG.Holder then BG.Holder:Destroy() BG.Holder = nil end
		table.clear(BG.Items)
		BG.Style = A.Background.Style
		if BG.Style == "Off" then return end
		BG.Holder = Create("Frame", {
			Name = "AnimBG", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0,
			ClipsDescendants = true, ZIndex = 0, Active = false, Parent = Main,
		}, { Corner(16) })
		if BG.Style == "Aurora" then
			for Index = 1, 2 do
				local Layer = Create("Frame", {
					Name = "Aurora" .. Index, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
					Size = UDim2.fromScale(2.2, 2.2), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = Index == 1 and 0.9 or 0.93,
					BorderSizePixel = 0, Active = false, Parent = BG.Holder,
				}, { Create("UIGradient", { Name = "G", Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, Theme.Accent1), ColorSequenceKeypoint.new(0.5, Theme.Ice), ColorSequenceKeypoint.new(1, Theme.Accent2) }) }) })
				BG.Items[Index] = Layer
			end
		elseif BG.Style == "Particles" then
			for Index = 1, 28 do
				local Size = math.random(3, 7)
				BG.Items[Index] = {
					Frame = Create("Frame", {
						Size = UDim2.fromOffset(Size, Size), Position = UDim2.fromScale(math.random(), math.random()),
						BackgroundColor3 = Index % 2 == 0 and Theme.Accent1 or Theme.Ice, BackgroundTransparency = 0.72 + math.random() * 0.2,
						BorderSizePixel = 0, Active = false, Parent = BG.Holder,
					}, { Create("UICorner", { CornerRadius = UDim.new(1, 0) }) }),
					X = math.random(), Y = math.random(), Speed = 0.02 + math.random() * 0.05, Drift = (math.random() - 0.5) * 0.02,
				}
			end
		elseif BG.Style == "Pulse" then
			for Index = 1, 2 do
				BG.Items[Index] = Create("Frame", {
					AnchorPoint = Vector2.new(0.5, 0.5), Position = Index == 1 and UDim2.fromScale(0.15, 0.2) or UDim2.fromScale(0.9, 0.9),
					Size = UDim2.fromOffset(420, 420), BackgroundColor3 = Index == 1 and Theme.Accent1 or Theme.Accent2,
					BackgroundTransparency = 0.92, BorderSizePixel = 0, Active = false, Parent = BG.Holder,
				}, { Create("UICorner", { CornerRadius = UDim.new(1, 0) }) })
			end
		end
	end
	function Apply.Background() BuildBackground() end

	Track(RunService.Heartbeat:Connect(function(Delta)
		if not BG.Holder or not Main.Visible then return end
		BG.Tick += Delta
		if BG.Tick < 1 / 30 then return end
		local Step = BG.Tick
		BG.Tick = 0
		local Speed = math.clamp(A.Background.Speed, 0.2, 3)
		BG.Clock += Step * Speed
		if BG.Style == "Aurora" then
			for Index, Layer in ipairs(BG.Items) do
				Layer.Rotation = (BG.Clock * (Index == 1 and 6 or -4)) % 360
				local Gradient = Layer:FindFirstChild("G")
				if Gradient then
					Gradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Theme.Accent1), ColorSequenceKeypoint.new(0.5, Theme.Ice), ColorSequenceKeypoint.new(1, Theme.Accent2) })
				end
			end
		elseif BG.Style == "Particles" then
			for Index, Dot in ipairs(BG.Items) do
				Dot.Y -= Dot.Speed * Step * Speed
				Dot.X += Dot.Drift * Step * Speed
				if Dot.Y < -0.05 then Dot.Y = 1.05 Dot.X = math.random() end
				if Dot.X < -0.05 then Dot.X = 1.05 elseif Dot.X > 1.05 then Dot.X = -0.05 end
				Dot.Frame.Position = UDim2.fromScale(Dot.X, Dot.Y)
				Dot.Frame.BackgroundColor3 = Index % 2 == 0 and Theme.Accent1 or Theme.Ice
			end
		elseif BG.Style == "Pulse" then
			for Index, Glow in ipairs(BG.Items) do
				Glow.BackgroundTransparency = 0.9 + (math.sin(BG.Clock * 1.1 + Index * 2) + 1) * 0.035
				Glow.BackgroundColor3 = Index == 1 and Theme.Accent1 or Theme.Accent2
			end
		end
	end))

	----------------------------------------------------------------
	-- 4. CUSTOM CURSOR (mouse only; the system cursor is restored whenever it is hidden)
	----------------------------------------------------------------
	local Cursor = { Frame = nil, Hidden = false, Original = nil }
	local function RestoreSystemCursor()
		if Cursor.Hidden then
			Cursor.Hidden = false
			pcall(function() UserInputService.MouseIconEnabled = Cursor.Original ~= false end)
		end
	end
	local function BuildCursor()
		if Cursor.Frame then Cursor.Frame:Destroy() Cursor.Frame = nil end
		if not A.Cursor.On or not UserInputService.MouseEnabled then RestoreSystemCursor() return end
		local Size = math.clamp(A.Cursor.Size, 8, 40)
		local Colour = A.Cursor.UseAccent and Theme.Accent1 or Color3.new(1, 1, 1)
		local Root = Create("Frame", {
			Name = "FrostedCursor", AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(Size, Size), BackgroundTransparency = 1,
			ZIndex = 9000, Active = false, Visible = false, Parent = Gui,
		})
		local Style = A.Cursor.Style
		if Style == "Ring" then
			Create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Active = false, ZIndex = 9001, Parent = Root },
				{ Create("UICorner", { CornerRadius = UDim.new(1, 0) }), Create("UIStroke", { Name = "Cur", Color = Colour, Thickness = 2.5 }) })
		elseif Style == "Cross" then
			for _, Spec in ipairs({ { UDim2.new(1, 0, 0, 2), UDim2.new(0, 0, 0.5, -1) }, { UDim2.new(0, 2, 1, 0), UDim2.new(0.5, -1, 0, 0) } }) do
				Create("Frame", { Name = "Cur", Size = Spec[1], Position = Spec[2], BackgroundColor3 = Colour, BorderSizePixel = 0, Active = false, ZIndex = 9001, Parent = Root })
			end
		elseif Style == "Diamond" then
			Create("Frame", { Name = "Cur", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.72, 0.72), Rotation = 45,
				BackgroundColor3 = Colour, BorderSizePixel = 0, Active = false, ZIndex = 9001, Parent = Root }, { Create("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1, Transparency = 0.4 }) })
		else -- Dot
			Create("Frame", { Name = "Cur", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Colour, BorderSizePixel = 0, Active = false, ZIndex = 9001, Parent = Root },
				{ Create("UICorner", { CornerRadius = UDim.new(1, 0) }), Create("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1.5, Transparency = 0.35 }) })
		end
		Cursor.Frame = Root
	end
	function Apply.Cursor()
		if A.Cursor.On and not UserInputService.MouseEnabled then
			A.Cursor.On = false
			ShowToast("Custom cursor needs a mouse; this device has none", Theme.Warn)
		end
		BuildCursor()
	end
	Track(RunService.RenderStepped:Connect(function()
		local Root = Cursor.Frame
		if not Root then return end
		local Point = UserInputService:GetMouseLocation()
		local Position, Size = Main.AbsolutePosition, Main.AbsoluteSize
		local Inside = Main.Visible and Point.X >= Position.X and Point.X <= Position.X + Size.X and Point.Y >= Position.Y and Point.Y <= Position.Y + Size.Y
		Root.Visible = Inside
		if Inside then
			Root.Position = UDim2.fromOffset(Point.X, Point.Y)
			if not Cursor.Hidden then
				Cursor.Original = UserInputService.MouseIconEnabled
				Cursor.Hidden = true
			end
			UserInputService.MouseIconEnabled = false
		else
			RestoreSystemCursor()
		end
	end))
	Track(Gui.Destroying:Connect(RestoreSystemCursor))

	----------------------------------------------------------------
	-- 5. BUTTON ANIMATION STYLES and 10. UI SOUNDS (both wired once per button)
	----------------------------------------------------------------
	local Wired = setmetatable({}, { __mode = "k" })
	local SoundHolder
	local SoundObjects = {}
	local Packs = {
		Classic = { Click = "rbxasset://sounds/button.wav", Hover = "rbxasset://sounds/clickfast.wav", Toggle = "rbxasset://sounds/switch.wav", Notify = "rbxasset://sounds/electronicpingshort.wav" },
	}
	local PackSpeed = { Classic = { Click = 1, Hover = 1.25, Toggle = 1, Notify = 1 }, Soft = { Click = 1.5, Hover = 1.8, Toggle = 1.35, Notify = 1.3 } }
	local function SoundIdFrom(Text)
		Text = tostring(Text or ""):match("^%s*(.-)%s*$")
		if Text:match("^%d+$") then return "rbxassetid://" .. Text end
		if Text:match("^rbxassetid://%d+$") or Text:match("^rbxasset://[%w_/%.%-]+$") then return Text end
		return nil
	end
	function State.PlayUISound(Kind, Force)
		if not (A.Sound.On or Force) then return end
		if Kind == "Hover" and not (A.Sound.Hover or Force) then return end
		local Id, Speed, Volume
		if A.Sound.Pack == "Custom" then
			Id = SoundIdFrom(A.Sound.Custom[Kind])
			Speed = 1
			Volume = A.Sound.Volume
		else
			Id = Packs.Classic[Kind]
			Speed = (PackSpeed[A.Sound.Pack] or PackSpeed.Classic)[Kind] or 1
			Volume = A.Sound.Volume * (A.Sound.Pack == "Soft" and 0.6 or 1) * (Kind == "Hover" and 0.5 or 1)
		end
		if not Id then return end
		if not SoundHolder or not SoundHolder.Parent then
			SoundHolder = Create("Folder", { Name = "FrostedUISounds", Parent = Gui })
			table.clear(SoundObjects)
		end
		local Sound = SoundObjects[Kind]
		if not Sound or not Sound.Parent then
			Sound = Create("Sound", { Name = Kind, Parent = SoundHolder })
			SoundObjects[Kind] = Sound
		end
		if Sound.SoundId ~= Id then Sound.SoundId = Id end
		Sound.Volume = math.clamp(Volume, 0, 2)
		Sound.PlaybackSpeed = Speed
		Sound.TimePosition = 0
		Sound:Play()
		return Sound
	end

	local function FxScale(Button)
		local Existing = Button:FindFirstChild("PressScale") or Button:FindFirstChild("FrostedBtnScale")
		if Existing and Existing:IsA("UIScale") then return Existing end
		return Create("UIScale", { Name = "FrostedBtnScale", Parent = Button })
	end
	local function FxGlow(Button)
		local Existing = Button:FindFirstChild("FrostedGlow")
		if Existing then return Existing end
		return Create("UIStroke", { Name = "FrostedGlow", Color = Theme.Accent1, Thickness = 2, Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = Button })
	end
	local function Wire(Object)
		if Wired[Object] or not (Object:IsA("TextButton") or Object:IsA("ImageButton")) then return end
		Wired[Object] = true
		local Hovering = false
		local function Animates()
			if Object:GetAttribute("NoFx") then return false end
			if State.Sidebar and Object.Parent == State.Sidebar.Bar then return false end
			if Object:IsA("TextButton") and Object.Text == "" and Object.BackgroundTransparency >= 0.99 then return false end
			return A.Buttons.Style ~= "Off" and A.Buttons.Style ~= nil
		end
		Object.MouseEnter:Connect(function()
			Hovering = true
			State.PlayUISound("Hover")
			if not Animates() then return end
			local Style = A.Buttons.Style
			if Style == "Pop" then Tween(FxScale(Object), 0.15, { Scale = 1.06 }, Enum.EasingStyle.Back)
			elseif Style == "Glow" then Tween(FxGlow(Object), 0.15, { Transparency = 0.15 }) end
		end)
		Object.MouseLeave:Connect(function()
			Hovering = false
			if not Animates() then return end
			local Style = A.Buttons.Style
			task.defer(function()
				if Style == "Pop" or Style == "Press" then Tween(FxScale(Object), 0.15, { Scale = 1 }) end
				if Style == "Glow" then Tween(FxGlow(Object), 0.2, { Transparency = 1, Thickness = 2 }) end
			end)
		end)
		Object.MouseButton1Down:Connect(function()
			if not Animates() then return end
			local Style = A.Buttons.Style
			task.defer(function()
				if Style == "Pop" or Style == "Press" then Tween(FxScale(Object), 0.08, { Scale = 0.94 })
				elseif Style == "Glow" then Tween(FxGlow(Object), 0.08, { Transparency = 0, Thickness = 3.5 }) end
			end)
		end)
		Object.MouseButton1Up:Connect(function()
			if not Animates() then return end
			local Style = A.Buttons.Style
			task.defer(function()
				if Style == "Pop" then Tween(FxScale(Object), 0.14, { Scale = Hovering and 1.06 or 1 }, Enum.EasingStyle.Back)
				elseif Style == "Press" then Tween(FxScale(Object), 0.14, { Scale = 1 }, Enum.EasingStyle.Back)
				elseif Style == "Glow" then Tween(FxGlow(Object), 0.15, { Transparency = Hovering and 0.15 or 1, Thickness = 2 }) end
			end)
		end)
		Object.MouseButton1Click:Connect(function()
			local IsSwitch = Object:IsA("TextButton") and Object.Text == "" and math.abs(Object.Size.X.Offset - 42) < 1 and math.abs(Object.Size.Y.Offset - 20) < 1
			State.PlayUISound(IsSwitch and "Toggle" or "Click")
		end)
	end
	function Apply.Buttons()
		-- Reset any leftover effect state when the style changes.
		for Button in pairs(Wired) do
			if Button.Parent then
				local Glow = Button:FindFirstChild("FrostedGlow")
				if Glow and A.Buttons.Style ~= "Glow" then Glow.Transparency = 1 end
				local Scale = Button:FindFirstChild("FrostedBtnScale")
				if Scale and A.Buttons.Style == "Off" then Scale.Scale = 1 end
			end
		end
		Rebind()
	end
	Track(Gui.DescendantAdded:Connect(function(Object)
		if Object:IsA("TextButton") or Object:IsA("ImageButton") then Wire(Object) end
		if Object:IsA("UICorner") and Object:GetAttribute("FrostedBaseRadius") == nil and Object.CornerRadius.Scale == 0 then
			Object:SetAttribute("FrostedBaseRadius", Object.CornerRadius.Offset)
			if A.Corner ~= 1 then Object.CornerRadius = UDim.new(0, math.floor(Object.CornerRadius.Offset * A.Corner + 0.5)) end
		end
	end))
	function Apply.WireAll()
		local Seen = 0
		for _, Object in ipairs(Gui:GetDescendants()) do
			if Object:IsA("TextButton") or Object:IsA("ImageButton") then Wire(Object) end
			Seen += 1
			if Seen % 500 == 0 then task.wait() end
		end
	end

	----------------------------------------------------------------
	-- 6. GUI BLUR, 7. UI SCALE, 8. CORNERS
	----------------------------------------------------------------
	local Blur
	function Apply.Blur()
		if not Blur or not Blur.Parent then
			Blur = Instance.new("BlurEffect")
			Blur.Name = "FrostedGuiBlur"
			Blur.Size = 0
			Blur.Enabled = false
			pcall(function() Blur.Parent = Lighting end)
		end
	end
	Track(RunService.Heartbeat:Connect(function()
		if not Blur or not Blur.Parent then return end
		local Want = A.Blur.On and Main.Visible
		local Size = Want and math.clamp(A.Blur.Size, 0, 30) or 0
		if Blur.Size ~= Size then Blur.Size = Blur.Size + (Size - Blur.Size) * 0.25 end
		if math.abs(Blur.Size - Size) < 0.2 then Blur.Size = Size end
		Blur.Enabled = Blur.Size > 0.05
	end))
	Track(Gui.Destroying:Connect(function() if Blur then Blur:Destroy() end end))

	function Apply.Scale()
		Rebind()
		local Effective = State.EffectiveScale()
		Tween(Main.OpenScale, 0.2, { Scale = Effective })
		local Pos = Main.Position
		Main.Position = UDim2.new(Pos.X.Scale, Pos.X.Offset, 0.5, -(HEIGHT * Effective) / 2)
	end

	local CornerTouched = false
	function Apply.Corner()
		Rebind()
		State.CornerScale = math.clamp(A.Corner, 0, 2)
		if State.CornerScale == 1 and not CornerTouched then return end
		CornerTouched = true
		local Seen = 0
		for _, Object in ipairs(Gui:GetDescendants()) do
			if Object:IsA("UICorner") and Object.CornerRadius.Scale == 0 then
				local Base = Object:GetAttribute("FrostedBaseRadius")
				if Base == nil then
					Base = Object.CornerRadius.Offset
					Object:SetAttribute("FrostedBaseRadius", Base)
				end
				Object.CornerRadius = UDim.new(0, math.floor(Base * State.CornerScale + 0.5))
			end
			Seen += 1
			if Seen % 600 == 0 then task.wait() end
		end
	end

	----------------------------------------------------------------
	-- 9. NOTIFICATIONS (read by ShowToast) and 11. SIDEBAR
	----------------------------------------------------------------
	function Apply.Notify() Rebind() end
	function Apply.ToggleKey()
		local Ok, Key = pcall(function() return Enum.KeyCode[A.ToggleKey] end)
		if not Ok or not Key or Key == Enum.KeyCode.Unknown then A.ToggleKey = "RightShift" Key = Enum.KeyCode.RightShift end
		Config.ToggleKey = Key
		pcall(UpdateFooter)
	end

	function Apply.Sidebar()
		State.SidebarCfg = A.Sidebar
		local Side = State.Sidebar
		if not Side then return end
		local Cfg = A.Sidebar
		local Height = ({ Compact = 28, Normal = 34, Large = 42 })[Cfg.Size] or 34
		for Key, Data in pairs(Side.Buttons) do
			Data.Button.Size = UDim2.new(1, -2, 0, Height)
			local Full = Side.Labels[Key] or Data.Label.Text
			if Cfg.Labels == "Icons" then
				Data.Label.Text = Full:match("^(%S+)") or Full
				Data.Label.TextXAlignment = Enum.TextXAlignment.Center
				Data.Label.Position = UDim2.fromOffset(0, 0)
				Data.Label.Size = UDim2.new(1, 0, 1, 0)
				Data.Label.TextSize = 17
			else
				Data.Label.Text = Cfg.Labels == "Text" and ((Full:gsub("^%S+%s+", ""))) or Full
				Data.Label.TextXAlignment = Enum.TextXAlignment.Left
				Data.Label.Position = UDim2.fromOffset(10, 0)
				Data.Label.Size = UDim2.new(1, -16, 1, 0)
				Data.Label.TextSize = 10
			end
		end
		for _, Child in ipairs(Side.Bar:GetChildren()) do
			if Child:IsA("TextLabel") and Child.Name:sub(1, 5) == "Group" then Child.Visible = Cfg.Groups end
		end
		Side.Frame.BackgroundTransparency = math.clamp(Cfg.Opacity, 0, 0.9)
		if State.RefreshTabStyles then State.RefreshTabStyles() end
	end

	function Apply.All()
		local Steps = { "Theme", "Accent", "Background", "Cursor", "Buttons", "Blur", "Scale", "Corner", "Notify", "Sidebar", "ToggleKey" }
		for _, Name in ipairs(Steps) do
			local Ok, Err = pcall(Apply[Name], true)
			if not Ok then warn("[Frosted NPC Avatar Changer] Appearance '" .. Name .. "' failed: " .. tostring(Err)) end
		end
	end

	----------------------------------------------------------------
	-- 12. PROFILES (named copies of every setting above)
	----------------------------------------------------------------
	local Profiles = {}
	State.AppearanceProfiles = Profiles
	Profiles.Builtin = {
		{ Name = "Christmas Classic", Data = {} },
		{ Name = "Clean Slate", Data = { Theme = "Slate", Corner = 0.6, Buttons = { Style = "Press" }, Sidebar = { Indicator = "Bar", Transition = "None" } } },
		{ Name = "Neon Night", Data = { Theme = "Midnight", Accent = { 214, 74, 255 }, Corner = 1.4, Background = { Style = "Aurora", Speed = 1 },
			Buttons = { Style = "Glow" }, Blur = { On = true, Size = 8 } } },
		{ Name = "Minimal Dark", Data = { Theme = "Ocean", Corner = 0.35, Notify = { Style = "Minimal", Duration = 0.8 }, Sidebar = { Labels = "Icons", Groups = false, Size = "Compact" } } },
	}
	function Profiles.LoadSaved()
		local Text = Files.Read(PROFILES_FILE)
		local Out = {}
		if Text then
			local Ok, Decoded = pcall(function() return HttpService:JSONDecode(Text) end)
			if Ok and type(Decoded) == "table" and type(Decoded.profiles) == "table" then
				for _, Item in ipairs(Decoded.profiles) do
					if type(Item) == "table" and type(Item.name) == "string" and type(Item.settings) == "table" then
						table.insert(Out, { Name = Item.name:sub(1, 24), Data = Item.settings })
					end
				end
			end
		end
		return Out
	end
	function Profiles.WriteSaved(List)
		local Out = {}
		for _, Item in ipairs(List) do table.insert(Out, { name = Item.Name, settings = Item.Data }) end
		local Ok, Text = pcall(function() return HttpService:JSONEncode({ version = 1, profiles = Out }) end)
		return Ok and Files.Write(PROFILES_FILE, Text)
	end
	function Profiles.Snapshot() return DeepCopy(A) end

	-- Replace every setting with the defaults plus an optional partial override, then apply it all.
	function State.AppearanceLoad(Partial)
		local Fresh = Defaults()
		Merge(Fresh, Partial or {})
		for Key in pairs(A) do A[Key] = nil end
		for Key, Value in pairs(Fresh) do A[Key] = Value end
		Rebind()
		Apply.All()
		if State.AppearanceRefreshUI then State.AppearanceRefreshUI() end
		Save()
	end

	-- Called once at the end of startup (replaces the old theme-only loader).
	State.ApplySavedTheme = function()
		local Text = Files.Read(SETTINGS_FILE)
		local Loaded = false
		if Text then
			local Ok, Decoded = pcall(function() return HttpService:JSONDecode(Text) end)
			if Ok and type(Decoded) == "table" and type(Decoded.settings) == "table" then
				Merge(A, Decoded.settings)
				Loaded = true
			end
		end
		if not Loaded then
			local Legacy = Files.Read(LEGACY_THEME_FILE)
			if Legacy and State.Palettes[Legacy] then A.Theme = Legacy end
		end
		Rebind()
		Apply.All()
		Apply.WireAll()
		if State.AppearanceRefreshUI then State.AppearanceRefreshUI() end
		if A.Sidebar.Remember and TabPages[A.Sidebar.LastTab] and A.Sidebar.LastTab ~= "Owner" then
			pcall(SwitchTab, A.Sidebar.LastTab)
		end
	end
	State.OnTabChanged = function(Tab)
		if A.Sidebar.Remember and Tab ~= "Owner" and A.Sidebar.LastTab ~= Tab then
			A.Sidebar.LastTab = Tab
			Save()
		end
	end

	State.TestSounds = function()
		local Sound = State.PlayUISound("Click", true)
		if not Sound then
			ShowToast("No valid sound is set for this pack", Theme.Warn)
			return
		end
		task.delay(2.5, function()
			if Sound.Parent and not Sound.IsLoaded then ShowToast("That sound could not be loaded on this client", Theme.Warn) end
		end)
	end
end

-- V6 APPEARANCE PAGE: scrolling list of cards, one per cosmetic feature, plus a live preview card.
do
	local Page = TabPages.Appearance
	local A = State.Appearance
	local Apply = State.AppearanceApply
	local Refreshers = {}
	local function SetSetting(Name) -- apply one feature and autosave
		local Ok, Err = pcall(Apply[Name])
		if not Ok then warn("[Frosted NPC Avatar Changer] Appearance '" .. Name .. "' failed: " .. tostring(Err)) end
		State.AppearanceSave()
	end

	Title(Page, "APPEARANCE", "Customize how Frosted looks and feels. Every change applies live and is saved automatically.")

	-- Pinned action bar
	local ApplyBar = MakeButton(Page, "APPLY & SAVE", UDim2.fromOffset(12, 56), UDim2.fromOffset(130, 30), true)
	local ResetBar = MakeButton(Page, "RESET ALL", UDim2.fromOffset(150, 56), UDim2.fromOffset(110, 30), false)
	local StatusLabel = Create("TextLabel", {
		Size = UDim2.new(1, -280, 0, 30), Position = UDim2.fromOffset(268, 56), BackgroundTransparency = 1, Text = "",
		Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = Theme.SubText, TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true, Parent = Page,
	})
	local CanSave = type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
	StatusLabel.Text = CanSave and "Autosaves to FrostedAppearance_V6.json" or "This executor has no file access: settings last for this session only."

	local Scroll = Create("ScrollingFrame", {
		Name = "AppearanceScroll", Size = UDim2.new(1, 0, 1, -96), Position = UDim2.fromOffset(0, 94), BackgroundTransparency = 1,
		BorderSizePixel = 0, ScrollBarThickness = 4, ScrollBarImageColor3 = Theme.Ice, ScrollingDirection = Enum.ScrollingDirection.Y,
		AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), Parent = Page,
	}, {
		Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 10) }),
		Create("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 14), PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 16) }),
	})

	----------------------------------------------------------------
	-- Control builders
	----------------------------------------------------------------
	local UI = {}
	local CardOrder = 0
	local function Ord(Holder)
		local N = (Holder:GetAttribute("n") or 0) + 1
		Holder:SetAttribute("n", N)
		return N
	end

	function UI.Card(Heading, Description)
		CardOrder += 1
		local Card = Create("Frame", {
			Name = "Card", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = Theme.Card,
			BorderSizePixel = 0, LayoutOrder = CardOrder, Parent = Scroll,
		}, {
			Corner(12),
			Create("UIStroke", { Color = Theme.Ice, Thickness = 1, Transparency = 0.9 }),
			Create("UIPadding", { PaddingTop = UDim.new(0, 12), PaddingBottom = UDim.new(0, 12), PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }),
			Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8) }),
		})
		Create("TextLabel", {
			Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, Text = Heading, Font = Enum.Font.GothamBlack, TextSize = 12,
			TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = Ord(Card), Parent = Card,
		})
		Create("TextLabel", {
			Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = Description, Font = Enum.Font.Gotham,
			TextSize = 11, TextColor3 = Theme.SubText, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = Ord(Card), Parent = Card,
		})
		return Card
	end

	local function Row(Card, Height)
		return Create("Frame", { Size = UDim2.new(1, 0, 0, Height), BackgroundTransparency = 1, LayoutOrder = Ord(Card), Parent = Card })
	end

	function UI.Segmented(Card, Label, Options, Get, OnChange)
		local Holder = Create("Frame", {
			Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = Ord(Card), Parent = Card,
		}, { Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 4) }) })
		Create("TextLabel", {
			Size = UDim2.new(1, 0, 0, 14), BackgroundTransparency = 1, Text = Label, Font = Enum.Font.GothamMedium, TextSize = 11,
			TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 1, Parent = Holder,
		})
		local Strip = Create("Frame", {
			Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 2, Parent = Holder,
		}, { Create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Wraps = true, SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 6) }) })
		local Buttons = {}
		local function Paint()
			local Current = Get()
			for Value, Button in pairs(Buttons) do
				local On = Value == Current
				Button.BackgroundColor3 = On and Theme.Accent2 or Theme.CardHover
				Button.TextColor3 = On and Color3.new(1, 1, 1) or Theme.SubText
				local Stroke = Button:FindFirstChildOfClass("UIStroke")
				if Stroke then Stroke.Transparency = On and 0.3 or 1 end
			end
		end
		for Index, Option in ipairs(Options) do
			local Value, Text = Option, Option
			if type(Option) == "table" then Value, Text = Option[1], Option[2] end
			Buttons[Value] = Create("TextButton", {
				Size = UDim2.fromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = Theme.CardHover, Text = tostring(Text),
				Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = Theme.SubText, AutoButtonColor = false, LayoutOrder = Index, Parent = Strip,
			}, { Corner(8), Create("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }),
				Create("UIStroke", { Color = Theme.Ice, Thickness = 1, Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }) })
			Track(Buttons[Value].MouseButton1Click:Connect(function()
				OnChange(Value)
				Paint()
			end))
		end
		Paint()
		table.insert(Refreshers, Paint)
		return { Paint = Paint, Holder = Holder }
	end

	function UI.Slider(Card, Label, Min, Max, Step, Get, Format, OnChange)
		local Holder = Row(Card, 38)
		Create("TextLabel", {
			Size = UDim2.new(0.6, 0, 0, 16), BackgroundTransparency = 1, Text = Label, Font = Enum.Font.GothamMedium, TextSize = 11,
			TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = Holder,
		})
		local ValueLabel = Create("TextLabel", {
			Size = UDim2.new(0.4, 0, 0, 16), Position = UDim2.fromScale(0.6, 0), BackgroundTransparency = 1, Text = "", Font = Enum.Font.Code,
			TextSize = 11, TextColor3 = Theme.SubText, TextXAlignment = Enum.TextXAlignment.Right, Parent = Holder,
		})
		local TrackBar = Create("TextButton", {
			Size = UDim2.new(1, -8, 0, 8), Position = UDim2.fromOffset(4, 24), BackgroundColor3 = Theme.Background, Text = "", AutoButtonColor = false, Parent = Holder,
		}, { Corner(4) })
		TrackBar:SetAttribute("NoFx", true)
		local Fill = Create("Frame", { Size = UDim2.fromScale(0, 1), BackgroundColor3 = Theme.Accent1, BorderSizePixel = 0, Active = false, Parent = TrackBar }, { Corner(4) })
		local Knob = Create("Frame", {
			Size = UDim2.fromOffset(16, 16), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0.5), BackgroundColor3 = Color3.new(1, 1, 1),
			BorderSizePixel = 0, Active = false, ZIndex = 3, Parent = TrackBar,
		}, { Create("UICorner", { CornerRadius = UDim.new(1, 0) }), Create("UIStroke", { Color = Theme.Accent1, Thickness = 2 }) })
		local function Paint()
			local Value = math.clamp(Get(), Min, Max)
			local Alpha = (Value - Min) / (Max - Min)
			Fill.Size = UDim2.fromScale(Alpha, 1)
			Knob.Position = UDim2.fromScale(Alpha, 0.5)
			ValueLabel.Text = Format(Value)
		end
		local Dragging = false
		local function Drag(Input)
			local Alpha = math.clamp((Input.Position.X - TrackBar.AbsolutePosition.X) / math.max(TrackBar.AbsoluteSize.X, 1), 0, 1)
			local Value = Min + Alpha * (Max - Min)
			Value = math.floor(Value / Step + 0.5) * Step
			Value = math.clamp(tonumber(string.format("%.3f", Value)), Min, Max)
			if Value ~= Get() then OnChange(Value) end
			Paint()
		end
		local function IsPointer(Input) return Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch end
		Track(TrackBar.InputBegan:Connect(function(Input) if IsPointer(Input) then Dragging = true Drag(Input) end end))
		Track(UserInputService.InputChanged:Connect(function(Input)
			if Dragging and (Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch) then Drag(Input) end
		end))
		Track(UserInputService.InputEnded:Connect(function(Input) if IsPointer(Input) then Dragging = false end end))
		Paint()
		table.insert(Refreshers, Paint)
		return { Paint = Paint }
	end

	function UI.Toggle(Card, Label, Get, OnChange)
		local Holder = Row(Card, 28)
		Create("TextLabel", {
			Size = UDim2.new(1, -60, 1, 0), BackgroundTransparency = 1, Text = Label, Font = Enum.Font.GothamMedium, TextSize = 11,
			TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = Holder,
		})
		local Switch = Create("TextButton", {
			Size = UDim2.fromOffset(42, 20), Position = UDim2.new(1, -44, 0.5, -10), BackgroundColor3 = Theme.Background, Text = "", AutoButtonColor = false, Parent = Holder,
		}, { Corner(10) })
		local Knob = Create("Frame", { Size = UDim2.fromOffset(14, 14), Position = UDim2.fromOffset(3, 3), BackgroundColor3 = Theme.SubText, Active = false, Parent = Switch }, { Corner(7) })
		local function Paint(Animate)
			local On = Get()
			local Goal, KnobGoal = On and Theme.Pine or Theme.Background, On and Color3.new(1, 1, 1) or Theme.SubText
			local KnobPos = On and UDim2.fromOffset(25, 3) or UDim2.fromOffset(3, 3)
			if Animate then
				Tween(Knob, 0.2, { Position = KnobPos, BackgroundColor3 = KnobGoal }, Enum.EasingStyle.Back)
				Tween(Switch, 0.2, { BackgroundColor3 = Goal })
			else
				Knob.Position, Knob.BackgroundColor3, Switch.BackgroundColor3 = KnobPos, KnobGoal, Goal
			end
		end
		Track(Switch.MouseButton1Click:Connect(function()
			OnChange(not Get())
			Paint(true)
		end))
		Paint(false)
		table.insert(Refreshers, function() Paint(false) end)
		return { Paint = Paint }
	end

	function UI.Button(Card, Text, OnClick, Primary, Width)
		local Button = MakeButton(Card, Text, UDim2.new(), UDim2.fromOffset(Width or 170, 32), Primary)
		Button.LayoutOrder = Ord(Card)
		Track(Button.MouseButton1Click:Connect(OnClick))
		return Button
	end

	function UI.Buttons(Card, Specs) -- a row of buttons {Text, OnClick, Primary}
		local Holder = Create("Frame", {
			Size = UDim2.new(1, 0, 0, 32), BackgroundTransparency = 1, LayoutOrder = Ord(Card), Parent = Card,
		}, { Create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }) })
		for Index, Spec in ipairs(Specs) do
			local Button = MakeButton(Holder, Spec[1], UDim2.new(), UDim2.fromOffset(Spec[4] or 150, 32), Spec[3])
			Button.LayoutOrder = Index
			Track(Button.MouseButton1Click:Connect(Spec[2]))
		end
		return Holder
	end

	local Percent = function(Value) return string.format("%d%%", math.floor(Value * 100 + 0.5)) end

	----------------------------------------------------------------
	-- LIVE PREVIEW
	----------------------------------------------------------------
	do
		local Card = UI.Card("LIVE PREVIEW", "These are real controls: they follow every setting below the moment you change it.")
		local Strip = Create("Frame", {
			Size = UDim2.new(1, 0, 0, 36), BackgroundTransparency = 1, LayoutOrder = Ord(Card), Parent = Card,
		}, { Create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }) })
		local One = MakeButton(Strip, "PRIMARY", UDim2.new(), UDim2.fromOffset(120, 34), true) One.LayoutOrder = 1
		local Two = MakeButton(Strip, "SECONDARY", UDim2.new(), UDim2.fromOffset(120, 34), false) Two.LayoutOrder = 2
		Track(One.MouseButton1Click:Connect(function() ShowToast("Preview: primary button", Theme.Accent1) end))
		Track(Two.MouseButton1Click:Connect(function() ShowToast("Preview: secondary button", Theme.Good) end))
		local Demo = false
		UI.Toggle(Card, "Sample switch (try it)", function() return Demo end, function(Value) Demo = Value end)
		UI.Buttons(Card, {
			{ "TEST NOTIFICATION", function() ShowToast("This is how notifications look", Theme.Accent1) end, false, 170 },
			{ "TEST SOUND", function() State.TestSounds() end, false, 140 },
		})
	end

	----------------------------------------------------------------
	-- 1. THEMES
	----------------------------------------------------------------
	do
		local Card = UI.Card("1 \u{B7} CUSTOM UI THEMES", "Pick a colour scheme. The whole window is recoloured instantly; Christmas also shows the festive decorations.")
		local Grid = Create("Frame", {
			Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = Ord(Card), Parent = Card,
		}, { Create("UIGridLayout", { CellSize = UDim2.new(0.333, -6, 0, 46), CellPadding = UDim2.fromOffset(6, 6), SortOrder = Enum.SortOrder.LayoutOrder }) })
		local Buttons = {}
		local function Paint()
			for Name, Button in pairs(Buttons) do
				local Stroke = Button:FindFirstChildOfClass("UIStroke")
				if Stroke then
					Stroke.Transparency = Name == A.Theme and 0.1 or 0.9
					Stroke.Thickness = Name == A.Theme and 2 or 1
				end
			end
		end
		for Index, Name in ipairs(State.ThemeOrder) do
			local Palette = State.Palettes[Name]
			local Button = Create("TextButton", {
				Name = Name, BackgroundColor3 = Palette.Card, Text = Name:upper(), Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = Palette.Text,
				TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false, LayoutOrder = Index, Parent = Grid,
			}, { Corner(10), Create("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingBottom = UDim.new(0, 12) }),
				Create("UIStroke", { Color = Palette.Accent1, Thickness = 1, Transparency = 0.9, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }) })
			Button:SetAttribute("Swatch", true) -- keeps the theme's own preview colours when the live theme changes
			for Dot, Token in ipairs({ "Accent1", "Gold", "Pine", "Ice" }) do
				local Chip = Create("Frame", {
					Size = UDim2.fromOffset(12, 12), Position = UDim2.new(0, 10 + (Dot - 1) * 16, 1, -18), BackgroundColor3 = Palette[Token], BorderSizePixel = 0, Parent = Button,
				}, { Create("UICorner", { CornerRadius = UDim.new(1, 0) }) })
				Chip:SetAttribute("Swatch", true)
			end
			Buttons[Name] = Button
			Track(Button.MouseButton1Click:Connect(function()
				A.Theme = Name
				SetSetting("Theme")
				Paint()
			end))
		end
		Paint()
		table.insert(Refreshers, Paint)
	end

	----------------------------------------------------------------
	-- 2. ACCENT COLOUR
	----------------------------------------------------------------
	do
		local Card = UI.Card("2 \u{B7} ACCENT COLOR", "Override the theme's accent with any colour. Buttons, highlights, gradients and indicators all follow it.")
		local Holder = Row(Card, 112)
		local Swatch = Create("Frame", { Size = UDim2.fromOffset(54, 30), Position = UDim2.fromOffset(250, 0), BackgroundColor3 = Theme.Accent1, BorderSizePixel = 0, Parent = Holder }, { Corner(8) })
		Swatch:SetAttribute("Swatch", true)
		local Hex = Create("TextLabel", {
			Size = UDim2.fromOffset(80, 20), Position = UDim2.fromOffset(250, 36), BackgroundTransparency = 1, Text = "", Font = Enum.Font.Code, TextSize = 11,
			TextColor3 = Theme.SubText, TextXAlignment = Enum.TextXAlignment.Left, Parent = Holder,
		})
		local function ShowSwatch(Color)
			Swatch.BackgroundColor3 = Color
			Hex.Text = string.format("#%02X%02X%02X", math.floor(Color.R * 255 + 0.5), math.floor(Color.G * 255 + 0.5), math.floor(Color.B * 255 + 0.5))
		end
		local Picker
		local PendingAccent = 0
		Picker = State.BuildColorPicker(Holder, UDim2.fromOffset(0, 0), Theme.Accent1, function(Color)
			A.Accent = { math.floor(Color.R * 255 + 0.5), math.floor(Color.G * 255 + 0.5), math.floor(Color.B * 255 + 0.5) }
			ShowSwatch(Color)
			PendingAccent += 1
			local Mine = PendingAccent
			task.delay(0.12, function() -- wait for the drag to pause: recolouring walks the whole window
				if Mine == PendingAccent then SetSetting("Accent") end
			end)
		end)
		ShowSwatch(Theme.Accent1)
		UI.Buttons(Card, { { "USE THEME ACCENT", function()
			A.Accent = nil
			SetSetting("Accent")
			Picker.Set(Theme.Accent1)
			ShowSwatch(Theme.Accent1)
		end, false, 170 } })
		table.insert(Refreshers, function()
			Picker.Set(Theme.Accent1)
			ShowSwatch(Theme.Accent1)
		end)
	end

	----------------------------------------------------------------
	-- 3. ANIMATED BACKGROUND
	----------------------------------------------------------------
	do
		local Card = UI.Card("3 \u{B7} ANIMATED BACKGROUNDS", "A subtle moving layer behind the pages. Aurora drifts gradients, Particles floats dots, Pulse breathes a soft glow.")
		UI.Segmented(Card, "Style", { "Off", "Aurora", "Particles", "Pulse" }, function() return A.Background.Style end, function(Value)
			A.Background.Style = Value
			SetSetting("Background")
		end)
		UI.Slider(Card, "Animation speed", 0.2, 3, 0.1, function() return A.Background.Speed end, function(V) return string.format("%.1fx", V) end, function(Value)
			A.Background.Speed = Value
			State.AppearanceSave()
		end)
	end

	----------------------------------------------------------------
	-- 4. CURSOR
	----------------------------------------------------------------
	do
		local Card = UI.Card("4 \u{B7} CUSTOM CURSOR", "Replaces the mouse pointer while it is over the window. Mouse only: touch devices have no cursor to replace.")
		UI.Toggle(Card, "Enable custom cursor", function() return A.Cursor.On end, function(Value)
			A.Cursor.On = Value
			SetSetting("Cursor")
		end)
		UI.Segmented(Card, "Shape", { "Dot", "Ring", "Cross", "Diamond" }, function() return A.Cursor.Style end, function(Value)
			A.Cursor.Style = Value
			SetSetting("Cursor")
		end)
		UI.Slider(Card, "Size", 8, 40, 1, function() return A.Cursor.Size end, function(V) return V .. " px" end, function(Value)
			A.Cursor.Size = Value
			SetSetting("Cursor")
		end)
		UI.Toggle(Card, "Use accent colour (off = white)", function() return A.Cursor.UseAccent end, function(Value)
			A.Cursor.UseAccent = Value
			SetSetting("Cursor")
		end)
	end

	----------------------------------------------------------------
	-- 5. BUTTON ANIMATION STYLES
	----------------------------------------------------------------
	do
		local Card = UI.Card("5 \u{B7} BUTTON ANIMATION STYLES", "How buttons react to hover and click. Press shrinks on click, Pop also grows on hover, Glow lights an accent outline. Duration scales every interface animation.")
		UI.Segmented(Card, "Hover / click effect", { "Off", "Press", "Pop", "Glow" }, function() return A.Buttons.Style end, function(Value)
			A.Buttons.Style = Value
			SetSetting("Buttons")
		end)
		UI.Slider(Card, "Animation duration", 0.25, 3, 0.05, function() return A.Buttons.Speed end, function(V) return string.format("%.2fx", V) end, function(Value)
			A.Buttons.Speed = Value
			SetSetting("Buttons")
		end)
	end

	----------------------------------------------------------------
	-- 6. BLUR
	----------------------------------------------------------------
	do
		local Card = UI.Card("6 \u{B7} GUI BLUR EFFECT", "Blurs the game behind the window while it is open. Removed automatically when the window is hidden.")
		UI.Toggle(Card, "Enable background blur", function() return A.Blur.On end, function(Value)
			A.Blur.On = Value
			SetSetting("Blur")
		end)
		UI.Slider(Card, "Blur strength", 2, 30, 1, function() return A.Blur.Size end, function(V) return tostring(V) end, function(Value)
			A.Blur.Size = Value
			SetSetting("Blur")
		end)
	end

	----------------------------------------------------------------
	-- 7. UI SCALE and 8. CORNERS
	----------------------------------------------------------------
	do
		local Card = UI.Card("7 \u{B7} CUSTOM UI SCALING", "Resize the whole interface. It can shrink freely but never grows larger than your screen allows.")
		UI.Slider(Card, "Interface size", 0.6, 1.5, 0.05, function() return A.Scale end, Percent, function(Value)
			A.Scale = Value
			SetSetting("Scale")
		end)
	end
	do
		local Card = UI.Card("8 \u{B7} ROUNDED CORNER SETTINGS", "Change how round every button, card and panel is, from sharp squares to extra soft.")
		UI.Slider(Card, "Corner roundness", 0, 2, 0.1, function() return A.Corner end, Percent, function(Value)
			A.Corner = Value
			SetSetting("Corner")
		end)
	end

	----------------------------------------------------------------
	-- 9. NOTIFICATIONS
	----------------------------------------------------------------
	do
		local Card = UI.Card("9 \u{B7} NOTIFICATION CUSTOMIZER", "Controls the pop-up messages: how long they stay, where they slide in from, and how they look.")
		UI.Slider(Card, "Display time", 0.4, 3, 0.1, function() return A.Notify.Duration end, function(V) return string.format("%.1fx", V) end, function(Value)
			A.Notify.Duration = Value
			SetSetting("Notify")
		end)
		UI.Segmented(Card, "Position", { { "Bottom", "Bottom" }, { "Top", "Top" } }, function() return A.Notify.Position end, function(Value)
			A.Notify.Position = Value
			SetSetting("Notify")
		end)
		UI.Segmented(Card, "Style", { "Solid", "Accent", "Minimal" }, function() return A.Notify.Style end, function(Value)
			A.Notify.Style = Value
			SetSetting("Notify")
		end)
		UI.Buttons(Card, { { "SHOW TEST NOTIFICATION", function() ShowToast("Notification preview: " .. A.Notify.Style .. ", " .. A.Notify.Position, Theme.Good) end, true, 200 } })
	end

	----------------------------------------------------------------
	-- 10. SOUNDS
	----------------------------------------------------------------
	do
		local Card = UI.Card("10 \u{B7} SOUND EFFECTS SETTINGS", "Interface sounds for clicks, switches and notifications. Off by default. Classic and Soft use built-in Roblox sounds; Custom takes your own sound IDs.")
		UI.Toggle(Card, "Enable interface sounds", function() return A.Sound.On end, function(Value)
			A.Sound.On = Value
			State.AppearanceSave()
		end)
		UI.Toggle(Card, "Hover sounds", function() return A.Sound.Hover end, function(Value)
			A.Sound.Hover = Value
			State.AppearanceSave()
		end)
		local CustomBox
		UI.Segmented(Card, "Sound pack", { "Classic", "Soft", "Custom" }, function() return A.Sound.Pack end, function(Value)
			A.Sound.Pack = Value
			if CustomBox then CustomBox.Visible = Value == "Custom" end
			State.AppearanceSave()
		end)
		UI.Slider(Card, "Volume", 0, 1, 0.05, function() return A.Sound.Volume end, Percent, function(Value)
			A.Sound.Volume = Value
			State.AppearanceSave()
		end)
		CustomBox = Create("Frame", {
			Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Visible = A.Sound.Pack == "Custom", LayoutOrder = Ord(Card), Parent = Card,
		}, { Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6) }) })
		local Boxes = {}
		for Index, Kind in ipairs({ "Click", "Hover", "Toggle", "Notify" }) do
			local Box = Input(CustomBox, Kind .. " sound ID (number or rbxassetid://...)", UDim2.new(), UDim2.new(1, 0, 0, 30))
			Box.LayoutOrder = Index
			Box.Text = A.Sound.Custom[Kind]
			Boxes[Kind] = Box
			Track(Box.FocusLost:Connect(function()
				A.Sound.Custom[Kind] = Box.Text
				State.AppearanceSave()
			end))
		end
		table.insert(Refreshers, function()
			CustomBox.Visible = A.Sound.Pack == "Custom"
			for Kind, Box in pairs(Boxes) do Box.Text = A.Sound.Custom[Kind] end
		end)
		UI.Buttons(Card, { { "TEST SOUND", function() State.TestSounds() end, false, 140 } })
	end

	----------------------------------------------------------------
	-- 11. SIDEBAR
	----------------------------------------------------------------
	do
		local Card = UI.Card("11 \u{B7} SIDEBAR CUSTOMIZATION", "Change how navigation looks and behaves: label style, active-tab indicator, row size, headers, opacity and page transition.")
		local function Set(Key, Value)
			A.Sidebar[Key] = Value
			SetSetting("Sidebar")
		end
		UI.Segmented(Card, "Labels", { { "Full", "Icon + text" }, { "Text", "Text only" }, { "Icons", "Icons only" } }, function() return A.Sidebar.Labels end, function(V) Set("Labels", V) end)
		UI.Segmented(Card, "Active tab indicator", { { "Both", "Pill + bar" }, "Pill", "Bar", { "None", "Text only" } }, function() return A.Sidebar.Indicator end, function(V) Set("Indicator", V) end)
		UI.Segmented(Card, "Row size", { "Compact", "Normal", "Large" }, function() return A.Sidebar.Size end, function(V) Set("Size", V) end)
		UI.Segmented(Card, "Page transition", { "Slide", "Drop", "None" }, function() return A.Sidebar.Transition end, function(V) Set("Transition", V) end)
		UI.Slider(Card, "Sidebar transparency", 0, 0.9, 0.05, function() return A.Sidebar.Opacity end, Percent, function(V) Set("Opacity", V) end)
		UI.Toggle(Card, "Show group headers (AVATAR / BUILD / SYSTEM)", function() return A.Sidebar.Groups end, function(V) Set("Groups", V) end)
		UI.Toggle(Card, "Reopen on the last tab I used", function() return A.Sidebar.Remember end, function(V)
			A.Sidebar.Remember = V
			if V then A.Sidebar.LastTab = CurrentTab end
			State.AppearanceSave()
		end)
	end

	----------------------------------------------------------------
	-- 12. PROFILES
	----------------------------------------------------------------
	do
		local Card = UI.Card("12 \u{B7} PROFILE PRESETS", "Save everything above as a named profile and switch between looks in one tap. Built-in profiles can't be deleted.")
		local NameBox = Input(Card, "New profile name...", UDim2.new(), UDim2.new(1, 0, 0, 32))
		NameBox.LayoutOrder = Ord(Card)
		local Saved = State.AppearanceProfiles.LoadSaved()
		local ListHolder = Create("Frame", {
			Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = Ord(Card), Parent = Card,
		}, { Create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6) }) })
		local Armed = {}
		local Rebuild
		local function ProfileRow(Item, Order, Builtin)
			local Line = Create("Frame", { Size = UDim2.new(1, 0, 0, 32), BackgroundColor3 = Theme.CardHover, BackgroundTransparency = 0.4, BorderSizePixel = 0, LayoutOrder = Order, Parent = ListHolder }, { Corner(8) })
			Create("TextLabel", {
				Size = UDim2.new(1, -170, 1, 0), Position = UDim2.fromOffset(10, 0), BackgroundTransparency = 1, Text = Item.Name .. (Builtin and "  \u{B7}  built-in" or ""),
				Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = Line,
			})
			local Load = MakeButton(Line, "LOAD", UDim2.new(1, -160, 0.5, -12), UDim2.fromOffset(70, 24), true)
			Track(Load.MouseButton1Click:Connect(function()
				State.AppearanceLoad(Item.Data)
				ShowToast("Loaded profile: " .. Item.Name, Theme.Good)
			end))
			if not Builtin then
				local Delete = MakeButton(Line, "DELETE", UDim2.new(1, -82, 0.5, -12), UDim2.fromOffset(72, 24), false)
				Track(Delete.MouseButton1Click:Connect(function()
					if Armed[Item] and os.clock() - Armed[Item] < 4 then
						for Index, Candidate in ipairs(Saved) do
							if Candidate == Item then table.remove(Saved, Index) break end
						end
						State.AppearanceProfiles.WriteSaved(Saved)
						Rebuild()
						ShowToast("Deleted profile: " .. Item.Name, Theme.Accent1)
					else
						Armed[Item] = os.clock()
						Delete.Text = "SURE?"
						task.delay(4, function() if Delete.Parent then Delete.Text = "DELETE" end end)
					end
				end))
			end
		end
		function Rebuild()
			for _, Child in ipairs(ListHolder:GetChildren()) do
				if Child:IsA("Frame") then Child:Destroy() end
			end
			local Order = 0
			for _, Item in ipairs(State.AppearanceProfiles.Builtin) do Order += 1 ProfileRow(Item, Order, true) end
			for _, Item in ipairs(Saved) do Order += 1 ProfileRow(Item, Order, false) end
		end
		Rebuild()
		UI.Buttons(Card, { { "SAVE CURRENT AS PROFILE", function()
			local Name = (NameBox.Text:gsub("[^%w _%-]", "")):match("^%s*(.-)%s*$"):sub(1, 24)
			if Name == "" then ShowToast("Type a profile name first", Theme.Warn) return end
			for Index, Existing in ipairs(Saved) do
				if Existing.Name:lower() == Name:lower() then table.remove(Saved, Index) break end
			end
			table.insert(Saved, { Name = Name, Data = State.AppearanceProfiles.Snapshot() })
			if #Saved > 20 then table.remove(Saved, 1) end
			local Wrote = State.AppearanceProfiles.WriteSaved(Saved)
			NameBox.Text = ""
			Rebuild()
			ShowToast(Wrote and ("Saved profile: " .. Name) or ("Saved for this session only: " .. Name), Wrote and Theme.Good or Theme.Warn)
		end, true, 220 } })

		-- V7: share a look as plain text. Import only accepts known keys with matching types (see Merge).
		local CodeBox = Create("TextBox", {
			Size = UDim2.new(1, 0, 0, 64), BackgroundColor3 = Theme.Card, BorderSizePixel = 0, ClearTextOnFocus = false, MultiLine = true, TextWrapped = true,
			Text = "", PlaceholderText = "Share code appears here. Paste a code here, then press IMPORT CODE.", PlaceholderColor3 = Theme.Muted,
			Font = Enum.Font.Code, TextSize = 10, TextColor3 = Theme.SubText, TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top, LayoutOrder = Ord(Card), Parent = Card,
		}, { Corner(8), Create("UIPadding", { PaddingTop = UDim.new(0, 5), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }) })
		UI.Buttons(Card, {
			{ "EXPORT SHARE CODE", function()
				local Ok, Text = pcall(function() return HttpService:JSONEncode(State.AppearanceProfiles.Snapshot()) end)
				if not Ok then ShowToast("Could not build a share code", Theme.Bad) return end
				CodeBox.Text = "FROSTED-LOOK-V7 " .. Text
				local Env = (getgenv and getgenv()) or _G
				local Clip = Env.setclipboard or Env.toclipboard
				if type(Clip) == "function" and pcall(Clip, CodeBox.Text) then
					ShowToast("Share code copied", Theme.Good)
				else
					ShowToast("Share code is in the box: select it and copy by hand", Theme.Warn)
				end
			end, true, 180 },
			{ "IMPORT CODE", function()
				local Raw = CodeBox.Text:match("^%s*FROSTED%-LOOK%-V%d+%s+(.+)$")
				if not Raw then ShowToast("That is not a Frosted share code", Theme.Warn) return end
				local Ok, Data = pcall(function() return HttpService:JSONDecode(Raw) end)
				if not Ok or type(Data) ~= "table" then ShowToast("The share code is damaged", Theme.Bad) return end
				State.AppearanceLoad(Data)
				ShowToast("Look imported and applied", Theme.Good)
			end, false, 150 },
		})
	end

	----------------------------------------------------------------
	-- 13. INTERFACE KEY (the key that shows / hides the window)
	----------------------------------------------------------------
	do
		local Card = UI.Card("13 \u{B7} INTERFACE KEY", "Choose the key that shows and hides Frosted. Press ESC while listening to cancel. Typing in a text box never triggers it.")
		local KeyButton
		local Listening, Connection = false, nil
		local function Paint()
			if Listening then KeyButton.Text = "PRESS ANY KEY..." else KeyButton.Text = "KEY: " .. tostring(A.ToggleKey):upper() .. "   (click to change)" end
		end
		local function Stop()
			Listening = false
			State.RebindingKey = false
			if Connection then Connection:Disconnect() Connection = nil end
			Paint()
		end
		KeyButton = UI.Button(Card, "", function()
			if Listening then Stop() return end
			Listening = true
			State.RebindingKey = true
			Paint()
			Connection = UserInputService.InputBegan:Connect(function(Input)
				if Input.UserInputType ~= Enum.UserInputType.Keyboard then return end
				if Input.KeyCode == Enum.KeyCode.Escape then Stop() return end
				if Input.KeyCode == Enum.KeyCode.Unknown then return end
				A.ToggleKey = Input.KeyCode.Name
				Apply.ToggleKey()
				State.AppearanceSave()
				ShowToast("Interface key set to " .. Input.KeyCode.Name, Theme.Good)
				task.defer(Stop) -- after this input has been handled, so the new key does not also toggle the window
			end)
		end, true, 260)
		UI.Button(Card, "RESET KEY TO RIGHTSHIFT", function()
			Stop()
			A.ToggleKey = "RightShift"
			Apply.ToggleKey()
			State.AppearanceSave()
			Paint()
			ShowToast("Interface key reset", Theme.Good)
		end, false, 220)
		table.insert(Refreshers, Paint)
		Paint()
		Track(Gui.Destroying:Connect(Stop))
	end

	----------------------------------------------------------------
	-- Pinned buttons
	----------------------------------------------------------------
	State.AppearanceRefreshUI = function()
		for _, Paint in ipairs(Refreshers) do pcall(Paint) end
	end
	Track(ApplyBar.MouseButton1Click:Connect(function()
		State.AppearanceApply.All()
		local Wrote = State.AppearanceSaveNow()
		ShowToast(Wrote and "Appearance applied and saved" or "Applied (this executor cannot save files)", Wrote and Theme.Good or Theme.Warn)
	end))
	local ResetArmed = 0
	Track(ResetBar.MouseButton1Click:Connect(function()
		if os.clock() - ResetArmed < 4 then
			ResetArmed = 0
			ResetBar.Text = "RESET ALL"
			State.AppearanceLoad({})
			ShowToast("Appearance reset to defaults", Theme.Accent1)
		else
			ResetArmed = os.clock()
			ResetBar.Text = "TAP AGAIN"
			task.delay(4, function() if ResetBar.Parent then ResetBar.Text = "RESET ALL" end end)
		end
	end))
end

-- OWNER WHITELIST + JUMPSCARE: only the listed usernames may open the Owner tab. Anyone else is
-- bounced back to Home and gets a jumpscare. (Soft lock: it is a client-side name check, so anyone
-- who can edit the script can remove it.)
do
	local Whitelist = { [11312433717] = true, [11312180750] = true }
	-- Check the actual Roblox account UserId, not a display name or username string.
	State.OwnerWhitelisted = Whitelist[tonumber(LocalPlayer.UserId)] == true

	-- Optional executor HWID capture. This only saves the identifier locally; it is NOT
	-- treated as authorization until the owner explicitly pins an inspected HWID.
	local OwnerHWIDFile = "FrostedOwnerHWID.txt"
	local function ReadExecutorHWID()
		local Getter = gethwid
		if type(Getter) ~= "function" then Getter = get_hwid end
		if type(Getter) ~= "function" then return nil end
		local Ok, Value = pcall(Getter)
		if Ok and type(Value) == "string" and Value ~= "" then return Value end
		return nil
	end
	local CurrentOwnerHWID = ReadExecutorHWID()
	if CurrentOwnerHWID then
		if type(writefile) == "function" then
			pcall(function()
				if type(isfile) ~= "function" or not isfile(OwnerHWIDFile) then
					writefile(OwnerHWIDFile, CurrentOwnerHWID)
				end
			end)
		end
		print("[Frosted NPC Avatar Changer] Executor HWID detected and saved locally to " .. OwnerHWIDFile)
	else
		warn("[Frosted NPC Avatar Changer] This executor does not expose gethwid/get_hwid; HWID capture skipped.")
	end
	local ScareSoundId = "" -- optional Roblox audio asset ID fallback
	local ScareSoundFile = "FrostedL4DScream.mp3" -- place the uploaded MP3 in the executor workspace
	local ScareFile = "FrostedJumpscare.png"
	local ScareB64 = (
		"iVBORw0KGgoAAAANSUhEUgAAAKAAAACgCAMAAAC8EZcfAAABgFBMVEUgWaVi1eYxndxhm6parNNMVFgqYtKg3Oxjp6vJ5O0UGRsmT14aNVWOqa13eXqm6u9l" ..
		"jp1rkZ2bq7Elap8njqsA//94+fogcHoICAhMb5uduMoMDAyb2OYRERMaN59ldKDr8vMAAP9usOVutNOY2ung8PUvbIoknacnqPI5yOQeW3eQqrOmsOR/f//w" ..
		"/PxRd4eFprQaVHMXbpggl8ZWfI2Nuc0BfO5jgH5ltttjzN1tyeIAN3olkc9EeOMkiaZqAABWa3SJtccAP584QD0vorgA/wBAQj5PcnxbyLb/f////wDh0qUA" ..
		"AAAICAkVFRVvh5AseJAzhpVRiJFvl5lPlZlxmKdneoUUaI5VaXHR+/2Lpa9TeohwpKwtaHRPl6WFmpr+/v4xh6kmJyZkdXuu9v0ZdZMRV3ar6fQWNYuW5vHs" ..
		"/f5TdnsoaYyR2OuGm6c1la4wR08ydHurx9QzNjYLSW4ZZnmWt8iw19kWeKsOWYmOyNOR19k4k5svWWorZtFuxtHdjXgpAAAAgHRSTlP8/P31+/7/9Q766vz/" ..
		"+QQRoGAWEPoBAwla+/qdnSP+EiQBDqJlXpYOFP5YnA8Cp1dVqWGYr1QL/2hTngVW/2YCZI8Q/6IB/4EOAgERAP7+/v7+/v7+/v7+/v7+/v7+/v4C/v7+/f7+" ..
		"/v/+/f7+/v7+/v7+/v7+/v7+/v7+/v7//X1bjO4AABd1SURBVHjazZyJX9rouscTEopsCtYuWls7tZ1Op51Oz5yZM8s59yx3XyIJWSCGJGwCIshaUbEM//r9" ..
		"PW8Ctj3nc68IyrwzbbWLfPt79icv5aRFnWQS361Iiz7cYr7MTjIhbCaSi+dbDOCqtCIkVDnx/Q0gcgvhSwiC9K0sJWVhBZ/95gBXAKe9fi0nZVl4JhV+e4D3" ..
		"pO8Tf03k5XhyNZGUHvzWAAsFmDhZSMhy/nUy8e2iA5mb3wGBtKPKMHBSMOSPfbBQKCwfsCA9fYocqKo7T+V1KSckLxW8x355yYD3pWTv6IW0srOZTMhC4vvV" ..
		"lfvffDFBLzwtzE/IzanfmiwPamuw9H98LycSf2Q/u8a0K+zEw+Gnc1uZmwMO31bX4XfG/0h/+NPubnF3e/eXn/70FRRcuy+tS0lNPt2W1panYIGZ+AdR+PKn" ..
		"7VDtgA+ItaOj/YNj/qc/ELq0bhlycu6g5q4NV6AwwMt/tRuq7R/VxAAOf0Rnv7b7lSQ9k37YXUBW5K6b+14fvS0UVqS7u8NQOBwOBbzjER4d1X75Z2bcZUXx" ..
		"qpQ0rPAL5Bcx1OudhiZ8gUDoaB8HiKFn0trKqrQ0wHe2bLyTEoPeVq/XC4lTwMDxvneOaj9JhXvLS9Qrr4XE48TAig8AKN65BBRr+5Oz7SWcZUXxf0nfWzjx" ..
		"wdbgDs6ETxSngPu/zJ1k5gDckRK2ZgAwPhDv+McjDF0SPp+fkLs237eyrBkgtLa4X3/9dYooBiYSHuD/n6U3ywFclR7kZJ9QIMApo0gSEhud/YNnhfvLAVz9" ..
		"PucT2hznE3qM/3RHPDioeYAH+3PXuusBPoCBcz6hAEDuzseEYqhWqx34Z026v5Q8+L2cazBCY5NjhDg+IiSsscMA55XwWoAr0goJmGMicv6ZIJIfhmqTQxIW" ..
		"bh0QKUZWCa+Rk3Pcx4Qe4q+hUKjO+Or1g+fzBfI1TSzIqk/YPOQ+RQQjJDzGqdOBje/fNuCqtKLSYTbmDg8PPyOEGzJAH3E+G3PXiuGkoU4Qo4fsfCbi1sUl" ..
		"4dpcNuauFSMJQ54QcoeHnyD66Xo4HDLCEDnh2hIAVf/kDqfnyZNLRAIEYf14+zm/PVfbfz0fFGz77wEnhMwJCRCOCO1WEveXAHh61PMANw8P/5GGv4oDcXwc" ..
		"Qhl5tp689SiW1gR5ELY/BowdPvERGeMdDj3DcPvZkvrB1fU4huFB/BLwSSyGIGFFjxBZUzPelbwMePu1eFV6Exdk2Yr7gE8On3BUlln52wTmEwCOxdVvVgpL" ..
		"3M28s41EkgE+4QTD0GSv+KmaYaN/eCKKK3NKN99cjHnyXRLDp7755HDT9vg8QDRgtihyInUxa29fSMvbzbCEmGxyAvgMTZP92iejhbUHw9B2YXVFPj16UVhf" ..
		"FuDOyj3prvStQXwG41OpeVCZguIxeoR1I2M9R+uzxPXbvZ0122YKqh8DgvA4hF9+bRvhF3PuWecCvP9MoqLyEWBuAoiOcPt5IaltHb2Qlgb4DVL2c5EBupcK" ..
		"6p6JRf7gIBSSM9a2tL4kwIK0tl3jRcbn6lMFdaagiNmufnAwMNSd+R7tzLNh3a7Xa0gokHAKCAVdg/Du3OEPaGraXllWmlkB3/FxLUTlbVNgZ5MVkk2OppI7" ..
		"gWM21oWWMxezwY41zMfcPzi0A+G9sTi0upzNArX9Yp06ep7jzj2sQ9Yx0Gd3RL7O8OrHP827nLkuIAYnQ/RmDh6VjTs/Pye08yYaLZ+uVj8e7kr3luWDq1LC" ..
		"dsUhEGukFKYPNsl5+4QawY1FISkVvlgWYGH12a7tUswOqLf3FwlwSpCNRRbaws4CGpq5KskPaBS8FK0KLg794M8qhmoZQmFlmStgCfGZMASvFgssDU46Lllo" ..
		"WcYAgNJSAaWVlYScsA3V8I8sZzKZXAatdatF6+ulAyJO5KQHiAkgGIllMkHTzGQ8wMFg+QpKSY0eyDH1jNjenvkbA1yV1oV31tS8neCnCm4lCs+kpQIWCuuJ" ..
		"davlA8rMBYPmxAcHodfoGG/9efG9y1dcK0g78fBngLmMD7jV29qip3nSnIizAT4jm91bu3/fe9Gnr3ufAeYoiA0DfIPewArvv3hakG6to6YGX/rP+177VFhf" ..
		"e/E23OqFpj44AczI9PBkgNMLhWv7+2+f3soC895LBORffv6F5+sYNn4G5evwUVwOhSeAgmdhT0ELCobC+6Fejx7NzjU2cVdMyeRzP/PsHBztH+yHX8u9I6sc" ..
		"Dw8Mz8ZmxmAamjFZMCxSLxzqDXphAL6Yp2nlrpZPpJWfRA+PDx0cHe0f7RvvW0ctM+87oWB0IjE6kVREbm1hpgNcfECAIJzHyFcBvCeRaX26A7zi/sHBsBnb" ..
		"DEMw67Tn2zjonXJrq3ca3kKloyfJHuDbwo0Crkpf6+OLeih0wJ6k41uI54UsF9uKZzINubc1qcUCdQmtra2B1bIGcEMCrLH7AXNIeBUFX3bVcgOtlHDBnqZj" ..
		"0OD5jUo2tmnIGdM0eoNWy8ND/kPNa8malQEmAZ4yBY/eSteuev8/4BfSy7SqaWq6i45Kt4endZi6XalwsRiColE2BWQ8xHKr5edq8FmHm3QVpBfyLlgcsfVC" ..
		"YQ1nvTDjRYarAN5Np3VN03VNVhuNXEMRRDHLZTGC5InHNAUY1ZJJTTpl8DUPDxHF+/4FkKNw76n0l48S6v015PqFAd6DgiA0DC2vaZosK11XEJocCGMZuZwp" ..
		"N0yzFbYymXLZB5QtAyPeZtgLEODFh+NdqL79dvv5c6C99L/uF4tTUCFAq5XP0xowrTiOopwT4GY+wwDl+CkJSB+im5Gt5nn2nBvEWTLsxa2hlz4nNwVor4Rc" ..
		"v0gTK+liWidAEOpq2hkpaUh4GJUzsHGjAR17PWqzmJHLGbmZPTs73+zJltVqQT7+1SskqAkfABnwL0+vNPFdDdCT0APU044Dm2NO35SDBAU/LMs9i0KkHCTE" ..
		"zWylcpbltvBTVq0+ZvkTOerITwDeueB3pWcLSjMFLg1CVwNg3tbdD10Hn3NPopSbNRIOnmiEW14Mk4rZs0ol+37TsscXXnb3wmX/gJ+e49PxxpUekV2p1HFp" ..
		"EOlkYsvWP6SdKkkazZSDQdnLLWU50zrNyxTVcrljNrPgi+a6ip52hWEIo71HONWvXr8YjhOLBASfQdd4BPApJwBUkBvLsaCWb+XJtOCyesjTppnPB4O594gg" ..
		"M+c4TrfbaCDH65otCOMLDPZk3GP+Yjgc8uLiAKN4CR2ILUsDYBqAFfJKy+yYFNhECBl7lolSTIDlUSzWQWZHtCsqrdcbPza63a7akFVhzNdq/PD0dKGAG3gN" ..
		"ANnxlv7hI0ANLLKWybNmVTblQWSv38jn4ZpmLGZ6gGmM8RodfAn8pq47HkO909PTi0UCcvRCsFM+ToCVk2olC0K9UYa/aRm5pZEblk2rvBdREUrBfzejUS2N" ..
		"aFfSH3Sig/fq9IFKziyOT8Mg5AM7V6nPVwUEDwDzZOFK9X02yyTsmGYHxRiRwsI3Y+1FdM2ingt2ha+epD1ACv94HCkKfI4i8hdhUnCRgJzCQUPDigsf0hsM" ..
		"MEvIjRhYUOG8/JIx452YRo1hw2IsBKhPAC3Pf5UuAHlm4sDdBQNSx4AXRgZ5f84AVQ1iyXKjnPFSoCmXR7YWDZoWpXMCJBMbNgPMGy74PAX5C1h4oYAwscIV" ..
		"VaQaH/A8W0kDEGppZbZLYAo25Ibe7QTloEN8FQAyJ4R5UYOImQEGRHGxgA+kL5UmCFGPbVvQK1lmYgKUIaE8ASw3GiZaCQeq9gkGv++EPBWEgmDlqYiDT3G6" ..
		"7QADfLVYwGaWAkUzdDfNAKsVElBrBOUGaxPKZQZopNUOoJmAlWq1UvHCJA9AimAcx2kH4IShRQPS10Y9NqANC5JqlrmkhlbGLDMnRGtT1uy0Hg0G4zpYLgH1" ..
		"fL6l6YbOCAEojscXyDLFu1e5Bn41QOaEaLpUw3XddPW9QiZmMaMyBT1AlGRbdzrBPIthmJjyZfoDJLQgveoSttIFIDkhH4CCf1gI4N0pYFq1ddj4pFpEFNOg" ..
		"gvqgQT/mhNRdZ+xmB9VO0xAMJwgm5qptXcDM4iILqExBdyxCwQsC/GahgMVi0QWgzhRsorRQ0lEzBOjph4+sTtBUzWgnihk+CsBzzwnzrIikVV1tOiN3zBMg" ..
		"v2gF0+SC5IMKfLCiUG3Fq6qZBptDWNOFH4JRtROJoFcAIwGSKxjwQfxBCmMVCmLmgoQAfLloQJVmu7RCUYyXhYJ4xRx8kKoddf+UsTtOOupQ86Oq0ffVM99X" ..
		"87arezGCUuIGAqh2aBZWFmbiRJpFiGsILFFTFCs6cOFTOURxo1z2gyRjRRVl1DBH0SgErAKw4lVjPwniNJ0i3QanXvvlVZ7zXC2KVa+bEeKop5XKOXN+VFkd" ..
		"L0gNPx2WB4PyiOKgoTZUJXvuA7qabbuMjwzRrE4B/3yVfutKgL8DTVp1baoHaBYIMMvaALQskDDjZWpyRrlJNRrawhUAWMyyLshwmYAcarrSHBXZhXr44HfS" ..
		"y4UArkjfIkWwXiGvfZgAKjAdci8AMSYFfROXW01vGoAPwlerbeLDn3OZfVkumAAejxcJiBd107qQt4wpoJ+oESZo9IOTRNNifsYAEe0EiOiwNczVxNakbyOO" ..
		"3pMwvlgk4NekiqtrcWvasGazE0Cl00ntmTTBw8QGC3d4J45SPdnIKvhz5IFFmLdJB202KTi+EAN/kr5aEOB3Xh3WLDZ1ot/CXI5GRfMICbBD/RYtQfx0pLN8" ..
		"WW0zX7Vtv1EgwG7DB+QXBohEw6U/tFFRaaprp9MAZEOJ6uUPAiwFafSUM6NJumT5EoBVeKFmu36OUXwFRXG4QMAH0ndnwEEQ01gBG6PXqngNKyMcxfYAiKYG" ..
		"g/tngEU/H2l6cUo4UkQKYgD+fmGV5Gvu7OyMK8oaNcY0uFcClWK7zWqs7pr9PZxUKdLvBEcsyTDA7CeAMDLnRzEBjk8Z4KIU/DqKKeQsgG6BDchOVWm3i8UN" ..
		"UaBVg6owQHb6UY+PVUQABipeKbHJV/1KwgD5RQKuS0nZHHUwiZxtFDfOlOzJqAkVq9X0uBY+HQuumfLwUnsxR2fZEhm8wgDPsmfpD4IWRxfkG7lZJR8kwFeL" ..
		"AqQbKAbtywFZzaIcnAUCxWpDdaKxUat3fMyPiTBFlB3F1dkalvrV7HsCrFD85+Oa3ywAsBmgwXOBgJRpEgJ7FpJDG4Au6v17dE20Ux9FYqOcoPZT/gmiO9Xp" ..
		"uijrqBngBhpC9Fu2QambNQs01hEgv0BAMvQ7BqnJjWAnNlLRbploCtTuKJqOpmDdVCSVijTGY1GIs3xOgO8DGwxQRxEnQOqo1a4qEODpmP/XBVUSnG92vCec" ..
		"yQQYW7JpuAo524+m2VCjukPWJROnGuLFcT0crvG80C5iaOID2bQ/lLCxGF0itHcEfoy5U/zz4gCJbpX1Rm8AKWcSG8i/stbKo4sxNT9IYOKR2uk4ppnLUf/Y" ..
		"PgvwogfYamk0lKCPJb6cQKsFofjVghrWj4RcZ0qurz9gBUKmrYtleYBQkABHTpROBz8qGIA3smwmaYEQ45ZLHTVKSZsPhS00NQtbfXws5MrOqiR9TWsXtvmj" ..
		"ZyeXgI7uqLp/nOrJyQYBssxjaZrtx7FT3eAv7HYgEL2pSxUPvvld9STaTbO9FSby8iQPpkwNEwC6LzMadaIOAHmXpMbvyucNL1c7VIxFVwycNRM3BPiF9ADj" ..
		"xkm3q9JTOVtwgykvTe8BkC2y8l4tOTnhxzRB56B03LJd1vcD0EnDvFxzEPriZgD/KH0NPtqPUx+t6d1SitkXkKa/DPR2WU6XF86pjJ9xCt2+TXvrLadaFAPZ" ..
		"3DD0w+rqjQBiRvEAf5QxKKmNDsswDPBfcqyBQC0hBQEo0nAHyI1AYAOolUrTaTbRD3JCKPTDla4Hc9ez8Aks3MCw2XByTmnPT4N7exGHNkVU6xigsuHKZjDa" ..
		"iUbfo0iescOh4+ccKxR6c7W3OnHXsfB5FoANjMO5huJ0UpeApRHmETK82qA1kVJsGoJA90HM4AiYUVp9nr+vbg5C2+tXfCsWdx0Ln4NPUX/EpNntOn2/k2Hf" ..
		"Rxu5H8FHP39ykm63haFtyzKDBOYmMDuxWK4Xen7lN+pcxwf9EKa34ECmyN7eFDEVVel+I5qFLm2oN9r1g7qmoT57dxrYvYFMZgvut37VSwwzA6K/Pq9iWFMz" ..
		"7D043c4kCZKSqWBO8QAV6rs3ioKgxvd5PlBsC65gCB7m1psZrvdfAxAWpk0I8JSuMpq005EgU1CZAJ6cICyK6fbFfph/Rc14seg+f7P+LplI7szyTsCZb79J" ..
		"d6vkgMBQYV9nIuBep0GAHR+w2yXA7EaAr4XDdR9Q2J1cWpBuDlD6t7vRLnJgTlZZXY1NAM08fT9RUKENcBYZhQHCxK4gFNNCYX0F/810h4abPYi/bKv0lBXy" ..
		"Oc1RaRIissZ0ZNoS4SVgDYAUH27RWJPezHrDh5uZ70EWDq+rjK/ZSfkK9i2Z/eCkVc8JK9nzc45MXKvX+IDrvV/ib09nvk3IzVxHvjxrbwi2rdMiAyHiAwaH" ..
		"qgc4jRLa35CCdQIsGrZoGLnB0cy3CWc3MUZ2AaOH7RaVZqc0abSQjAm15D3DltHag4+ZuH5M/5jPcNgbDg05PPNtQm5mC1c+kLGGQ3g915lM7CXw0uhUGk0A" ..
		"aTDGgMof1Pl6nXdlazAchoTB0axvwpodMJt2Xdu2aVffHk0Ag3b7EpBdA4CNaRvB13gGiAptDEOhkHfR7OYAUUcqDNBtt9uia07qnCkUixHWLdCWMkf3FMjG" ..
		"AMT8e1znRdvS5Pgp3ccMz2bjGQH/SIBtAqTMq0yCOKJhzIywTJ2lJTC98UBpZitnIn9Mt1D4to3hSmMXRme08cyA351V2gID5LiRv1DY6xtuuxhjgE2SEIBd" ..
		"VGOlKJKCBCj2BrZsseuONwp4F1nmbAoYox4mVQKgILTbCkkYoydmkFjQXZ1WrHydAQbE7a2BIVun4fCM1zFnBvQVJEKl48/re5244LZdZmMHzinYcQR6GwNT" ..
		"myIEgRL4vSQ9tzXZGJyGbxjwd2cbaYpiHYCxPb+bDgLQVeij0ogExN8Ale2sSHssArx4FXj539I7WFnW4jcNmK2kBRtDZLqo9FM+oAnFVKZnyeE4pagabAkM" ..
		"Vp4P1XmqxnelZ/d/+JtgtZKzvddzRsBVKdKJOipi0tCLTslv9PcAqHp9TWTEcdPnttmqAgUPCND9K3u8vrY+6ztRZy11jyN7pVLHlONwQmdS6PbKcdmryqnU" ..
		"SOHS6QngeTbA19Et1ATzES1CqVG94WZBirCSGzRlV4+mJmutYJmG9wh92IFh06ph0+SOhiYAD6zt98xS5LG3ZrxxBfe81FeKBc3gpNcqBYkv9ZDELDXJwoZt" ..
		"6B8YIIrd/umP+PXH0rXO7IA+YarU708ULKUY4OOIFyW0lUYYU5o5R7Grh+L9VCT18LYAUx8d3wdLJQ/wkTc3FVVdMwDIVQjwFW8FS5FI6tHtAEqPJhIS1BSQ" ..
		"/czjh2z8VJAHBQKsnJGNX/HlPv0NIrcH+BlhyjMwfFCizyIOdTuC7X7YqDAnVIP9UuTaTjgr4ENvEcj2baVpFE8AWRxHc7odzxPgBgDPwMcAb0nBh9PHXnsT" ..
		"L7zk8+zfD7Lb1KbjYDZ+PwqWPMDHtwfoBYVHNgVkee6h92nJO/1gpwPzlsCXSj26VUD23puS/3CEnUefJaHU5NnJHjgJsB+5HR+UHj4iR+sTYT81tfTDaZ3x" ..
		"BExNt8L4vX182u/3H13rH1y41lsnCZJh+L4YmSbhRwzwk0SJjF6irF56dDsKfqKkB/joYw9IpT7P5ADsk4q3DMhwHlJWfCj9X4AsHwWpWC8BkMXF36XJS89k" ..
		"T0H3mH0/8tNbBvwHaXIi3fSiQJ+i5paahatmoT6LoNSkUpeumWQWDiixya4fLJfLkyxUombs2nwLB5QeeznoMk8S46Prf72FA15Cpqa9xBx8NwP4aaKci+8G" ..
		"AaeQc/FJ/wsAN/N+aQDocgAAAABJRU5ErkJggg=="
	)
	local Alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
	local DecodeMap = {}
	for Index = 1, #Alphabet do DecodeMap[Alphabet:byte(Index)] = Index - 1 end
	local function DecodeBase64(Text)
		local Out, Buffer, Bits = {}, 0, 0
		for Index = 1, #Text do
			local Value = DecodeMap[Text:byte(Index)]
			if Value then
				Buffer = Buffer * 64 + Value
				Bits += 6
				if Bits >= 8 then
					Bits -= 8
					local Divisor = 2 ^ Bits
					table.insert(Out, string.char(math.floor(Buffer / Divisor)))
					Buffer = Buffer % Divisor
				end
			end
		end
		return table.concat(Out)
	end

	local ScareImage -- resolved lazily; nil if this executor has no file/asset support
	local function ResolveImage()
		if ScareImage ~= nil then return ScareImage or nil end
		ScareImage = false
		pcall(function()
			if type(writefile) == "function" and type(getcustomasset) == "function" then
				if type(isfile) ~= "function" or not isfile(ScareFile) then
					writefile(ScareFile, DecodeBase64(ScareB64))
				end
				ScareImage = getcustomasset(ScareFile)
			end
		end)
		return ScareImage or nil
	end

	local function ResolveSound()
		-- Prefer the supplied local MP3 when custom audio assets are supported.
		local Resolved
		pcall(function()
			if type(getcustomasset) == "function" and type(isfile) == "function"
				and isfile(ScareSoundFile) then
				Resolved = getcustomasset(ScareSoundFile)
			end
		end)
		if type(Resolved) == "string" and Resolved ~= "" then return Resolved end
		return ScareSoundId ~= "" and ScareSoundId or nil
	end

	local Scaring = false
	State.Jumpscare = function()
		if Scaring then return end
		Scaring = true
		local Ok, Err = pcall(function()
			local Layer = Create("Frame", {
				Name = "FrostedJumpscare", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0),
				BorderSizePixel = 0, ZIndex = 5000, Active = true, Parent = Gui,
			})
			local Flash = Create("Frame", {
				Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(255, 0, 0),
				BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 5001, Parent = Layer,
			})
			local Face = Create("ImageLabel", {
				Size = UDim2.fromOffset(40, 40), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundTransparency = 1, Image = ResolveImage() or "", ScaleType = Enum.ScaleType.Fit,
				ZIndex = 5002, Parent = Layer,
			})
			local Caption = Create("TextLabel", {
				Size = UDim2.new(1, 0, 0, 60), Position = UDim2.new(0, 0, 0.84, 0), BackgroundTransparency = 1,
				Text = "YOU ARE NOT WHITELISTED", Font = Enum.Font.GothamBlack, TextSize = 40,
				TextColor3 = Color3.fromRGB(255, 30, 30), TextTransparency = 1, ZIndex = 5003, Parent = Layer,
			})
			local SoundId = ResolveSound()
			if SoundId then
				pcall(function()
					local Sound = Instance.new("Sound")
					Sound.Name = "OwnerJumpscareScream"
					Sound.SoundId = SoundId
					Sound.Volume = 1
					Sound.Parent = Layer
					Sound:Play()
				end)
			end
			local Big = math.max(Layer.AbsoluteSize.X, Layer.AbsoluteSize.Y, 600)
			if Face.Image == "" then
				Face.Visible = false -- no image support: flash + text only
			end
			Tween(Face, 0.12, { Size = UDim2.fromOffset(Big, Big) }, Enum.EasingStyle.Back)
			-- two short red flashes (kept brief and limited) with a shake on the face
			task.spawn(function()
				for _ = 1, 2 do
					Flash.BackgroundTransparency = 0.35
					Tween(Flash, 0.25, { BackgroundTransparency = 1 })
					task.wait(0.3)
				end
			end)
			Tween(Caption, 0.2, { TextTransparency = 0 })
			local Start = os.clock()
			while os.clock() - Start < 2.2 and Layer.Parent do
				Face.Position = UDim2.new(0.5, math.random(-14, 14), 0.5, math.random(-14, 14))
				task.wait(0.03)
			end
			Tween(Layer, 0.35, { BackgroundTransparency = 1 })
			Tween(Face, 0.35, { ImageTransparency = 1 })
			Tween(Caption, 0.35, { TextTransparency = 1 })
			task.wait(0.4)
			Layer:Destroy()
		end)
		Scaring = false
		if not Ok then
			warn("[Frosted NPC Avatar Changer] Jumpscare failed: " .. tostring(Err))
			pcall(function() local L = Gui:FindFirstChild("FrostedJumpscare") if L then L:Destroy() end end)
		end
	end

	local OwnerPageRef = TabPages.Owner
	Track(OwnerPageRef:GetPropertyChangedSignal("Visible"):Connect(function()
		if OwnerPageRef.Visible and not State.OwnerWhitelisted then
			task.defer(function()
				SwitchTab("Home")
				State.Jumpscare()
				-- After the scare, kick the non-whitelisted player out of the game.
				pcall(function() LocalPlayer:Kick("Owner tab: you are not whitelisted.") end)
			end)
		end
	end))
end

-- CLOTHING TINT: colour the shirts and/or pants of friendly NPCs with the shared colour picker or
-- preset swatches. This sets Shirt.Color3 / Pants.Color3 (a multiply tint on the clothing texture),
-- client-side only. A light poll keeps the tint on when the game or the clothing adder replaces the
-- clothing. RESET puts the clothes back to white (no tint).
do
	local Page = TabPages.Clothing
	State.ClothingTint = {} -- Shirt / Pants -> Color3
	local Target = "Both"
	local Current = Color3.fromHSV(0, 0.8, 0.9)

	SectionLabel(Page, "TINT SHIRT / PANTS", 312)
	local TargetButtons = {}
	local function RefreshTargetButtons()
		for Name, Button in pairs(TargetButtons) do
			Button.TextColor3 = (Name == Target) and Theme.Good or Theme.Text
		end
	end
	for Index, Name in ipairs({ "Shirt", "Pants", "Both" }) do
		local Button = MakeButton(Page, string.upper(Name), UDim2.new((Index - 1) / 3, Index == 1 and 12 or 3, 0, 332),
			UDim2.new(1 / 3, Index == 2 and -6 or -9, 0, 28), false)
		TargetButtons[Name] = Button
		Track(Button.MouseButton1Click:Connect(function() Target = Name RefreshTargetButtons() end))
	end
	RefreshTargetButtons()

	local Preview = Create("Frame", {
		Size = UDim2.fromOffset(60, 28), Position = UDim2.fromOffset(12, 488), BackgroundColor3 = Current, BorderSizePixel = 0, Parent = Page,
	}, { Corner(8) })
	Preview:SetAttribute("Swatch", true)
	local HexLabel = Create("TextLabel", {
		Size = UDim2.fromOffset(120, 28), Position = UDim2.fromOffset(80, 488), BackgroundTransparency = 1, Text = "",
		Font = Enum.Font.Code, TextSize = 12, TextColor3 = Theme.SubText, TextXAlignment = Enum.TextXAlignment.Left, Parent = Page,
	})

	local function Enforce()
		for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
			if NPC:IsA("Model") and State.IsTarget(NPC) then
				for _, Child in ipairs(NPC:GetChildren()) do
					local Tint = (Child:IsA("Shirt") or Child:IsA("Pants")) and State.ClothingTint[Child.ClassName]
					if Tint and Child.Color3 ~= Tint then Child.Color3 = Tint end
				end
			end
		end
	end

	local function ShowCurrent()
		Preview.BackgroundColor3 = Current
		HexLabel.Text = string.format("#%02X%02X%02X", math.floor(Current.R * 255 + 0.5), math.floor(Current.G * 255 + 0.5), math.floor(Current.B * 255 + 0.5))
	end

	local function ApplyTint()
		if Target == "Shirt" or Target == "Both" then State.ClothingTint.Shirt = Current end
		if Target == "Pants" or Target == "Both" then State.ClothingTint.Pants = Current end
		pcall(Enforce)
	end

	local function Reset()
		local Classes = Target == "Both" and { "Shirt", "Pants" } or { Target }
		for _, Class in ipairs(Classes) do State.ClothingTint[Class] = nil end
		for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
			if NPC:IsA("Model") and State.IsTarget(NPC) then
				for _, Child in ipairs(NPC:GetChildren()) do
					for _, Class in ipairs(Classes) do
						if Child:IsA(Class) then pcall(function() Child.Color3 = Color3.new(1, 1, 1) end) end
					end
				end
			end
		end
		ShowToast("Tint reset on " .. string.lower(Target), Theme.Accent1)
	end

	local Picker = State.BuildColorPicker(Page, UDim2.fromOffset(12, 368), Current, function(Color)
		Current = Color
		ShowCurrent()
		ApplyTint()
	end)

	-- Preset swatches (2 rows of 8)
	local Presets = {
		Color3.fromRGB(232, 62, 72), Color3.fromRGB(255, 140, 36), Color3.fromRGB(255, 200, 70), Color3.fromRGB(32, 156, 92),
		Color3.fromRGB(60, 200, 190), Color3.fromRGB(70, 130, 255), Color3.fromRGB(150, 90, 230), Color3.fromRGB(240, 110, 190),
		Color3.fromRGB(255, 255, 255), Color3.fromRGB(190, 190, 190), Color3.fromRGB(110, 110, 110), Color3.fromRGB(30, 30, 30),
		Color3.fromRGB(120, 78, 44), Color3.fromRGB(205, 232, 255), Color3.fromRGB(16, 64, 40), Color3.fromRGB(110, 14, 30),
	}
	for Index, Color in ipairs(Presets) do
		local Column, Row = (Index - 1) % 8, math.floor((Index - 1) / 8)
		local Swatch = Create("TextButton", {
			Size = UDim2.fromOffset(30, 30), Position = UDim2.fromOffset(262 + Column * 36, 368 + Row * 36),
			BackgroundColor3 = Color, BorderSizePixel = 0, Text = "", AutoButtonColor = false, Parent = Page,
		}, { Corner(8), Create("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 1, Transparency = 0.7 }) })
		Swatch:SetAttribute("Swatch", true) -- keep the exact preset colour when the theme changes
		Track(Swatch.MouseButton1Click:Connect(function()
			Current = Color
			Picker.Set(Color)
			ShowCurrent()
			ApplyTint()
		end))
	end
	local ApplyButton = MakeButton(Page, "APPLY TINT", UDim2.fromOffset(262, 444), UDim2.fromOffset(136, 34), true)
	local ResetButton = MakeButton(Page, "RESET TINT", UDim2.fromOffset(406, 444), UDim2.fromOffset(136, 34), false)
	Track(ApplyButton.MouseButton1Click:Connect(function()
		ApplyTint()
		ShowToast("Tinted " .. string.lower(Target), Theme.Good)
	end))
	Track(ResetButton.MouseButton1Click:Connect(Reset))
	ShowCurrent()

	local Clock = 0
	Track(RunService.Heartbeat:Connect(function(Delta)
		Clock += Delta
		if Clock < 0.5 then return end
		Clock = 0
		if next(State.ClothingTint) ~= nil then pcall(Enforce) end
	end))
end

-- OWNER WELCOME: after a whitelisted account enters the correct owner code, play a short video
-- with "WELCOME!!!" on top. The video lives in the repo (owner_welcome.webm); whitelisted accounts
-- download it once into the executor workspace and play it with getcustomasset. If the download
-- or playback is not possible the text-only welcome still shows.
do
	local Base = "https://raw.githubusercontent.com/epiczw2111/Burgergame/main/"
	-- Tried in order: some clients (notably mobile) only decode one of the two formats.
	local Candidates = {
		{ File = "FrostedOwnerWelcome3.mp4", Url = Base .. "owner_welcome.mp4?v=3" },
		{ File = "FrostedOwnerWelcome3.webm", Url = Base .. "owner_welcome.webm?v=3" },
	}
	local Fetching = false
	local function Have(Candidate)
		local Ok = false
		pcall(function() Ok = type(isfile) == "function" and isfile(Candidate.File) and #readfile(Candidate.File) > 100000 end)
		return Ok
	end
	local function Fetch(Candidate)
		if Have(Candidate) then return true end
		local Ok, Err = pcall(function()
			local Body
			if type(request) == "function" then
				local Good, Response = pcall(request, { Url = Candidate.Url, Method = "GET" })
				if Good and type(Response) == "table" and (Response.StatusCode == 200 or Response.Success) then Body = Response.Body end
			end
			if type(Body) ~= "string" or #Body < 100000 then Body = game:HttpGet(Candidate.Url) end
			if type(Body) == "string" and #Body > 100000 then
				writefile(Candidate.File, Body)
			else
				error("download returned " .. type(Body))
			end
		end)
		if not Ok then warn("[Frosted NPC Avatar Changer] Owner welcome download failed (" .. Candidate.File .. "): " .. tostring(Err)) end
		return Have(Candidate)
	end
	local function DownloadAll()
		if type(writefile) ~= "function" then
			warn("[Frosted NPC Avatar Changer] Owner welcome: executor has no writefile")
			return
		end
		if Fetching then
			local Deadline = os.clock() + 30
			while Fetching and os.clock() < Deadline do task.wait(0.25) end
			return
		end
		Fetching = true
		for _, Candidate in ipairs(Candidates) do Fetch(Candidate) end
		Fetching = false
	end
	if State.OwnerWhitelisted then task.spawn(DownloadAll) end -- prefetch in the background

	local Showing = false
	State.OwnerWelcome = function()
		if Showing or not State.OwnerWhitelisted then return end
		Showing = true
		task.spawn(function()
			local Layer
			local Ok, Err = pcall(function()
				DownloadAll()
				Layer = Create("Frame", {
					Name = "FrostedOwnerWelcome", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0),
					BackgroundTransparency = 0.25, BorderSizePixel = 0, ZIndex = 4000, Active = true, Parent = Gui,
				})
				local Holder = Create("Frame", {
					Size = UDim2.fromOffset(560, 420), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5),
					BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, ZIndex = 4001, Parent = Layer,
				}, { Corner(14), Create("UIAspectRatioConstraint", { AspectRatio = 560 / 420 }),
					Create("UISizeConstraint", { MaxSize = Vector2.new(560, 420) }) })
				Holder.Size = UDim2.fromScale(0.8, 0.8)
				Create("TextLabel", {
					Size = UDim2.new(1, 0, 0, 70), Position = UDim2.fromOffset(0, 10), BackgroundTransparency = 1,
					Text = "WELCOME!!!", Font = Enum.Font.GothamBlack, TextSize = 52, TextColor3 = Color3.new(1, 1, 1),
					TextStrokeColor3 = Color3.new(0, 0, 0), TextStrokeTransparency = 0, ZIndex = 4010, Parent = Holder,
				})
				local Close = Create("TextButton", {
					Size = UDim2.fromOffset(30, 30), Position = UDim2.new(1, -38, 1, -38), BackgroundColor3 = Theme.Bad,
					Text = "\u{D7}", Font = Enum.Font.GothamBold, TextSize = 18, TextColor3 = Color3.new(1, 1, 1),
					ZIndex = 4011, Parent = Holder,
				}, { Corner(15) })
				local Done = false
				local function Finish() Done = true end
				Close.MouseButton1Click:Connect(Finish)
				local Status = Create("TextLabel", {
					Size = UDim2.new(1, 0, 0, 20), Position = UDim2.new(0, 0, 1, -28), BackgroundTransparency = 1,
					Text = "loading video...", Font = Enum.Font.Gotham, TextSize = 12, TextColor3 = Color3.fromRGB(190, 190, 190),
					ZIndex = 4012, Parent = Holder,
				})
				local Video
				local function TryCandidate(Candidate)
					if type(getcustomasset) ~= "function" or not Have(Candidate) then return false end
					local Frame
					local Made = pcall(function()
						Frame = Create("VideoFrame", {
							Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 4002,
							Video = getcustomasset(Candidate.File), Volume = 1, Looped = false, Parent = Holder,
						}, { Corner(14) })
					end)
					if not Made or not Frame then return false end
					local LoadDeadline = os.clock() + 8
					while not Frame.IsLoaded and os.clock() < LoadDeadline and Layer.Parent and not Done do task.wait(0.1) end
					if Frame.IsLoaded then
						Video = Frame
						return true
					end
					Frame:Destroy()
					warn("[Frosted NPC Avatar Changer] Owner welcome: " .. Candidate.File .. " did not load on this client, trying the next format")
					return false
				end
				for _, Candidate in ipairs(Candidates) do
					if Done or TryCandidate(Candidate) then break end
				end
				Status.Visible = false
				if Video then
					Video.Ended:Connect(Finish)
					Video:Play()
				else
					warn("[Frosted NPC Avatar Changer] Owner welcome: no video format could be played on this client; showing text only")
				end
				local Start = os.clock()
				-- video ~30s; text-only fallback stays 4s
				while not Done and Layer.Parent and os.clock() - Start < (Video and 40 or 4) do task.wait(0.2) end
				if Video then pcall(function() Video:Pause() end) end
			end)
			if Layer then Layer:Destroy() end
			Showing = false
			if not Ok then warn("[Frosted NPC Avatar Changer] Owner welcome failed: " .. tostring(Err)) end
		end)
	end
end

-- OWNER TOOLS: only the sensitive, code-level tools live here, behind a code. Only a salted
-- SHA-256 of the code is stored in this script, never the code itself. NOTE: this is a soft lock
-- for casual users; anyone who can edit this script can remove it, so do not rely on it to
-- protect anything that matters.
do
	local OwnerPage = TabPages.Owner
	local OwnerSalt = "ff39110013172127"
	local OwnerHash = "d5953025fa70a8cd445e43d47e5ebf74d3043d9b3bd8ffb2c5328d27885934dd"
	local Failures, LockedUntil = 0, 0

	local function Sha256Hex(Message)
		local K = {
			0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
			0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
			0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
			0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
			0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
			0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
			0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
			0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2,
		}
		local H = { 0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a, 0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19 }
		local Length = #Message
		local Bits = Length * 8
		local Padded = Message .. "\128" .. string.rep("\0", (55 - Length) % 64) .. string.char(
			0, 0, 0, 0,
			math.floor(Bits / 16777216) % 256, math.floor(Bits / 65536) % 256, math.floor(Bits / 256) % 256, Bits % 256
		)
		local Mod = 4294967296
		for Chunk = 1, #Padded, 64 do
			local W = {}
			for Index = 0, 15 do
				local A, B, C, D = string.byte(Padded, Chunk + Index * 4, Chunk + Index * 4 + 3)
				W[Index + 1] = A * 16777216 + B * 65536 + C * 256 + D
			end
			for Index = 17, 64 do
				local W15, W2 = W[Index - 15], W[Index - 2]
				local S0 = bit32.bxor(bit32.rrotate(W15, 7), bit32.rrotate(W15, 18), bit32.rshift(W15, 3))
				local S1 = bit32.bxor(bit32.rrotate(W2, 17), bit32.rrotate(W2, 19), bit32.rshift(W2, 10))
				W[Index] = (W[Index - 16] + S0 + W[Index - 7] + S1) % Mod
			end
			local A, B, C, D, E, F, G, Hh = H[1], H[2], H[3], H[4], H[5], H[6], H[7], H[8]
			for Index = 1, 64 do
				local S1 = bit32.bxor(bit32.rrotate(E, 6), bit32.rrotate(E, 11), bit32.rrotate(E, 25))
				local Ch = bit32.bxor(bit32.band(E, F), bit32.band(bit32.bnot(E), G))
				local Temp1 = (Hh + S1 + Ch + K[Index] + W[Index]) % Mod
				local S0 = bit32.bxor(bit32.rrotate(A, 2), bit32.rrotate(A, 13), bit32.rrotate(A, 22))
				local Maj = bit32.bxor(bit32.band(A, B), bit32.band(A, C), bit32.band(B, C))
				local Temp2 = (S0 + Maj) % Mod
				Hh, G, F, E, D, C, B, A = G, F, E, (D + Temp1) % Mod, C, B, A, (Temp1 + Temp2) % Mod
			end
			H[1], H[2], H[3], H[4] = (H[1] + A) % Mod, (H[2] + B) % Mod, (H[3] + C) % Mod, (H[4] + D) % Mod
			H[5], H[6], H[7], H[8] = (H[5] + E) % Mod, (H[6] + F) % Mod, (H[7] + G) % Mod, (H[8] + Hh) % Mod
		end
		local Out = {}
		for Index = 1, 8 do
			Out[Index] = string.format("%08x", H[Index])
		end
		return table.concat(Out)
	end
	Title(OwnerPage, "OWNER TOOLS", "Locked. Diagnostics, debug logging and data-wipe tools; enter the owner code to unlock for this session.")

	-- Locked view
	local LockFrame = Create("Frame", {
		Size = UDim2.new(1, 0, 1, -62), Position = UDim2.fromOffset(0, 62),
		BackgroundTransparency = 1, Parent = OwnerPage,
	})
	local CodeBox = Input(LockFrame, "Owner code", UDim2.fromOffset(12, 8), UDim2.new(1, -24, 0, 36))
	local UnlockButton = MakeButton(LockFrame, "UNLOCK", UDim2.fromOffset(12, 54), UDim2.new(1, -24, 0, 38), true)
	local LockStatus = Create("TextLabel", {
		Size = UDim2.new(1, -24, 0, 36), Position = UDim2.fromOffset(12, 100),
		BackgroundTransparency = 1, Text = "", Font = Enum.Font.Gotham, TextSize = 11, TextWrapped = true,
		TextColor3 = Theme.SubText, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
		Parent = LockFrame,
	})

	-- Unlocked view
	local ToolsFrame = Create("Frame", {
		Size = UDim2.new(1, 0, 1, -62), Position = UDim2.fromOffset(0, 62),
		BackgroundTransparency = 1, Visible = false, Parent = OwnerPage,
	})
	local DebugButton = MakeButton(ToolsFrame, "DEBUG LOGGING: OFF", UDim2.fromOffset(12, 6), UDim2.new(0.5, -16, 0, 34), false)
	local DiagButton = MakeButton(ToolsFrame, "DUMP FULL DIAGNOSTICS TO OUTPUT", UDim2.fromOffset(12, 46), UDim2.new(1, -24, 0, 34), true)
	local WipeButton = MakeButton(ToolsFrame, "ERASE SAVED ACCESSORY PRESETS", UDim2.fromOffset(12, 86), UDim2.new(1, -24, 0, 34), false)
	local RelockButton = MakeButton(ToolsFrame, "RELOCK", UDim2.new(0.5, 4, 0, 6), UDim2.new(0.5, -16, 0, 34), false)
	local Report = Create("TextLabel", {
		Size = UDim2.new(1, -24, 1, -392), Position = UDim2.fromOffset(12, 384),
		BackgroundColor3 = Theme.Card, BorderSizePixel = 0,
		Text = "Results appear here. Full details are also printed to the output.",
		Font = Enum.Font.Code, TextSize = 10, TextWrapped = true, TextColor3 = Theme.SubText,
		TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
		Parent = ToolsFrame,
	}, { Corner(8), Create("UIPadding", { PaddingTop = UDim.new(0, 6), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }) })

	local function SetUnlocked(Value)
		State.OwnerUnlocked = Value
		LockFrame.Visible = not Value
		ToolsFrame.Visible = Value
	end

	local function Normalize(Text)
		return (tostring(Text or ""):upper():gsub("[^%w]", ""))
	end

	local function TryUnlock()
		local Now = os.clock()
		if Now < LockedUntil then
			LockStatus.Text = string.format("Too many attempts. Try again in %d s.", math.ceil(LockedUntil - Now))
			LockStatus.TextColor3 = Theme.Warn
			return
		end
		local Entered = Normalize(CodeBox.Text)
		CodeBox.Text = "" -- never leave the code sitting in the box
		local Ok, Result = pcall(function()
			return Sha256Hex(OwnerSalt .. Entered) == OwnerHash
		end)
		if Ok and Result then
			Failures = 0
			LockStatus.Text = ""
			SetUnlocked(true)
			ShowToast("Owner tools unlocked", Theme.Good)
			if State.OwnerWelcome then pcall(State.OwnerWelcome) end
			return
		end
		if not Ok then
			warn("[Frosted NPC Avatar Changer] Owner code check errored: " .. tostring(Result))
		end
		Failures += 1
		if Failures >= 5 then
			Failures = 0
			LockedUntil = os.clock() + 30
			LockStatus.Text = "Too many wrong codes. Locked for 30 seconds."
		else
			LockStatus.Text = "Wrong code."
		end
		LockStatus.TextColor3 = Theme.Bad
	end
	Track(UnlockButton.MouseButton1Click:Connect(TryUnlock))
	Track(CodeBox.FocusLost:Connect(function(EnterPressed)
		if EnterPressed then TryUnlock() end
	end))
	Track(RelockButton.MouseButton1Click:Connect(function()
		State.OwnerDebug = false
		DebugButton.Text = "DEBUG LOGGING: OFF"
		SetUnlocked(false)
		ShowToast("Owner tools locked", Theme.Accent1)
	end))

	-- Every tool re-checks the unlock flag, so nothing can run while locked.
	local function Guard(Callback)
		return function()
			if not State.OwnerUnlocked then return end
			local Ok, Err = xpcall(Callback, function(E) return SafeTraceback(tostring(E), 2) end)
			if not Ok then
				warn("[Frosted NPC Avatar Changer] Owner tool failed:\n" .. tostring(Err))
				ShowToast("Owner tool failed (see output)", Theme.Bad)
			end
		end
	end


	-- SEND ANNOUNCEMENT. A client script must never hold a GitHub token, so "sending" means:
	-- build the finished announcement.json, copy it (and the GitHub edit link), and let the owner
	-- paste + commit it. Every client then picks it up on its next 5-minute check.
	local EditUrl = "https://github.com/epiczw2111/Burgergame/edit/main/announcement.json"
	local AnnounceLevels = { "info", "warn", "good", "bad" }
	local AnnounceLevelIndex = 1
	Create("TextLabel", {
		Size = UDim2.new(1, -24, 0, 16), Position = UDim2.fromOffset(12, 128), BackgroundTransparency = 1,
		Text = "SEND ANNOUNCEMENT  (edits announcement.json)", Font = Enum.Font.GothamBlack, TextSize = 11,
		TextColor3 = Theme.Gold, TextXAlignment = Enum.TextXAlignment.Left, Parent = ToolsFrame,
	})
	local AnnounceTitle = Input(ToolsFrame, "Title (optional, max 40)", UDim2.fromOffset(12, 148), UDim2.new(1, -140, 0, 30))
	local AnnounceLevel = MakeButton(ToolsFrame, "LEVEL: INFO", UDim2.new(1, -122, 0, 148), UDim2.fromOffset(110, 30), false)
	local AnnounceMessage = Input(ToolsFrame, "Message shown to everyone (max 260)", UDim2.fromOffset(12, 184), UDim2.new(1, -24, 0, 62))
	AnnounceMessage.MultiLine = true
	AnnounceMessage.TextWrapped = true
	AnnounceMessage.TextYAlignment = Enum.TextYAlignment.Top
	AnnounceMessage.ClearTextOnFocus = false
	local AnnounceHours = Input(ToolsFrame, "Expires in hours (blank = never)", UDim2.fromOffset(12, 254), UDim2.new(0.5, -16, 0, 30))
	local AnnouncePreview = MakeButton(ToolsFrame, "PREVIEW ON MY SCREEN", UDim2.new(0.5, 4, 0, 254), UDim2.new(0.5, -16, 0, 30), false)
	local AnnounceCopy = MakeButton(ToolsFrame, "COPY announcement.json", UDim2.fromOffset(12, 292), UDim2.new(0.5, -16, 0, 34), true)
	local AnnounceLink = MakeButton(ToolsFrame, "COPY GITHUB EDIT LINK", UDim2.new(0.5, 4, 0, 292), UDim2.new(0.5, -16, 0, 34), false)
	local AnnounceOff = MakeButton(ToolsFrame, "COPY 'TURN OFF' JSON", UDim2.fromOffset(12, 334), UDim2.new(1, -24, 0, 34), false)

	local function JsonString(Text)
		return HttpService:JSONEncode({ Text }):sub(2, -2) -- encode a lone string via a one-item array
	end
	local function CopyText(Text)
		local Copy = setclipboard or toclipboard
		if type(Copy) ~= "function" then return false end
		return (pcall(Copy, Text))
	end
	-- Returns the announcement.json text, or nil and a reason.
	local function BuildAnnouncementJson(Enabled)
		local Title = (AnnounceTitle.Text:gsub("%c", " ")):sub(1, 40)
		local Message = (AnnounceMessage.Text:gsub("%c", " ")):sub(1, 260)
		if Enabled and not Message:find("%S") then
			return nil, "Write a message first."
		end
		local Hours = tonumber(AnnounceHours.Text)
		local Expires = (Enabled and Hours and Hours > 0) and (os.time() + math.floor(Hours * 3600)) or 0
		return string.format('{\n  "id": %d,\n  "enabled": %s,\n  "level": %s,\n  "title": %s,\n  "message": %s,\n  "expires": %d\n}\n',
			os.time(), Enabled and "true" or "false", JsonString(AnnounceLevels[AnnounceLevelIndex]),
			JsonString(Enabled and Title or ""), JsonString(Enabled and Message or ""), Expires)
	end
	local function Deliver(Json)
		print("[Frosted announcement] paste this into announcement.json:\n" .. Json)
		Report.Text = Json
		if CopyText(Json) then
			ShowToast("Copied. Paste it at the GitHub edit link and commit", Theme.Good)
		else
			ShowToast("No clipboard here: JSON is shown below and in the output", Theme.Warn)
		end
	end

	Track(AnnounceLevel.MouseButton1Click:Connect(Guard(function()
		AnnounceLevelIndex = AnnounceLevelIndex % #AnnounceLevels + 1
		AnnounceLevel.Text = "LEVEL: " .. AnnounceLevels[AnnounceLevelIndex]:upper()
	end)))
	Track(AnnouncePreview.MouseButton1Click:Connect(Guard(function()
		local Message = (AnnounceMessage.Text:gsub("%c", " ")):sub(1, 260)
		if not Message:find("%S") then
			ShowToast("Write a message first", Theme.Warn)
			return
		end
		if State.PreviewAnnouncement then
			State.PreviewAnnouncement((AnnounceTitle.Text:gsub("%c", " ")):sub(1, 40), Message, AnnounceLevels[AnnounceLevelIndex])
		end
	end)))
	Track(AnnounceCopy.MouseButton1Click:Connect(Guard(function()
		local Json, Reason = BuildAnnouncementJson(true)
		if not Json then
			ShowToast(Reason, Theme.Warn)
			return
		end
		Deliver(Json)
	end)))
	Track(AnnounceOff.MouseButton1Click:Connect(Guard(function()
		Deliver(BuildAnnouncementJson(false))
	end)))
	Track(AnnounceLink.MouseButton1Click:Connect(Guard(function()
		if CopyText(EditUrl) then
			ShowToast("GitHub edit link copied", Theme.Good)
		else
			Report.Text = EditUrl
			ShowToast("No clipboard here: link is shown below", Theme.Warn)
		end
	end)))

	Track(DebugButton.MouseButton1Click:Connect(Guard(function()
		State.OwnerDebug = not State.OwnerDebug
		DebugButton.Text = State.OwnerDebug and "DEBUG LOGGING: ON" or "DEBUG LOGGING: OFF"
	end)))

	-- Read-only snapshot of every friendly NPC: scale, health, clothing templates, accessories
	-- and what each accessory is welded to. Never modifies anything.
	Track(DiagButton.MouseButton1Click:Connect(Guard(function()
		local Lines = {}
		local NPCCount = EachNPC(function(NPC)
			local Humanoid = NPC:FindFirstChildOfClass("Humanoid")
			local Shirt, Pants = NPC:FindFirstChildOfClass("Shirt"), NPC:FindFirstChildOfClass("Pants")
			table.insert(Lines, string.format("%s | scale %.3f | health %s | shirt %s | pants %s",
				NPC.Name, NPC:GetScale(), Humanoid and string.format("%.0f/%.0f", Humanoid.Health, Humanoid.MaxHealth) or "none",
				Shirt and Shirt.ShirtTemplate or "none", Pants and Pants.PantsTemplate or "none"))
			for _, Accessory in ipairs(NPC:GetChildren()) do
				if Accessory:IsA("Accessory") then
					local VState, Detail = AccessoryFit.Verify(NPC, Accessory, false)
					table.insert(Lines, string.format("    %s [%s] %s: %s", Accessory.Name,
						typeof(Accessory:GetAttribute("FrostedNaturalGeom")) == "Vector3" and "ours" or "game", VState, Detail))
				end
			end
			return true
		end)
		table.insert(Lines, 1, string.format("Friendly NPCs: %d | busy=%s | damagedSound=%s | autoClothingOff=%s",
			NPCCount, tostring(State.Busy), tostring(State.DamagedSoundId), tostring(State.ClothingAutoOff)))
		print("[Frosted diagnostics]\n" .. table.concat(Lines, "\n"))
		local Shown = {}
		for Index = 1, math.min(#Lines, 14) do Shown[Index] = Lines[Index] end
		if #Lines > 14 then table.insert(Shown, "... " .. tostring(#Lines - 14) .. " more line(s) in the output") end
		Report.Text = table.concat(Shown, "\n")
		ShowToast("Diagnostics printed to output", Theme.Good)
	end)))

	local WipeArmedAt = 0
	Track(WipeButton.MouseButton1Click:Connect(Guard(function()
		if os.clock() - WipeArmedAt > 4 then
			WipeArmedAt = os.clock()
			WipeButton.Text = "PRESS AGAIN TO ERASE"
			task.delay(4.1, function()
				if os.clock() - WipeArmedAt > 4 then WipeButton.Text = "ERASE SAVED ACCESSORY PRESETS" end
			end)
			return
		end
		WipeArmedAt = 0
		WipeButton.Text = "ERASE SAVED ACCESSORY PRESETS"
		if not AccessoryFit.WipeSavedPresets then
			Report.Text = "The accessory browser did not start, so there is nothing to erase."
			return
		end
		local Removed, FileOk = AccessoryFit.WipeSavedPresets()
		Report.Text = string.format("Erased %d saved preset(s)%s. The built-in preset is kept.", Removed,
			FileOk and "" or "; the save file could not be removed")
		ShowToast("Erased " .. tostring(Removed) .. " saved preset(s)", FileOk and Theme.Good or Theme.Warn)
	end)))
end

end, function(Err)
	warn("[Frosted NPC Avatar Changer] Tool Changer / Size / Effects / Tags failed to start:\n" .. SafeTraceback(tostring(Err), 2))
end)


-- FriendlyFolder Animation Scanner / Animation Transfer
do
	xpcall(function()
		local Page = TabPages.AnimationScanner
		SectionLabel(Page, "ANIMATION SCANNER", 8)
		Create("TextLabel", {
			Size = UDim2.new(1, -28, 0, 34), Position = UDim2.fromOffset(14, 24),
			BackgroundTransparency = 1,
			Text = "Capture animations playing on FriendlyFolder allies, then apply one to another ally.",
			Font = Enum.Font.Gotham, TextSize = 11, TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Theme.SubText, Parent = Page,
		})

		local TimerBox = Create("TextBox", {
			Size = UDim2.fromOffset(58, 32), Position = UDim2.fromOffset(12, 66),
			BackgroundColor3 = Theme.Card, Text = "10", PlaceholderText = "Secs",
			TextColor3 = Theme.Text, PlaceholderColor3 = Theme.Muted,
			Font = Enum.Font.GothamMedium, TextSize = 12, ClearTextOnFocus = false, Parent = Page,
		}, { Corner(8), Create("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 6) }) })
		local ScanButton = MakeButton(Page, "START SCAN", UDim2.fromOffset(78, 66), UDim2.fromOffset(112, 32), true)
		local StopButton = MakeButton(Page, "STOP", UDim2.fromOffset(196, 66), UDim2.fromOffset(66, 32), false)
		local TargetButton = MakeButton(Page, "TARGET: SELECT ALLY", UDim2.fromOffset(270, 66), UDim2.new(1, -282, 0, 32), false)
		local GrabLabel = Create("TextLabel", {
			Size = UDim2.new(1, -24, 0, 24), Position = UDim2.fromOffset(12, 104),
			BackgroundTransparency = 1, Text = "GRABBED: none",
			Font = Enum.Font.GothamMedium, TextSize = 10, TextColor3 = Theme.Ice,
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = Page,
		})
		local ApplyButton = MakeButton(Page, "APPLY TO SELECTED ALLY", UDim2.fromOffset(12, 130), UDim2.new(0.58, -16, 0, 34), true)
		local StopOverrideButton = MakeButton(Page, "STOP OVERRIDE", UDim2.new(0.58, 4, 0, 130), UDim2.new(0.42, -16, 0, 34), false)
		local Status = Create("TextLabel", {
			Size = UDim2.new(1, -24, 0, 20), Position = UDim2.fromOffset(12, 168),
			BackgroundTransparency = 1, Text = "Idle • scans only FriendlyFolder NPCs",
			Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = Theme.SubText,
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = Page,
		})
		local ResultsList = Create("ScrollingFrame", {
			Size = UDim2.new(1, -24, 1, -202), Position = UDim2.fromOffset(12, 192),
			BackgroundColor3 = Theme.Card, BackgroundTransparency = 0.12,
			BorderSizePixel = 0, ScrollBarThickness = 4, ScrollBarImageColor3 = Theme.Ice,
			CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
			Parent = Page,
		}, { Corner(10) })
		Create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = ResultsList })
		Create("UIPadding", {
			PaddingTop = UDim.new(0, 7), PaddingBottom = UDim.new(0, 7),
			PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 7), Parent = ResultsList,
		})

		local Results, SourceOrder = {}, {}
		local ScanConnections, HookedAnimators = {}, setmetatable({}, { __mode = "k" })
		local Scanning, CancelScan = false, false
		local SelectedAnimation, SelectedTarget
		local ActiveTracks, ActiveAnimations = setmetatable({}, { __mode = "k" }), setmetatable({}, { __mode = "k" })

		local function GetFriendlyModels()
			local Found = {}
			for _, Model in ipairs(FriendlyFolder:GetChildren()) do
				if Model:IsA("Model") and Model:FindFirstChildOfClass("Humanoid") then
					table.insert(Found, Model)
				end
			end
			table.sort(Found, function(A, B) return A.Name:lower() < B.Name:lower() end)
			return Found
		end

		local function RefreshTargetLabel()
			local Models = GetFriendlyModels()
			if #Models == 0 then
				SelectedTarget = nil
				TargetButton.Text = "TARGET: NO ALLIES"
				return
			end
			local FoundIndex = table.find(Models, SelectedTarget)
			if not FoundIndex then
				SelectedTarget = Models[1]
				FoundIndex = 1
			end
			TargetButton.Text = "TARGET: " .. SelectedTarget.Name
		end

		local function FindFriendlyNPC(Animator)
			local Node = Animator and Animator.Parent
			while Node and Node ~= FriendlyFolder do
				if Node:IsA("Model") and Node.Parent == FriendlyFolder
					and Node:FindFirstChildOfClass("Humanoid") then
					return Node
				end
				Node = Node.Parent
			end
			return nil
		end

		local function RecordTrack(Animator, AnimationTrack)
			if not AnimationTrack or not AnimationTrack.Animation then return end			local NPC = FindFriendlyNPC(Animator)
			if not NPC then return end
			local AnimationId = AnimationTrack.Animation.AnimationId
			if type(AnimationId) ~= "string" or AnimationId == "" then return end
			local Entry = Results[NPC]
			if not Entry then
				Entry = { Name = NPC.Name, Items = {}, Seen = {} }
				Results[NPC] = Entry
				table.insert(SourceOrder, NPC)
			end
			if Entry.Seen[AnimationId] then return end
			Entry.Seen[AnimationId] = true
			table.insert(Entry.Items, {
				Id = AnimationId,
				Name = AnimationTrack.Animation.Name ~= "" and AnimationTrack.Animation.Name or "Unnamed animation",
				Priority = AnimationTrack.Priority,
				Looped = AnimationTrack.Looped,
			})
		end

		local function StopScanHooks()
			for _, Connection in ipairs(ScanConnections) do
				pcall(function() Connection:Disconnect() end)
			end
			table.clear(ScanConnections)
			table.clear(HookedAnimators)
		end

		local function HookAnimator(Animator)
			if not Animator:IsA("Animator") or HookedAnimators[Animator] then return end
			HookedAnimators[Animator] = true
			for _, PlayingTrack in ipairs(Animator:GetPlayingAnimationTracks()) do
				RecordTrack(Animator, PlayingTrack)
			end
			table.insert(ScanConnections, Animator.AnimationPlayed:Connect(function(PlayingTrack)
				RecordTrack(Animator, PlayingTrack)
			end))
		end

		local function ClearResults()
			for _, Child in ipairs(ResultsList:GetChildren()) do
				if Child:IsA("GuiObject") then Child:Destroy() end
			end
		end

		local function RenderResults()
			ClearResults()
			local Order = 0
			if #SourceOrder == 0 then
				Create("TextLabel", {
					Size = UDim2.new(1, -8, 0, 32), BackgroundTransparency = 1,
					Text = "No animations detected. Trigger an ally's animation while scanning.",
					Font = Enum.Font.Gotham, TextSize = 11, TextWrapped = true,
					TextColor3 = Theme.SubText, LayoutOrder = 1, Parent = ResultsList,
				})
				return
			end
			for _, NPC in ipairs(SourceOrder) do
				local Entry = Results[NPC]
				if Entry and NPC.Parent == FriendlyFolder then
					Order += 1
					Create("TextLabel", {
						Size = UDim2.new(1, -8, 0, 24), BackgroundTransparency = 1,
						Text = "  " .. Entry.Name .. "  •  " .. #Entry.Items .. " animation(s)",
						Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = Theme.Ice,
						TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = Order, Parent = ResultsList,
					})
					for _, Item in ipairs(Entry.Items) do
						Order += 1
						local Row = Create("Frame", {
							Size = UDim2.new(1, -8, 0, 34), BackgroundColor3 = Theme.Background,
							BackgroundTransparency = 0.18, LayoutOrder = Order, Parent = ResultsList,
						}, { Corner(7) })
						Create("TextLabel", {
							Size = UDim2.new(1, -104, 1, 0), Position = UDim2.fromOffset(8, 0),
							BackgroundTransparency = 1, Text = Item.Name .. "  •  " .. Item.Id,
							Font = Enum.Font.Code, TextSize = 9, TextColor3 = Theme.Text,
							TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
							Parent = Row,
						})
						local GrabButton = MakeButton(Row, "GRAB", UDim2.new(1, -72, 0, 4), UDim2.fromOffset(64, 26), false)
						local CapturedItem = Item
						local CapturedNPC = NPC
						Track(GrabButton.MouseButton1Click:Connect(function()
							SelectedAnimation = {
								Id = CapturedItem.Id, Name = CapturedItem.Name,
								Priority = CapturedItem.Priority, Looped = CapturedItem.Looped,
								Source = CapturedNPC.Name,
							}
							GrabLabel.Text = "GRABBED: " .. SelectedAnimation.Name .. "  •  from " .. SelectedAnimation.Source
							Status.Text = "Animation captured. Select an ally and apply it."
						end))
					end
				end
			end
		end

		Track(ScanButton.MouseButton1Click:Connect(function()
			if Scanning then return end
			local Duration = math.clamp(tonumber(TimerBox.Text) or 10, 1, 60)
			TimerBox.Text = tostring(Duration)
			Scanning, CancelScan = true, false
			StopScanHooks()
			table.clear(Results)
			table.clear(SourceOrder)
			ClearResults()
			for _, Object in ipairs(FriendlyFolder:GetDescendants()) do
				if Object:IsA("Animator") then HookAnimator(Object) end
			end
			table.insert(ScanConnections, FriendlyFolder.DescendantAdded:Connect(function(Object)
				if Object:IsA("Animator") then HookAnimator(Object) end
			end))
			ScanButton.Text = "SCANNING..."
			Status.Text = "Scanning FriendlyFolder • trigger animations now"
			local Started = os.clock()
			while os.clock() - Started < Duration and not CancelScan and Page.Parent do
				Status.Text = ("Scanning FriendlyFolder • %ds left • %d NPC(s)"):format(
					math.max(0, math.ceil(Duration - (os.clock() - Started))), #SourceOrder)
				task.wait(0.1)
			end
			StopScanHooks()
			Scanning = false
			ScanButton.Text = "START SCAN"
			Status.Text = ("Scan complete • %d FriendlyFolder NPC(s) captured"):format(#SourceOrder)
			RenderResults()
		end))

		Track(StopButton.MouseButton1Click:Connect(function()
			if Scanning then CancelScan = true end
		end))
		Track(TargetButton.MouseButton1Click:Connect(function()
			local Models = GetFriendlyModels()
			if #Models == 0 then
				RefreshTargetLabel()
				Status.Text = "No eligible ally Models found in FriendlyFolder."
				return
			end
			local Index = table.find(Models, SelectedTarget) or 0
			SelectedTarget = Models[Index % #Models + 1]
			RefreshTargetLabel()
		end))

		Track(ApplyButton.MouseButton1Click:Connect(function()
			if not SelectedAnimation then
				Status.Text = "Grab an animation from the scan results first."
				return
			end
			if not SelectedTarget or SelectedTarget.Parent ~= FriendlyFolder then RefreshTargetLabel() end
			local NPC = SelectedTarget
			local Humanoid = NPC and NPC:FindFirstChildOfClass("Humanoid")
			if not Humanoid then
				Status.Text = "Selected ally has no Humanoid."
				return
			end
			local Animator = Humanoid:FindFirstChildOfClass("Animator")
			if not Animator then
				Animator = Instance.new("Animator")
				Animator.Parent = Humanoid
			end
			local Animation = Instance.new("Animation")
			Animation.Name = "FrostedCapturedAnimation"
			Animation.AnimationId = SelectedAnimation.Id
			local Ok, NewTrack = pcall(function()
				for _, ExistingTrack in ipairs(Animator:GetPlayingAnimationTracks()) do
					ExistingTrack:Stop(0.12)
				end
				local LoadedTrack = Animator:LoadAnimation(Animation)
				LoadedTrack.Priority = SelectedAnimation.Priority or Enum.AnimationPriority.Action
				LoadedTrack.Looped = SelectedAnimation.Looped == true
				LoadedTrack:Play(0.12)
				return LoadedTrack
			end)
			if not Ok or not NewTrack then
				Animation:Destroy()
				Status.Text = "Could not load animation. Check asset permissions / rig compatibility."
				return
			end
			if ActiveAnimations[NPC] then pcall(function() ActiveAnimations[NPC]:Destroy() end) end
			ActiveTracks[NPC] = NewTrack
			ActiveAnimations[NPC] = Animation
			Status.Text = "Applied " .. SelectedAnimation.Name .. " to " .. NPC.Name .. " (client-side view)."
		end))

		Track(StopOverrideButton.MouseButton1Click:Connect(function()
			local NPC = SelectedTarget
			if not NPC then Status.Text = "Choose an ally first." return end
			if ActiveTracks[NPC] then pcall(function() ActiveTracks[NPC]:Stop(0.15) end) end
			if ActiveAnimations[NPC] then pcall(function() ActiveAnimations[NPC]:Destroy() end) end
			ActiveTracks[NPC], ActiveAnimations[NPC] = nil, nil
			Status.Text = "Stopped the scanner override for " .. NPC.Name .. ". The NPC controller may resume its normal animations."
		end))

		RefreshTargetLabel()
		Track(FriendlyFolder.ChildAdded:Connect(RefreshTargetLabel))
		Track(FriendlyFolder.ChildRemoved:Connect(RefreshTargetLabel))
		Track(Page.AncestryChanged:Connect(function(_, Parent)
			if not Parent then
				CancelScan = true
				StopScanHooks()
			end
		end))
	end, function(Err)
		warn("[Frosted NPC Avatar Changer] Animation Scanner failed to start:\n" .. SafeTraceback(tostring(Err), 2))
	end)
end


-- Frost effects: falling snow + shimmering primary buttons
do
	local Snow = Create("Frame", {
		Name = "Snow",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = 0,
		Parent = Main,
	})
	local Flakes = {}
	for Index = 1, 28 do
		local Flake = {
			X = math.random(),
			Y = math.random(),
			Speed = math.random(3, 9) / 100,
			Label = Create("TextLabel", {
				Size = UDim2.fromOffset(20, 20),
				BackgroundTransparency = 1,
				Text = "\u{2744}",
				TextSize = math.random(8, 18),
				TextColor3 = Index % 6 == 0 and Theme.Gold or Theme.Ice,
				TextTransparency = math.random(45, 80) / 100,
				ZIndex = 0,
				Parent = Snow,
			}),
		}
		Flakes[Index] = Flake
	end

	local Shimmers = {}
	for _, Object in ipairs(Main:GetDescendants()) do
		if Object:IsA("TextButton") then
			local Gradient = Object:FindFirstChildOfClass("UIGradient")
			if Gradient then
				table.insert(Shimmers, Gradient)
			end
		end
	end

	local Clock, SnowAnimClock = 0, 0
	Track(RunService.Heartbeat:Connect(function(Delta)
		if not Main.Visible then return end
		SnowAnimClock += Delta
		if SnowAnimClock < 1 / 20 then return end
		Delta = SnowAnimClock
		SnowAnimClock = 0
		Clock += Delta
		for Index, Flake in ipairs(Flakes) do
			Flake.Y = (Flake.Y + Flake.Speed * Delta) % 1
			Flake.Label.Position = UDim2.fromScale(Flake.X + math.sin(Clock + Index) * 0.025, Flake.Y)
			Flake.Label.Rotation = (Clock * 30 + Index * 40) % 360
		end
		for _, Gradient in ipairs(Shimmers) do
			Gradient.Offset = Vector2.new(math.sin(Clock * 1.6) * 0.35, 0)
		end
	end))
end

-- Draggable floating icon (tap = show/hide, rare 1 in N = video icon)
do
	local POS_FILE = "NPCAvatarChanger_IconPos.json"
	local SIZE = 76

	local Icon = Create("TextButton", {
		Name = "FloatToggle",
		Size = UDim2.fromOffset(SIZE, SIZE),
		Position = UDim2.fromOffset(12, 80),
		BackgroundColor3 = Theme.Background,
		Text = IconImage and "" or "\u{2744}",
		TextSize = 34,
		TextColor3 = Theme.Ice,
		AutoButtonColor = false,
		Parent = Gui,
	}, {
		Corner(20),
		Create("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = Color3.new(1, 1, 1), Thickness = 3 }),
	})
	local Ring = Create("UIGradient", {
		Color = ColorSequence.new(Theme.Ice, Theme.Accent2),
		Parent = Icon.UIStroke,
	})
	local RingAnimClock = 0
	Track(RunService.Heartbeat:Connect(function(Delta)
		RingAnimClock += Delta
		if RingAnimClock < 1 / 15 then return end
		Delta = RingAnimClock
		RingAnimClock = 0
		Ring.Rotation = (Ring.Rotation + Delta * 90) % 360
	end))

	local Picture = Create("ImageLabel", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Image = IconImage or "",
		ScaleType = Enum.ScaleType.Fit,
		Parent = Icon,
	})

	pcall(function()
		local Saved = HttpService:JSONDecode(readfile(POS_FILE))
		Icon.Position = UDim2.fromOffset(Saved[1], Saved[2])
	end)

	local function Clamp(X, Y)
		local Screen = Gui.AbsoluteSize
		local MaxX = math.max(0, Screen.X - Icon.Size.X.Offset)
		local MaxY = math.max(0, Screen.Y - Icon.Size.Y.Offset)
		Icon.Position = UDim2.fromOffset(math.clamp(X, 0, MaxX), math.clamp(Y, 0, MaxY))
	end
	task.defer(function()
		Clamp(Icon.Position.X.Offset, Icon.Position.Y.Offset)
	end)

	local Video, Close
	local function StopRare()
		if Video then
			pcall(function()
				Video:Destroy()
			end)
			if Close then
				pcall(function()
					Close:Destroy()
				end)
			end
			Video, Close = nil, nil
		end
		Icon.Size = UDim2.fromOffset(SIZE, SIZE)
		Picture.Visible = true
	end

	local function PlayRare()
		if Video then
			return true
		end
		local Available = {}
		pcall(function()
			for Index = 1, 4 do
				local File = Config.RareFolder .. "/rare" .. Index .. ".webm"
				if isfile(File) then
					table.insert(Available, { File = File, Height = Index == 1 and 144 or 192 })
				end
			end
		end)
		if #Available == 0 then
			return false
		end

		local Pick = Available[math.random(#Available)]
		local Ok = pcall(function()
			Icon.Size = UDim2.fromOffset(108, Pick.Height)
			Video = Create("VideoFrame", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Video = CustomAsset(Pick.File),
				Volume = Config.RareVolume,
				Looped = false,
				Parent = Icon,
			}, { Corner(20) })
			Close = Create("TextButton", {
				Size = UDim2.fromOffset(24, 24),
				Position = UDim2.new(1, -20, 0, -6),
				BackgroundColor3 = Theme.Bad,
				Text = "\u{D7}",
				Font = Enum.Font.GothamBold,
				TextSize = 16,
				TextColor3 = Color3.new(1, 1, 1),
				ZIndex = 5,
				Parent = Icon,
			}, { Corner(12) })
			Close.MouseButton1Click:Connect(StopRare)
			Video.Ended:Connect(StopRare)
			Picture.Visible = false
			Video:Play()
			local This = Video
			task.delay(12, function()
				if Video == This and This and not This.IsLoaded then
					StopRare()
				end
			end)
		end)
		if not Ok then
			StopRare()
			return false
		end
		Clamp(Icon.Position.X.Offset, Icon.Position.Y.Offset)
		ShowToast("\u{2744} Rare icon unlocked!", Theme.Warn)
		return true
	end

	local function RollRare()
		if math.random(1, Config.RareChance) == 1 then
			PlayRare()
		end
	end

	local Active, DragStart, StartPos, Moved
	Track(Icon.InputBegan:Connect(function(Input)
		if Input.UserInputType == Enum.UserInputType.MouseButton1
			or Input.UserInputType == Enum.UserInputType.Touch then
			Active, DragStart, Moved = Input, Input.Position, false
			StartPos = Vector2.new(Icon.Position.X.Offset, Icon.Position.Y.Offset)
		end
	end))
	Track(UserInputService.InputChanged:Connect(function(Input)
		if not Active then
			return
		end
		local IsMouse = Active.UserInputType == Enum.UserInputType.MouseButton1
			and Input.UserInputType == Enum.UserInputType.MouseMovement
		if IsMouse or Input == Active then
			local Delta = Input.Position - DragStart
			if Delta.Magnitude > 8 then
				Moved = true
			end
			if Moved then
				Clamp(StartPos.X + Delta.X, StartPos.Y + Delta.Y)
			end
		end
	end))
	Track(UserInputService.InputEnded:Connect(function(Input)
		if not Active then
			return
		end
		if Input == Active or (Active.UserInputType == Enum.UserInputType.MouseButton1
			and Input.UserInputType == Enum.UserInputType.MouseButton1) then
			Active = nil
			if Moved then
				pcall(function()
					writefile(POS_FILE, HttpService:JSONEncode({ Icon.Position.X.Offset, Icon.Position.Y.Offset }))
				end)
			else
				Main.Visible = not Main.Visible
				RollRare()
			end
		end
	end))

	local Preview = MakeButton(ToolsPage, "Preview rare icon", UDim2.fromOffset(12, 360), UDim2.new(1, -24, 0, 36), true)
	Track(Preview.MouseButton1Click:Connect(function()
		if not PlayRare() then
			ShowToast("Put rare1-4.webm in workspace/" .. Config.RareFolder, Theme.Bad)
		end
	end))

	RollRare()
end

SetStartupProgress(88, "Finalizing interface and startup settings...")

if Config.ApplyOnStart and Config.StartUserId then
	SetStartupProgress(93, "Applying configured startup avatar...")
	local Ok, Name = pcall(Players.GetNameFromUserIdAsync, Players, Config.StartUserId)
	if Ok and Name then
		UsernameBox.Text = Name
		local ApplyOk, ApplyErr = pcall(RunApply, Name, Config.StartUserId, Name, true)
		if not ApplyOk then
			warn("[Frosted NPC Avatar Changer] Startup avatar apply failed: " .. tostring(ApplyErr))
		end
	else
		warn("[Frosted NPC Avatar Changer] Could not resolve configured startup UserId: " .. tostring(Name))
	end
end

----------------------------------------------------------------
-- V6 "STUDIO" REDESIGN. Restyles the shell (window, title bar, sidebar) and then runs one
-- idempotent style pass over every page (cards, inputs, scrollbars, buttons). No control is
-- moved or removed, so every feature keeps its place and behaviour.
----------------------------------------------------------------
do local StudioOk, StudioErr = pcall(function()
	local Restyle = {}
	local RimStroke = Main:FindFirstChildOfClass("UIStroke")
	local RimGradient = RimStroke and RimStroke:FindFirstChildOfClass("UIGradient")
	State.Studio = Restyle

	-- Window: calm 1px rim instead of the spinning rainbow border, softer top light.
	pcall(function()
		RimStroke.Thickness = 1
		RimStroke.Transparency = 0.7
		RimGradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Theme.Accent1),
			ColorSequenceKeypoint.new(0.5, Theme.Ice),
			ColorSequenceKeypoint.new(1, Theme.Accent1),
		})
		local Light = Main:FindFirstChildOfClass("UIGradient")
		if Light then
			Light.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(226, 228, 238))
		end
	end)

	-- Title bar: brand mark, title + live breadcrumb, glow strip, hairline.
	local TitleLabel
	for _, Child in ipairs(TitleBar:GetChildren()) do
		if Child:IsA("TextLabel") and Child.Text == "Frosted NPC Avatar Changer" then TitleLabel = Child end
	end
	local Logo = TitleBar:FindFirstChild("Logo")
	local Crumb
	pcall(function()
		if Logo then
			Logo.Visible = true
			Logo.Size = UDim2.fromOffset(30, 30)
			Logo.Position = UDim2.fromOffset(12, 8)
		end
		if TitleLabel then
			TitleLabel.Position = UDim2.fromOffset(52, 5)
			TitleLabel.Size = UDim2.fromOffset(240, 20)
			TitleLabel.TextSize = 15
		end
		Crumb = Create("TextLabel", {
			Name = "Breadcrumb", Size = UDim2.fromOffset(240, 14), Position = UDim2.fromOffset(52, 26),
			BackgroundTransparency = 1, Text = "AVATAR STUDIO  \u{203A}  HOME", Font = Enum.Font.Code, TextSize = 9,
			TextColor3 = Theme.Muted, TextXAlignment = Enum.TextXAlignment.Left, Parent = TitleBar,
		})
		local Glow = Create("Frame", {
			Name = "TitleGlow", Size = UDim2.new(1, 0, 0, TITLE_H), BackgroundColor3 = Theme.Accent1,
			BackgroundTransparency = 0.88, BorderSizePixel = 0, ZIndex = 0, Parent = TitleBar,
		}, { Create("UIGradient", { Rotation = 0, Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.6, 0.85), NumberSequenceKeypoint.new(1, 1) }) }) })
		Restyle.Glow = Glow
	end)

	local Names = {
		Home = "HOME", Presets = "PRESETS", UserPresets = "MY PRESETS", Faces = "FACES", FacePresets = "FACE PRESETS",
		Saved = "SAVED", Gear = "GEAR", Accessories = "ACCESSORIES", Handles = "HANDLES", Clothing = "CLOTHING",
		Size = "SIZE", Effects = "EFFECTS", Tags = "TAGS", Settings = "SETTINGS", AnimationScanner = "ANIMATIONS",
		Changelog = "CHANGELOG", NPCs = "NPC BROWSER", Diagnostics = "DIAGNOSTICS", Feedback = "FEEDBACK", Owner = "OWNER", Control = "CONTROL", Appearance = "APPEARANCE",
	}
	local function SetCrumb(Tab)
		if Crumb then Crumb.Text = "AVATAR STUDIO  \u{203A}  " .. (Names[Tab] or tostring(Tab):upper()) end
	end
	local PreviousTabHook = State.OnTabChanged
	State.OnTabChanged = function(Tab)
		SetCrumb(Tab)
		if PreviousTabHook then PreviousTabHook(Tab) end
	end

	-- Sidebar: deeper surface, rounder, quieter rim.
	pcall(function()
		Sidebar.BackgroundColor3 = Theme.Card
		Sidebar.BackgroundTransparency = 0.15
		local Corner13 = Sidebar:FindFirstChildOfClass("UICorner")
		if Corner13 then Corner13.CornerRadius = UDim.new(0, 16) end
		local Rim = Sidebar:FindFirstChildOfClass("UIStroke")
		if Rim then Rim.Transparency = 0.92 end
	end)

	-- One pass over every object. Safe to run repeatedly (marks what it has styled).
	local function Style(Object)
		if Object:GetAttribute("Swatch") or Object:GetAttribute("StudioDone") then return end
		if Object:IsA("ScrollingFrame") then
			Object.ScrollBarThickness = math.min(Object.ScrollBarThickness == 0 and 0 or 3, 3)
			Object.ScrollBarImageColor3 = Theme.Accent1
			Object.ScrollBarImageTransparency = 0.35
		elseif Object:IsA("TextBox") then
			local Stroke = Object:FindFirstChildOfClass("UIStroke")
			if not Stroke then
				Stroke = Create("UIStroke", { Color = Theme.Ice, Thickness = 1, Transparency = 0.86,
					ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = Object })
			end
			local Rest, Rest2 = Stroke.Color, Stroke.Transparency
			Track(Object.Focused:Connect(function()
				Tween(Stroke, 0.15, { Color = Theme.Accent1, Transparency = 0.15 })
			end))
			Track(Object.FocusLost:Connect(function()
				Tween(Stroke, 0.2, { Color = Rest, Transparency = Rest2 })
			end))
		elseif (Object:IsA("Frame") or Object:IsA("TextButton")) and Object.BackgroundTransparency < 0.5
			and Object.BackgroundColor3 == Theme.Card and Object.Name ~= "AnimBG" then
			-- Card surfaces: consistent hairline rim and a minimum corner radius.
			local Radius = Object:FindFirstChildOfClass("UICorner")
			if Radius and Radius.CornerRadius.Offset >= 4 and Radius.CornerRadius.Offset < 12 and Object.AbsoluteSize.Y > 40 then
				Radius.CornerRadius = UDim.new(0, 12)
			end
			if not Object:FindFirstChildOfClass("UIStroke") and Object.AbsoluteSize.X > 60 and Object.AbsoluteSize.Y > 24 then
				Create("UIStroke", { Name = "StudioRim", Color = Theme.Ice, Thickness = 1, Transparency = 0.9,
					ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = Object })
			end
		end
		Object:SetAttribute("StudioDone", true)
	end

	function Restyle.Run()
		local Count = 0
		for _, Object in ipairs(Main:GetDescendants()) do
			if pcall(Style, Object) then Count += 1 end
		end
		return Count
	end

	-- Late-built UI (lists, result rows, dialogs) gets the same treatment, debounced.
	local Pending = false
	Track(Main.DescendantAdded:Connect(function()
		if Pending then return end
		Pending = true
		task.delay(0.15, function()
			Pending = false
			if Main.Parent then Restyle.Run() end
		end)
	end))

	-- Gradients are not recoloured by the theme engine, so refresh them on a theme change.
	local PreviousApplied = State.OnThemeApplied
	State.OnThemeApplied = function(...)
		if PreviousApplied then PreviousApplied(...) end
		pcall(function()
			RimGradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Theme.Accent1),
				ColorSequenceKeypoint.new(0.5, Theme.Ice),
				ColorSequenceKeypoint.new(1, Theme.Accent1),
			})
			if Restyle.Glow then Restyle.Glow.BackgroundColor3 = Theme.Accent1 end
			if Crumb then Crumb.TextColor3 = Theme.Muted end
		end)
	end

	-- V7 STATUS BAR: a 24px strip along the bottom of the window with live numbers.
	-- The window is 24px taller than V6 and every page is 24px shorter, so page layouts did not change.
	do
		local Bar = Create("Frame", {
			Name = "StatusBar", Size = UDim2.new(1, 0, 0, 24), Position = UDim2.new(0, 0, 1, -24), BackgroundColor3 = Theme.Card,
			BackgroundTransparency = 0.25, BorderSizePixel = 0, ZIndex = 5, Parent = Main,
		}, {
			Create("Frame", { Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = Theme.Ice, BackgroundTransparency = 0.9, BorderSizePixel = 0, ZIndex = 5 }),
		})
		local Dot = Create("Frame", {
			Size = UDim2.fromOffset(7, 7), Position = UDim2.new(0, 12, 0.5, -3), BackgroundColor3 = Theme.Good, BorderSizePixel = 0, ZIndex = 6, Parent = Bar,
		}, { Create("UICorner", { CornerRadius = UDim.new(1, 0) }) })
		local Left = Create("TextLabel", {
			Name = "StatusLeft", Size = UDim2.new(1, -250, 1, 0), Position = UDim2.fromOffset(26, 0), BackgroundTransparency = 1, Text = "",
			Font = Enum.Font.Code, TextSize = 10, TextColor3 = Theme.SubText, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 6, Parent = Bar,
		})
		local Right = Create("TextLabel", {
			Name = "StatusRight", Size = UDim2.fromOffset(220, 24), Position = UDim2.new(1, -232, 0, 0), BackgroundTransparency = 1, Text = "",
			Font = Enum.Font.Code, TextSize = 10, TextColor3 = Theme.Muted, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 6, Parent = Bar,
		})
		local Frames, Elapsed, FPS = 0, 0, 0
		local function Refresh()
			local Count = 0
			for _, NPC in ipairs(FriendlyFolder:GetChildren()) do
				if NPC:IsA("Model") then Count += 1 end
			end
			local Targets = 0
			if State.TargetMode == "selected" then
				for _, NPC in ipairs(FriendlyFolder:GetChildren()) do if State.Targets[NPC] then Targets += 1 end end
			end
			local Parts = {
				string.format("%d NPC%s", Count, Count == 1 and "" or "s"),
				State.TargetMode == "selected" and string.format("TARGET %d SELECTED", Targets) or "TARGET ALL",
				State.AutoApply and "AUTO-APPLY ON" or "AUTO-APPLY OFF",
				FPS .. " FPS",
			}
			if State.Undo then table.insert(Parts, "UNDO READY") end
			Left.Text = table.concat(Parts, "  \u{2022}  ")
			Dot.BackgroundColor3 = Count > 0 and Theme.Good or Theme.Warn
			Right.Text = string.format("%s hides / shows  \u{2022}  V7", Config.ToggleKey.Name)
		end
		Track(RunService.Heartbeat:Connect(function(Delta)
			Frames += 1
			Elapsed += Delta
			if Elapsed < 0.5 then return end
			FPS = math.floor(Frames / Elapsed + 0.5)
			Frames, Elapsed = 0, 0
			if Main.Visible then pcall(Refresh) end
		end))
		pcall(Refresh)
	end

	local Ok, Err = pcall(Restyle.Run)
	if not Ok then warn("[Frosted NPC Avatar Changer] Studio restyle skipped: " .. tostring(Err)) end
end)
if not StudioOk then warn("[Frosted NPC Avatar Changer] Studio redesign failed: " .. tostring(StudioErr)) end end

-- The Settings page now holds more than one screen of controls: move everything on it into a scrolling
-- host (positions are unchanged) and keep moving anything added to the page later.
do
	local Host = Create("ScrollingFrame", {
		Name = "SettingsScroll", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0,
		ScrollBarThickness = 3, ScrollBarImageColor3 = Theme.Accent1, ScrollingDirection = Enum.ScrollingDirection.Y,
		CanvasSize = UDim2.fromOffset(0, 720), Parent = ToolsPage,
	})
	for _, Child in ipairs(ToolsPage:GetChildren()) do
		if Child ~= Host and Child:IsA("GuiObject") then Child.Parent = Host end
	end
	Track(ToolsPage.ChildAdded:Connect(function(Child)
		if Child ~= Host and Child:IsA("GuiObject") then Child.Parent = Host end
	end))
end

SetStartupProgress(97, "Applying saved settings and completing startup checks...")
if State.ApplySavedTheme then
	local Ok, Err = pcall(State.ApplySavedTheme)
	if not Ok then warn("[Frosted NPC Avatar Changer] Saved theme not applied: " .. tostring(Err)) end
end

end, function(Err)
	return SafeTraceback(tostring(Err), 2)
end) -- end of main xpcall

if ScriptOk then
	SetStartupProgress(100, "Startup setup and configured fixes completed • interface ready")
	task.wait(0.25)
	CloseStartupLoader(false)
else
	CloseStartupLoader(true, ScriptErr)
end

if not ScriptOk then
	warn("[NPC Avatar Changer] Error: " .. tostring(ScriptErr))
	pcall(function()
		StarterGui:SetCore("SendNotification", {
			Title = "NPC Avatar Changer error",
			Text = tostring(ScriptErr):sub(1, 220),
			Duration = 20,
		})
	end)
end

-- OSCAR'S V6 FEATURES MOUNT INTO FROSTED'S EXISTING GUI
-- This runs outside the main setup scope, so use Instance.new rather than
-- the setup-local Create() helper or Theme table.
task.spawn(function()
	local sharedEnv = (getgenv and getgenv()) or _G
	local page = sharedEnv.FrostedOscarPage
	local status
	if page then
		status = Instance.new("TextLabel")
		status.Name = "OscarLoadStatus"
		status.Size = UDim2.new(1, -32, 0, 110)
		status.Position = UDim2.fromOffset(16, 16)
		status.BackgroundTransparency = 1
		status.TextColor3 = Color3.fromRGB(235, 235, 235)
		status.TextSize = 16
		status.TextWrapped = true
		status.Text = "Loading Oscar's Tools..."
		status.Font = Enum.Font.GothamMedium
		status.ZIndex = 100
		status.Parent = page
	end
	local ok, err = pcall(function()
		assert(page and page.Parent, "Frosted Oscar page was not created")
		local url = "https://raw.githubusercontent.com/epiczw2111/Burgergame/main/Oscars_Cool_Panel_V6_Feature_Pack.lua"
		local source = game:HttpGet(url)
		local chunk, compileError = loadstring(source)
		assert(chunk, compileError)
		chunk()
	end)
	if not ok then
		local message = "[Oscar's Tools] Load failed: " .. tostring(err)
		warn("[Frosted NPC Avatar Changer] " .. message)
		if status and status.Parent then status.Text = message end
	elseif status and status.Parent then
		status:Destroy()
	end
end)