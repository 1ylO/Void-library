--// gamesense.lua library
--// Paste this into a pastebin/github raw and loadstring() it
--// Returns the Library table

local s_players      = game:GetService("Players")
local s_tweenservice = game:GetService("TweenService")
local s_runservice   = game:GetService("RunService")
local s_coregui      = game:GetService("CoreGui")
local s_uis          = game:GetService("UserInputService")

LOCALPLAYER = s_players.LocalPlayer
MOUSE       = LOCALPLAYER:GetMouse()
VIEWPORT    = workspace.CurrentCamera.ViewportSize
TWEENINFO   = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)

local function _internal_gettime()
	return os.date("%H:%M:%S", os.time())
end
local function _internal_randomstr(len)
	len = len or 50
	local sets = {{97,122},{65,90},{48,57}}
	local str = ""
	for i = 1, len do
		math.randomseed(os.clock()^5)
		local charset = sets[math.random(1,#sets)]
		str = str..string.char(math.random(charset[1],charset[2]))
	end
	return str
end

-- ============================================================
-- NOTIF / WATERMARK GUI INSTANCES
-- ============================================================
local Converted = {
	["_gamesense.lua"] = Instance.new("ScreenGui"),
	["_watermark"]     = Instance.new("TextLabel"),
	["_notifs"]        = Instance.new("Frame"),
	["_Template"]      = Instance.new("Frame"),
	["_game"]          = Instance.new("TextLabel"),
	["_Description"]   = Instance.new("TextLabel"),
	["_UIStroke"]      = Instance.new("UIStroke"),
	["_timestamp"]     = Instance.new("TextLabel"),
	["_UIListLayout"]  = Instance.new("UIListLayout"),
	["_assets"]        = Instance.new("Folder"),
	["_notif"]         = Instance.new("Sound"),
}

Converted["_gamesense.lua"].IgnoreGuiInset  = true
Converted["_gamesense.lua"].ScreenInsets    = Enum.ScreenInsets.DeviceSafeInsets
Converted["_gamesense.lua"].ZIndexBehavior  = Enum.ZIndexBehavior.Sibling
Converted["_gamesense.lua"].Name            = "gamesense_".._internal_randomstr(32)
Converted["_gamesense.lua"].Parent          = s_runservice:IsStudio()
	and s_players.LocalPlayer:WaitForChild("PlayerGui")
	or (gethui and gethui()) or s_coregui

Converted["_watermark"].Font               = Enum.Font.RobotoMono
Converted["_watermark"].RichText           = true
Converted["_watermark"].Text               = "<font color=\"#31ff42\">gamesense</font> | loading... | 00:00:00"
Converted["_watermark"].TextColor3         = Color3.fromRGB(255,255,255)
Converted["_watermark"].TextSize           = 12
Converted["_watermark"].AutomaticSize      = Enum.AutomaticSize.XY
Converted["_watermark"].BackgroundColor3   = Color3.fromRGB(26,26,26)
Converted["_watermark"].BorderColor3       = Color3.fromRGB(99,99,99)
Converted["_watermark"].Position           = UDim2.new(1,-230,0,8)
Converted["_watermark"].Size               = UDim2.new(0,221,0,29)
Converted["_watermark"].Name               = "watermark"
Converted["_watermark"].Parent             = Converted["_gamesense.lua"]

Converted["_notifs"].AnchorPoint           = Vector2.new(1,1)
Converted["_notifs"].BackgroundTransparency = 1
Converted["_notifs"].BorderSizePixel       = 0
Converted["_notifs"].ClipsDescendants      = true
Converted["_notifs"].Position              = UDim2.new(1,-25,1,-25)
Converted["_notifs"].Size                  = UDim2.new(0,296,0,578)
Converted["_notifs"].ZIndex                = 5
Converted["_notifs"].Name                  = "notifs"
Converted["_notifs"].Parent                = Converted["_gamesense.lua"]

Converted["_Template"].AnchorPoint         = Vector2.new(0.5,0.5)
Converted["_Template"].BackgroundColor3    = Color3.fromRGB(21,21,20)
Converted["_Template"].BorderSizePixel     = 0
Converted["_Template"].Position            = UDim2.new(0.5,0,0.9,0)
Converted["_Template"].Size                = UDim2.new(0,295,0,91)
Converted["_Template"].Visible             = false
Converted["_Template"].ZIndex              = 100
Converted["_Template"].Name                = "Template"
Converted["_Template"].Parent              = Converted["_notifs"]

Converted["_game"].Font                    = Enum.Font.RobotoMono
Converted["_game"].Text                    = "game<font color=\"#31ff42\">sense</font>"
Converted["_game"].TextColor3              = Color3.fromRGB(255,255,255)
Converted["_game"].TextSize                = 18
Converted["_game"].TextXAlignment          = Enum.TextXAlignment.Left
Converted["_game"].BackgroundTransparency  = 1
Converted["_game"].BorderSizePixel         = 0
Converted["_game"].Position                = UDim2.new(0.04,-4,0.1,0)
Converted["_game"].Size                    = UDim2.new(0,200,0,26)
Converted["_game"].RichText                = true
Converted["_game"].Name                    = "game"
Converted["_game"].Parent                  = Converted["_Template"]

Converted["_Description"].Font             = Enum.Font.RobotoMono
Converted["_Description"].Text             = ""
Converted["_Description"].TextColor3       = Color3.fromRGB(168,168,168)
Converted["_Description"].TextSize         = 13
Converted["_Description"].TextWrapped      = true
Converted["_Description"].TextXAlignment   = Enum.TextXAlignment.Left
Converted["_Description"].TextYAlignment   = Enum.TextYAlignment.Top
Converted["_Description"].BackgroundTransparency = 1
Converted["_Description"].BorderSizePixel  = 0
Converted["_Description"].Position         = UDim2.new(0.04,-4,0.38,0)
Converted["_Description"].Size             = UDim2.new(0,262,0,44)
Converted["_Description"].Name             = "Description"
Converted["_Description"].Parent           = Converted["_Template"]

Converted["_UIStroke"].ApplyStrokeMode     = Enum.ApplyStrokeMode.Border
Converted["_UIStroke"].Color               = Color3.fromRGB(99,99,99)
Converted["_UIStroke"].LineJoinMode        = Enum.LineJoinMode.Bevel
Converted["_UIStroke"].Parent              = Converted["_Template"]

Converted["_timestamp"].Font               = Enum.Font.RobotoMono
Converted["_timestamp"].Text               = "00:00:00"
Converted["_timestamp"].TextColor3         = Color3.fromRGB(168,168,168)
Converted["_timestamp"].TextSize           = 11
Converted["_timestamp"].TextXAlignment     = Enum.TextXAlignment.Right
Converted["_timestamp"].BackgroundTransparency = 1
Converted["_timestamp"].BorderSizePixel    = 0
Converted["_timestamp"].Position           = UDim2.new(1,-220,1,-16)
Converted["_timestamp"].Size               = UDim2.new(0,215,0,13)
Converted["_timestamp"].Name               = "timestamp"
Converted["_timestamp"].Parent             = Converted["_Template"]

Converted["_UIListLayout"].Padding             = UDim.new(0,6)
Converted["_UIListLayout"].HorizontalAlignment = Enum.HorizontalAlignment.Right
Converted["_UIListLayout"].SortOrder          = Enum.SortOrder.LayoutOrder
Converted["_UIListLayout"].VerticalAlignment  = Enum.VerticalAlignment.Bottom
Converted["_UIListLayout"].Parent             = Converted["_notifs"]

Converted["_assets"].Name   = "assets"
Converted["_assets"].Parent = Converted["_notifs"]

Converted["_notif"].RollOffMode = Enum.RollOffMode.InverseTapered
Converted["_notif"].SoundId     = "rbxassetid://131303727931519"
Converted["_notif"].Name        = "notif"
Converted["_notif"].Parent      = Converted["_assets"]

-- ============================================================
-- NOTIF LIB
-- ============================================================
local notif_lib  = {}
local baseNotif  = Converted["_Template"]
local notifSound = Converted["_notif"]

local function tweenNotif(obj, t, dir)
	dir = dir or "in"
	local startT = (dir=="in") and 1 or 0
	local endT   = (dir=="in") and 0 or 1
	obj.BackgroundTransparency = startT
	local ti = TweenInfo.new(t, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
	game:GetService("TweenService"):Create(obj, ti, {BackgroundTransparency=endT}):Play()
	if dir=="out" then
		for _,e in pairs(obj:GetDescendants()) do
			if e:IsA("TextLabel") then
				game:GetService("TweenService"):Create(e,ti,{TextTransparency=endT}):Play()
			elseif e:IsA("ImageLabel") or e:IsA("ImageButton") then
				game:GetService("TweenService"):Create(e,ti,{ImageTransparency=endT}):Play()
			elseif e:IsA("UIStroke") then
				game:GetService("TweenService"):Create(e,ti,{Transparency=endT}):Play()
			end
		end
	end
end

function notif_lib:MakeNotification(t)
	local text = t.Description or "Notification"
	local dur  = t.Duration    or 5
	local n    = baseNotif:Clone()
	n.Parent           = Converted["_notifs"]
	n.Description.Text = text
	n.timestamp.Text   = _internal_gettime()
	n.Visible          = true
	n.Name             = "gs_notif_".._internal_randomstr(8)
	local holder = Converted["_notifs"]
	local layout = holder.UIListLayout
	local lo     = layout.Padding.Offset
	for _,v in ipairs(holder:GetChildren()) do
		if v~=baseNotif and v~=n and v~=layout and v:IsA("Frame") then
			lo = v.LayoutOrder+1
			tweenNotif(v,0.25)
		end
	end
	n.LayoutOrder = lo
	notifSound:Play()
	tweenNotif(n,0.5,"in")
	spawn(function()
		wait(dur)
		tweenNotif(n,0.5,"out")
		wait(0.5)
		n:Destroy()
	end)
end

-- watermark tick
coroutine.wrap(function()
	local wt = Converted["_watermark"]
	local dn = s_players.LocalPlayer.DisplayName
	s_runservice.Heartbeat:Connect(function()
		wt.Text = string.format(
			"<font color=\"#31ff42\">gamesense</font> | %s | %s",
			dn, _internal_gettime()
		)
	end)
end)()

-- ============================================================
-- LIBRARY
-- ============================================================
local Library = {}

function Library:_validate(defaults, options)
	for k,v in pairs(defaults) do
		if options[k]==nil then options[k]=v end
	end
	return options
end

function Library:_tween(obj, goal, cb)
	local tw = s_tweenservice:Create(obj, TWEENINFO, goal)
	tw.Completed:Connect(cb or function() end)
	tw:Play()
end

function Library:Notify(options)
	local o = Library:_validate({Description="Notification.",Duration=5}, options or {})
	notif_lib:MakeNotification(o)
end

function Library:New(options)
	local GUI_OPTIONS = Library:_validate({Name="gamesense.lua",Padding=6}, options or {})
	local GUI = {CurrentTab=nil}

	GUI["1"] = Instance.new("ScreenGui",
		s_runservice:IsStudio()
		and s_players.LocalPlayer:WaitForChild("PlayerGui")
		or (gethui and gethui()) or s_coregui)
	GUI["1"].IgnoreGuiInset = true
	GUI["1"].ScreenInsets   = Enum.ScreenInsets.DeviceSafeInsets
	GUI["1"].Name           = "gamesense_window"
	GUI["1"].ZIndexBehavior = Enum.ZIndexBehavior.Sibling

	-- Main window  800 x 500
	GUI["2"] = Instance.new("Frame", GUI["1"])
	GUI["2"].BorderSizePixel  = 2
	GUI["2"].BackgroundColor3 = Color3.fromRGB(22,22,21)
	GUI["2"].Size             = UDim2.new(0,800,0,500)
	GUI["2"].Position         = UDim2.fromOffset(
		math.clamp((VIEWPORT.X/2)-400, 0, VIEWPORT.X-800),
		math.clamp((VIEWPORT.Y/2)-250, 0, VIEWPORT.Y-500)
	)
	GUI["2"].BorderColor3 = Color3.fromRGB(100,100,100)
	GUI["2"].Name         = "gamesense window"

	-- Titlebar
	GUI["3a"] = Instance.new("Frame", GUI["2"])
	GUI["3a"].BorderSizePixel        = 0
	GUI["3a"].BackgroundColor3       = Color3.fromRGB(94,94,94)
	GUI["3a"].BackgroundTransparency = 0.9
	GUI["3a"].Size                   = UDim2.new(1,0,0,44)
	GUI["3a"].Name                   = "titlebar"

	-- Separator
	local sep = Instance.new("Frame", GUI["2"])
	sep.BorderSizePixel  = 0
	sep.BackgroundColor3 = Color3.fromRGB(54,54,54)
	sep.Size             = UDim2.new(1,0,0,1)
	sep.Position         = UDim2.new(0,0,0,44)

	-- Title text
	local titleName = GUI_OPTIONS["Name"]
	if string.sub(titleName,1,9)=="gamesense" then
		titleName = string.gsub(titleName,"gamesense","game<font color=\"#31ff42\">sense</font>")
	end
	GUI["3c"] = Instance.new("TextLabel", GUI["3a"])
	GUI["3c"].BorderSizePixel        = 0
	GUI["3c"].TextXAlignment         = Enum.TextXAlignment.Left
	GUI["3c"].BackgroundTransparency = 1
	GUI["3c"].TextSize               = 18
	GUI["3c"].FontFace               = Font.new([[rbxasset://fonts/families/RobotoMono.json]])
	GUI["3c"].TextColor3             = Color3.fromRGB(255,255,255)
	GUI["3c"].Size                   = UDim2.new(0,400,0,26)
	GUI["3c"].Position               = UDim2.new(0,12,0.5,-13)
	GUI["3c"].Text                   = titleName
	GUI["3c"].RichText               = true

	-- Close button
	GUI["3d"] = Instance.new("ImageButton", GUI["3a"])
	GUI["3d"].Image                = "rbxassetid://11293981586"
	GUI["3d"].Size                 = UDim2.new(0,18,0,18)
	GUI["3d"].BackgroundTransparency = 1
	GUI["3d"].Position             = UDim2.new(1,-28,0.5,-9)
	GUI["3d"].MouseButton1Click:Connect(function()
		GUI["2"].Visible = false
	end)

	-- K to reopen
	s_uis.InputBegan:Connect(function(input, gpe)
		if gpe then return end
		if input.KeyCode==Enum.KeyCode.K then
			GUI["2"].Visible = not GUI["2"].Visible
		end
	end)

	-- Drag
	do
		local dragging, dragStart, startPos = false, nil, nil
		local hovering = false
		GUI["3a"].MouseEnter:Connect(function() hovering=true  end)
		GUI["3a"].MouseLeave:Connect(function() hovering=false end)
		s_uis.InputBegan:Connect(function(input, gpe)
			if gpe then return end
			if input.UserInputType==Enum.UserInputType.MouseButton1 and hovering then
				dragging  = true
				dragStart = input.Position
				startPos  = GUI["2"].Position
			end
		end)
		s_uis.InputChanged:Connect(function(input)
			if dragging and input.UserInputType==Enum.UserInputType.MouseMovement then
				local d = input.Position - dragStart
				GUI["2"].Position = UDim2.new(
					startPos.X.Scale, startPos.X.Offset+d.X,
					startPos.Y.Scale, startPos.Y.Offset+d.Y
				)
			end
		end)
		s_uis.InputEnded:Connect(function(input)
			if input.UserInputType==Enum.UserInputType.MouseButton1 then
				dragging=false
			end
		end)
	end

	function GUI:Destroy() GUI["2"]:Destroy() end

	-- Tab selector bar
	GUI["29"] = Instance.new("Frame", GUI["2"])
	GUI["29"].BorderSizePixel        = 0
	GUI["29"].BackgroundTransparency = 1
	GUI["29"].Size                   = UDim2.new(1,-20,0,26)
	GUI["29"].Position               = UDim2.new(0,10,0,52)
	GUI["29"].Name                   = "tab selector"

	local tabLayout = Instance.new("UIListLayout", GUI["29"])
	tabLayout.Padding           = UDim.new(0,5)
	tabLayout.SortOrder         = Enum.SortOrder.LayoutOrder
	tabLayout.FillDirection     = Enum.FillDirection.Horizontal
	tabLayout.VerticalAlignment = Enum.VerticalAlignment.Center

	-- ----------------------------------------------------------------
	function GUI:CreateTab(options)
		options = Library:_validate({Name="Tab"}, options or {})
		local Tab = {Hover=false, Active=false}

		-- Tab button
		Tab["2a"] = Instance.new("TextButton", GUI["29"])
		Tab["2a"].TextTruncate         = Enum.TextTruncate.AtEnd
		Tab["2a"].BorderSizePixel      = 0
		Tab["2a"].TextSize             = 12
		Tab["2a"].TextColor3           = Color3.fromRGB(228,228,228)
		Tab["2a"].BackgroundColor3     = Color3.fromRGB(26,26,26)
		Tab["2a"].FontFace             = Font.new([[rbxasset://fonts/families/RobotoMono.json]])
		Tab["2a"].Size                 = UDim2.new(0,10,0,24)
		Tab["2a"].AutomaticSize        = Enum.AutomaticSize.X
		Tab["2a"].Name                 = "tab_"..options["Name"]
		Tab["2a"].Text                 = options["Name"]
		Instance.new("UICorner", Tab["2a"]).CornerRadius = UDim.new(0,2)
		local tp = Instance.new("UIPadding", Tab["2a"])
		tp.PaddingLeft  = UDim.new(0,8)
		tp.PaddingRight = UDim.new(0,8)
		local ts = Instance.new("UIStroke", Tab["2a"])
		ts.Transparency=0.8; ts.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
		ts.LineJoinMode=Enum.LineJoinMode.Bevel; ts.Thickness=0.6
		ts.Color=Color3.fromRGB(100,100,100)

		-- Scroll content
		Tab["4"] = Instance.new("ScrollingFrame", GUI["2"])
		Tab["4"].Active               = true
		Tab["4"].BorderSizePixel      = 0
		Tab["4"].CanvasSize           = UDim2.new(0,0,1,0)
		Tab["4"].AutomaticCanvasSize  = Enum.AutomaticSize.Y
		Tab["4"].BackgroundTransparency = 1
		Tab["4"].Name                 = "tabcontent_"..options["Name"]
		Tab["4"].Size                 = UDim2.new(1,0,1,-90)
		Tab["4"].Position             = UDim2.new(0,0,0,90)
		Tab["4"].ScrollBarImageColor3 = Color3.fromRGB(50,255,67)
		Tab["4"].ScrollBarThickness   = 5
		Tab["4"].Visible              = false

		Tab["5"] = Instance.new("Frame", Tab["4"])
		Tab["5"].BorderSizePixel      = 0
		Tab["5"].BackgroundTransparency = 1
		Tab["5"].Size                 = UDim2.new(1,0,0,10)
		Tab["5"].AutomaticSize        = Enum.AutomaticSize.Y
		Tab["5"].Name                 = "content"

		Tab["6"] = Instance.new("UIListLayout", Tab["5"])
		Tab["6"].Padding   = UDim.new(0,GUI_OPTIONS["Padding"])
		Tab["6"].SortOrder = Enum.SortOrder.LayoutOrder

		local pad = Instance.new("UIPadding", Tab["5"])
		pad.PaddingLeft   = UDim.new(0,15)
		pad.PaddingRight  = UDim.new(0,15)
		pad.PaddingTop    = UDim.new(0,8)
		pad.PaddingBottom = UDim.new(0,8)

		function Tab:Activate()
			if Tab.Active then return end
			if GUI.CurrentTab then GUI.CurrentTab:Deactivate() end
			Tab.Active       = true
			GUI.CurrentTab   = Tab
			Tab["4"].Visible = true
			Library:_tween(Tab["2a"],{TextColor3=Color3.fromRGB(50,255,67)})
		end
		function Tab:Deactivate()
			if not Tab.Active then return end
			Tab.Active       = false
			Tab["4"].Visible = false
			Library:_tween(Tab["2a"],{TextColor3=Color3.fromRGB(228,228,228)})
		end

		Tab["2a"].MouseEnter:Connect(function()
			if not Tab.Active then Library:_tween(Tab["2a"],{TextColor3=Color3.fromRGB(50,255,67)}) end
		end)
		Tab["2a"].MouseLeave:Connect(function()
			if not Tab.Active then Library:_tween(Tab["2a"],{TextColor3=Color3.fromRGB(228,228,228)}) end
		end)
		Tab["2a"].MouseButton1Down:Connect(function() Tab:Activate() end)

		if GUI.CurrentTab==nil then Tab:Activate() end

		-- --------------------------------------------------------
		-- LABEL
		-- --------------------------------------------------------
		function Tab:Label(options)
			options = Library:_validate({Message="Label."}, options or {})
			local Label = {}
			Label["7"] = Instance.new("TextLabel", Tab["5"])
			Label["7"].BorderSizePixel        = 0
			Label["7"].TextXAlignment         = Enum.TextXAlignment.Left
			Label["7"].BackgroundTransparency = 1
			Label["7"].TextSize               = 13
			Label["7"].FontFace               = Font.new([[rbxasset://fonts/families/RobotoMono.json]])
			Label["7"].TextColor3             = Color3.fromRGB(136,136,136)
			Label["7"].Size                   = UDim2.new(1,0,0,22)
			Label["7"].Text                   = options["Message"]
			Label["7"].RichText               = true
			Label["7"].TextWrapped            = true
			Label["7"].AutomaticSize          = Enum.AutomaticSize.Y
			Label["7"].Name                   = "label"
			function Label:SetText(t) Label["7"].Text=t end
			return Label
		end

		-- --------------------------------------------------------
		-- TOGGLE
		-- --------------------------------------------------------
		function Tab:Toggle(options)
			options = Library:_validate({
				Name="Toggle", State=false, Callback=function() end
			}, options or {})
			local Toggle = {State=options["State"]}

			Toggle["18"] = Instance.new("Frame", Tab["5"])
			Toggle["18"].BorderSizePixel  = 0
			Toggle["18"].BackgroundColor3 = Color3.fromRGB(26,26,26)
			Toggle["18"].Size             = UDim2.new(1,0,0,32)
			Toggle["18"].Name             = "toggle"
			Instance.new("UICorner",Toggle["18"]).CornerRadius = UDim.new(0,2)
			local ts2 = Instance.new("UIStroke",Toggle["18"])
			ts2.Transparency=0.8; ts2.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
			ts2.LineJoinMode=Enum.LineJoinMode.Bevel; ts2.Thickness=0.6
			ts2.Color=Color3.fromRGB(100,100,100)

			Toggle["19"] = Instance.new("TextButton", Toggle["18"])
			Toggle["19"].BorderSizePixel        = 0
			Toggle["19"].TextXAlignment         = Enum.TextXAlignment.Left
			Toggle["19"].TextSize               = 13
			Toggle["19"].TextColor3             = Color3.fromRGB(228,228,228)
			Toggle["19"].BackgroundTransparency = 1
			Toggle["19"].FontFace               = Font.new([[rbxasset://fonts/families/RobotoMono.json]])
			Toggle["19"].Size                   = UDim2.new(1,-40,1,0)
			Toggle["19"].Position               = UDim2.new(0,10,0,0)
			Toggle["19"].Text                   = options["Name"]

			Toggle["1a"] = Instance.new("Frame", Toggle["18"])
			Toggle["1a"].BorderSizePixel  = 0
			Toggle["1a"].BackgroundColor3 = options["State"] and Color3.fromRGB(28,173,26) or Color3.fromRGB(174,23,25)
			Toggle["1a"].Size             = UDim2.new(0,18,0,18)
			Toggle["1a"].Position         = UDim2.new(1,-26,0.5,-9)
			Instance.new("UICorner",Toggle["1a"]).CornerRadius = UDim.new(0,2)

			function Toggle:_update()
				Library:_tween(Toggle["1a"],{
					BackgroundColor3 = Toggle["State"] and Color3.fromRGB(28,173,26) or Color3.fromRGB(174,23,25)
				})
			end
			function Toggle:SetValue(b) Toggle["State"]=b; Toggle:_update() end
			function Toggle:GetValue() return Toggle["State"] end

			Toggle["19"].MouseButton1Down:Connect(function()
				Toggle["State"] = not Toggle["State"]
				Toggle:_update()
				options["Callback"](Toggle:GetValue())
			end)
			return Toggle
		end

		-- --------------------------------------------------------
		-- SLIDER  (fixed: only moves while mouse held)
		-- --------------------------------------------------------
		function Tab:Slider(options)
			options = Library:_validate({
				Name="Slider", Min=0, Max=100, Default=50, Step=1,
				Callback=function() end
			}, options or {})
			local Slider = {Dragging=false}

			Slider["25"] = Instance.new("Frame", Tab["5"])
			Slider["25"].BorderSizePixel  = 0
			Slider["25"].BackgroundColor3 = Color3.fromRGB(26,26,26)
			Slider["25"].Size             = UDim2.new(1,0,0,46)
			Slider["25"].Name             = "slider"
			Instance.new("UICorner",Slider["25"]).CornerRadius = UDim.new(0,2)
			local ss = Instance.new("UIStroke",Slider["25"])
			ss.Transparency=0.8; ss.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
			ss.LineJoinMode=Enum.LineJoinMode.Bevel; ss.Thickness=0.6
			ss.Color=Color3.fromRGB(100,100,100)

			-- Name label
			local nameLbl = Instance.new("TextLabel", Slider["25"])
			nameLbl.BorderSizePixel        = 0
			nameLbl.TextXAlignment         = Enum.TextXAlignment.Left
			nameLbl.TextSize               = 13
			nameLbl.TextColor3             = Color3.fromRGB(228,228,228)
			nameLbl.BackgroundTransparency = 1
			nameLbl.FontFace               = Font.new([[rbxasset://fonts/families/RobotoMono.json]])
			nameLbl.Size                   = UDim2.new(1,-80,0,22)
			nameLbl.Position               = UDim2.new(0,10,0,4)
			nameLbl.Text                   = options.Name

			-- Value label
			Slider["27"] = Instance.new("TextLabel", Slider["25"])
			Slider["27"].BorderSizePixel        = 0
			Slider["27"].TextXAlignment         = Enum.TextXAlignment.Right
			Slider["27"].BackgroundTransparency = 1
			Slider["27"].TextSize               = 13
			Slider["27"].FontFace               = Font.new([[rbxasset://fonts/families/RobotoMono.json]])
			Slider["27"].TextColor3             = Color3.fromRGB(50,255,67)
			Slider["27"].Size                   = UDim2.new(0,70,0,22)
			Slider["27"].Position               = UDim2.new(1,-78,0,4)
			Slider["27"].Text                   = tostring(options.Default)

			-- Track background
			Slider["2a"] = Instance.new("Frame", Slider["25"])
			Slider["2a"].BorderSizePixel  = 0
			Slider["2a"].BackgroundColor3 = Color3.fromRGB(41,41,41)
			Slider["2a"].Size             = UDim2.new(1,-20,0,6)
			Slider["2a"].Position         = UDim2.new(0,10,1,-14)
			Slider["2a"].Name             = "track"
			Instance.new("UICorner",Slider["2a"]).CornerRadius = UDim.new(1,0)

			-- Fill
			Slider["2c"] = Instance.new("Frame", Slider["2a"])
			Slider["2c"].BorderSizePixel  = 0
			Slider["2c"].BackgroundColor3 = Color3.fromRGB(50,255,67)
			Slider["2c"].Size             = UDim2.new(0,0,1,0)
			Slider["2c"].Name             = "fill"
			Instance.new("UICorner",Slider["2c"]).CornerRadius = UDim.new(1,0)

			-- Hit area (taller than track for easier clicking)
			local hitArea = Instance.new("TextButton", Slider["2a"])
			hitArea.Size                 = UDim2.new(1,0,0,22)
			hitArea.Position             = UDim2.new(0,0,0.5,-11)
			hitArea.BackgroundTransparency = 1
			hitArea.Text                 = ""
			hitArea.ZIndex               = 5

			local function calcValue(mouseX)
				local pct = math.clamp(
					(mouseX - Slider["2a"].AbsolutePosition.X) / Slider["2a"].AbsoluteSize.X,
					0, 1
				)
				local raw     = options.Min + (options.Max - options.Min) * pct
				local stepped = math.floor((raw / options.Step) + 0.5) * options.Step
				local val     = math.clamp(stepped, options.Min, options.Max)
				local dec     = tostring(options.Step):match("%.(%d+)$")
				local fmt     = "%." .. (dec and #dec or 0) .. "f"
				Slider["27"].Text = string.format(fmt, val)
				Slider["2c"].Size = UDim2.fromScale(pct, 1)
				options.Callback(val)
			end

			local function initVal(v)
				local pct = math.clamp((v-options.Min)/(options.Max-options.Min),0,1)
				local dec = tostring(options.Step):match("%.(%d+)$")
				Slider["27"].Text = string.format("%.".. (dec and #dec or 0).."f", v)
				Slider["2c"].Size = UDim2.fromScale(pct,1)
			end

			-- Start drag only on press
			hitArea.MouseButton1Down:Connect(function()
				Slider.Dragging = true
				calcValue(s_uis:GetMouseLocation().X)
			end)

			-- Move only while held
			s_uis.InputChanged:Connect(function(input)
				if Slider.Dragging and input.UserInputType==Enum.UserInputType.MouseMovement then
					calcValue(input.Position.X)
				end
			end)

			-- Stop drag on release anywhere
			s_uis.InputEnded:Connect(function(input)
				if input.UserInputType==Enum.UserInputType.MouseButton1 then
					Slider.Dragging = false
				end
			end)

			function Slider:SetValue(v) initVal(v); options.Callback(v) end
			function Slider:GetValue() return tonumber(Slider["27"].Text) end

			initVal(options.Default)
			return Slider
		end

		-- --------------------------------------------------------
		-- BUTTON
		-- --------------------------------------------------------
		function Tab:Button(options)
			options = Library:_validate({Name="Button",Callback=function() end}, options or {})
			local Button = {Hover=false, MouseDown=false}

			Button["8"] = Instance.new("Frame", Tab["5"])
			Button["8"].BorderSizePixel  = 0
			Button["8"].BackgroundColor3 = Color3.fromRGB(26,26,26)
			Button["8"].Size             = UDim2.new(1,0,0,32)
			Button["8"].Name             = "button"
			Instance.new("UICorner",Button["8"]).CornerRadius = UDim.new(0,2)
			local bs = Instance.new("UIStroke",Button["8"])
			bs.Transparency=0.8; bs.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
			bs.LineJoinMode=Enum.LineJoinMode.Bevel; bs.Thickness=0.6
			bs.Color=Color3.fromRGB(100,100,100)

			Button["9"] = Instance.new("TextButton", Button["8"])
			Button["9"].BorderSizePixel        = 0
			Button["9"].TextXAlignment         = Enum.TextXAlignment.Left
			Button["9"].TextSize               = 13
			Button["9"].TextColor3             = Color3.fromRGB(228,228,228)
			Button["9"].BackgroundTransparency = 1
			Button["9"].FontFace               = Font.new([[rbxasset://fonts/families/RobotoMono.json]])
			Button["9"].Size                   = UDim2.new(1,-40,1,0)
			Button["9"].Position               = UDim2.new(0,10,0,0)
			Button["9"].Text                   = options["Name"]

			Button["a"] = Instance.new("ImageLabel", Button["9"])
			Button["a"].Image               = "rbxassetid://12974400739"
			Button["a"].Size                = UDim2.new(0,16,0,16)
			Button["a"].BackgroundTransparency = 1
			Button["a"].Position            = UDim2.new(1,-16,0.5,-8)

			Button["8"].MouseEnter:Connect(function()
				Button.Hover=true
				Library:_tween(Button["a"],{ImageColor3=Color3.fromRGB(50,255,67)})
				Library:_tween(Button["9"],{TextColor3=Color3.fromRGB(50,255,67)})
			end)
			Button["8"].MouseLeave:Connect(function()
				Button.Hover=false
				if not Button.MouseDown then
					Library:_tween(Button["a"],{ImageColor3=Color3.fromRGB(255,255,255)})
					Library:_tween(Button["9"],{TextColor3=Color3.fromRGB(228,228,228)})
				end
			end)
			Button["9"].MouseButton1Down:Connect(function()
				Button.MouseDown=true
				Library:_tween(Button["8"],{BackgroundColor3=Color3.fromRGB(39,39,39)})
				local s,r = pcall(options["Callback"])
				if not s then warn("Button cb: "..tostring(r)) end
			end)
			Button["9"].MouseButton1Up:Connect(function()
				Button.MouseDown=false
				Library:_tween(Button["8"],{BackgroundColor3=Color3.fromRGB(26,26,26)})
			end)

			function Button:SetText(t) Button["9"].Text=t end
			function Button:SetCallback(fn) options["Callback"]=fn end
			return Button
		end

		-- --------------------------------------------------------
		-- KEYBIND  (click then press — no typing)
		-- --------------------------------------------------------
		function Tab:Keybind(options)
			options = Library:_validate({
				Name        = "Keybind",
				Default     = "Q",
				DefaultType = "Keyboard",
				Callback    = function() end
			}, options or {})
			local Keybind = {Listening=false, Key=options.Default, KeyType=options.DefaultType}

			Keybind["f1"] = Instance.new("Frame", Tab["5"])
			Keybind["f1"].BorderSizePixel  = 0
			Keybind["f1"].BackgroundColor3 = Color3.fromRGB(26,26,26)
			Keybind["f1"].Size             = UDim2.new(1,0,0,32)
			Keybind["f1"].Name             = "keybind"
			Instance.new("UICorner",Keybind["f1"]).CornerRadius = UDim.new(0,2)
			local ks = Instance.new("UIStroke",Keybind["f1"])
			ks.Transparency=0.8; ks.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
			ks.LineJoinMode=Enum.LineJoinMode.Bevel; ks.Thickness=0.6
			ks.Color=Color3.fromRGB(100,100,100)

			-- Label
			local kLbl = Instance.new("TextLabel", Keybind["f1"])
			kLbl.BorderSizePixel        = 0
			kLbl.TextXAlignment         = Enum.TextXAlignment.Left
			kLbl.TextSize               = 13
			kLbl.TextColor3             = Color3.fromRGB(228,228,228)
			kLbl.BackgroundTransparency = 1
			kLbl.FontFace               = Font.new([[rbxasset://fonts/families/RobotoMono.json]])
			kLbl.Size                   = UDim2.new(1,-120,1,0)
			kLbl.Position               = UDim2.new(0,10,0,0)
			kLbl.Text                   = options["Name"]

			-- Key display button
			Keybind["btn"] = Instance.new("TextButton", Keybind["f1"])
			Keybind["btn"].BorderSizePixel        = 0
			Keybind["btn"].TextSize               = 12
			Keybind["btn"].TextColor3             = Color3.fromRGB(50,255,67)
			Keybind["btn"].BackgroundColor3       = Color3.fromRGB(36,36,36)
			Keybind["btn"].FontFace               = Font.new([[rbxasset://fonts/families/RobotoMono.json]])
			Keybind["btn"].Size                   = UDim2.new(0,100,0,22)
			Keybind["btn"].Position               = UDim2.new(1,-108,0.5,-11)
			Keybind["btn"].Text                   = options.Default
			Keybind["btn"].AutoButtonColor        = false
			Instance.new("UICorner",Keybind["btn"]).CornerRadius = UDim.new(0,3)

			local function setKey(k, kt)
				Keybind.Key               = k
				Keybind.KeyType           = kt
				Keybind["btn"].Text       = k
				Keybind["btn"].TextColor3 = Color3.fromRGB(50,255,67)
				Keybind.Listening         = false
				options.Callback(k, kt)
			end

			Keybind["btn"].MouseButton1Click:Connect(function()
				if Keybind.Listening then return end
				Keybind.Listening         = true
				Keybind["btn"].Text       = "..."
				Keybind["btn"].TextColor3 = Color3.fromRGB(255,220,0)
			end)

			s_uis.InputBegan:Connect(function(input, gpe)
				if not Keybind.Listening then return end
				-- swallow gui events only when listening so the click to open doesnt count
				if input.UserInputType==Enum.UserInputType.Keyboard then
					setKey(input.KeyCode.Name, "Keyboard")
				elseif input.UserInputType==Enum.UserInputType.MouseButton1 then
					setKey("MouseButton1","Mouse")
				elseif input.UserInputType==Enum.UserInputType.MouseButton2 then
					setKey("MouseButton2","Mouse")
				elseif input.UserInputType==Enum.UserInputType.MouseButton3 then
					setKey("MouseButton3","Mouse")
				end
			end)

			function Keybind:GetKey()  return Keybind.Key     end
			function Keybind:GetType() return Keybind.KeyType end
			return Keybind
		end

		-- --------------------------------------------------------
		-- TEXTBOX
		-- --------------------------------------------------------
		function Tab:Textbox(options)
			options = Library:_validate({Placeholder="Enter text...",Callback=function() end}, options or {})
			local Textbox = {}

			Textbox["12"] = Instance.new("Frame", Tab["5"])
			Textbox["12"].BorderSizePixel  = 0
			Textbox["12"].BackgroundColor3 = Color3.fromRGB(26,26,26)
			Textbox["12"].Size             = UDim2.new(1,0,0,32)
			Textbox["12"].Name             = "textbox"
			Instance.new("UICorner",Textbox["12"]).CornerRadius = UDim.new(0,2)
			local txs = Instance.new("UIStroke",Textbox["12"])
			txs.Transparency=0.8; txs.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
			txs.LineJoinMode=Enum.LineJoinMode.Bevel; txs.Thickness=0.6
			txs.Color=Color3.fromRGB(100,100,100)

			Textbox["15"] = Instance.new("TextBox", Textbox["12"])
			Textbox["15"].TextColor3             = Color3.fromRGB(228,228,228)
			Textbox["15"].PlaceholderColor3      = Color3.fromRGB(100,100,100)
			Textbox["15"].BorderSizePixel        = 0
			Textbox["15"].TextXAlignment         = Enum.TextXAlignment.Left
			Textbox["15"].TextSize               = 13
			Textbox["15"].BackgroundTransparency = 1
			Textbox["15"].FontFace               = Font.new([[rbxasset://fonts/families/RobotoMono.json]])
			Textbox["15"].PlaceholderText        = options["Placeholder"]
			Textbox["15"].Size                   = UDim2.new(1,-20,1,0)
			Textbox["15"].Position               = UDim2.new(0,10,0,0)
			Textbox["15"].Text                   = ""
			Textbox["15"].ClearTextOnFocus       = false

			Textbox["15"].FocusLost:Connect(function(ep)
				if ep then options["Callback"](Textbox["15"].Text) end
			end)

			function Textbox:SetValue(t) Textbox["15"].Text=tostring(t) end
			function Textbox:GetValue() return Textbox["15"].Text end
			return Textbox
		end

		return Tab
	end -- CreateTab

	return GUI
end -- New

return Library
