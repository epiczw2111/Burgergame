	local SearchBox = Input(AccessoriesPage, "Search accessories", UDim2.fromOffset(12, 6), UDim2.new(1, -24, 0, 34))
	local Grid = Create("Frame", {
		Size = UDim2.new(1, -24, 0, 236),
		Position = UDim2.fromOffset(12, 46),
		BackgroundTransparency = 1,
		Parent = AccessoriesPage,
	}, {
		Create("UIGridLayout", {
			CellSize = UDim2.new(0.333, -5, 0, 72),
			CellPadding = UDim2.fromOffset(6, 6),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})
	local Status = Create("TextLabel", {
		Size = UDim2.new(1, -24, 0, 22),
		Position = UDim2.fromOffset(12, 286),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		TextSize = 11,
		TextColor3 = Theme.SubText,
		Text = "Loading hair accessories...",
		TextXAlignment = Enum.TextXAlignment.Center,
		Parent = AccessoriesPage,
	})
	local Previous = MakeButton(AccessoriesPage, "Previous", UDim2.fromOffset(12, 312), UDim2.fromOffset(94, 32), false)
	local Next = MakeButton(AccessoriesPage, "Next", UDim2.new(1, -106, 0, 312), UDim2.fromOffset(94, 32), false)
	local EquipButton = MakeButton(AccessoriesPage, "Equip on eligible NPCs", UDim2.fromOffset(12, 352), UDim2.new(1, -24, 0, 38), true)
	local SelectedLabel = Create("TextLabel", {
		Size = UDim2.new(1, -24, 0, 20),
		Position = UDim2.fromOffset(12, 394),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		TextSize = 10,
		TextColor3 = Theme.SubText,
		Text = "Nothing selected",
		TextXAlignment = Enum.TextXAlignment.Center,
		Parent = AccessoriesPage,
	})

	local SearchBox = Input(AccessoriesPage, "Search cosmetic items...", UDim2.fromOffset(12, 6), UDim2.new(1, -24, 0, 34))
	local CategoryBar = Create("Frame", {
		Size = UDim2.new(1, -24, 0, 30),
		Position = UDim2.fromOffset(12, 46),
		BackgroundTransparency = 1,
		Parent = AccessoriesPage,
	})
	local CategoryLayout = Create("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		Padding = UDim.new(0, 6),
		Parent = CategoryBar,
	})
	local Grid = Create("Frame", {
		Size = UDim2.new(1, -24, 0, 202),
		Position = UDim2.fromOffset(12, 82),
		BackgroundTransparency = 1,
		Parent = AccessoriesPage,
	}, {
		Create("UIGridLayout", {
			CellSize = UDim2.new(0.333, -5, 0, 64),
			CellPadding = UDim2.fromOffset(6, 6),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})
	local Status = Create("TextLabel", {
		Size = UDim2.new(1, -24, 0, 22),
		Position = UDim2.fromOffset(12, 286),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		TextSize = 10,
		TextColor3 = Theme.SubText,
		Text = "Connecting to Roblox catalog...",
		TextXAlignment = Enum.TextXAlignment.Center,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = AccessoriesPage,
	})
	local Previous = MakeButton(AccessoriesPage, "‹  Previous", UDim2.fromOffset(12, 312), UDim2.fromOffset(104, 32), false)
	local Next = MakeButton(AccessoriesPage, "Next  ›", UDim2.new(1, -116, 0, 312), UDim2.fromOffset(104, 32), false)
	local EquipButton = MakeButton(AccessoriesPage, "EQUIP ON ELIGIBLE NPCs", UDim2.fromOffset(12, 352), UDim2.new(1, -24, 0, 38), true)
	local SelectedLabel = Create("TextLabel", {
		Size = UDim2.new(1, -24, 0, 20),
		Position = UDim2.fromOffset(12, 394),
		BackgroundTransparency = 1,
		Font = Enum.Font.Gotham,
		TextSize = 10,
		TextColor3 = Theme.SubText,
		Text = "Choose an item to preview its name here",
		TextXAlignment = Enum.TextXAlignment.Center,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = AccessoriesPage,
	})

	local CatalogItems, CurrentPage, SelectedAccessory = {}, 1, nil
	local ActiveCategory = "All"
	local CategoryButtons = {}
	local CategoryNames = { "All", "Hair", "Neck", "Front" }
	for _, Name in ipairs(CategoryNames) do
		local Button = Create("TextButton", {
			Size = UDim2.fromOffset(Name == "All" and 48 or 66, 28),
			BackgroundColor3 = Name == "All" and Theme.CardHover or Theme.Card,
			Text = Name,
			Font = Enum.Font.GothamBold,
			TextSize = 10,
			TextColor3 = Theme.Text,
			AutoButtonColor = false,
			Parent = CategoryBar,
		}, { Corner(8), Create("UIStroke", { Color = Theme.Ice, Transparency = Name == "All" and 0.35 or 0.82, Thickness = 1 }) })
		CategoryButtons[Name] = Button
	end
	local function ClearTiles()
		for _, Child in ipairs(Grid:GetChildren()) do
			if Child:IsA("GuiButton") then Child:Destroy() end
		end
	end

	local function RenderAccessories()
		ClearTiles()
		local Query = SearchBox.Text:lower()
		local Filtered = {}
		for _, Item in ipairs(CatalogItems) do
			local MatchesCategory = ActiveCategory == "All" or Item.Category == ActiveCategory
			if MatchesCategory and Item.Name:lower():find(Query, 1, true) then
				table.insert(Filtered, Item)
			end
		end
		local PageCount = math.max(1, math.ceil(#Filtered / 9))
		CurrentPage = math.clamp(CurrentPage, 1, PageCount)
		Status.Text = string.format("%d cosmetics  •  Page %d of %d", #Filtered, CurrentPage, PageCount)
		for Index = (CurrentPage - 1) * 9 + 1, math.min(CurrentPage * 9, #Filtered) do
			local Item = Filtered[Index]
			local IsSelected = SelectedAccessory and SelectedAccessory.Id == Item.Id
			local Tile = Create("TextButton", {
				BackgroundColor3 = IsSelected and Theme.CardHover or Theme.Card,
				Text = "",
				AutoButtonColor = false,
				LayoutOrder = Index,
				Parent = Grid,
			}, {
				Corner(10),
				Create("UIStroke", {
					Color = IsSelected and Theme.Good or Theme.Ice,
					Thickness = IsSelected and 2 or 1,
					Transparency = IsSelected and 0.05 or 0.78,
				}),
			})
			Create("ImageLabel", {
				Size = UDim2.fromOffset(50, 50),
				Position = UDim2.fromOffset(6, 7),
				BackgroundColor3 = Theme.CardHover,
				BackgroundTransparency = 0.15,
				Image = "rbxthumb://type=Asset&id=" .. tostring(Item.Id) .. "&w=150&h=150",
				ScaleType = Enum.ScaleType.Fit,
				Parent = Tile,
			}, { Corner(8) })
			Create("TextLabel", {
				Size = UDim2.new(1, -64, 1, -10),
				Position = UDim2.fromOffset(60, 5),
				BackgroundTransparency = 1,
				Font = Enum.Font.GothamMedium,
				TextSize = 10,
				TextWrapped = true,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Center,
				Text = Item.Name,
				TextColor3 = Theme.Text,
				Parent = Tile,
			})
			Track(Tile.MouseButton1Click:Connect(function()
				SelectedAccessory = Item
				SelectedLabel.Text = "SELECTED  •  " .. Item.Category:upper() .. "  •  " .. Item.Name
				RenderAccessories()
			end))
		end
		if #Filtered == 0 then
			Status.Text = #CatalogItems == 0 and "No catalog items loaded yet" or "No matches — try another search"
		end
	end

	for Name, Button in pairs(CategoryButtons) do
		Track(Button.MouseButton1Click:Connect(function()
			ActiveCategory = Name
			CurrentPage = 1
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
		Status.Text = "Searching Roblox catalog..."
		local AvatarEditorService = game:GetService("AvatarEditorService")
		local Categories = {
			{ Name = "Hair", AssetType = Enum.AvatarAssetType.HairAccessory },
			{ Name = "Neck", AssetType = Enum.AvatarAssetType.NeckAccessory },
			{ Name = "Front", AssetType = Enum.AvatarAssetType.FrontAccessory },
		}
		local LoadedAny, Errors = false, {}
		table.clear(CatalogItems)
		for _, Category in ipairs(Categories) do
			local Ok, Result = pcall(function()
				local Params = CatalogSearchParams.new()
				Params.AssetTypes = { Category.AssetType }
				Params.Limit = 30
				local Pages = AvatarEditorService:SearchCatalogAsync(Params)
				return Pages:GetCurrentPage()
			end)
			if Ok and type(Result) == "table" then
				LoadedAny = true
				for _, Item in ipairs(Result) do
					local ItemId = tonumber(Item.Id or Item.id)
					local ItemName = Item.Name or Item.name
					if ItemId and type(ItemName) == "string" then
						table.insert(CatalogItems, {
							Id = ItemId,
							Name = ItemName,
							Category = Category.Name,
						})
					end
				end
			else
				table.insert(Errors, Category.Name .. ": " .. tostring(Result))
			end
		end
		if not LoadedAny then
			local Detail = table.concat(Errors, " | ")
			Status.Text = "Catalog blocked/failed: " .. (Detail ~= "" and Detail or "No results returned")
			warn("[Frosted NPC Avatar Changer] Catalog search failed: " .. Status.Text)
			return
		end
		table.sort(CatalogItems, function(A, B)
			return A.Name:lower() < B.Name:lower()
		end)
		CurrentPage = 1
		RenderAccessories()
		if #Errors > 0 then
			Status.Text = string.format("%d cosmetics loaded • Some categories unavailable", #CatalogItems)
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
		local Found, Seen = {}, {}
		for _, Object in ipairs(NPCFolders:GetDescendants()) do
			if Object:IsA("Model") and not Seen[Object] and not IsUnderEnemyFolder(Object)
				and Object:FindFirstChildOfClass("Humanoid") then
				local HasModelAncestor = false
				local Parent = Object.Parent
				while Parent and Parent ~= NPCFolders do
					if Parent:IsA("Model") and Parent:FindFirstChildOfClass("Humanoid") then
						HasModelAncestor = true
						break
					end
					Parent = Parent.Parent
				end
				if not HasModelAncestor then
					Seen[Object] = true
					table.insert(Found, Object)
				end
			end
		end
		return Found
	end

	local function EquipSelectedAccessory()
		if not SelectedAccessory then
			ShowToast("Select a cosmetic accessory first", Theme.Warn)
			return
		end
		task.spawn(function()
			ShowToast("Loading " .. SelectedAccessory.Name .. "...")
			local Ok, Objects = pcall(function()
				return game:GetObjects("rbxassetid://" .. tostring(SelectedAccessory.Id))
			end)
			if not Ok or type(Objects) ~= "table" then
				ShowToast("That accessory could not be loaded", Theme.Bad)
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
				ShowToast("Catalog item was not an accessory", Theme.Bad)
				return
			end

			local Applied = 0
			for _, NPC in ipairs(GetEligibleNPCs()) do
				local Humanoid = NPC:FindFirstChildOfClass("Humanoid")
				if Humanoid then
					for _, Existing in ipairs(NPC:GetChildren()) do
						if Existing:IsA("Accessory") and Existing:GetAttribute("FrostedCatalogAccessory") then
							Existing:Destroy()
						end
					end
					local Clone = SourceAccessory:Clone()
					Clone:SetAttribute("FrostedCatalogAccessory", true)
					Clone:SetAttribute("FrostedCatalogAssetId", SelectedAccessory.Id)
					Clone:SetAttribute("FrostedCatalogCategory", SelectedAccessory.Category or "Accessory")
					local Added = pcall(function()
						Humanoid:AddAccessory(Clone)
					end)
					if Added and Clone.Parent == NPC then
						Applied += 1
					else
						Clone:Destroy()
					end
				end
			end
			for _, Object in ipairs(Objects) do Object:Destroy() end
			ShowToast(string.format("%s equipped on %d NPC(s) (EnemyFolder excluded)", SelectedAccessory.Name, Applied),
				Applied > 0 and Theme.Good or Theme.Warn)
		end)
	end

	Track(SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
		CurrentPage = 1
		RenderAccessories()
	end))
	Track(Previous.MouseButton1Click:Connect(function()
		CurrentPage = math.max(1, CurrentPage - 1)
		RenderAccessories()
	end))
	Track(Next.MouseButton1Click:Connect(function()
		CurrentPage += 1
		RenderAccessories()
	end))
	Track(EquipButton.MouseButton1Click:Connect(EquipSelectedAccessory))
	local Refresh = MakeButton(AccessoriesPage, "↻  SEARCH", UDim2.new(0.5, -52, 0, 312), UDim2.fromOffset(104, 32), false)
	Track(Refresh.MouseButton1Click:Connect(FetchHairCatalog))
	task.spawn(FetchHairCatalog)
end


end, function(Err)
	warn("[Frosted NPC Avatar Changer] Tool Changer / Size / Effects / Tags failed to start:\n" .. debug.traceback(tostring(Err), 2))
end)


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

	local Clock = 0
	Track(RunService.Heartbeat:Connect(function(Delta)
		if not Main.Visible then
			return
		end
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
	Track(RunService.Heartbeat:Connect(function(Delta)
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

SetStartupProgress(92, "Finalizing features and startup settings...")

if Config.ApplyOnStart and Config.StartUserId then
	task.spawn(function()
		local Ok, Name = pcall(Players.GetNameFromUserIdAsync, Players, Config.StartUserId)
		if Ok and Name then
			UsernameBox.Text = Name
			RunApply(Name, Config.StartUserId, Name)
		end
	end)
end

end, function(Err)
	return debug.traceback(tostring(Err), 2)
end) -- end of main xpcall

if ScriptOk then
	SetStartupProgress(100, "All startup checks passed • interface ready")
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