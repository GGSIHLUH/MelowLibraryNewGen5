--[[
	MELOW UI  v1.0  -  UI library Roblox (gaya: kotak gelap, tab di atas bisa digeser, 2 kolom kiri/kanan)
	Icon default: rbxassetid://14035312471 (bisa diganti lewat cfg.Icon)
	Fitur: Window, Tab (geser), Section, Toggle, Button, Slider, Dropdown, MultiDropdown, Input, Keybind, ColorPicker,
	       Label, Paragraph, Divider, Notify, Dialog, Config save/load, 15 tema (termasuk Liquid Glass + refleksi),
	       tombol tema di ujung kanan header, floating icon (tanpa outline) untuk buka/tutup.
	Cara pakai lengkap: lihat MelowUI_Docs.md dan MelowUI_Example.lua
]]

local Players = game:GetService("Players")
local TS = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")
local LP = Players.LocalPlayer

local Lib = {}
Lib.__index = Lib
Lib.Name, Lib.Version = "Melow UI", "1.0"
Lib.Icon = "rbxassetid://14035312471"

-- ================= util =================
local function C(r, g, b) return Color3.fromRGB(r, g, b) end
local function mk(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props or {}) do o[k] = v end
	o.Parent = parent
	return o
end
local function corner(o, r) return mk("UICorner", { CornerRadius = UDim.new(0, r) }, o) end
local function press(i) return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch end
local function moveIn(i) return i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch end
local function rnd(n) local s = {} for i = 1, n do s[i] = string.char(math.random(97, 122)) end return table.concat(s) end
local function asset(a)
	if type(a) == "number" then return "rbxassetid://" .. a end
	a = tostring(a or "")
	if a:match("^%d+$") then return "rbxassetid://" .. a end
	return a
end

-- ================= tema =================
local Themes, ThemeOrder = {}, {}
local function addTheme(name, t) if not Themes[name] then ThemeOrder[#ThemeOrder + 1] = name end Themes[name] = t end
local DARK = { Window = C(17, 17, 17), Bar = C(28, 28, 28), Tab = C(78, 78, 78), TabOn = C(116, 116, 116), Panel = C(22, 22, 22), Row = C(38, 38, 38),
	Text = C(236, 236, 236), Sub = C(150, 150, 150), Accent = C(80, 150, 255), Stroke = C(70, 70, 70), Knob = C(255, 255, 255), Off = C(92, 92, 92),
	WinT = 0, BarT = 0, PanelT = 0, RowT = 0, TabT = 0, Glass = false }
local function tint(accent, bg)
	local w = C(255, 255, 255)
	local t = {}
	for k, v in pairs(DARK) do t[k] = v end
	t.Window, t.Bar, t.Panel, t.Row = bg, bg:Lerp(w, 0.06), bg:Lerp(w, 0.03), bg:Lerp(w, 0.1)
	t.Tab, t.TabOn, t.Accent, t.Stroke = bg:Lerp(w, 0.22), accent:Lerp(bg, 0.35), accent, bg:Lerp(w, 0.2)
	t.Off = bg:Lerp(w, 0.3)
	return t
end
addTheme("Dark", DARK)
addTheme("Liquid Glass", { Window = C(225, 235, 255), Bar = C(255, 255, 255), Tab = C(255, 255, 255), TabOn = C(10, 132, 255), Panel = C(255, 255, 255), Row = C(255, 255, 255),
	Text = C(255, 255, 255), Sub = C(225, 232, 245), Accent = C(10, 132, 255), Stroke = C(255, 255, 255), Knob = C(255, 255, 255), Off = C(255, 255, 255),
	WinT = 0.62, BarT = 0.78, PanelT = 0.84, RowT = 0.8, TabT = 0.7, Glass = true, Blur = 16 })
addTheme("Liquid Glass Dark", { Window = C(18, 20, 30), Bar = C(255, 255, 255), Tab = C(255, 255, 255), TabOn = C(10, 132, 255), Panel = C(255, 255, 255), Row = C(255, 255, 255),
	Text = C(255, 255, 255), Sub = C(200, 208, 225), Accent = C(64, 156, 255), Stroke = C(255, 255, 255), Knob = C(255, 255, 255), Off = C(255, 255, 255),
	WinT = 0.45, BarT = 0.9, PanelT = 0.92, RowT = 0.88, TabT = 0.86, Glass = true, Blur = 18 })
addTheme("Purple", tint(C(150, 100, 255), C(18, 14, 26)))
addTheme("Blue", tint(C(70, 140, 255), C(12, 16, 26)))
addTheme("Red", tint(C(255, 70, 80), C(24, 12, 14)))
addTheme("Green", tint(C(70, 220, 120), C(12, 22, 16)))
addTheme("Pink", tint(C(255, 110, 190), C(26, 14, 22)))
addTheme("Cyan", tint(C(60, 220, 240), C(10, 22, 26)))
addTheme("Orange", tint(C(255, 150, 50), C(26, 18, 10)))
addTheme("Midnight", tint(C(120, 130, 255), C(8, 8, 18)))
addTheme("Ocean", tint(C(0, 190, 220), C(6, 20, 36)))
addTheme("Sunset", tint(C(255, 100, 90), C(30, 14, 28)))
addTheme("Neon", tint(C(0, 255, 180), C(6, 10, 10)))
do
	local l = tint(C(40, 110, 255), C(240, 242, 246))
	l.Bar, l.Panel, l.Row, l.Tab, l.TabOn = C(228, 230, 236), C(232, 234, 240), C(250, 250, 252), C(200, 204, 214), C(40, 110, 255)
	l.Text, l.Sub, l.Stroke, l.Off = C(30, 32, 40), C(110, 114, 126), C(205, 208, 216), C(190, 194, 204)
	addTheme("Light", l)
end
function Lib:AddTheme(name, t) local base = {} for k, v in pairs(DARK) do base[k] = v end for k, v in pairs(t) do base[k] = v end addTheme(name, base) end
function Lib:GetThemes() return table.clone(ThemeOrder) end

function Lib.new() return setmetatable({}, Lib) end

-- ================= elemen (dipakai Tab & Section) =================
local adders = {}
adders.__index = adders

-- ================= Window =================
function Lib:CreateWindow(cfg)
	cfg = cfg or {}
	local Window = { Flags = {}, Elements = {} }
	local size = cfg.Size or Vector2.new(540, 360)
	if typeof(size) == "UDim2" then size = Vector2.new(size.X.Offset, size.Y.Offset) end
	local themeName = Themes[cfg.Theme] and cfg.Theme or "Dark"
	local theme = Themes[themeName]
	local binds, hooks = {}, {}
	local old = (getgenv and getgenv() or _G).__MelowUI
	if old then pcall(old) end

	local gui = mk("ScreenGui", { Name = rnd(12), ResetOnSpawn = false, DisplayOrder = 999, IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling })
	local okp = pcall(function() gui.Parent = (gethui and gethui()) or game:GetService("CoreGui") end)
	if not okp or not gui.Parent then gui.Parent = LP:WaitForChild("PlayerGui") end
	local conns = {}
	local function track(c) conns[#conns + 1] = c return c end

	local function setProp(inst, prop, val, animate)
		if animate then TS:Create(inst, TweenInfo.new(0.35, Enum.EasingStyle.Quint), { [prop] = val }):Play() else inst[prop] = val end
	end
	local function bind(inst, map)
		binds[#binds + 1] = { inst, map }
		for prop, key in pairs(map) do setProp(inst, prop, theme[key], false) end
		return inst
	end
	local function hook(fn) hooks[#hooks + 1] = fn fn(false) end
	local function T() return theme end

	-- root
	local holder = mk("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(size.X, size.Y), BackgroundTransparency = 1 }, gui)
	local fit = mk("UIScale", { Scale = 1 }, holder)
	local function refit()
		local cam = workspace.CurrentCamera
		if not cam then return end
		local vp = cam.ViewportSize
		fit.Scale = math.clamp(math.min(vp.X / (size.X + 30), vp.Y / (size.Y + 30)), 0.45, 1)
	end
	refit()
	if workspace.CurrentCamera then track(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(refit)) end
	local main = mk("CanvasGroup", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), BorderSizePixel = 0, GroupTransparency = 0 }, holder)
	local pop = mk("UIScale", { Scale = 1 }, main)
	corner(main, 10)
	bind(main, { BackgroundColor3 = "Window", BackgroundTransparency = "WinT" })
	local mainStroke = mk("UIStroke", { Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = 0.55 }, main)
	bind(mainStroke, { Color = "Stroke" })

	-- refleksi liquid glass
	local topShine = mk("Frame", { Size = UDim2.new(1, 0, 0, 90), BackgroundColor3 = C(255, 255, 255), BorderSizePixel = 0, ZIndex = 40, Visible = false, Active = false }, main)
	mk("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.78), NumberSequenceKeypoint.new(1, 1) }) }, topShine)
	local sweep = mk("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = C(255, 255, 255), BorderSizePixel = 0, ZIndex = 41, Visible = false, Active = false }, main)
	local sg = mk("UIGradient", { Rotation = 28, Offset = Vector2.new(-1.3, 0), Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.42, 1),
		NumberSequenceKeypoint.new(0.5, 0.8), NumberSequenceKeypoint.new(0.58, 1), NumberSequenceKeypoint.new(1, 1) }) }, sweep)
	local sweepTween = TS:Create(sg, TweenInfo.new(3.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, false, 1.2), { Offset = Vector2.new(1.3, 0) })
	sweepTween:Play()

	-- header
	local header = mk("Frame", { Size = UDim2.new(1, 0, 0, 48), BackgroundTransparency = 1, Active = true, ZIndex = 5 }, main)
	local logo = mk("ImageLabel", { Position = UDim2.fromOffset(12, 8), Size = UDim2.fromOffset(32, 32), BackgroundTransparency = 1, Image = asset(cfg.Icon or Lib.Icon),
		ScaleType = Enum.ScaleType.Fit, ZIndex = 6 }, header)
	local barBg = mk("Frame", { Position = UDim2.fromOffset(54, 7), Size = UDim2.new(1, -54 - 54, 0, 34), BorderSizePixel = 0, ZIndex = 5 }, header)
	corner(barBg, 8)
	bind(barBg, { BackgroundColor3 = "Bar", BackgroundTransparency = "BarT" })
	local tabScroll = mk("ScrollingFrame", { Position = UDim2.fromOffset(4, 3), Size = UDim2.new(1, -8, 1, -6), BackgroundTransparency = 1, BorderSizePixel = 0,
		ScrollBarThickness = 0, AutomaticCanvasSize = Enum.AutomaticSize.X, CanvasSize = UDim2.new(), ScrollingDirection = Enum.ScrollingDirection.X, ZIndex = 6 }, barBg)
	mk("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center }, tabScroll)
	local themeBtn = mk("TextButton", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 7), Size = UDim2.fromOffset(34, 34), BorderSizePixel = 0, Text = "◐",
		Font = Enum.Font.GothamBold, TextSize = 20, AutoButtonColor = false, ZIndex = 6 }, header)
	corner(themeBtn, 8)
	bind(themeBtn, { BackgroundColor3 = "Bar", BackgroundTransparency = "BarT", TextColor3 = "Text" })

	do -- drag
		local dragging, sm, sp
		header.InputBegan:Connect(function(i) if press(i) then dragging, sm, sp = true, i.Position, holder.Position end end)
		track(UIS.InputChanged:Connect(function(i)
			if dragging and moveIn(i) then
				local d = (i.Position - sm) / fit.Scale
				holder.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y)
			end
		end))
		track(UIS.InputEnded:Connect(function(i) if press(i) then dragging = false end end))
	end

	local body = mk("Frame", { Position = UDim2.fromOffset(10, 54), Size = UDim2.new(1, -20, 1, -64), BackgroundTransparency = 1, ZIndex = 3 }, main)

	-- lapisan popup (dropdown, color, tema)
	local popLayer = mk("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Visible = false, ZIndex = 60 }, main)
	local currentPop
	local function closePopup()
		if currentPop then
			local p = currentPop
			currentPop = nil
			TS:Create(p, TweenInfo.new(0.15), { Size = UDim2.fromOffset(p.AbsoluteSize.X / fit.Scale, 0) }):Play()
			task.delay(0.16, function() p:Destroy() end)
		end
		popLayer.Visible = false
	end
	popLayer.Activated:Connect(closePopup)
	local function openPopup(anchor, w, h, build)
		closePopup()
		local ap = (anchor.AbsolutePosition - main.AbsolutePosition) / fit.Scale
		local as = anchor.AbsoluteSize / fit.Scale
		local x = math.clamp(ap.X + as.X - w, 6, size.X - w - 6)
		local y = ap.Y + as.Y + 4
		if y + h > size.Y - 6 then y = math.max(6, ap.Y - h - 4) end
		popLayer.Visible = true
		local p = mk("Frame", { Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, 0), BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 61 }, popLayer)
		corner(p, 8)
		bind(p, { BackgroundColor3 = "Window" })
		p.BackgroundTransparency = theme.Glass and 0.25 or 0
		local st = mk("UIStroke", { Thickness = 1, Transparency = 0.4 }, p)
		bind(st, { Color = "Stroke" })
		TS:Create(p, TweenInfo.new(0.2, Enum.EasingStyle.Quint), { Size = UDim2.fromOffset(w, h) }):Play()
		currentPop = p
		build(p, w, h)
		return p
	end

	-- ====== tema ======
	local blur
	local function applyBlur(show)
		if theme.Glass and show then
			if not blur then blur = mk("BlurEffect", { Size = 0, Name = "MelowBlur" }, Lighting) end
			TS:Create(blur, TweenInfo.new(0.4), { Size = theme.Blur or 14 }):Play()
		elseif blur then
			local b = blur
			blur = nil
			TS:Create(b, TweenInfo.new(0.3), { Size = 0 }):Play()
			task.delay(0.35, function() b:Destroy() end)
		end
	end
	local visible = true
	function Window:SetTheme(name)
		if not Themes[name] then return false end
		themeName, theme = name, Themes[name]
		for i = #binds, 1, -1 do
			local b = binds[i]
			if not b[1] or not b[1].Parent then table.remove(binds, i)
			else for prop, key in pairs(b[2]) do setProp(b[1], prop, theme[key], true) end end
		end
		topShine.Visible = theme.Glass
		sweep.Visible = theme.Glass
		for _, h in ipairs(hooks) do pcall(h, true) end
		applyBlur(visible)
		return true
	end
	function Window:GetTheme() return themeName end
	function Window:GetThemes() return table.clone(ThemeOrder) end
	topShine.Visible, sweep.Visible = theme.Glass, theme.Glass
	themeBtn.Activated:Connect(function()
		local n = #ThemeOrder
		openPopup(themeBtn, 190, math.min(n * 30 + 10, 230), function(p, w, h)
			local sc = mk("ScrollingFrame", { Size = UDim2.new(1, -8, 1, -8), Position = UDim2.fromOffset(4, 4), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
				AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), ZIndex = 62 }, p)
			mk("UIListLayout", { Padding = UDim.new(0, 4) }, sc)
			for _, name in ipairs(ThemeOrder) do
				local th = Themes[name]
				local b = mk("TextButton", { Size = UDim2.new(1, -4, 0, 26), BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 63, BackgroundColor3 = th.Row,
					BackgroundTransparency = name == themeName and 0.1 or 0.6 }, sc)
				corner(b, 6)
				local dot = mk("Frame", { Position = UDim2.fromOffset(8, 7), Size = UDim2.fromOffset(12, 12), BackgroundColor3 = th.Accent, BorderSizePixel = 0, ZIndex = 64 }, b)
				corner(dot, 6)
				mk("TextLabel", { Position = UDim2.fromOffset(28, 0), Size = UDim2.new(1, -32, 1, 0), BackgroundTransparency = 1, Text = name, Font = Enum.Font.GothamMedium,
					TextSize = 12, TextColor3 = C(235, 235, 235), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 64 }, b)
				b.Activated:Connect(function() Window:SetTheme(name) closePopup() end)
			end
		end)
	end)

	-- ====== helper elemen ======
	local function txt(parent, props)
		local d = { BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, BorderSizePixel = 0, ZIndex = 4 }
		local sub = props.Sub
		for k, v in pairs(props) do if k ~= "Sub" then d[k] = v end end
		local l = mk("TextLabel", d, parent)
		bind(l, { TextColor3 = sub and "Sub" or "Text" })
		return l
	end

	-- ====== Tab ======
	local tabs, activeTab = {}, nil
	local tabOrder = 0
	local function showTab(t)
		if activeTab == t then return end
		closePopup()
		activeTab = t
		for _, x in ipairs(tabs) do
			local on = (x == t)
			x.cols.Left.Visible, x.cols.Right.Visible = on, on and x.rightCount > 0 or false
			TS:Create(x.btn, TweenInfo.new(0.25, Enum.EasingStyle.Quint), { BackgroundColor3 = on and theme.TabOn or theme.Tab }):Play()
			x.on = on
		end
	end
	function Window:CreateSeparator(c)
		c = c or {}
		tabOrder += 1
		local f = mk("Frame", { LayoutOrder = tabOrder, Size = UDim2.fromOffset(c.Text and 10 + #c.Text * 7 or 6, 26), BackgroundTransparency = 1, ZIndex = 6 }, tabScroll)
		if c.Text then txt(f, { Size = UDim2.fromScale(1, 1), Text = c.Text, TextSize = 10, Sub = true, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 7, Font = Enum.Font.GothamBold }) end
		return f
	end
	function Window:CreateTab(c)
		c = c or {}
		local tab = { cols = {}, rightCount = 0, leftCount = 0, window = Window }
		tabOrder += 1
		local btn = mk("TextButton", { LayoutOrder = tabOrder, Size = UDim2.fromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X, BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 7 }, tabScroll)
		corner(btn, 6)
		btn.BackgroundColor3 = theme.Tab
		btn.BackgroundTransparency = theme.TabT
		mk("UIPadding", { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }, btn)
		local content = (c.Icon and tostring(c.Icon) ~= "" and not tostring(c.Icon):find("%.%.%.")) and c.Icon or nil
		local lbl = mk("TextLabel", { Size = UDim2.fromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, Text = c.Title or c.Name or "Tab",
			Font = Enum.Font.GothamBold, TextSize = 12, ZIndex = 8, TextColor3 = C(255, 255, 255) }, btn)
		if content then
			lbl.Position = UDim2.fromOffset(20, 0)
			mk("ImageLabel", { Position = UDim2.fromOffset(0, 5), Size = UDim2.fromOffset(16, 16), BackgroundTransparency = 1, Image = asset(content), ZIndex = 8 }, btn)
			mk("UIPadding", { PaddingRight = UDim.new(0, 20) }, btn)
		end
		tab.btn = btn
		hook(function(anim) setProp(btn, "BackgroundTransparency", theme.TabT, anim) setProp(btn, "BackgroundColor3", tab.on and theme.TabOn or theme.Tab, anim) end)
		for _, side in ipairs({ "Left", "Right" }) do
			local col = mk("ScrollingFrame", { BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(),
				ScrollingDirection = Enum.ScrollingDirection.Y, Visible = false, ZIndex = 3 }, body)
			corner(col, 8)
			bind(col, { BackgroundColor3 = "Panel", BackgroundTransparency = "PanelT", ScrollBarImageColor3 = "Stroke" })
			mk("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, col)
			mk("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 10) }, col)
			tab.cols[side] = col
		end
		local function layout()
			local two = tab.rightCount > 0
			tab.cols.Left.Position = UDim2.fromOffset(0, 0)
			tab.cols.Left.Size = two and UDim2.new(0.5, -4, 1, 0) or UDim2.fromScale(1, 1)
			tab.cols.Right.Position = UDim2.new(0.5, 4, 0, 0)
			tab.cols.Right.Size = UDim2.new(0.5, -4, 1, 0)
			if tab.on then tab.cols.Right.Visible = two end
		end
		tab.layout = layout
		layout()
		tab.Left = setmetatable({ tab = tab, Side = "Left" }, adders)
		tab.Right = setmetatable({ tab = tab, Side = "Right" }, adders)
		setmetatable(tab, { __index = function(_, k) return adders[k] end })
		tabs[#tabs + 1] = tab
		btn.Activated:Connect(function() showTab(tab) end)
		if #tabs == 1 then showTab(tab) end
		function tab:Select() showTab(tab) end
		return tab
	end

	-- ====== elemen ======
	local function colOf(self, cfg)
		local tab = self.tab or self
		local side = (cfg and cfg.Side) or self.Side or "Left"
		if side ~= "Right" then side = "Left" end
		if side == "Right" then tab.rightCount += 1 else tab.leftCount += 1 end
		tab.layout()
		local col = tab.cols[side]
		col:SetAttribute("n", (col:GetAttribute("n") or 0) + 1)
		return col, col:GetAttribute("n")
	end
	local function newRow(self, cfg, h)
		local col, n = colOf(self, cfg)
		local r = mk("Frame", { Size = UDim2.new(1, 0, 0, h), BorderSizePixel = 0, LayoutOrder = n, ClipsDescendants = false }, col)
		corner(r, 6)
		bind(r, { BackgroundColor3 = "Row", BackgroundTransparency = "RowT" })
		return r, col
	end
	local function register(cfg, obj)
		table.insert(Window.Elements, obj)
		if cfg.Flag then Window.Flags[cfg.Flag] = obj end
		return obj
	end
	local function title(cfg, d) return cfg.Title or cfg.Name or cfg.Text or cfg.Description or d end

	function adders:CreateSection(cfg)
		cfg = cfg or {}
		local sec = setmetatable({ tab = self.tab or self, Side = cfg.Side or self.Side or "Left" }, adders)
		local col, n = colOf(sec, { Side = sec.Side })
		local f = mk("Frame", { Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, LayoutOrder = n }, col)
		txt(f, { Size = UDim2.new(1, 0, 0, 22), Text = title(cfg, "Section"), Font = Enum.Font.GothamBold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Center })
		local line = mk("Frame", { Position = UDim2.new(0, 4, 1, -4), Size = UDim2.new(1, -8, 0, 1), BorderSizePixel = 0, BackgroundTransparency = 0.4, ZIndex = 4 }, f)
		bind(line, { BackgroundColor3 = "Stroke" })
		return sec
	end
	function adders:CreateDivider() local r = newRow(self, nil, 10) r.BackgroundTransparency = 1 local l = mk("Frame", { Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.new(1, 0, 0, 1), BorderSizePixel = 0 }, r) bind(l, { BackgroundColor3 = "Stroke" }) r.BackgroundTransparency = 1 return r end
	function adders:CreateLabel(cfg)
		cfg = type(cfg) == "string" and { Text = cfg } or cfg or {}
		local r = newRow(self, cfg, 28)
		local l = txt(r, { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -24, 1, 0), Text = title(cfg, "Label"), TextTruncate = Enum.TextTruncate.AtEnd })
		local o = {}
		function o:Set(t) l.Text = tostring(t) end
		return o
	end
	function adders:CreateParagraph(cfg)
		cfg = cfg or {}
		local col, n = colOf(self, cfg)
		local r = mk("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BorderSizePixel = 0, LayoutOrder = n }, col)
		corner(r, 6)
		bind(r, { BackgroundColor3 = "Row", BackgroundTransparency = "RowT" })
		mk("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }, r)
		mk("UIListLayout", { Padding = UDim.new(0, 3) }, r)
		local t1 = txt(r, { Size = UDim2.new(1, 0, 0, 16), Text = cfg.Title or "", Font = Enum.Font.GothamBold, LayoutOrder = 1 })
		local t2 = txt(r, { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Text = cfg.Description or cfg.Content or "", Sub = true, TextSize = 12, TextWrapped = true,
			TextYAlignment = Enum.TextYAlignment.Top, LayoutOrder = 2 })
		local o = {}
		function o:Set(a, b) if b ~= nil then t1.Text, t2.Text = tostring(a), tostring(b) else t2.Text = tostring(a) end end
		return o
	end

	function adders:CreateToggle(cfg)
		cfg = cfg or {}
		local r = newRow(self, cfg, 38)
		txt(r, { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -60, 1, 0), Text = title(cfg, "Toggle"), TextTruncate = Enum.TextTruncate.AtEnd })
		local btn = mk("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(24, 24), Text = "", AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 4 }, r)
		corner(btn, 12)
		local dot = mk("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(0, 0), BorderSizePixel = 0, ZIndex = 5 }, btn)
		corner(dot, 8)
		local o = { Value = cfg.Default and true or false }
		local function paint(anim)
			setProp(btn, "BackgroundColor3", o.Value and theme.Accent or theme.Off, anim)
			setProp(btn, "BackgroundTransparency", o.Value and 0 or (theme.Glass and 0.6 or 0), anim)
			setProp(dot, "BackgroundColor3", theme.Knob, anim)
			TS:Create(dot, TweenInfo.new(0.25, Enum.EasingStyle.Back), { Size = o.Value and UDim2.fromOffset(10, 10) or UDim2.fromOffset(0, 0) }):Play()
		end
		hook(paint)
		function o:Set(v, silent) v = v and true or false if v == o.Value then return end o.Value = v paint(true) if not silent and cfg.Callback then task.spawn(cfg.Callback, v) end end
		function o:Get() return o.Value end
		btn.Activated:Connect(function() o:Set(not o.Value) end)
		return register(cfg, o)
	end

	function adders:CreateButton(cfg)
		cfg = cfg or {}
		local r = newRow(self, cfg, 36)
		local b = mk("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = title(cfg, "Button"), Font = Enum.Font.GothamBold, TextSize = 13, AutoButtonColor = false, ZIndex = 4 }, r)
		bind(b, { TextColor3 = "Text" })
		local flash = mk("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = C(255, 255, 255), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 3 }, r)
		corner(flash, 6)
		b.Activated:Connect(function()
			flash.BackgroundTransparency = 0.82
			TS:Create(flash, TweenInfo.new(0.35), { BackgroundTransparency = 1 }):Play()
			if cfg.Callback then task.spawn(cfg.Callback) end
		end)
		local o = {}
		function o:SetText(t) b.Text = tostring(t) end
		return register(cfg, o)
	end

	function adders:CreateSlider(cfg)
		cfg = cfg or {}
		local min, max, inc = cfg.Min or 0, cfg.Max or 100, cfg.Increment or 1
		local r, col = newRow(self, cfg, 52)
		txt(r, { Position = UDim2.fromOffset(12, 4), Size = UDim2.new(1, -90, 0, 22), Text = title(cfg, "Slider"), TextTruncate = Enum.TextTruncate.AtEnd })
		local val = txt(r, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 4), Size = UDim2.fromOffset(70, 22), TextXAlignment = Enum.TextXAlignment.Right, Sub = true, Text = "" })
		local hit = mk("TextButton", { Position = UDim2.fromOffset(12, 28), Size = UDim2.new(1, -24, 0, 20), BackgroundTransparency = 1, Text = "", ZIndex = 5 }, r)
		local trackF = mk("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.new(1, 0, 0, 5), BorderSizePixel = 0, ZIndex = 4 }, hit)
		corner(trackF, 3)
		local fill = mk("Frame", { Size = UDim2.fromScale(0, 1), BorderSizePixel = 0, ZIndex = 5 }, trackF)
		corner(fill, 3)
		local knob = mk("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromOffset(12, 22), BorderSizePixel = 0, ZIndex = 6 }, trackF)
		corner(knob, 5)
		hook(function(anim)
			setProp(trackF, "BackgroundColor3", theme.Off, anim) setProp(trackF, "BackgroundTransparency", theme.Glass and 0.5 or 0, anim)
			setProp(fill, "BackgroundColor3", theme.Accent, anim) setProp(knob, "BackgroundColor3", theme.Knob, anim)
		end)
		local o = { Value = math.clamp(cfg.Default or min, min, max) }
		local dec = inc < 1 and (inc < 0.1 and 2 or 1) or 0
		local function render()
			local f = (o.Value - min) / math.max(max - min, 1e-9)
			fill.Size = UDim2.fromScale(f, 1)
			knob.Position = UDim2.fromScale(f, 0.5)
			val.Text = string.format("%." .. dec .. "f", o.Value) .. (cfg.Suffix or "")
		end
		render()
		function o:Set(v, silent)
			v = math.clamp(min + math.floor((v - min) / inc + 0.5) * inc, min, max)
			if math.abs(v - o.Value) < 1e-9 then return end
			o.Value = v render()
			if not silent and cfg.Callback then task.spawn(cfg.Callback, v) end
		end
		function o:Get() return o.Value end
		local drag = false
		local function from(i) local w = trackF.AbsoluteSize.X if w > 0 then o:Set(min + math.clamp((i.Position.X - trackF.AbsolutePosition.X) / w, 0, 1) * (max - min)) end end
		hit.InputBegan:Connect(function(i) if press(i) then drag = true col.ScrollingEnabled = false from(i) end end)
		track(UIS.InputChanged:Connect(function(i) if drag and moveIn(i) then from(i) end end))
		track(UIS.InputEnded:Connect(function(i) if drag and press(i) then drag = false col.ScrollingEnabled = true end end))
		return register(cfg, o)
	end

	local function boxFor(r, cfg)
		local box = mk("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.new(0.52, 0, 0, 26), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 4 }, r)
		corner(box, 6)
		local st = mk("UIStroke", { Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, box)
		bind(st, { Color = "Stroke" })
		local shown = txt(box, { Position = UDim2.fromOffset(8, 0), Size = UDim2.new(1, -26, 1, 0), TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd })
		local arrow = txt(box, { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -6, 0.5, 0), Size = UDim2.fromOffset(14, 14), Text = "▾", TextXAlignment = Enum.TextXAlignment.Center, Sub = true })
		return box, shown, arrow
	end
	local function listPopup(box, options, isSelected, onPick, multi)
		local h = math.min(#options * 30 + 8, 190)
		openPopup(box, math.max(box.AbsoluteSize.X / fit.Scale, 130), math.max(h, 40), function(p)
			local sc = mk("ScrollingFrame", { Size = UDim2.new(1, -8, 1, -8), Position = UDim2.fromOffset(4, 4), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
				AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), ZIndex = 62 }, p)
			mk("UIListLayout", { Padding = UDim.new(0, 4) }, sc)
			local items = {}
			local function mark() for o, it in pairs(items) do local on = isSelected(o) TS:Create(it.b, TweenInfo.new(0.15), { BackgroundTransparency = on and 0.15 or 0.7 }):Play() it.c.Visible = on end end
			for _, o in ipairs(options) do
				local b = mk("TextButton", { Size = UDim2.new(1, -4, 0, 26), BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 63, BackgroundColor3 = theme.Accent, BackgroundTransparency = 0.7 }, sc)
				corner(b, 6)
				mk("TextLabel", { Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -34, 1, 0), BackgroundTransparency = 1, Text = tostring(o), Font = Enum.Font.GothamMedium, TextSize = 12,
					TextColor3 = theme.Text, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 64, TextTruncate = Enum.TextTruncate.AtEnd }, b)
				local c = mk("TextLabel", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0), Size = UDim2.fromOffset(14, 14), BackgroundTransparency = 1, Text = "✓",
					Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = theme.Text, ZIndex = 64 }, b)
				items[o] = { b = b, c = c }
				b.Activated:Connect(function() onPick(o) mark() if not multi then closePopup() end end)
			end
			mark()
		end)
	end

	function adders:CreateDropdown(cfg)
		cfg = cfg or {}
		local options = cfg.Options or cfg.Values or cfg.List or {}
		local r = newRow(self, cfg, 38)
		txt(r, { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(0.45, -12, 1, 0), Text = title(cfg, "Dropdown"), TextTruncate = Enum.TextTruncate.AtEnd })
		local box, shown = boxFor(r, cfg)
		local o = { Value = cfg.Default, Options = options }
		shown.Text = o.Value ~= nil and tostring(o.Value) or (cfg.Placeholder or "Pilih...")
		function o:Set(v, silent) o.Value = v shown.Text = v ~= nil and tostring(v) or (cfg.Placeholder or "Pilih...") if not silent and cfg.Callback then task.spawn(cfg.Callback, v) end end
		function o:Get() return o.Value end
		function o:Refresh(list, keep) o.Options = list options = list if not keep then o:Set(nil, true) end end
		box.Activated:Connect(function() listPopup(box, o.Options, function(x) return x == o.Value end, function(x) o:Set(x) end, false) end)
		return register(cfg, o)
	end

	function adders:CreateMultiDropdown(cfg)
		cfg = cfg or {}
		local options = cfg.Options or cfg.Values or cfg.List or {}
		local r = newRow(self, cfg, 38)
		txt(r, { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(0.45, -12, 1, 0), Text = title(cfg, "Multi Dropdown"), TextTruncate = Enum.TextTruncate.AtEnd })
		local box, shown = boxFor(r, cfg)
		local sel = {}
		for _, v in ipairs(cfg.Default or {}) do sel[v] = true end
		local o = { Options = options }
		local function list() local l = {} for _, op in ipairs(o.Options) do if sel[op] then l[#l + 1] = op end end return l end
		local function refresh() local l = list() o.Value = l shown.Text = #l == 0 and (cfg.Placeholder or "Pilih...") or (#l <= 2 and table.concat(l, ", ") or (l[1] .. ", " .. l[2] .. " +" .. (#l - 2))) end
		refresh()
		function o:Get() return list() end
		function o:Set(l, silent) sel = {} for _, v in ipairs(l or {}) do sel[v] = true end refresh() if not silent and cfg.Callback then task.spawn(cfg.Callback, list()) end end
		function o:Refresh(newList) o.Options = newList refresh() end
		box.Activated:Connect(function()
			listPopup(box, o.Options, function(x) return sel[x] == true end, function(x) sel[x] = (not sel[x]) or nil refresh() if cfg.Callback then task.spawn(cfg.Callback, list()) end end, true)
		end)
		return register(cfg, o)
	end

	function adders:CreateInput(cfg)
		cfg = cfg or {}
		local r = newRow(self, cfg, 38)
		txt(r, { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(0.42, -12, 1, 0), Text = title(cfg, "Input"), TextTruncate = Enum.TextTruncate.AtEnd })
		local tb = mk("TextBox", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.new(0.55, 0, 0, 26), BackgroundTransparency = 1, Text = tostring(cfg.Default or ""),
			PlaceholderText = cfg.Placeholder or "Ketik...", Font = Enum.Font.GothamMedium, TextSize = 12, ClearTextOnFocus = cfg.ClearOnFocus or false, ClipsDescendants = true,
			TextXAlignment = Enum.TextXAlignment.Left, BorderSizePixel = 0, ZIndex = 4 }, r)
		corner(tb, 6)
		mk("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }, tb)
		local st = mk("UIStroke", { Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, tb)
		bind(st, { Color = "Stroke" })
		bind(tb, { TextColor3 = "Text", PlaceholderColor3 = "Sub" })
		local o = { Value = tb.Text }
		function o:Set(v, silent) tb.Text = tostring(v) o.Value = tb.Text if not silent and cfg.Callback then task.spawn(cfg.Callback, tb.Text) end end
		function o:Get() return tb.Text end
		tb.FocusLost:Connect(function(enter)
			if cfg.Numeric then local n = tonumber(tb.Text) tb.Text = n and tostring(n) or "" end
			o.Value = tb.Text
			if cfg.Callback then task.spawn(cfg.Callback, tb.Text, enter) end
		end)
		return register(cfg, o)
	end

	function adders:CreateKeybind(cfg)
		cfg = cfg or {}
		local r = newRow(self, cfg, 38)
		txt(r, { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(0.55, -12, 1, 0), Text = title(cfg, "Keybind"), TextTruncate = Enum.TextTruncate.AtEnd })
		local box, shown = boxFor(r, cfg)
		box.Size = UDim2.fromOffset(90, 26)
		shown.TextXAlignment = Enum.TextXAlignment.Center
		shown.Size = UDim2.new(1, -10, 1, 0)
		local o = { Value = cfg.Default }
		local binding = false
		local function label() shown.Text = binding and "..." or (o.Value and o.Value.Name or "None") end
		label()
		function o:Set(k, silent) o.Value = k label() end
		function o:Get() return o.Value end
		box.Activated:Connect(function() binding = true label() end)
		track(UIS.InputBegan:Connect(function(i, gp)
			if binding and i.UserInputType == Enum.UserInputType.Keyboard then
				binding = false
				o.Value = (i.KeyCode ~= Enum.KeyCode.Escape) and i.KeyCode or nil
				label()
				if cfg.OnChange then task.spawn(cfg.OnChange, o.Value) end
			elseif not gp and not binding and o.Value and i.KeyCode == o.Value then
				if cfg.Callback then task.spawn(cfg.Callback, o.Value) end
			end
		end))
		return register(cfg, o)
	end

	function adders:CreateColorPicker(cfg)
		cfg = cfg or {}
		local r = newRow(self, cfg, 38)
		txt(r, { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -60, 1, 0), Text = title(cfg, "Color"), TextTruncate = Enum.TextTruncate.AtEnd })
		local sw = mk("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(34, 22), Text = "", AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 4 }, r)
		corner(sw, 6)
		local o = { Value = cfg.Default or C(255, 80, 80) }
		local h, s, v = o.Value:ToHSV()
		sw.BackgroundColor3 = o.Value
		local function apply(silent) o.Value = Color3.fromHSV(h, s, v) sw.BackgroundColor3 = o.Value if not silent and cfg.Callback then task.spawn(cfg.Callback, o.Value) end end
		function o:Set(c, silent) o.Value = c h, s, v = c:ToHSV() sw.BackgroundColor3 = c if not silent and cfg.Callback then task.spawn(cfg.Callback, c) end end
		function o:Get() return o.Value end
		sw.Activated:Connect(function()
			openPopup(sw, 190, 118, function(p)
				local names, vals = { "H", "S", "V" }, { h, s, v }
				for idx = 1, 3 do
					local y = 10 + (idx - 1) * 34
					mk("TextLabel", { Position = UDim2.fromOffset(10, y), Size = UDim2.fromOffset(14, 22), BackgroundTransparency = 1, Text = names[idx], Font = Enum.Font.GothamBold, TextSize = 12,
						TextColor3 = theme.Text, ZIndex = 63 }, p)
					local tr = mk("TextButton", { Position = UDim2.fromOffset(30, y), Size = UDim2.new(1, -44, 0, 22), BackgroundColor3 = theme.Off, BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 63 }, p)
					corner(tr, 6)
					local kn = mk("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(vals[idx], 0.5), Size = UDim2.fromOffset(10, 26), BackgroundColor3 = C(255, 255, 255), BorderSizePixel = 0, ZIndex = 64 }, tr)
					corner(kn, 4)
					local function setv(i2)
						local f = math.clamp((i2.Position.X - tr.AbsolutePosition.X) / math.max(tr.AbsoluteSize.X, 1), 0, 1)
						kn.Position = UDim2.fromScale(f, 0.5)
						if idx == 1 then h = f elseif idx == 2 then s = f else v = f end
						apply(false)
					end
					local dr = false
					tr.InputBegan:Connect(function(i2) if press(i2) then dr = true setv(i2) end end)
					track(UIS.InputChanged:Connect(function(i2) if dr and moveIn(i2) then setv(i2) end end))
					track(UIS.InputEnded:Connect(function(i2) if press(i2) then dr = false end end))
				end
			end)
		end)
		return register(cfg, o)
	end

	-- ====== notifikasi ======
	local notifLayer = mk("Frame", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 12), Size = UDim2.fromOffset(290, 400), BackgroundTransparency = 1, ZIndex = 200 }, gui)
	mk("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, HorizontalAlignment = Enum.HorizontalAlignment.Right }, notifLayer)
	local nOrder = 0
	function Window:Notify(c)
		c = type(c) == "string" and { Title = "Notification", Description = c } or c or {}
		nOrder += 1
		local slot = mk("Frame", { LayoutOrder = nOrder, Size = UDim2.fromOffset(280, 64), BackgroundTransparency = 1, ClipsDescendants = false }, notifLayer)
		local card = mk("Frame", { Position = UDim2.fromOffset(300, 0), Size = UDim2.fromScale(1, 1), BorderSizePixel = 0, BackgroundColor3 = theme.Window, BackgroundTransparency = theme.Glass and 0.25 or 0.03 }, slot)
		corner(card, 8)
		mk("UIStroke", { Color = theme.Stroke, Thickness = 1, Transparency = 0.45 }, card)
		local bar = mk("Frame", { Size = UDim2.fromOffset(4, 64), BackgroundColor3 = theme.Accent, BorderSizePixel = 0 }, card)
		corner(bar, 2)
		mk("TextLabel", { Position = UDim2.fromOffset(14, 7), Size = UDim2.new(1, -24, 0, 18), BackgroundTransparency = 1, Text = tostring(c.Title or "Notification"), Font = Enum.Font.GothamBold, TextSize = 13,
			TextColor3 = theme.Text, TextXAlignment = Enum.TextXAlignment.Left }, card)
		mk("TextLabel", { Position = UDim2.fromOffset(14, 26), Size = UDim2.new(1, -24, 0, 32), BackgroundTransparency = 1, Text = tostring(c.Description or c.Content or c.Text or ""), Font = Enum.Font.Gotham,
			TextSize = 12, TextColor3 = theme.Sub, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = true }, card)
		TS:Create(card, TweenInfo.new(0.45, Enum.EasingStyle.Quint), { Position = UDim2.fromOffset(0, 0) }):Play()
		task.delay(c.Duration or 3, function()
			if not card.Parent then return end
			TS:Create(card, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.In), { Position = UDim2.fromOffset(310, 0) }):Play()
			task.wait(0.4)
			slot:Destroy()
		end)
	end

	-- ====== dialog ======
	function Window:Dialog(c)
		c = c or {}
		local dim = mk("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = C(0, 0, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 300 }, gui)
		TS:Create(dim, TweenInfo.new(0.25), { BackgroundTransparency = 0.45 }):Play()
		local card = mk("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(300, 150), BorderSizePixel = 0, BackgroundColor3 = theme.Window,
			BackgroundTransparency = theme.Glass and 0.2 or 0, ZIndex = 301 }, dim)
		corner(card, 10)
		mk("UIScale", { Scale = 1 }, card)
		mk("UIStroke", { Color = theme.Stroke, Thickness = 1, Transparency = 0.4 }, card)
		mk("TextLabel", { Position = UDim2.fromOffset(16, 12), Size = UDim2.new(1, -32, 0, 22), BackgroundTransparency = 1, Text = tostring(c.Title or "Konfirmasi"), Font = Enum.Font.GothamBold,
			TextSize = 15, TextColor3 = theme.Text, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 302 }, card)
		mk("TextLabel", { Position = UDim2.fromOffset(16, 38), Size = UDim2.new(1, -32, 0, 56), BackgroundTransparency = 1, Text = tostring(c.Content or c.Description or "Yakin?"), Font = Enum.Font.Gotham,
			TextSize = 13, TextColor3 = theme.Sub, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = true, ZIndex = 302 }, card)
		local btns = c.Buttons or { { Text = "Ya" }, { Text = "Tidak" } }
		local bw = (300 - 32 - (#btns - 1) * 8) / #btns
		for i, b in ipairs(btns) do
			local x = mk("TextButton", { Position = UDim2.fromOffset(16 + (i - 1) * (bw + 8), 102), Size = UDim2.fromOffset(bw, 34), BorderSizePixel = 0, Text = tostring(b.Text), Font = Enum.Font.GothamBold,
				TextSize = 13, TextColor3 = C(255, 255, 255), AutoButtonColor = false, BackgroundColor3 = i == 1 and theme.Accent or theme.Tab, ZIndex = 302 }, card)
			corner(x, 8)
			x.Activated:Connect(function() dim:Destroy() if b.Callback then task.spawn(b.Callback) end end)
		end
	end

	-- ====== floating icon (TANPA outline) ======
	local iconBtn = mk("ImageButton", { Name = "MelowIcon", Position = UDim2.new(0, 16, 0.5, -28), Size = UDim2.fromOffset(cfg.IconSize or 56, cfg.IconSize or 56), BorderSizePixel = 0, AutoButtonColor = false,
		Image = "", Selectable = false, ZIndex = 100 }, gui)
	corner(iconBtn, 14)
	bind(iconBtn, { BackgroundColor3 = "Window" })
	local iconImg = mk("ImageLabel", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.72, 0.72), BackgroundTransparency = 1,
		Image = asset(cfg.Icon or Lib.Icon), ScaleType = Enum.ScaleType.Fit, ZIndex = 101 }, iconBtn)
	local iscale = mk("UIScale", { Scale = 1 }, iconBtn)
	function Window:SetIcon(id) iconImg.Image = asset(id) logo.Image = asset(id) end

	function Window:Show()
		visible = true
		holder.Visible = true
		closePopup()
		pop.Scale = 0.9
		main.GroupTransparency = 1
		TS:Create(pop, TweenInfo.new(0.4, Enum.EasingStyle.Back), { Scale = 1 }):Play()
		TS:Create(main, TweenInfo.new(0.3), { GroupTransparency = 0 }):Play()
		applyBlur(true)
	end
	function Window:Hide()
		visible = false
		closePopup()
		TS:Create(pop, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.In), { Scale = 0.9 }):Play()
		TS:Create(main, TweenInfo.new(0.25), { GroupTransparency = 1 }):Play()
		applyBlur(false)
		task.delay(0.27, function() if not visible then holder.Visible = false end end)
	end
	function Window:Toggle() if visible then Window:Hide() else Window:Show() end end
	do -- drag + klik icon
		local dragging, moved, sm, sp
		iconBtn.InputBegan:Connect(function(i) if press(i) then dragging, moved, sm, sp = true, false, i.Position, iconBtn.Position TS:Create(iscale, TweenInfo.new(0.1), { Scale = 0.92 }):Play() end end)
		track(UIS.InputChanged:Connect(function(i)
			if dragging and moveIn(i) then
				local d = i.Position - sm
				if d.Magnitude > 6 then moved = true end
				if moved then iconBtn.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y) end
			end
		end))
		track(UIS.InputEnded:Connect(function(i)
			if dragging and press(i) then
				dragging = false
				TS:Create(iscale, TweenInfo.new(0.25, Enum.EasingStyle.Back), { Scale = 1 }):Play()
				if not moved then Window:Toggle() end
			end
		end))
	end
	local key = cfg.ToggleKey or Enum.KeyCode.RightShift
	track(UIS.InputBegan:Connect(function(i, gp) if not gp and i.KeyCode == key then Window:Toggle() end end))

	-- ====== config ======
	function Window:SaveConfig(name)
		name = (name or cfg.ConfigName or "MelowUI") .. ".json"
		local data = {}
		for flag, el in pairs(Window.Flags) do
			local v = el.Get and el:Get()
			if typeof(v) == "Color3" then v = { __c = { v.R, v.G, v.B } } elseif typeof(v) == "EnumItem" then v = { __k = v.Name } end
			if v ~= nil then data[flag] = v end
		end
		data.__theme = themeName
		if writefile then pcall(writefile, name, HttpService:JSONEncode(data)) return true end
		return false
	end
	function Window:LoadConfig(name)
		name = (name or cfg.ConfigName or "MelowUI") .. ".json"
		if not (isfile and readfile and isfile(name)) then return false end
		local ok, data = pcall(function() return HttpService:JSONDecode(readfile(name)) end)
		if not ok or type(data) ~= "table" then return false end
		if data.__theme then Window:SetTheme(data.__theme) end
		for flag, v in pairs(data) do
			local el = Window.Flags[flag]
			if el and el.Set then
				if type(v) == "table" and v.__c then v = Color3.new(v.__c[1], v.__c[2], v.__c[3]) elseif type(v) == "table" and v.__k then v = Enum.KeyCode[v.__k] end
				pcall(el.Set, el, v)
			end
		end
		return true
	end

	function Window:Destroy()
		closePopup()
		applyBlur(false)
		pcall(function() sweepTween:Cancel() end)
		for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
		gui:Destroy()
	end
	;(getgenv and getgenv() or _G).__MelowUI = function() pcall(function() Window:Destroy() end) end

	-- interface elemen langsung di Window (opsional): memakai tab pertama
	Window.Gui = gui
	task.defer(function() Window:Show() end)
	if theme.Glass then applyBlur(true) end
	return Window
end

return Lib
