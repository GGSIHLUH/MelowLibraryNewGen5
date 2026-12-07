--[[ MELOW UI LIBRARY
 Gaya: panel gelap kotak (sudut kecil), tab geser kiri-kanan, 2 kolom (kiri/kanan), floating icon tanpa outline.
 Theme: Dark (default sesuai gambar), Blue, Purple, Red, Green, Pink, Ocean, Midnight, Light, Liquid Glass, Liquid Glass Dark
 Elemen: Toggle, Button, Slider, Dropdown, Multi Dropdown, Input, Keybind, ColorPicker, Label, Paragraph, Separator, Notify, KeySystem
 Cara pakai lengkap -> lihat MelowUI_Example.lua
]]
local Players, TS, UIS, Lighting, RS = game:GetService("Players"), game:GetService("TweenService"), game:GetService("UserInputService"), game:GetService("Lighting"), game:GetService("RunService")
local LP = Players.LocalPlayer
local env = (getgenv and getgenv()) or _G
if env.__MelowUI then pcall(function() env.__MelowUI:Destroy() end) end
local C = Color3.fromRGB
local Lib = {}; Lib.__index = Lib
local ICON = "rbxassetid://14035312471"

-- ================= THEME =================
local function theme(over) local t = {Window = C(17, 17, 17), Panel = C(23, 23, 23), Row = C(32, 32, 32), Tab = C(62, 62, 62), TabOn = C(94, 94, 94), Text = C(235, 235, 235), Sub = C(150, 150, 150),
	Accent = C(70, 120, 225), Line = C(42, 42, 42), Off = C(76, 76, 76), Track = C(48, 48, 48), Float = C(37, 37, 37), Outline = C(38, 42, 54), Box = C(24, 24, 24), BoxLine = C(58, 58, 58),
	WT = 0, PT = 0, RT = 0, TT = 0, BT = 0, Glass = false}; for k, v in pairs(over or {}) do t[k] = v end; return t end
Lib.Themes = {
	Dark = theme(),
	Blue = theme({Window = C(12, 15, 24), Panel = C(17, 21, 33), Row = C(25, 30, 46), Tab = C(40, 52, 86), TabOn = C(60, 100, 190), Accent = C(60, 130, 255), Line = C(34, 42, 66), Box = C(16, 20, 32), BoxLine = C(50, 64, 100), Float = C(24, 30, 48), Outline = C(40, 70, 140)}),
	Purple = theme({Window = C(16, 12, 24), Panel = C(22, 17, 34), Row = C(32, 25, 48), Tab = C(60, 44, 94), TabOn = C(120, 70, 220), Accent = C(150, 90, 255), Line = C(48, 36, 74), Box = C(20, 15, 31), BoxLine = C(76, 56, 120), Float = C(32, 24, 50), Outline = C(80, 50, 150)}),
	Red = theme({Window = C(20, 12, 12), Panel = C(28, 17, 17), Row = C(40, 25, 25), Tab = C(80, 40, 40), TabOn = C(200, 60, 60), Accent = C(235, 60, 70), Line = C(62, 36, 36), Box = C(24, 15, 15), BoxLine = C(100, 56, 56), Float = C(42, 24, 24), Outline = C(130, 40, 40)}),
	Green = theme({Window = C(11, 20, 14), Panel = C(16, 28, 20), Row = C(24, 40, 30), Tab = C(40, 80, 54), TabOn = C(50, 170, 90), Accent = C(60, 210, 110), Line = C(34, 62, 44), Box = C(14, 24, 17), BoxLine = C(54, 100, 70), Float = C(24, 42, 30), Outline = C(40, 120, 70)}),
	Pink = theme({Window = C(24, 13, 20), Panel = C(33, 18, 28), Row = C(48, 27, 40), Tab = C(94, 46, 76), TabOn = C(230, 90, 160), Accent = C(255, 105, 180), Line = C(74, 40, 62), Box = C(28, 15, 23), BoxLine = C(120, 62, 98), Float = C(50, 26, 42), Outline = C(160, 60, 110)}),
	Ocean = theme({Window = C(8, 20, 30), Panel = C(12, 30, 44), Row = C(18, 44, 64), Tab = C(26, 76, 110), TabOn = C(30, 150, 210), Accent = C(40, 190, 240), Line = C(24, 58, 82), Box = C(10, 26, 38), BoxLine = C(40, 90, 124), Float = C(18, 44, 64), Outline = C(30, 120, 170)}),
	Midnight = theme({Window = C(5, 5, 8), Panel = C(10, 10, 15), Row = C(18, 18, 26), Tab = C(34, 34, 50), TabOn = C(70, 70, 110), Accent = C(120, 130, 255), Line = C(26, 26, 38), Box = C(8, 8, 12), BoxLine = C(44, 44, 64), Float = C(16, 16, 24), Outline = C(40, 40, 70)}),
	Light = theme({Window = C(244, 245, 248), Panel = C(255, 255, 255), Row = C(236, 238, 243), Tab = C(214, 218, 228), TabOn = C(150, 175, 235), Text = C(30, 32, 40), Sub = C(110, 114, 126), Accent = C(40, 110, 240), Line = C(220, 223, 232), Off = C(190, 194, 206), Track = C(214, 218, 228), Float = C(255, 255, 255), Outline = C(205, 209, 220), Box = C(250, 251, 253), BoxLine = C(200, 205, 216)}),
	["Liquid Glass"] = theme({Glass = true, Window = C(255, 255, 255), WT = 0.84, Panel = C(255, 255, 255), PT = 0.88, Row = C(255, 255, 255), RT = 0.82, Tab = C(255, 255, 255), TT = 0.8, TabOn = C(255, 255, 255), Text = C(255, 255, 255), Sub = C(225, 232, 245),
		Accent = C(10, 132, 255), Line = C(255, 255, 255), Off = C(255, 255, 255), Track = C(255, 255, 255), Float = C(255, 255, 255), Outline = C(255, 255, 255), Box = C(255, 255, 255), BT = 0.8, BoxLine = C(255, 255, 255)}),
	["Liquid Glass Dark"] = theme({Glass = true, Window = C(22, 24, 32), WT = 0.45, Panel = C(255, 255, 255), PT = 0.93, Row = C(255, 255, 255), RT = 0.9, Tab = C(255, 255, 255), TT = 0.88, TabOn = C(255, 255, 255), Text = C(250, 250, 255), Sub = C(190, 196, 215),
		Accent = C(10, 132, 255), Line = C(255, 255, 255), Off = C(255, 255, 255), Track = C(255, 255, 255), Float = C(40, 44, 60), Outline = C(255, 255, 255), Box = C(0, 0, 0), BT = 0.6, BoxLine = C(255, 255, 255)}),
}
-- transparansi khusus glass untuk bagian yg tidak punya key sendiri
local GLASS_FX = {["Liquid Glass"] = true, ["Liquid Glass Dark"] = true}
function Lib:AddTheme(name, over) Lib.Themes[name] = theme(over) end

-- ================= HELPER =================
local function mk(c, p, par) local o = Instance.new(c); for k, v in pairs(p or {}) do o[k] = v end; o.Parent = par; return o end
local function corner(o, r) return mk("UICorner", {CornerRadius = UDim.new(0, r)}, o) end
local function tw(o, t, p, st) local x = TS:Create(o, TweenInfo.new(t, st or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), p); x:Play(); return x end
local function isPress(i) return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch end
local function isMove(i) return i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch end
local function fit(w, h) local cam = workspace.CurrentCamera; if not cam then return 1 end; local v = cam.ViewportSize; return math.clamp(math.min(v.X / (w + 30), v.Y / (h + 30)), 0.45, 1.4) end
local function validIcon(s) return type(s) == "string" and s:match("%d%d%d") ~= nil end
local function iconId(s) if type(s) == "number" then return "rbxassetid://" .. s end; if validIcon(s) then return s:find("rbxassetid") and s or ("rbxassetid://" .. s:match("%d+")) end end

local gui = mk("ScreenGui", {Name = "MelowUI_" .. math.random(1000, 9999), ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 500, IgnoreGuiInset = true})
pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) elseif protectgui then protectgui(gui) end end)
if not pcall(function() gui.Parent = (gethui and gethui()) or game:GetService("CoreGui") end) or not gui.Parent then gui.Parent = LP:WaitForChild("PlayerGui") end
local blur = mk("BlurEffect", {Size = 0, Name = "MelowBlur"}, Lighting)

function Lib.new() local self = setmetatable({Windows = {}, Theme = "Dark", _conns = {}}, Lib); env.__MelowUI = self; return self end
function Lib:Destroy() for _, w in ipairs(self.Windows) do w.alive = false end; for _, c in ipairs(self._conns) do pcall(function() c:Disconnect() end) end; pcall(function() gui:Destroy() end); pcall(function() blur:Destroy() end) end

-- ================= NOTIFY =================
local notifHolder = mk("Frame", {AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -14, 1, -14), Size = UDim2.fromOffset(270, 400), BackgroundTransparency = 1}, gui)
mk("UIListLayout", {VerticalAlignment = Enum.VerticalAlignment.Bottom, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, notifHolder)
local curTheme = Lib.Themes.Dark
function Lib:Notify(o)
	o = o or {}; local th = curTheme
	local f = mk("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = th.Glass and C(24, 26, 36) or th.Panel, BackgroundTransparency = th.Glass and 0.25 or 0, BorderSizePixel = 0, ClipsDescendants = true}, notifHolder)
	corner(f, 6); mk("UIStroke", {Color = th.Outline, Thickness = 1, Transparency = th.Glass and 0.5 or 0.2}, f)
	mk("UIPadding", {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 10), PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 12)}, f)
	mk("UIListLayout", {Padding = UDim.new(0, 2)}, f)
	mk("TextLabel", {Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, Text = tostring(o.Title or "Notification"), TextColor3 = th.Text, Font = Enum.Font.GothamBold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 1}, f)
	mk("TextLabel", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = tostring(o.Description or o.Content or ""), TextColor3 = th.Sub, Font = Enum.Font.GothamMedium, TextSize = 11, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 2}, f)
	local bar = mk("Frame", {AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, -12, 1, 12), Size = UDim2.new(1, 22, 0, 3), BackgroundColor3 = th.Accent, BorderSizePixel = 0, ZIndex = 3}, f)
	tw(bar, o.Duration or 4, {Size = UDim2.new(0, 0, 0, 3)}, Enum.EasingStyle.Linear)
	task.delay(o.Duration or 4, function() if f.Parent then tw(f, 0.25, {BackgroundTransparency = 1}); task.wait(0.28); f:Destroy() end end)
end

-- ================= KEY SYSTEM =================
function Lib:CreateKeySystem(o)
	o = o or {}; local th = Lib.Themes[o.Theme or "Dark"] or Lib.Themes.Dark; curTheme = th
	local KS = {_text = "", _btns = 0}
	local root = mk("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = C(0, 0, 0), BackgroundTransparency = 0.45, BorderSizePixel = 0, Active = true}, gui)
	local f = mk("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(340, 230), BackgroundColor3 = th.Window, BackgroundTransparency = th.WT, BorderSizePixel = 0}, root)
	corner(f, 6); mk("UIStroke", {Color = th.Outline, Thickness = 1, Transparency = th.Glass and 0.5 or 0}, f); mk("UIScale", {Scale = fit(340, 230)}, f)
	mk("ImageLabel", {Position = UDim2.fromOffset(14, 12), Size = UDim2.fromOffset(30, 30), BackgroundTransparency = 1, Image = iconId(o.Icon) or ICON}, f)
	mk("TextLabel", {Position = UDim2.fromOffset(54, 12), Size = UDim2.new(1, -70, 0, 30), BackgroundTransparency = 1, Text = o.Title or "Authentication", TextColor3 = th.Text, Font = Enum.Font.GothamBold, TextSize = 16, TextXAlignment = Enum.TextXAlignment.Left}, f)
	local box = mk("TextBox", {Position = UDim2.fromOffset(14, 58), Size = UDim2.new(1, -28, 0, 38), BackgroundColor3 = th.Box, BackgroundTransparency = th.BT, Text = "", PlaceholderText = o.Placeholder or "Enter key...", PlaceholderColor3 = th.Sub, TextColor3 = th.Text, Font = Enum.Font.GothamMedium, TextSize = 13, ClearTextOnFocus = false}, f)
	corner(box, 4); mk("UIStroke", {Color = th.BoxLine, Thickness = 1, Transparency = th.Glass and 0.6 or 0}, box)
	box:GetPropertyChangedSignal("Text"):Connect(function() KS._text = box.Text end)
	local list = mk("Frame", {Position = UDim2.fromOffset(14, 108), Size = UDim2.new(1, -28, 0, 110), BackgroundTransparency = 1}, f)
	mk("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, list)
	local function b(txt, order, accent, cb) KS._btns += 1
		local x = mk("TextButton", {Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = accent and th.Accent or th.Tab, BackgroundTransparency = accent and 0 or th.TT, Text = txt, TextColor3 = C(255, 255, 255), Font = Enum.Font.GothamBold, TextSize = 12, AutoButtonColor = true, LayoutOrder = order or KS._btns}, list)
		corner(x, 5); x.Activated:Connect(function() if cb then task.spawn(cb) end end); return x end
	function KS:GetText() return KS._text end
	function KS:SetText(t) box.Text = t end
	function KS:CreateButton(p) return b(p.Description or p.Title or "Verify", 10 + KS._btns, true, p.Callback) end
	function KS:CreateSocialButton(p) return b((p.Type or "Social") .. "  (salin link)", p.Order or 1, false, function() if setclipboard then setclipboard(p.Link or "") end; Lib:Notify({Title = p.Type or "Link", Description = "Link disalin ke clipboard", Duration = 2}) end) end
	function KS:Notify(p) Lib:Notify(p) end
	function KS:Destroy() root:Destroy() end
	return KS
end

-- ================= WINDOW =================
function Lib:CreateWindow(cfg)
	cfg = cfg or {}
	local win = {Tabs = {}, alive = true, reg = {}, Visible = true, lib = self}
	local W, H = (cfg.Size and cfg.Size.X) or 560, (cfg.Size and cfg.Size.Y) or 380
	local th = Lib.Themes[cfg.Theme or "Dark"] or Lib.Themes.Dark; win.themeName = cfg.Theme or "Dark"; win.th = th; curTheme = th
	local function bind(inst, prop, key) win.reg[#win.reg + 1] = {inst, prop, key}; inst[prop] = win.th[key] end
	win.bind = bind

	local holder = mk("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(W, H), BackgroundTransparency = 1}, gui)
	local scale = mk("UIScale", {Scale = fit(W, H)}, holder)
	table.insert(win.lib._conns, workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() scale.Scale = fit(W, H) end))
	local main = mk("Frame", {Size = UDim2.fromScale(1, 1), BorderSizePixel = 0, Active = true}, holder); corner(main, 6); bind(main, "BackgroundColor3", "Window"); bind(main, "BackgroundTransparency", "WT")
	local ost = mk("UIStroke", {Thickness = 1}, main); bind(ost, "Color", "Outline")
	-- lapisan Liquid Glass (kilap / refleksi)
	local fx = mk("Frame", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ClipsDescendants = true, Visible = th.Glass, Active = false, ZIndex = 1}, main); corner(fx, 6)
	local gloss = mk("Frame", {Size = UDim2.fromScale(1, 0.5), BackgroundColor3 = C(255, 255, 255), BorderSizePixel = 0}, fx)
	mk("UIGradient", {Rotation = 90, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.82), NumberSequenceKeypoint.new(1, 1)})}, gloss)
	local glow = mk("Frame", {AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 1.1), Size = UDim2.fromScale(0.9, 0.35), BackgroundColor3 = C(120, 180, 255), BorderSizePixel = 0}, fx)
	mk("UIGradient", {Rotation = 90, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0.86)})}, glow)
	local sweep = mk("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(-0.4, 0.5), Size = UDim2.fromScale(0.16, 1.8), Rotation = 18, BackgroundColor3 = C(255, 255, 255), BorderSizePixel = 0}, fx)
	mk("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.82), NumberSequenceKeypoint.new(1, 1)})}, sweep)
	local edge = mk("Frame", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Active = false, Visible = th.Glass, ZIndex = 20}, main); corner(edge, 6)
	local es = mk("UIStroke", {Thickness = 1.6, Color = C(255, 255, 255)}, edge)
	mk("UIGradient", {Rotation = 40, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(0.28, 0.75), NumberSequenceKeypoint.new(0.72, 0.75), NumberSequenceKeypoint.new(1, 0.1)})}, es)
	task.spawn(function() while win.alive do if win.th.Glass and win.Visible then sweep.Position = UDim2.fromScale(-0.3, 0.5); tw(sweep, 1.6, {Position = UDim2.fromScale(1.3, 0.5)}, Enum.EasingStyle.Sine) end; task.wait(5.5) end end)

	-- header: logo + tab strip
	local header = mk("Frame", {Size = UDim2.new(1, 0, 0, 52), BackgroundTransparency = 1, Active = true, ZIndex = 2}, main)
	mk("ImageLabel", {Position = UDim2.fromOffset(14, 11), Size = UDim2.fromOffset(30, 30), BackgroundTransparency = 1, Image = iconId(cfg.Icon) or ICON, ScaleType = Enum.ScaleType.Fit, ZIndex = 3}, header)
	local strip = mk("ScrollingFrame", {Position = UDim2.fromOffset(56, 10), Size = UDim2.new(1, -68, 0, 34), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.X,
		AutomaticCanvasSize = Enum.AutomaticSize.X, CanvasSize = UDim2.new(), ElasticBehavior = Enum.ElasticBehavior.Always, ZIndex = 3}, header)
	mk("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 12), VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder}, strip)
	mk("UIPadding", {PaddingTop = UDim.new(0, 3), PaddingBottom = UDim.new(0, 3)}, strip)
	-- geser tab dengan mouse (HP otomatis geser jari)
	do local dr, sx, sc
		strip.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then dr, sx, sc = true, i.Position.X, strip.CanvasPosition.X end end)
		table.insert(win.lib._conns, UIS.InputChanged:Connect(function(i) if dr and i.UserInputType == Enum.UserInputType.MouseMovement then strip.CanvasPosition = Vector2.new(sc - (i.Position.X - sx) / scale.Scale, 0) end end))
		table.insert(win.lib._conns, UIS.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then dr = false end end))
		strip.InputChanged:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseWheel then strip.CanvasPosition = Vector2.new(strip.CanvasPosition.X - i.Position.Z * 60, 0) end end)
	end
	-- drag jendela
	do local dr, sm, sp
		header.InputBegan:Connect(function(i) if isPress(i) then dr, sm, sp = true, i.Position, holder.Position end end)
		table.insert(win.lib._conns, UIS.InputChanged:Connect(function(i) if dr and isMove(i) then local d = (i.Position - sm) / scale.Scale; holder.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X * scale.Scale, sp.Y.Scale, sp.Y.Offset + d.Y * scale.Scale) end end))
		table.insert(win.lib._conns, UIS.InputEnded:Connect(function(i) if isPress(i) then dr = false end end))
	end
	local cp = cfg.ConfigPanel; local footH = (cp and cp.Enabled) and 20 or 0
	local pages = mk("Frame", {Position = UDim2.fromOffset(0, 54), Size = UDim2.new(1, 0, 1, -54 - footH), BackgroundTransparency = 1, ZIndex = 2}, main)
	if footH > 0 then
		local foot = mk("TextLabel", {AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, -16, 0, 18), BackgroundTransparency = 1, Text = "", Font = Enum.Font.GothamMedium, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 3}, main)
		bind(foot, "TextColor3", "Sub"); local fr, acc = 60, 0
		table.insert(win.lib._conns, RS.RenderStepped:Connect(function(dt) acc += dt; if acc > 0.5 then fr = math.floor(1 / dt); acc = 0
			local parts = {}; if cp.Fps then parts[#parts + 1] = "FPS " .. fr end; if cp.Ping then local p = 0; pcall(function() p = math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()) end); parts[#parts + 1] = "Ping " .. p .. "ms" end
			if cp.Profile then parts[#parts + 1] = LP.DisplayName end; foot.Text = table.concat(parts, "   |   ") end end))
	end

	-- ===== elemen =====
	local function buildSection(tab, side, text)
		local col = side == "Right" and tab.right or tab.left
		local card = mk("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BorderSizePixel = 0, LayoutOrder = #col:GetChildren()}, col)
		corner(card, 6); bind(card, "BackgroundColor3", "Panel"); bind(card, "BackgroundTransparency", "PT")
		mk("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder}, card)
		local hd = mk("TextLabel", {Size = UDim2.new(1, 0, 0, 32), BackgroundTransparency = 1, Text = text or "", Font = Enum.Font.GothamBold, TextSize = 13, LayoutOrder = 1}, card); bind(hd, "TextColor3", "Text")
		local pad = mk("Frame", {Size = UDim2.new(1, 0, 0, 1), BackgroundTransparency = 1, LayoutOrder = 2}, card)
		local ln = mk("Frame", {Position = UDim2.fromOffset(8, 0), Size = UDim2.new(1, -16, 1, 0), BorderSizePixel = 0}, pad); bind(ln, "BackgroundColor3", "Line"); ln.BackgroundTransparency = 0.2
		local content = mk("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 3}, card)
		mk("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, content); mk("UIPadding", {PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8)}, content)
		local S = {Frame = card}; local n = 0
		local function nextOrder() n += 1; return n end
		local function row(h) local r = mk("Frame", {Size = UDim2.new(1, 0, 0, h), BorderSizePixel = 0, LayoutOrder = nextOrder()}, content); corner(r, 5); bind(r, "BackgroundColor3", "Row"); bind(r, "BackgroundTransparency", "RT"); return r end
		local function txt(p, t, x, w, size, key, al) local l = mk("TextLabel", {Position = UDim2.fromOffset(x, 0), Size = w, BackgroundTransparency = 1, Text = t, Font = Enum.Font.GothamBold, TextSize = size or 12, TextXAlignment = al or Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd}, p); bind(l, "TextColor3", key or "Text"); return l end
		local function box(p) local b = mk("Frame", {BorderSizePixel = 0}, p); corner(b, 4); bind(b, "BackgroundColor3", "Box"); bind(b, "BackgroundTransparency", "BT"); local s = mk("UIStroke", {Thickness = 1}, b); bind(s, "Color", "BoxLine"); return b end
		local function obj(o, get, set) o.Get = get; o.Set = set; o.GetValue = get; o.SetValue = set; function o:OnChanged(fn) o._ch = fn end; function o:Destroy() if o._frame then o._frame:Destroy() end end; return o end
		local function fire(o, v) if o._cb then task.spawn(o._cb, v) end; if o._ch then task.spawn(o._ch, v) end end

		function S:CreateLabel(o) o = type(o) == "string" and {Text = o} or o or {}; local r = row(26); local l = txt(r, o.Text or o.Title or "", 12, UDim2.new(1, -24, 1, 0), 12, "Sub"); local ob = {_frame = r}; function ob:SetText(t) l.Text = t end; ob.Set = ob.SetText; return ob end
		function S:CreateParagraph(o) o = o or {}; local r = mk("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BorderSizePixel = 0, LayoutOrder = nextOrder()}, content); corner(r, 5); bind(r, "BackgroundColor3", "Row"); bind(r, "BackgroundTransparency", "RT")
			mk("UIPadding", {PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12)}, r); mk("UIListLayout", {Padding = UDim.new(0, 3)}, r)
			local t1 = mk("TextLabel", {Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, Text = o.Title or "", Font = Enum.Font.GothamBold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left}, r); bind(t1, "TextColor3", "Text")
			local t2 = mk("TextLabel", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = o.Description or o.Content or "", Font = Enum.Font.GothamMedium, TextSize = 11, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 2}, r); bind(t2, "TextColor3", "Sub")
			local ob = {_frame = r}; function ob:SetTitle(t) t1.Text = t end; function ob:SetDesc(t) t2.Text = t end; ob.SetDescription = ob.SetDesc; return ob end
		function S:CreateSeparator(o) local r = mk("Frame", {Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, LayoutOrder = nextOrder()}, content); local l = mk("Frame", {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.new(1, 0, 0, 1), BorderSizePixel = 0}, r); bind(l, "BackgroundColor3", "Line")
			if o and o.Text then local t = txt(r, " " .. o.Text .. " ", 0, UDim2.new(1, 0, 1, 0), 10, "Sub", Enum.TextXAlignment.Center); t.BackgroundTransparency = 0; bind(t, "BackgroundColor3", "Panel"); t.AutomaticSize = Enum.AutomaticSize.X; t.Size = UDim2.new(0, 0, 1, 0); t.AnchorPoint = Vector2.new(0.5, 0); t.Position = UDim2.fromScale(0.5, 0) end; return {_frame = r} end

		function S:CreateToggle(o) o = o or {}; local r = row(38); local ob = {_cb = o.Callback}; local val = false
			txt(r, o.Title or "Toggle", 12, UDim2.new(1, -70, 1, 0), 12)
			local tr = mk("TextButton", {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(40, 22), Text = "", AutoButtonColor = false, BorderSizePixel = 0}, r); corner(tr, 11)
			local kn = mk("Frame", {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 3, 0.5, 0), Size = UDim2.fromOffset(16, 16), BorderSizePixel = 0}, tr); corner(kn, 8)
			local function paint(a) local th2 = win.th; tw(tr, a and 0.15 or 0, {BackgroundColor3 = val and th2.Accent or th2.Track}); tw(kn, a and 0.15 or 0, {Position = val and UDim2.new(1, -19, 0.5, 0) or UDim2.new(0, 3, 0.5, 0), BackgroundColor3 = val and C(255, 255, 255) or th2.Off}) end
			win.reg[#win.reg + 1] = {tr, "_paint", paint}; ob._paint = paint
			local function set(v, silent) val = not not v; paint(true); if not silent then fire(ob, val) end end
			tr.Activated:Connect(function() set(not val) end); r.InputBegan:Connect(function(i) if isPress(i) and i.Position then end end)
			ob._frame = r; obj(ob, function() return val end, set); val = o.Default and true or false; paint(false); if val then fire(ob, val) end
			function ob:SetTitle(t) end; return ob end

		function S:CreateButton(o) o = o or {}; local r = row(38); r.ClipsDescendants = true; local ob = {_cb = o.Callback}
			local b = mk("TextButton", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = o.Title or o.Text or "Button", Font = Enum.Font.GothamBold, TextSize = 12}, r); bind(b, "TextColor3", "Text")
			b.MouseEnter:Connect(function() tw(r, 0.12, {BackgroundTransparency = math.max(0, win.th.RT - 0.12)}) end); b.MouseLeave:Connect(function() tw(r, 0.12, {BackgroundTransparency = win.th.RT}) end)
			b.Activated:Connect(function() local fl = mk("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = win.th.Accent, BackgroundTransparency = 0.7, BorderSizePixel = 0}, r); tw(fl, 0.35, {BackgroundTransparency = 1}); task.delay(0.4, function() fl:Destroy() end); fire(ob) end)
			ob._frame = r; function ob:SetTitle(t) b.Text = t end; obj(ob, function() end, function() end); return ob end

		function S:CreateSlider(o) o = o or {}; local mn, mx, step = o.Min or 0, o.Max or 100, o.Increment or o.Step or 1
			local r = mk("Frame", {Size = UDim2.new(1, 0, 0, 46), BackgroundTransparency = 1, LayoutOrder = nextOrder()}, content); local ob = {_cb = o.Callback}; local val = mn
			txt(r, o.Title or "Slider", 4, UDim2.new(1, -60, 0, 20), 12); local vl = txt(r, "", 0, UDim2.new(1, -4, 0, 20), 11, "Sub", Enum.TextXAlignment.Right)
			local hit = mk("TextButton", {Position = UDim2.fromOffset(0, 22), Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, Text = ""}, r)
			local tk = mk("Frame", {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.new(1, -8, 0, 6), BorderSizePixel = 0}, hit); corner(tk, 3); bind(tk, "BackgroundColor3", "Track")
			local fl = mk("Frame", {Size = UDim2.fromScale(0, 1), BorderSizePixel = 0}, tk); corner(fl, 3); bind(fl, "BackgroundColor3", "Accent")
			local kn = mk("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromOffset(10, 18), BackgroundColor3 = C(255, 255, 255), BorderSizePixel = 0, ZIndex = 3}, tk); corner(kn, 3)
			local function render() local f = (mx > mn) and (val - mn) / (mx - mn) or 0; fl.Size = UDim2.fromScale(f, 1); kn.Position = UDim2.fromScale(f, 0.5); vl.Text = tostring(val) .. (o.Suffix or "") end
			local function set(v, silent) v = math.clamp(math.floor((tonumber(v) or mn) / step + 0.5) * step, mn, mx); v = math.floor(v * 1e4 + 0.5) / 1e4; val = v; render(); if not silent then fire(ob, v) end end
			local dr = false; local function inp(i) local w = tk.AbsoluteSize.X; if w > 0 then set(mn + math.clamp((i.Position.X - tk.AbsolutePosition.X) / w, 0, 1) * (mx - mn)) end end
			hit.InputBegan:Connect(function(i) if isPress(i) then dr = true; inp(i) end end)
			table.insert(win.lib._conns, UIS.InputChanged:Connect(function(i) if dr and isMove(i) then inp(i) end end)); table.insert(win.lib._conns, UIS.InputEnded:Connect(function(i) if dr and isPress(i) then dr = false end end))
			ob._frame = r; obj(ob, function() return val end, set); val = o.Default or mn; render(); if o.Default then fire(ob, val) end; return ob end

		local function dropdown(o, multi)
			o = o or {}; local vals = o.Values or o.Options or o.List or {}; local ob = {_cb = o.Callback}; local sel = multi and {} or nil
			local wrap = mk("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = nextOrder()}, content); mk("UIListLayout", {Padding = UDim.new(0, 4)}, wrap)
			local r = mk("Frame", {Size = UDim2.new(1, 0, 0, 40), BorderSizePixel = 0}, wrap); corner(r, 5); bind(r, "BackgroundColor3", "Row"); bind(r, "BackgroundTransparency", "RT")
			txt(r, o.Title or "Dropdown", 12, UDim2.new(0.5, -14, 1, 0), 12)
			local bx = box(r); bx.AnchorPoint = Vector2.new(1, 0.5); bx.Position = UDim2.new(1, -8, 0.5, 0); bx.Size = UDim2.new(0.46, 0, 0, 26)
			local bt = mk("TextButton", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 3}, bx)
			local sl = txt(bx, "", 8, UDim2.new(1, -26, 1, 0), 11, "Text"); sl.Font = Enum.Font.GothamMedium; local ar = txt(bx, "▾", 0, UDim2.new(1, -6, 1, 0), 12, "Sub", Enum.TextXAlignment.Right)
			local lf = mk("ScrollingFrame", {Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ClipsDescendants = true, Visible = false, LayoutOrder = 2}, wrap)
			mk("UIListLayout", {Padding = UDim.new(0, 3)}, lf)
			local open = false
			local function label() if multi then local t = {}; for _, v in ipairs(vals) do if sel[v] then t[#t + 1] = tostring(v) end end; sl.Text = #t == 0 and (o.Placeholder or "Pilih...") or table.concat(t, ", ") else sl.Text = sel ~= nil and tostring(sel) or (o.Placeholder or "Pilih...") end end
			local function listArr() local t = {}; for _, v in ipairs(vals) do if sel[v] then t[#t + 1] = v end end; return t end
			local function rebuild() for _, c in ipairs(lf:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
				for i, v in ipairs(vals) do local b = mk("TextButton", {Size = UDim2.new(1, -4, 0, 26), BorderSizePixel = 0, Text = tostring(v), Font = Enum.Font.GothamMedium, TextSize = 11, AutoButtonColor = false, LayoutOrder = i}, lf); corner(b, 4); bind(b, "BackgroundColor3", "Tab"); bind(b, "BackgroundTransparency", "TT")
					local function p() local on = multi and sel[v] or (not multi and sel == v); b.TextColor3 = on and win.th.Accent or win.th.Text end; p()
					b.Activated:Connect(function() if multi then sel[v] = not sel[v] or nil; label(); p(); fire(ob, listArr()) else sel = v; label(); for _, c in ipairs(lf:GetChildren()) do if c:IsA("TextButton") then c.TextColor3 = (c.Text == tostring(v)) and win.th.Accent or win.th.Text end end; fire(ob, v); open = false; ar.Text = "▾"; tw(lf, 0.15, {Size = UDim2.new(1, 0, 0, 0)}); task.delay(0.16, function() if not open then lf.Visible = false end end) end end) end
				if open then lf.Size = UDim2.new(1, 0, 0, math.min(#vals, 5) * 29) end end
			bt.Activated:Connect(function() open = not open; ar.Text = open and "▴" or "▾"; if open then lf.Visible = true; lf.Size = UDim2.new(1, 0, 0, 0); tw(lf, 0.15, {Size = UDim2.new(1, 0, 0, math.min(#vals, 5) * 29)}) else tw(lf, 0.15, {Size = UDim2.new(1, 0, 0, 0)}); task.delay(0.16, function() if not open then lf.Visible = false end end) end end)
			ob._frame = wrap
			obj(ob, function() if multi then return listArr() end; return sel end, function(v, silent) if multi then sel = {}; if type(v) == "table" then for k, x in pairs(v) do if type(k) == "number" then sel[x] = true else sel[k] = x and true or nil end end end else sel = v end; rebuild(); label(); if not silent then fire(ob, multi and listArr() or sel) end end)
			function ob:SetValues(nv) vals = nv or {}; if multi then sel = {} else sel = nil end; rebuild(); label() end; ob.Refresh = ob.SetValues
			rebuild(); if multi and type(o.Default) == "table" then for k, x in pairs(o.Default) do if type(k) == "number" then sel[x] = true else sel[k] = x and true or nil end end elseif not multi then sel = o.Default end; rebuild(); label(); if o.Default ~= nil then fire(ob, multi and listArr() or sel) end; return ob end
		function S:CreateDropdown(o) return dropdown(o, o and o.Multi) end
		function S:CreateMultiDropdown(o) return dropdown(o, true) end

		function S:CreateInput(o) o = o or {}; local r = row(40); local ob = {_cb = o.Callback}; txt(r, o.Title or "Input", 12, UDim2.new(0.5, -14, 1, 0), 12)
			local bx = box(r); bx.AnchorPoint = Vector2.new(1, 0.5); bx.Position = UDim2.new(1, -8, 0.5, 0); bx.Size = UDim2.new(0.46, 0, 0, 26)
			local tb = mk("TextBox", {Position = UDim2.fromOffset(8, 0), Size = UDim2.new(1, -16, 1, 0), BackgroundTransparency = 1, Text = tostring(o.Default or ""), PlaceholderText = o.Placeholder or "", Font = Enum.Font.GothamMedium, TextSize = 11, ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd}, bx)
			bind(tb, "TextColor3", "Text"); bind(tb, "PlaceholderColor3", "Sub"); local function conv(t) if o.Numeric then return tonumber(t) or 0 end; return t end
			tb.FocusLost:Connect(function(enter) if o.Numeric and tb.Text ~= "" and not tonumber(tb.Text) then tb.Text = "" end; fire(ob, conv(tb.Text)) end)
			if o.Live then tb:GetPropertyChangedSignal("Text"):Connect(function() fire(ob, conv(tb.Text)) end) end
			ob._frame = r; obj(ob, function() return conv(tb.Text) end, function(v, silent) tb.Text = tostring(v); if not silent then fire(ob, conv(tb.Text)) end end); return ob end

		function S:CreateKeybind(o) o = o or {}; local r = row(38); local ob = {_cb = o.Callback}; local key = o.Default or Enum.KeyCode.F; local listen = false; txt(r, o.Title or "Keybind", 12, UDim2.new(0.5, -14, 1, 0), 12)
			local bx = box(r); bx.AnchorPoint = Vector2.new(1, 0.5); bx.Position = UDim2.new(1, -8, 0.5, 0); bx.Size = UDim2.new(0.34, 0, 0, 26); local bt = mk("TextButton", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = key.Name, Font = Enum.Font.GothamBold, TextSize = 11}, bx); bind(bt, "TextColor3", "Text")
			bt.Activated:Connect(function() listen = true; bt.Text = "..." end)
			table.insert(win.lib._conns, UIS.InputBegan:Connect(function(i, gp) if listen and i.UserInputType == Enum.UserInputType.Keyboard then key = i.KeyCode; bt.Text = key.Name; listen = false; if o.OnChange then task.spawn(o.OnChange, key) end elseif not gp and i.KeyCode == key and not listen then fire(ob, key) end end))
			ob._frame = r; obj(ob, function() return key end, function(k) key = k; bt.Text = k.Name end); return ob end

		function S:CreateColorPicker(o) o = o or {}; local ob = {_cb = o.Callback}; local col = o.Default or C(70, 120, 225)
			local wrap = mk("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = nextOrder()}, content); mk("UIListLayout", {Padding = UDim.new(0, 4)}, wrap)
			local r = mk("Frame", {Size = UDim2.new(1, 0, 0, 38), BorderSizePixel = 0}, wrap); corner(r, 5); bind(r, "BackgroundColor3", "Row"); bind(r, "BackgroundTransparency", "RT"); txt(r, o.Title or "Color", 12, UDim2.new(1, -70, 1, 0), 12)
			local sw = mk("TextButton", {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(34, 20), Text = "", BackgroundColor3 = col, AutoButtonColor = false}, r); corner(sw, 4)
			local pn = mk("Frame", {Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, ClipsDescendants = true, LayoutOrder = 2}, wrap); mk("UIListLayout", {Padding = UDim.new(0, 2)}, pn)
			local ch = {R = col.R * 255, G = col.G * 255, B = col.B * 255}
			local function upd(silent) col = C(ch.R, ch.G, ch.B); sw.BackgroundColor3 = col; if not silent then fire(ob, col) end end
			for _, k in ipairs({"R", "G", "B"}) do local f = mk("Frame", {Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1}, pn); txt(f, k, 4, UDim2.fromOffset(14, 22), 11, "Sub")
				local tk = mk("TextButton", {Position = UDim2.fromOffset(22, 8), Size = UDim2.new(1, -30, 0, 6), Text = "", BorderSizePixel = 0, AutoButtonColor = false}, f); corner(tk, 3); bind(tk, "BackgroundColor3", "Track")
				local fl = mk("Frame", {Size = UDim2.fromScale(ch[k] / 255, 1), BorderSizePixel = 0, BackgroundColor3 = k == "R" and C(235, 70, 70) or k == "G" and C(70, 210, 90) or C(70, 120, 235)}, tk); corner(fl, 3)
				local dr = false; local function inp(i) local x = math.clamp((i.Position.X - tk.AbsolutePosition.X) / tk.AbsoluteSize.X, 0, 1); ch[k] = math.floor(x * 255); fl.Size = UDim2.fromScale(x, 1); upd() end
				tk.InputBegan:Connect(function(i) if isPress(i) then dr = true; inp(i) end end); table.insert(win.lib._conns, UIS.InputChanged:Connect(function(i) if dr and isMove(i) then inp(i) end end)); table.insert(win.lib._conns, UIS.InputEnded:Connect(function(i) if isPress(i) then dr = false end end)) end
			local open = false; sw.Activated:Connect(function() open = not open; tw(pn, 0.15, {Size = UDim2.new(1, 0, 0, open and 72 or 0)}) end)
			ob._frame = wrap; obj(ob, function() return col end, function(c) col = c; ch = {R = c.R * 255, G = c.G * 255, B = c.B * 255}; sw.BackgroundColor3 = c; fire(ob, c) end); return ob end
		return S
	end

	-- ===== TAB =====
	local TabM = {}
	function win:CreateTab(o)
		o = o or {}; local tab = {title = o.Title or "Tab", win = win, secs = 0}
		local b = mk("TextButton", {Size = UDim2.fromOffset(112, 28), BorderSizePixel = 0, Text = tostring(o.Title or "Tab"), Font = Enum.Font.GothamBold, TextSize = 12, AutoButtonColor = false, LayoutOrder = #win.Tabs + 1, ZIndex = 4}, strip); corner(b, 5)
		local ic = iconId(o.Icon); if ic then local im = mk("ImageLabel", {Position = UDim2.fromOffset(8, 6), Size = UDim2.fromOffset(16, 16), BackgroundTransparency = 1, Image = ic, ZIndex = 5}, b); b.TextXAlignment = Enum.TextXAlignment.Center; b.Text = "   " .. b.Text end
		tab.button = b
		local pg = mk("Frame", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false}, pages); tab.page = pg
		local function colf(x, w) local s = mk("ScrollingFrame", {Position = UDim2.new(x, x == 0 and 12 or 6, 0, 0), Size = UDim2.new(w, -18, 1, -12), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y}, pg); mk("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, s); mk("UIPadding", {PaddingRight = UDim.new(0, 3)}, s); return s end
		tab.left, tab.right = colf(0, 0.5), colf(0.5, 0.5)
		tab.left.Size = UDim2.new(0.5, -18, 1, -12); tab.right.Position = UDim2.new(0.5, 6, 0, 0); tab.right.Size = UDim2.new(0.5, -18, 1, -12)
		win.Tabs[#win.Tabs + 1] = tab
		function tab:CreateSection(p) p = type(p) == "string" and {Text = p} or p or {}; local side = p.Side or ((tab.secs % 2 == 0) and "Left" or "Right"); tab.secs += 1; local s = buildSection(tab, side, p.Text or p.Title); tab._last = s; return s end
		function tab:_def() return tab._last or tab:CreateSection({Side = "Left", Text = ""}) end
		b.Activated:Connect(function() win:SelectTab(tab) end)
		setmetatable(tab, {__index = function(t, k) if type(k) == "string" and k:sub(1, 6) == "Create" then return function(_, ...) local s = t:_def(); return s[k](s, ...) end end end})
		if #win.Tabs == 1 then win:SelectTab(tab) end
		win:_paintTabs(); return tab
	end
	function win:SelectTab(t) win.cur = t; for _, x in ipairs(win.Tabs) do x.page.Visible = (x == t) end; win:_paintTabs() end
	function win:_paintTabs() for _, x in ipairs(win.Tabs) do local on = (x == win.cur); tw(x.button, 0.15, {BackgroundColor3 = on and win.th.TabOn or win.th.Tab, BackgroundTransparency = win.th.TT, TextColor3 = (win.th.Glass or not win.th.Text) and C(255, 255, 255) or (win.themeName == "Light" and (on and C(255, 255, 255) or win.th.Text) or C(255, 255, 255))}) end end
	function win:CreateSeparator(o) local l = mk("TextLabel", {Size = UDim2.fromOffset(0, 28), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, Text = " " .. (o and o.Text or "") .. " ", Font = Enum.Font.GothamBold, TextSize = 10, LayoutOrder = #win.Tabs + 1, ZIndex = 4}, strip); bind(l, "TextColor3", "Sub"); return l end
	function win:Notify(o) Lib:Notify(o) end
	function win:SetTheme(name)
		local nt = Lib.Themes[name]; if not nt then return end; win.th = nt; win.themeName = name; curTheme = nt
		for _, e in ipairs(win.reg) do if e[2] == "_paint" then e[3](true) else pcall(function() tw(e[1], 0.25, {[e[2]] = nt[e[3]]}) end) end end
		fx.Visible = nt.Glass; edge.Visible = nt.Glass; win:_paintTabs(); if win._float then win._float() end; blur.Size = (nt.Glass and win.Visible) and 16 or 0
	end
	function win:GetThemes() local t = {}; for k in pairs(Lib.Themes) do t[#t + 1] = k end; table.sort(t); return t end
	-- ===== floating icon (TANPA outline) =====
	local fl = mk("ImageButton", {Position = UDim2.new(0, 16, 0.22, 0), Size = UDim2.fromOffset(52, 52), BorderSizePixel = 0, Image = "", AutoButtonColor = false, ZIndex = 100}, gui); corner(fl, 8)
	local flm = mk("ImageLabel", {Position = UDim2.fromOffset(7, 7), Size = UDim2.new(1, -14, 1, -14), BackgroundTransparency = 1, Image = iconId(cfg.FloatIcon or cfg.Icon) or ICON, ScaleType = Enum.ScaleType.Fit, ZIndex = 101}, fl)
	local flg = mk("Frame", {Size = UDim2.fromScale(1, 0.5), BackgroundColor3 = C(255, 255, 255), BorderSizePixel = 0, ZIndex = 100}, fl); corner(flg, 8); mk("UIGradient", {Rotation = 90, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7), NumberSequenceKeypoint.new(1, 1)})}, flg)
	function win._float() fl.BackgroundColor3 = win.th.Float; fl.BackgroundTransparency = win.th.Glass and 0.45 or 0; flg.Visible = win.th.Glass end; win._float()
	function win:Toggle(v) if v == nil then v = not win.Visible end; win.Visible = v; if v then holder.Visible = true; holder.Position = holder.Position; scale.Scale = fit(W, H) * 0.92; tw(scale, 0.2, {Scale = fit(W, H)}, Enum.EasingStyle.Back) else holder.Visible = false end; blur.Size = (win.th.Glass and v) and 16 or 0 end
	do local dr, mv, sm, sp
		fl.InputBegan:Connect(function(i) if isPress(i) then dr, mv, sm, sp = true, false, i.Position, fl.Position end end)
		table.insert(win.lib._conns, UIS.InputChanged:Connect(function(i) if dr and isMove(i) then local d = i.Position - sm; if d.Magnitude > 6 then mv = true end; if mv then fl.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y) end end end))
		table.insert(win.lib._conns, UIS.InputEnded:Connect(function(i) if dr and isPress(i) then dr = false; if not mv then win:Toggle() end end end))
	end
	table.insert(win.lib._conns, UIS.InputBegan:Connect(function(i, gp) if not gp and i.KeyCode == (cfg.ToggleKey or Enum.KeyCode.RightShift) then win:Toggle() end end))
	function win:Destroy() win.alive = false; holder:Destroy(); fl:Destroy(); blur.Size = 0 end
	if th.Glass then blur.Size = 16 end
	self.Windows[#self.Windows + 1] = win; return win
end

return Lib
