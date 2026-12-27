local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")
local ContentProvider = game:GetService("ContentProvider")
local AssetService = game:GetService("AssetService")

local genv = (getgenv and getgenv()) or _G
if type(genv.VeronHub_Cleanup) == "function" then
	pcall(genv.VeronHub_Cleanup)
	genv.VeronHub_Cleanup = nil
end

local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then
	return
end

local LOGO_RGBA64_B64 = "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AAAA/wMAAP8FAAH/BgAB/wcBAf8NAQH/FAEC/xYBAv86AgP/fAoO/y0DBf8HAAH/BwAA/wQAAP8FAAD/CQAA/wkBAf8JAgH/CgEC/w0AAf8TAAD/GwEB/xkBAf8eAAH/fAID/2cBAv81AQH/IQAB/xoAAP8RAAD/GgAB/ykBAv8sAAD/MQAA/zYAAP9LAQL/XwID/20CA/+DAwT/mwgJ/34JCf9PDA3/SAUH/0ICA/86AgP/JgEC/xMAAP8TAAD/GQAA/yAAAP9BAQH/XQEB/18BAf9oAQH/ZgEB/0gBAf85AQH/NwEB/0gBAf9tAQL/TAEC/woBAf8MAAD/EgAB/wsAAf8FAAD/BAAB/wkFBf8LBgb/BAMD/wAAAf8AAAD/AAAA/yQFBv8WAgP/AgAA/wQBAP8IAAD/BgAA/wcAAP8KAAD/CwEB/w4CAv8UAQL/EwEB/xMAAf8gAAD/QwME/6ECBP9aAQL/NQEB/zIAAP8tAAD/JQAB/x4AAf8aAAD/GAAA/x0AAP8lAAH/LgAB/z8AAP9eAAH/lwIC/+ATE//yExP/oAAA/2YAAP9QAQH/RgEB/0YBAf8/AQH/JAAB/yQAAf88AAH/SwEB/1EAAf9lAQH/gAEC/2ABAv88AQH/TgEB/1YBAf97AQH/lgIC/zECAv8lAQH/LgEB/yYCAv8VAQP/CgAA/wYBAP8XDw//EwsL/wEBAf8AAAD/AAAA/wAAAP8BAAD/CQAA/wgAAP8OAQH/BwAA/wEAAP8DAAD/BgAA/wUAAP8GAAD/BwAA/w8AAP8fAAD/LgAB/5UOD/9fAgL/KwAA/ywAAP8zAQD/OAAB/zcAAf80AAH/NAAB/y4AAP8qAAD/MQAB/0IAAf9NAQH/XwAB/4gBAP+gAAD/yQYG/9sDA/+QAQH/XwEC/z4BAf88AQH/UwAB/2MBAf8/AQH/TgEB/0kBAv9DAQH/WQEB/28BAv9YAQH/UgEB/3MBAf+xAgP/oQIC/38CA/9IAgP/KwAB/y8BAv8qBgj/EAME/wcCAv8VDg//Fg8Q/wQCA/8AAAD/AAAA/wAAAP8AAAD/BQEB/xUBAf8UAQH/AwAA/wAAAP8AAAD/AAAA/wMAAP8GAAD/CgAA/w4AAP8QAAD/HwAA/ysAAP9cAQH/fwIC/04BAf83AAD/NAAB/zsAAf9EAAH/TQAB/1YAAf9dAAH/XwAB/2AAAf9qAQH/ewEB/4oAAP+cAQH/qwEB/5wAAP+sAgL/rwID/4ABAv9hAQH/RgAB/0YBAf96AQH/cgEC/1gBAf9fAQH/cwEC/4YBAv+XAQH/sQEC/68BAv+wAgP/owID/1sCAv9EAQH/OQAB/zcBAf8wBQb/DgQE/wQBAf8MCAj/Ew0O/wkFBv8BAAD/AQAA/wAAAP8AAAD/BwEB/yUBAv8iAQL/AQAA/wAAAP8AAAD/AAAA/w=="

local function decodeBase64(data)
	local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
	local rev = {}
	for i = 1, #alphabet do
		rev[string.byte(alphabet, i)] = i - 1
	end
	local out = table.create(math.floor(#data * 3 / 4))
	local i = 1
	local len = #data
	while i <= len do
		local c1 = string.byte(data, i) or 61
		local c2 = string.byte(data, i + 1) or 61
		local c3 = string.byte(data, i + 2) or 61
		local c4 = string.byte(data, i + 3) or 61
		i = i + 4
		local n1 = rev[c1]
		local n2 = rev[c2]
		if n1 and n2 then
			local n3 = rev[c3]
			local n4 = rev[c4]
			local b = n1 * 262144 + n2 * 4096 + (n3 or 0) * 64 + (n4 or 0)
			table.insert(out, string.char(math.floor(b / 65536) % 256))
			if n3 then
				table.insert(out, string.char(math.floor(b / 256) % 256))
			end
			if n4 then
				table.insert(out, string.char(b % 256))
			end
		end
	end
	return table.concat(out)
end

local function createEditableLogo()
	local ok, editable, content = pcall(function()
		local raw = decodeBase64(LOGO_RGBA64_B64)
		if #raw ~= 16384 then
			return nil, nil
		end
		local ei = AssetService:CreateEditableImage({ Size = Vector2.new(64, 64) })
		if not ei then
			return nil, nil
		end
		local buf = buffer.fromstring(raw)
		ei:WritePixelsBuffer(Vector2.zero, Vector2.new(64, 64), buf)
		local ct = Content.fromObject(ei)
		return ei, ct
	end)
	if ok and editable and content then
		return editable, content
	end
	return nil, nil
end

local logoAsset = "rbxassetid://72025337101072"
local logoEditable, logoContent = createEditableLogo()

local function elevateThread()
	local fn = setthreadidentity or (syn and syn.set_thread_identity)
	if type(fn) == "function" then
		pcall(fn, 8)
	end
end

local function wrapElevatedFn(fn)
	if type(fn) ~= "function" then
		return fn
	end
	return function(...)
		elevateThread()
		return fn(...)
	end
end

local raySrc = game:HttpGet("https://sirius.menu/gen2")
raySrc = string.gsub(
	raySrc,
	"function k%.Connect%(O,P,Q%)local R=P:Connect%(Q%)",
	"function k.Connect(O,P,Q)local S=setthreadidentity or (syn and syn.set_thread_identity)local R=P:Connect(function(...)if S then pcall(S,8)end return Q(...)end)",
	1
)
raySrc = string.gsub(
	raySrc,
	"if Q then R%.Completed:Connect%(Q%)",
	"if Q then local S=setthreadidentity or (syn and syn.set_thread_identity) R.Completed:Connect(function(...)if S then pcall(S,8)end return Q(...)end)",
	1
)
local Rayfield = loadstring(raySrc)()

local function makeRedBlackTheme(accent, accentLight, bgTop, bgBot, shadowCol)
	return {
		CornerRoundness = UDim.new(0, 14),
		WindowColor = ColorSequence.new(bgTop, bgBot),
		ShadowColor = shadowCol,
		LiveAnimation = false,
		PillCornerRadius = UDim.new(0, 10),
		ElementCornerRadius = UDim.new(0, 10),
		SurfaceStroke = Color3.fromRGB(130, 22, 42),
		ContentColor = Color3.fromRGB(235, 226, 230),
		TitlingColor = Color3.fromRGB(255, 245, 247),
		ElementTextHoverColor = Color3.fromRGB(255, 255, 255),
		ActionColor = accentLight,
		TabColor = Color3.fromRGB(255, 232, 238),
		TabBackground = ColorSequence.new(Color3.fromRGB(40, 12, 20), Color3.fromRGB(18, 7, 12)),
		TabStroke = ColorSequence.new(accentLight, Color3.fromRGB(120, 16, 38)),
		ElementStroke = Color3.fromRGB(72, 20, 34),
		ElementGradient = ColorSequence.new(Color3.fromRGB(22, 14, 18), Color3.fromRGB(12, 8, 12)),
		ElementStrokeGradient = ColorSequence.new(accent, Color3.fromRGB(72, 12, 26)),
		ElementTransparency = 0,
		ElementStrokeTransparency = 0.18,
		ElementStrokeHover = accentLight,
		ElementStrokeHoverTransparency = 0,
		StatBackground = Color3.fromRGB(20, 10, 15),
		AccentColor = accent,
		AccentStroke = accentLight,
		AccentGlow = 1,
		SliderBackground = Color3.fromRGB(34, 14, 20),
		SliderBackgroundHover = Color3.fromRGB(52, 18, 28),
		SliderProgress = ColorSequence.new(accentLight, accent),
		SliderStroke = Color3.fromRGB(150, 26, 50),
		SliderHandle = Color3.fromRGB(255, 238, 242),
		ToggleTrack = Color3.fromRGB(44, 16, 24),
		ToggleTrackTransparency = 0,
		ToggleKnobOff = Color3.fromRGB(225, 165, 180),
		ToggleKnobOffTransparency = 0,
		DarkToggleOverlay = false,
		DropdownHighlight = Color3.fromRGB(96, 18, 38),
		FieldBackground = Color3.fromRGB(18, 10, 14),
		FieldTransparency = 0,
		FieldGlow = accent,
		PlaceholderColor = Color3.fromRGB(165, 100, 118),
		NeutralButton = Color3.fromRGB(38, 14, 22),
		NeutralButtonHover = Color3.fromRGB(64, 18, 34),
		NeutralButtonStroke = Color3.fromRGB(175, 28, 58),
		ErrorColor = Color3.fromRGB(255, 72, 88),
		ErrorStrokeColor = Color3.fromRGB(255, 130, 140),
	}
end

local Themes = {
	["Crimson Obsidian"] = makeRedBlackTheme(
		Color3.fromRGB(225, 29, 72),
		Color3.fromRGB(251, 113, 133),
		Color3.fromRGB(15, 9, 13),
		Color3.fromRGB(5, 4, 7),
		Color3.fromRGB(130, 10, 34)
	),
	["Blood Velvet"] = makeRedBlackTheme(
		Color3.fromRGB(185, 28, 28),
		Color3.fromRGB(248, 113, 113),
		Color3.fromRGB(18, 7, 9),
		Color3.fromRGB(6, 3, 5),
		Color3.fromRGB(110, 10, 18)
	),
	["Neon Scarlet"] = makeRedBlackTheme(
		Color3.fromRGB(244, 63, 94),
		Color3.fromRGB(255, 145, 164),
		Color3.fromRGB(12, 10, 16),
		Color3.fromRGB(4, 4, 8),
		Color3.fromRGB(160, 16, 48)
	),
}

local SessionId = HttpService:GenerateGUID(false):sub(1, 8) .. "_" .. tostring(math.abs(LocalPlayer.UserId))
local EspFolderName = "VeronHub_ESP_" .. SessionId

local function getSafeUiParent()
	elevateThread()
	local ok, hui = pcall(function()
		return gethui and gethui()
	end)
	if ok and hui then
		return hui
	end
	local okCg = pcall(function()
		return CoreGui.Name
	end)
	if okCg then
		return CoreGui
	end
	return LocalPlayer:WaitForChild("PlayerGui")
end

do
	local parent = getSafeUiParent()
	for _, c in ipairs(parent:GetChildren()) do
		if c.Name:sub(1, 13) == "VeronHub_ESP_" then
			c:Destroy()
		end
	end
end

local EspFolder = Instance.new("Folder")
EspFolder.Name = EspFolderName
EspFolder.Parent = getSafeUiParent()

local Window = Rayfield:CreateWindow({
	name = "VeronHub",
	subtitle = "Chop a Tree & Grow an Egg",
	icon = logoAsset,
	showName = "VeronHub",
	showIcon = logoAsset,
	sidebarLayout = true,
	theme = Themes["Crimson Obsidian"],
})

if Window.settings then
	Window.settings.toggleKeybind = Enum.KeyCode.Unknown
end

pcall(function()
	if Window.settingsAction and type(Window.settingsAction.callback) == "function" then
		Window.settingsAction.callback = wrapElevatedFn(Window.settingsAction.callback)
	end
	if Window.rfSettings then
		local mt = getmetatable(Window.rfSettings)
		if type(mt) == "table" and type(mt.Select) == "function" then
			mt.Select = wrapElevatedFn(mt.Select)
		elseif type(Window.rfSettings.Select) == "function" then
			Window.rfSettings.Select = wrapElevatedFn(Window.rfSettings.Select)
		end
		if type(Window.rfSettings.elements) == "table" then
			for _, el in ipairs(Window.rfSettings.elements) do
				if type(el) == "table" and type(el.callback) == "function" then
					el.callback = wrapElevatedFn(el.callback)
				end
			end
		end
	end
end)

local function fixWindowBranding()
	elevateThread()
	for _, img in ipairs({ Window.topbarIcon, Window.collapsedIcon }) do
		if img and typeof(img) == "Instance" and img:IsA("ImageLabel") then
			if Window.themeProperties then
				Window.themeProperties[img] = nil
			end
			if logoContent then
				img.ImageContent = logoContent
			else
				img.Image = logoAsset
			end
			img.ImageColor3 = Color3.fromRGB(255, 255, 255)
			img.ScaleType = Enum.ScaleType.Fit
			local existing = img:FindFirstChildOfClass("UICorner")
			if not existing then
				existing = Instance.new("UICorner")
				existing.Parent = img
			end
			existing.CornerRadius = (img == Window.collapsedIcon) and UDim.new(1, 0) or UDim.new(0, 6)
		end
	end
	local isCollapsed = (Window._collapsedShown == true) or (Window.hidden == true)
	if Window.topbarIcon then
		Window.topbarIcon.Visible = not isCollapsed
		Window.topbarIcon.ImageTransparency = isCollapsed and 1 or 0
	end
	if Window.collapsedIcon then
		Window.collapsedIcon.Visible = isCollapsed
		Window.collapsedIcon.ImageTransparency = isCollapsed and 0 or 1
	end
	if Window.collapsedTitle and typeof(Window.collapsedTitle) == "Instance" and Window.collapsedTitle:IsA("TextLabel") then
		Window.collapsedTitle.Text = "VeronHub"
	end
end

local ToggleGui = nil

local function buildFloatingToggle()
	elevateThread()
	local guiRoot = (type(gethui) == "function" and gethui()) or game:GetService("CoreGui")
	if not guiRoot then
		return
	end
	local old = guiRoot:FindFirstChild("VeronHubToggleGui")
	if old then
		pcall(function() old:Destroy() end)
	end
	local sg = Instance.new("ScreenGui")
	sg.Name = "VeronHubToggleGui"
	sg.ResetOnSpawn = false
	sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	sg.DisplayOrder = 100
	sg.Parent = guiRoot

	local btn = Instance.new("ImageButton")
	btn.Name = "VeronToggleBtn"
	btn.Size = UDim2.fromOffset(38, 38)
	btn.Position = UDim2.new(0, 148, 0, 58)
	btn.BackgroundColor3 = Color3.fromRGB(16, 8, 12)
	btn.AutoButtonColor = true
	if logoContent then
		btn.ImageContent = logoContent
	else
		btn.Image = logoAsset
	end
	btn.ScaleType = Enum.ScaleType.Fit
	btn.ImageColor3 = Color3.fromRGB(255, 255, 255)
	btn.Parent = sg
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 10)
	corner.Parent = btn
	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(190, 28, 52)
	stroke.Thickness = 1.6
	stroke.Parent = btn

	local dragging, dragStart, startPos, movedDist = false, nil, nil, 0
	btn.InputBegan:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = inp.Position
			startPos = btn.Position
			movedDist = 0
		end
	end)
	btn.InputChanged:Connect(function(inp)
		if dragging and dragStart and startPos and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
			local delta = inp.Position - dragStart
			movedDist = math.max(movedDist, delta.Magnitude)
			btn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)
	btn.InputEnded:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)
	btn.MouseButton1Click:Connect(function()
		if movedDist >= 6 then
			return
		end
		elevateThread()
		pcall(function()
			if Window.hidden == true and type(Window.Show) == "function" then
				Window:Show()
			elseif type(Window.ToggleMinimise) == "function" then
				Window:ToggleMinimise()
			elseif Window.screenGui then
				Window.screenGui.Enabled = not Window.screenGui.Enabled
			end
		end)
		task.delay(0.05, fixWindowBranding)
		task.delay(0.35, fixWindowBranding)
	end)

	ToggleGui = sg
end

local function measureWrappedHeight(lbl, maxWidth)
	local ok, bounds = pcall(function()
		local params = Instance.new("GetTextBoundsParams")
		params.Text = lbl.Text
		params.Font = lbl.FontFace
		params.Size = lbl.TextSize
		params.Width = maxWidth
		return TextService:GetTextBoundsAsync(params)
	end)
	if ok and bounds then
		return math.max(16, math.ceil(bounds.Y) + 2)
	end
	return math.max(16, math.ceil(#lbl.Text / 42) * 16)
end

local hookedTextLabels = setmetatable({}, { __mode = "k" })

local function fixTextCard(lbl)
	local w = (lbl.AbsoluteSize.X >= 200) and lbl.AbsoluteSize.X or 386
	local h = measureWrappedHeight(lbl, w)
	lbl.AutomaticSize = Enum.AutomaticSize.None
	lbl.Size = UDim2.new(1, 0, 0, h)
	local par = lbl.Parent
	if par and par:IsA("Frame") and par.Name == "Title" then
		par.AutomaticSize = Enum.AutomaticSize.None
		par.Size = UDim2.new(1, 0, 0, h)
		par = par.Parent
	end
	if par and par:IsA("Frame") and par.Size.X.Scale == 1 and par.Size.X.Offset == -20 then
		local totalH, count = 0, 0
		for _, child in ipairs(par:GetChildren()) do
			if child:IsA("GuiObject") and child.Visible then
				totalH += child.Size.Y.Offset
				count += 1
			end
		end
		local pad = par:FindFirstChildOfClass("UIPadding")
		local list = par:FindFirstChildOfClass("UIListLayout")
		local pTop = pad and pad.PaddingTop.Offset or 14
		local pBot = pad and pad.PaddingBottom.Offset or 14
		local gap = (list and count > 1) and (list.Padding.Offset * (count - 1)) or 0
		par.AutomaticSize = Enum.AutomaticSize.None
		par.Size = UDim2.new(1, -20, 0, totalH + pTop + pBot + gap)
	end
end

local function fixAllTabLayouts()
	elevateThread()
	for _, tab in ipairs(Window.tabs or {}) do
		local page = tab.tabPage
		if page then
			for _, desc in ipairs(page:GetDescendants()) do
				if desc:IsA("TextLabel") and desc.TextWrapped then
					if desc.Size.X.Offset == -90 then
						local h = measureWrappedHeight(desc, 326)
						desc.AutomaticSize = Enum.AutomaticSize.None
						desc.Size = UDim2.new(1, -90, 0, h)
						local holder = desc.Parent
						if holder and holder:IsA("Frame") then
							holder.AutomaticSize = Enum.AutomaticSize.None
							holder.Size = UDim2.new(1, -30, 0, h + 15)
						end
					elseif desc.Size.X.Scale == 1 and desc.Size.X.Offset == 0 then
						fixTextCard(desc)
						if not hookedTextLabels[desc] then
							hookedTextLabels[desc] = true
							desc:GetPropertyChangedSignal("Text"):Connect(function()
								fixTextCard(desc)
							end)
						end
					end
				end
			end
		end
	end
end

local EggGame = ReplicatedStorage:WaitForChild("EggGame")
local Remotes = EggGame:WaitForChild("Remotes")
local Shared = ReplicatedStorage:WaitForChild("Shared")

local function safeRequire(mod)
	local ok, res = pcall(require, mod)
	if ok then
		return res
	end
	local setId = setthreadidentity or (syn and syn.set_thread_identity)
	if type(setId) == "function" then
		pcall(setId, 2)
		ok, res = pcall(require, mod)
		elevateThread()
		if ok then
			return res
		end
	end
	if type(getrenv) == "function" and type(getrenv().require) == "function" then
		ok, res = pcall(getrenv().require, mod)
		if ok then
			return res
		end
	end
	return nil
end

local EgConfig = safeRequire(EggGame:WaitForChild("Config")) or {}
local ShConfig = safeRequire(Shared:WaitForChild("Config")) or {}
local EgTrees = safeRequire(EggGame:WaitForChild("Trees")) or {}
local EgZones = safeRequire(EggGame:WaitForChild("Zones")) or {}
local EgMounts = safeRequire(EggGame:WaitForChild("Mounts")) or {}
local ShGiantTree = safeRequire(Shared:WaitForChild("GiantTree")) or {}
local ShTitanAttacks = safeRequire(Shared:WaitForChild("TitanAttacks")) or {}
local ShSnowman = safeRequire(Shared:WaitForChild("Snowman")) or {}

local Rem = {
	TreeChop = Remotes:FindFirstChild("TreeChop"),
	TrainHit = Remotes:FindFirstChild("TrainHit"),
	TrainUpgrade = Remotes:FindFirstChild("TrainUpgrade"),
	UpgradeIncubator = Remotes:FindFirstChild("UpgradeIncubator"),
	UpgradePen = Remotes:FindFirstChild("UpgradePen"),
	HatchEgg = Remotes:FindFirstChild("HatchEgg"),
	EquipBestPets = Remotes:FindFirstChild("EquipBestPets"),
	SellPets = Remotes:FindFirstChild("SellPets"),
	BatSwing = Remotes:FindFirstChild("BatSwing"),
	BatHit = Remotes:FindFirstChild("BatHit"),
	Travel = Remotes:FindFirstChild("Travel"),
	ClaimQuest = Remotes:FindFirstChild("ClaimQuest"),
	ClaimIndex = Remotes:FindFirstChild("ClaimIndex"),
	Daily = Remotes:FindFirstChild("Daily"),
	FreeGift = Remotes:FindFirstChild("FreeGift"),
	Code = Remotes:FindFirstChild("Code"),
	AxeShop = Remotes:FindFirstChild("AxeShop"),
	MountShop = Remotes:FindFirstChild("MountShop"),
	Trail = Remotes:FindFirstChild("Trail"),
	BaseSkin = Remotes:FindFirstChild("BaseSkin"),
	MoonEgg = Remotes:FindFirstChild("MoonEgg"),
	HolidayWorld = Remotes:FindFirstChild("HolidayWorld"),
	HolidayGifts = Remotes:FindFirstChild("HolidayGifts"),
	HolidayGoblin = Remotes:FindFirstChild("HolidayGoblin"),
	HolidaySpin = Remotes:FindFirstChild("HolidaySpin"),
	Snowman = Remotes:FindFirstChild("Snowman"),
	ReindeerRescue = Remotes:FindFirstChild("ReindeerRescue"),
	GiantTree = Remotes:FindFirstChild("GiantTree"),
	GiantEggTitanHit = Remotes:FindFirstChild("GiantEggTitanHit"),
	GiantEgg = Remotes:FindFirstChild("GiantEgg"),
	ChristmasShop = Remotes:FindFirstChild("ChristmasShop"),
}

local ZONE_NAMES = {}
local ZONE_X = { [1] = 127.8 }
for i = 2, 29 do
	ZONE_X[i] = 189 + (i - 2) * 56
end

local FRUIT_LIST = { "Any" }
local FRUIT_SEEN = { Any = true }
local ZONE_DROPDOWN = { "Best Unlocked", "All" }
for i = 1, 29 do
	local zInfo = EgTrees.Zones and EgTrees.Zones[i]
	local label = zInfo and string.format("Zone %d (%s)", i, zInfo.Name or zInfo.Fruit or "?") or ("Zone " .. tostring(i))
	ZONE_NAMES[i] = label
	table.insert(ZONE_DROPDOWN, label)
	if zInfo and type(zInfo.Fruit) == "string" and not FRUIT_SEEN[zInfo.Fruit] then
		FRUIT_SEEN[zInfo.Fruit] = true
		table.insert(FRUIT_LIST, zInfo.Fruit)
	end
end

local MUTATIONS = {
	"Any", "Normal", "Shiny", "Wet", "Bloom", "Electric", "Toxic", "Gold",
	"Volcanic", "Diamond", "Frozen", "Rainbow", "Dark Matter", "Void", "Astral", "Nebula", "Divine",
}

local LANDMARKS = {
	["My Base"] = function(ctx)
		local p = ctx.getMyPlot()
		local sp = p and p:FindFirstChild("Spawn")
		return sp and sp.Position + Vector3.new(0, 3.5, 0) or Vector3.new(-240, 4, -47)
	end,
	["Forest Entrance"] = function() return Vector3.new(82, 4, 0) end,
	["Sell Shop"] = function() return Vector3.new(-66, 4, -18) end,
	["Axe Shop"] = function() return Vector3.new(34, 4, -25.5) end,
	["Mount Shop"] = function() return Vector3.new(33.5, 4, 28.5) end,
	["Trail Shop"] = function() return Vector3.new(-66.3, 4, 18) end,
	["Primal Altar"] = function() return Vector3.new(-158, 4, 67) end,
	["Free Gift Chest"] = function() return Vector3.new(67, 4, -22) end,
	["Christmas Shop"] = function() return Vector3.new(-116.5, 4, 0) end,
	["Holiday Spin"] = function() return Vector3.new(63.7, 4, -58.7) end,
	["Holiday Goblin"] = function() return Vector3.new(62, 4, 66) end,
	["Market Shop"] = function() return Vector3.new(-171.5, 4, 0) end,
	["Whale Stand"] = function() return Vector3.new(-123, 4, 28) end,
}
local LANDMARK_NAMES = {
	"My Base", "Forest Entrance", "Sell Shop", "Axe Shop", "Mount Shop",
	"Trail Shop", "Primal Altar", "Free Gift Chest", "Christmas Shop",
	"Holiday Spin", "Holiday Goblin", "Market Shop", "Whale Stand",
}

local Hub = {
	Active = true,
	Window = Window,
	Connections = {},
	State = {
		Moving = false,
		LastChop = 0,
		LastTrain = 0,
		LastBat = 0,
		LastHolidayChop = 0,
		LastTitanHit = 0,
		LastStreamReq = 0,
		LastTravel = 0,
		LastEquipBest = 0,
		LastUpgrade = 0,
		LastSell = 0,
		LastFreeGift = 0,
		LastMoonEgg = 0,
		LastTrailCheck = 0,
		LastSpin = 0,
		LastGoblin = 0,
		InstantRollbackUntil = 0,
		FlyMover = nil,
		FlyAtt = nil,
		ReturnFlyMover = nil,
		ReturnFlyAlign = nil,
		ReturnFlyAtt = nil,
		OriginalCollide = {},
		OriginalGateCollide = {},
		OriginalWalkSpeed = nil,
		SkipFruitUntil = {},
		IndexAttemptedAt = {},
		BatTargetImmuneUntil = {},
		ChoppingTree = nil,
		FelledWaitUntil = 0,
		FelledWaitPos = nil,
		FarmStatus = "Idle",
		FruitsSecured = 0,
		PrevCarriedState = false,
	},
	Config = {
		TargetZone = "Best Unlocked",
		TargetFruit = "Any",
		TargetMutation = "Any",
		TreePriority = "Nearest",
		FruitPriority = "Highest XP",
		GiantOnly = false,
		WaitSafeOnEmpty = true,
		UseRespawnSpots = false,
		AutoChop = false,
		AutoCollectFruits = false,
		AutoReturnFeed = false,
		AutoBankSafe = true,
		AutoTrain = false,
		TargetIncubator = "All",
		AutoTakeHatchEggs = false,
		AutoMoonEgg = false,
		AutoGarden = false,
		AutoEquipBest = false,
		AutoUpgradeAll = false,
		AutoSellPets = false,
		ProtectSecretPlus = true,
		ProtectGiantPets = true,
		ProtectMutatedPets = true,
		MoveMode = "Instant Tree + Fly Return",
		GlideSpeed = 72,
		CarrySpeed = 65,
		ReturnHeight = 20,
		SmoothFlyReturn = true,
		RespectCurtain = true,
		RespectForceGates = true,
		BypassForceGates = false,
		WalkSpeedEnabled = false,
		WalkSpeed = 25,
		FlyEnabled = false,
		FlySpeed = 80,
		NoclipEnabled = false,
		InfJumpEnabled = false,
		SelectedTpZone = ZONE_NAMES[1],
		SelectedLandmark = "My Base",
		AutoBatAura = false,
		BatTargetMode = "Fruit Carriers",
		BatRange = 11,
		EggStealEsp = false,
		AntiKnockback = false,
		AutoHolidayTrees = false,
		AutoHolidayGifts = false,
		AutoSnowman = false,
		AutoChristmasSpin = false,
		AutoReindeerRescue = false,
		AutoGiantTree = false,
		AutoTitanFight = false,
		AutoFeedGiantEgg = false,
		AutoGoblin = false,
		AutoClaimQuests = false,
		AutoClaimRewards = false,
		AutoClaimIndex = false,
		AutoBuyAxe = false,
		AutoBuyTrail = false,
		SelectedMount = "",
		SelectedSkin = "",
		CustomCode = "",
	},
}

local UI = { Tabs = {}, Toggles = {}, Labels = {} }
Hub.UI = UI
genv.VeronHub = Hub

local function trackConn(conn)
	if conn then
		table.insert(Hub.Connections, conn)
	end
	return conn
end

local function fmtNum(n)
	if type(n) ~= "number" then
		return "0"
	end
	if type(EgConfig.formatNumber) == "function" then
		local ok, res = pcall(EgConfig.formatNumber, n)
		if ok and type(res) == "string" then
			return res
		end
	end
	local absN = math.abs(n)
	if absN >= 1e12 then return string.format("%.2fT", n / 1e12) end
	if absN >= 1e9 then return string.format("%.2fB", n / 1e9) end
	if absN >= 1e6 then return string.format("%.2fM", n / 1e6) end
	if absN >= 1e3 then return string.format("%.1fK", n / 1e3) end
	return tostring(math.floor(n))
end

local function getCharParts()
	local char = LocalPlayer.Character
	if not char then
		return nil, nil, nil
	end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	local hum = char:FindFirstChildOfClass("Humanoid")
	return char, hrp, hum
end

local function getMyPlot()
	local plots = workspace:FindFirstChild("Plots")
	if not plots then
		return nil
	end
	local pid = LocalPlayer:GetAttribute("PlotId")
	if pid ~= nil then
		local byId = plots:FindFirstChild("Plot" .. tostring(pid))
		if byId then
			return byId
		end
	end
	for _, p in ipairs(plots:GetChildren()) do
		if p:GetAttribute("OwnerUserId") == LocalPlayer.UserId then
			return p
		end
	end
	return nil
end

local function getCash()
	local w = LocalPlayer:FindFirstChild("Wallet")
	local c = w and w:FindFirstChild("Cash")
	return c and c.Value or 0
end

local function getForce()
	local f = LocalPlayer:GetAttribute("Force")
	return type(f) == "number" and f or 0
end

local function getBestUnlockedZone()
	local force = getForce()
	local best = 1
	for i = 2, 29 do
		local req = 1
		if type(EgTrees.recommendedForce) == "function" then
			local ok, val = pcall(EgTrees.recommendedForce, i)
			if ok and type(val) == "number" then
				req = val
			end
		end
		if force >= req then
			best = i
		end
	end
	return best
end

local function parseZoneNumber(label)
	if label == "Best Unlocked" then
		return getBestUnlockedZone()
	end
	if label == "All" then
		return nil
	end
	local num = tonumber(tostring(label):match("Zone (%d+)"))
	return num
end

local function setCharNoclip(char, enabled)
	if not char then
		return
	end
	if enabled then
		for _, p in ipairs(char:GetDescendants()) do
			if p:IsA("BasePart") then
				if Hub.State.OriginalCollide[p] == nil then
					Hub.State.OriginalCollide[p] = p.CanCollide
				end
				p.CanCollide = false
			end
		end
	else
		for p, orig in pairs(Hub.State.OriginalCollide) do
			if p and p.Parent then
				p.CanCollide = orig
			end
		end
		table.clear(Hub.State.OriginalCollide)
	end
end

local function streamAround(pos)
	local now = os.clock()
	if now - Hub.State.LastStreamReq < 0.75 then
		return
	end
	Hub.State.LastStreamReq = now
	task.spawn(function()
		pcall(function()
			LocalPlayer:RequestStreamAroundAsync(pos, 2)
		end)
	end)
end

local function triggerPrompt(prompt, waitHold)
	if not (prompt and prompt:IsA("ProximityPrompt") and prompt.Enabled) then
		return false
	end
	if type(fireproximityprompt) == "function" then
		local ok = pcall(fireproximityprompt, prompt)
		if ok then
			return true
		end
	end
	if type(fireproximityprompt) ~= "function" then
		prompt:InputHoldBegin()
		if waitHold and prompt.HoldDuration > 0 then
			task.wait(prompt.HoldDuration + 0.05)
		end
		prompt:InputHoldEnd()
		return true
	end
	return false
end

local function equipToolByTagOrName(tagName, toolName)
	local char, _, hum = getCharParts()
	if not (char and hum and hum.Health > 0) then
		return nil
	end
	local held = char:FindFirstChildOfClass("Tool")
	if held and ((tagName and CollectionService:HasTag(held, tagName)) or (toolName and held.Name == toolName)) then
		return held
	end
	local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
	if not bp then
		return nil
	end
	for _, t in ipairs(bp:GetChildren()) do
		if t:IsA("Tool") and ((tagName and CollectionService:HasTag(t, tagName)) or (toolName and t.Name == toolName)) then
			pcall(function()
				hum:EquipTool(t)
			end)
			return t
		end
	end
	return nil
end

local function getCarriedFruitTool(includeGiant)
	local char = LocalPlayer.Character
	local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
	local gFruitName = EgConfig.GiantEgg and EgConfig.GiantEgg.Fruit and EgConfig.GiantEgg.Fruit.Name or "Meteor"
	for _, container in ipairs({ char, bp }) do
		if container then
			for _, t in ipairs(container:GetChildren()) do
				if t:IsA("Tool") and (t:GetAttribute("Fruit") ~= nil or t:GetAttribute("FruitUid") ~= nil or FRUIT_SEEN[t.Name]) then
					if includeGiant or (t:GetAttribute("GiantEggId") == nil and t:GetAttribute("Fruit") ~= gFruitName) then
						return t
					end
				end
			end
		end
	end
	return nil
end

local function isInPvPZone(pos)
	if type(EgZones.isPvP) == "function" then
		local ok, res = pcall(EgZones.isPvP, pos)
		if ok and type(res) == "boolean" then
			return res
		end
	end
	return pos.X >= 88
end

local function isCurtainClosed()
	local treesInst = EggGame:FindFirstChild("Trees")
	if treesInst and treesInst:GetAttribute("CurtainClosed") == true then
		return LocalPlayer:GetAttribute("TutorialStep") == nil
	end
	return false
end

local function isZoneUnlocked(zNum)
	if not zNum or zNum <= 1 then
		return true
	end
	if type(EgTrees.recommendedForce) == "function" then
		local ok, req = pcall(EgTrees.recommendedForce, zNum)
		if ok and type(req) == "number" then
			return getForce() >= req
		end
	end
	return true
end

local function inferZoneFromX(x)
	if x < 92 then
		return 0
	end
	if x < 160 then
		return 1
	end
	return math.clamp(math.floor((x - 189) / 56 + 2.5), 1, 29)
end

local function waitForCurtainOpen(maxWait)
	if not Hub.Config.RespectCurtain or not isCurtainClosed() then
		return true
	end
	local t0 = os.clock()
	while Hub.Active and isCurtainClosed() and os.clock() - t0 < (maxWait or 11) do
		task.wait(0.2)
	end
	return not isCurtainClosed()
end

local function getCurtainSafePos(fromPos)
	local lobby = workspace:FindFirstChild("Lobby")
	local fc = lobby and lobby:FindFirstChild("ForestCurtain")
	local curtainX = fc and fc:IsA("Model") and fc:GetPivot().Position.X or 91
	local safeX = curtainX - 4.5
	local zVal = fromPos and math.clamp(fromPos.Z, -45, 45) or 0
	return Vector3.new(safeX, 3.2, zVal)
end

local function isPosInBaseSafe(pos)
	if type(EgZones.isSafe) == "function" then
		local ok, res = pcall(EgZones.isSafe, pos)
		if ok and res == true then
			return true
		end
	end
	return not isInPvPZone(pos)
end

local function safeTravelServer(target)
	local cd = (ShConfig.Travel and ShConfig.Travel.CooldownSeconds or 0.5) + 0.05
	if not Rem.Travel then
		return false
	end
	local elapsed = os.clock() - Hub.State.LastTravel
	if elapsed < cd then
		task.wait(cd - elapsed)
	end
	local _, hrp = getCharParts()
	if not hrp then
		return false
	end
	if LocalPlayer:GetAttribute("CarriedFruit") ~= nil or LocalPlayer:GetAttribute("CarriedGift") ~= nil then
		return false
	end
	if isInPvPZone(hrp.Position) then
		return false
	end
	if target == "Trees" and Hub.Config.RespectCurtain and isCurtainClosed() then
		waitForCurtainOpen(11)
	end
	Hub.State.LastTravel = os.clock()
	local prevMoved = LocalPlayer.Character and LocalPlayer.Character:GetAttribute("MovedByServer")
	local ok = pcall(function() Rem.Travel:FireServer(target) end)
	if not ok then
		return false
	end
	local t0 = os.clock()
	while os.clock() - t0 < 0.75 do
		local ch = LocalPlayer.Character
		if ch and ch:GetAttribute("MovedByServer") ~= prevMoved then
			task.wait(0.08)
			return true
		end
		task.wait(0.04)
	end
	return true
end

local function instantStepTo(destPos, facePos)
	local char, hrp, hum = getCharParts()
	if not (char and hrp and hum and hum.Health > 0) then
		return false
	end
	if LocalPlayer:GetAttribute("CarriedFruit") ~= nil or LocalPlayer:GetAttribute("CarriedGift") ~= nil then
		return false
	end
	local movedMarker = char:GetAttribute("MovedByServer")
	local groundDest = Vector3.new(destPos.X, math.max(destPos.Y, 3.4), destPos.Z)
	local startInPvp = isInPvPZone(hrp.Position)
	local destInPvp = isInPvPZone(groundDest)

	if startInPvp and not destInPvp then
		if Hub.Config.RespectCurtain and not waitForCurtainOpen(11) then
			return false
		end
		local crossZ = math.clamp(groundDest.Z, -44, 44)
		for _, wp in ipairs({ Vector3.new(98, 3.5, crossZ), Vector3.new(80, 3.5, crossZ) }) do
			local cChar, cHrp = getCharParts()
			if not (cChar and cHrp) then
				return false
			end
			cHrp.AssemblyLinearVelocity = Vector3.zero
			cHrp.AssemblyAngularVelocity = Vector3.zero
			cChar:PivotTo(CFrame.lookAt(wp, wp + Vector3.new(-1, 0, 0)))
			task.wait(0.08)
			if cChar:GetAttribute("MovedByServer") ~= movedMarker then
				Hub.State.InstantRollbackUntil = os.clock() + 3.0
				task.wait(0.45)
				return false
			end
		end
		if isPosInBaseSafe(groundDest) then
			safeTravelServer("Base")
			local _, nHrp = getCharParts()
			if nHrp then
				movedMarker = char:GetAttribute("MovedByServer")
				if (nHrp.Position - groundDest).Magnitude <= 6 then
					return true
				end
			end
		end
	end

	char, hrp, hum = getCharParts()
	if not (char and hrp and hum and hum.Health > 0) then
		return false
	end
	local startOrigin = hrp.Position
	local delta = groundDest - startOrigin
	local totalDist = delta.Magnitude
	if totalDist > 200 then
		local steps = math.ceil(totalDist / 180)
		for s = 1, steps - 1 do
			if not Hub.Active then
				return false
			end
			local cChar, cHrp = getCharParts()
			if not (cChar and cHrp) then
				return false
			end
			local hop = startOrigin:Lerp(groundDest, s / steps)
			hop = Vector3.new(hop.X, math.max(hop.Y, 3.4), hop.Z)
			cHrp.AssemblyLinearVelocity = Vector3.zero
			cHrp.AssemblyAngularVelocity = Vector3.zero
			cChar:PivotTo(CFrame.new(hop))
			task.wait(0.06)
			if cChar:GetAttribute("MovedByServer") ~= movedMarker then
				Hub.State.InstantRollbackUntil = os.clock() + 3.0
				task.wait(0.45)
				return false
			end
		end
	end

	char, hrp, hum = getCharParts()
	if not (char and hrp and hum and hum.Health > 0) then
		return false
	end
	hrp.AssemblyLinearVelocity = Vector3.zero
	hrp.AssemblyAngularVelocity = Vector3.zero
	local lookTarget = facePos and Vector3.new(facePos.X, groundDest.Y, facePos.Z) or nil
	if lookTarget and (lookTarget - groundDest).Magnitude > 0.25 then
		char:PivotTo(CFrame.lookAt(groundDest, lookTarget))
	else
		local travelDir = Vector3.new(groundDest.X - hrp.Position.X, 0, groundDest.Z - hrp.Position.Z)
		if travelDir.Magnitude > 0.25 then
			char:PivotTo(CFrame.lookAt(groundDest, groundDest + travelDir))
		else
			char:PivotTo(CFrame.new(groundDest))
		end
	end
	task.wait(0.05)
	if char:GetAttribute("MovedByServer") ~= movedMarker then
		Hub.State.InstantRollbackUntil = os.clock() + 3.0
		task.wait(0.45)
		return false
	end
	return true
end

local function buildCorridorWaypoints(startPos, destPos, elevateY)
	local pts = { startPos }
	local yOffset = elevateY and math.clamp(Hub.Config.ReturnHeight, 0, 22) or 0
	if yOffset > 0 then
		table.insert(pts, Vector3.new(startPos.X, math.max(startPos.Y, 3.2) + yOffset, startPos.Z))
	end
	if math.abs(destPos.X - startPos.X) > 35 then
		local minX = math.min(startPos.X, destPos.X)
		local maxX = math.max(startPos.X, destPos.X)
		if minX < 85 and maxX > 92 then
			local crossZ = math.clamp(destPos.X < startPos.X and startPos.Z or destPos.Z, -45, 45)
			table.insert(pts, Vector3.new(destPos.X < startPos.X and 86.5 or 92, math.max(3.2, destPos.Y) + yOffset, crossZ))
		end
	end
	if yOffset > 0 and (destPos - startPos).Magnitude > 25 then
		table.insert(pts, Vector3.new(destPos.X, math.max(3.2, destPos.Y) + yOffset, destPos.Z))
	end
	table.insert(pts, destPos)
	return pts
end

local function clearReturnFly()
	for _, key in ipairs({ "ReturnFlyMover", "ReturnFlyAlign", "ReturnFlyAtt" }) do
		if Hub.State[key] then
			pcall(function() Hub.State[key]:Destroy() end)
			Hub.State[key] = nil
		end
	end
end

local function flyArcTo(destPos, speedLimit, isReturn)
	local char, hrp, hum = getCharParts()
	if not (char and hrp and hum and hum.Health > 0) then
		return false
	end
	local startInPvp = isInPvPZone(hrp.Position)
	local destInPvp = isInPvPZone(destPos)
	if Hub.Config.RespectCurtain and startInPvp ~= destInPvp then
		if not waitForCurtainOpen(11) then
			return false
		end
	end
	char, hrp, hum = getCharParts()
	if not (char and hrp and hum and hum.Health > 0) then
		return false
	end

	clearReturnFly()
	Hub.State.Moving = true
	streamAround(destPos)

	local att = Instance.new("Attachment")
	att.Name = "VeronReturnFlyAtt"
	att.Parent = hrp
	local lv = Instance.new("LinearVelocity")
	lv.Name = "VeronReturnFlyLV"
	lv.Attachment0 = att
	lv.RelativeTo = Enum.ActuatorRelativeTo.World
	lv.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
	lv.ForceLimitMode = Enum.ForceLimitMode.Magnitude
	lv.MaxForce = 1e6
	lv.Parent = hrp
	local ao = Instance.new("AlignOrientation")
	ao.Name = "VeronReturnFlyAO"
	ao.Mode = Enum.OrientationAlignmentMode.OneAttachment
	ao.Attachment0 = att
	ao.Responsiveness = 28
	ao.MaxTorque = 1e6
	ao.Parent = hrp

	Hub.State.ReturnFlyAtt = att
	Hub.State.ReturnFlyMover = lv
	Hub.State.ReturnFlyAlign = ao

	local startPos = hrp.Position
	local cruiseY = math.clamp(3.2 + Hub.Config.ReturnHeight, 14, 29)
	local totalFlat = math.max((Vector3.new(destPos.X, 0, destPos.Z) - Vector3.new(startPos.X, 0, startPos.Z)).Magnitude, 1)
	local movedMarker = char:GetAttribute("MovedByServer")
	local abortedRollback = false
	local t0 = os.clock()
	local maxDur = math.clamp(totalFlat / 20 + 2.5, 4, 16)

	while Hub.Active and os.clock() - t0 < maxDur do
		local curChar, curHrp, curHum = getCharParts()
		if not (curChar and curHrp and curHum and curHum.Health > 0) then
			break
		end
		if curChar:GetAttribute("MovedByServer") ~= movedMarker then
			abortedRollback = true
			break
		end
		if isReturn and LocalPlayer:GetAttribute("CarriedFruit") == nil and not isInPvPZone(curHrp.Position) then
			break
		end

		local curPos = curHrp.Position
		local flatVec = Vector3.new(destPos.X - curPos.X, 0, destPos.Z - curPos.Z)
		local flatDist = flatVec.Magnitude
		if flatDist <= 2.8 and curPos.Y <= destPos.Y + 4.5 then
			break
		end

		local unitXZ = flatDist > 0.1 and flatVec.Unit or Vector3.new(isReturn and -1 or 1, 0, 0)
		local targetY = destPos.Y
		if Hub.Config.ReturnHeight > 0 and totalFlat > 12 then
			if flatDist > 26 then
				local climbBlend = math.clamp((totalFlat - flatDist + 10) / 20, 0, 1)
				targetY = startPos.Y + (cruiseY - startPos.Y) * climbBlend
			else
				local descendAlpha = math.clamp(flatDist / 26, 0, 1)
				targetY = destPos.Y + (cruiseY - destPos.Y) * descendAlpha
			end
		end

		local maxSpd = math.clamp(speedLimit or 65, 24, 140)
		local ramp = math.clamp((os.clock() - t0) / 0.22, 0.35, 1)
		local brake = flatDist < 12 and math.clamp(flatDist / 12, 0.42, 1) or 1
		local horzSpeed = maxSpd * ramp * brake
		if flatDist > 18 and curPos.Y < 11.2 and Hub.Config.ReturnHeight > 0 then
			horzSpeed = horzSpeed * 0.72
		end

		local vertVel = math.clamp((targetY - curPos.Y) * 5.2, -36, 48)
		lv.VectorVelocity = unitXZ * horzSpeed + Vector3.new(0, vertVel, 0)
		ao.CFrame = CFrame.lookAt(curPos, curPos + unitXZ)

		RunService.Heartbeat:Wait()
	end

	clearReturnFly()
	local _, endHrp = getCharParts()
	if endHrp then
		endHrp.AssemblyLinearVelocity = Vector3.new(endHrp.AssemblyLinearVelocity.X * 0.18, math.min(endHrp.AssemblyLinearVelocity.Y, 0), endHrp.AssemblyLinearVelocity.Z * 0.18)
	end
	if abortedRollback then
		if isReturn then
			Hub.Config.CarrySpeed = math.max(34, math.floor(Hub.Config.CarrySpeed * 0.85))
		else
			Hub.Config.GlideSpeed = math.max(38, math.floor(Hub.Config.GlideSpeed * 0.85))
		end
		task.wait(0.45)
		Hub.State.Moving = false
		return false
	end
	Hub.State.Moving = false
	return true
end

local function moveToPosition(destPos, elevatedReturn, minThreshold, facePos)
	if not Hub.Active or Hub.State.Moving then
		return false
	end
	local char, hrp, hum = getCharParts()
	if not (char and hrp and hum and hum.Health > 0) then
		return false
	end
	local tol = minThreshold or 3
	if (hrp.Position - destPos).Magnitude <= tol then
		return true
	end

	local dstZone = inferZoneFromX(destPos.X)
	if Hub.Config.RespectForceGates and dstZone > 1 and not isZoneUnlocked(dstZone) then
		return false
	end

	local carrying = LocalPlayer:GetAttribute("CarriedFruit") ~= nil or LocalPlayer:GetAttribute("CarriedGift") ~= nil
	local startInPvp = isInPvPZone(hrp.Position)
	local destInPvp = isInPvPZone(destPos)

	if Hub.Config.RespectCurtain and startInPvp ~= destInPvp then
		if not waitForCurtainOpen(11) then
			return false
		end
	end

	Hub.State.Moving = true
	streamAround(destPos)

	local mode = Hub.Config.MoveMode

	if not carrying then
		if not startInPvp and destPos.X > 95 then
			safeTravelServer("Trees")
		elseif not startInPvp and not destInPvp and (hrp.Position - destPos).Magnitude > 42 and isPosInBaseSafe(destPos) then
			safeTravelServer("Base")
		end
	elseif carrying and startInPvp and not destInPvp then
		destPos = getCurtainSafePos(hrp.Position)
	end

	char, hrp, hum = getCharParts()
	if not (char and hrp and hum) then
		Hub.State.Moving = false
		return false
	end
	if (hrp.Position - destPos).Magnitude <= tol then
		Hub.State.Moving = false
		return true
	end

	if mode == "Instant Tree + Fly Return" then
		if carrying or os.clock() < Hub.State.InstantRollbackUntil then
			Hub.State.Moving = false
			local spd = carrying and math.clamp(Hub.Config.CarrySpeed, 24, 140) or math.clamp(Hub.Config.GlideSpeed, 40, 120)
			return flyArcTo(destPos, spd, carrying)
		end
		local okInstant = instantStepTo(destPos, facePos)
		Hub.State.Moving = false
		if okInstant then
			return true
		end
		local spd = math.clamp(Hub.Config.GlideSpeed, 40, 120)
		return flyArcTo(destPos, spd, false)
	end

	if mode == "Smooth Fly" then
		Hub.State.Moving = false
		local spd = carrying and math.clamp(Hub.Config.CarrySpeed, 24, 140) or math.clamp(Hub.Config.GlideSpeed, 40, 120)
		return flyArcTo(destPos, spd, carrying)
	end

	if mode == "Instant Micro" and (hrp.Position - destPos).Magnitude <= 55 then
		hrp.AssemblyLinearVelocity = Vector3.zero
		hrp.AssemblyAngularVelocity = Vector3.zero
		hrp.CFrame = CFrame.new(destPos)
		Hub.State.Moving = false
		return true
	end

	if mode == "Pivot Curtain" then
		local groundDest = Vector3.new(destPos.X, math.max(destPos.Y, 3.2), destPos.Z)
		local maxAllowed = carrying and math.clamp(Hub.Config.CarrySpeed, 24, 180) or math.clamp(Hub.Config.GlideSpeed, 40, 220)
		local pts = buildCorridorWaypoints(hrp.Position, groundDest, false)
		local movedMarker = char:GetAttribute("MovedByServer")
		local abortedRollback = false
		for i = 1, #pts - 1 do
			if not Hub.Active or abortedRollback then
				break
			end
			local a = Vector3.new(pts[i].X, math.max(pts[i].Y, 3.2), pts[i].Z)
			local b = Vector3.new(pts[i + 1].X, math.max(pts[i + 1].Y, 3.2), pts[i + 1].Z)
			local dist = (b - a).Magnitude
			if dist > 1 then
				local dur = math.max(0.05, dist / maxAllowed)
				local t0 = os.clock()
				while Hub.Active do
					local curChar, curHrp = getCharParts()
					if not (curChar and curHrp) then
						break
					end
					if curChar:GetAttribute("MovedByServer") ~= movedMarker then
						abortedRollback = true
						break
					end
					if carrying and not isInPvPZone(curHrp.Position) and LocalPlayer:GetAttribute("CarriedFruit") == nil then
						break
					end
					local alpha = math.clamp((os.clock() - t0) / dur, 0, 1)
					local p = a:Lerp(b, alpha)
					local flatDir = Vector3.new(b.X - a.X, 0, b.Z - a.Z)
					local unitDir = flatDir.Magnitude > 0.1 and flatDir.Unit or Vector3.new(1, 0, 0)
					curHrp.AssemblyAngularVelocity = Vector3.zero
					curHrp.AssemblyLinearVelocity = unitDir * maxAllowed
					if flatDir.Magnitude > 0.2 then
						curChar:PivotTo(CFrame.lookAt(p, p + flatDir))
					else
						curChar:PivotTo(CFrame.new(p))
					end
					if alpha >= 1 then
						break
					end
					RunService.Heartbeat:Wait()
				end
			end
		end
		local _, endHrp = getCharParts()
		if endHrp then
			endHrp.AssemblyLinearVelocity = Vector3.zero
		end
		if abortedRollback then
			task.wait(0.4)
			Hub.State.Moving = false
			return false
		end
		Hub.State.Moving = false
		return true
	end

	if mode == "Physics Walk" then
		if Hub.Config.WalkSpeedEnabled then
			hum.WalkSpeed = carrying and math.clamp(Hub.Config.CarrySpeed, 20, 65) or math.clamp(Hub.Config.WalkSpeed, 20, 65)
		end
		local pts = buildCorridorWaypoints(hrp.Position, destPos, false)
		for idx = 2, #pts do
			local wp = pts[idx]
			local startWait = os.clock()
			local lastPos = hrp.Position
			local stallAt = os.clock()
			while Hub.Active and char.Parent and hrp.Parent and hum.Health > 0 do
				if (hrp.Position - wp).Magnitude <= math.max(tol, 4) then
					break
				end
				if carrying and not isInPvPZone(hrp.Position) and LocalPlayer:GetAttribute("CarriedFruit") == nil then
					break
				end
				hum:MoveTo(wp)
				if (hrp.Position - lastPos).Magnitude > 1.2 then
					lastPos = hrp.Position
					stallAt = os.clock()
				elseif os.clock() - stallAt > 0.9 then
					hum:ChangeState(Enum.HumanoidStateType.Jumping)
					stallAt = os.clock()
				end
				if os.clock() - startWait > 14 then
					break
				end
				task.wait(0.12)
			end
		end
		if Hub.Config.WalkSpeedEnabled and hum.Parent then
			hum.WalkSpeed = math.clamp(Hub.Config.WalkSpeed, 16, 65)
		end
		Hub.State.Moving = false
		return (hrp.Position - destPos).Magnitude <= math.max(tol + 4, 8)
	end

	local maxAllowed = carrying and math.clamp(Hub.Config.CarrySpeed, 24, 180) or math.clamp(Hub.Config.GlideSpeed, 40, 220)
	local pts = buildCorridorWaypoints(hrp.Position, destPos, elevatedReturn == true and Hub.Config.ReturnHeight > 0)
	local movedMarker = char:GetAttribute("MovedByServer")
	local abortedRollback = false
	setCharNoclip(char, true)

	for i = 1, #pts - 1 do
		if not Hub.Active or abortedRollback then
			break
		end
		local a = pts[i]
		local b = pts[i + 1]
		local dist = (b - a).Magnitude
		if dist > 1 then
			local dur = math.max(0.06, dist / maxAllowed)
			local t0 = os.clock()
			while Hub.Active do
				local _, curHrp = getCharParts()
				if not curHrp then
					break
				end
				if LocalPlayer.Character and LocalPlayer.Character:GetAttribute("MovedByServer") ~= movedMarker then
					abortedRollback = true
					break
				end
				local alpha = math.clamp((os.clock() - t0) / dur, 0, 1)
				curHrp.AssemblyLinearVelocity = Vector3.zero
				curHrp.AssemblyAngularVelocity = Vector3.zero
				local p = a:Lerp(b, alpha)
				local dir = b - a
				local flatDir = Vector3.new(dir.X, 0, dir.Z)
				if flatDir.Magnitude > 0.2 then
					curHrp.CFrame = CFrame.lookAt(p, p + flatDir)
				else
					curHrp.CFrame = CFrame.new(p)
				end
				if alpha >= 1 then
					break
				end
				RunService.Heartbeat:Wait()
			end
		end
	end

	if not Hub.Config.NoclipEnabled then
		setCharNoclip(LocalPlayer.Character, false)
	end
	if abortedRollback then
		task.wait(0.45)
		Hub.State.Moving = false
		return false
	end
	Hub.State.Moving = false
	return true
end

local function matchesFilter(fruitName, mutation, giantVal)
	local fCfg = Hub.Config
	if fCfg.TargetFruit ~= "Any" and fruitName ~= fCfg.TargetFruit then
		return false
	end
	if fCfg.TargetMutation ~= "Any" and (mutation or "Normal") ~= fCfg.TargetMutation then
		return false
	end
	if fCfg.GiantOnly and (tonumber(giantVal) or 0) <= 0 then
		return false
	end
	return true
end

local function getZoneScopeList()
	local zNum = parseZoneNumber(Hub.Config.TargetZone)
	if zNum then
		return { zNum }
	end
	local list = {}
	for i = getBestUnlockedZone(), 1, -1 do
		table.insert(list, i)
	end
	return list
end

local function getTreeStandPos(tree, hrpPos)
	local tPos = tree:GetPivot().Position
	local trunkRad = tonumber(tree:GetAttribute("TrunkRadius")) or 2.4
	local standDist = trunkRad + 4.4
	local floorY = math.max(tPos.Y, 0) + 3.2
	local char = LocalPlayer.Character
	local ov = OverlapParams.new()
	ov.FilterType = Enum.RaycastFilterType.Exclude
	local excl = {}
	if char then table.insert(excl, char) end
	local gf = workspace:FindFirstChild("GroundFruits")
	if gf then table.insert(excl, gf) end
	ov.FilterDescendantsInstances = excl

	local flatDelta = Vector3.new(hrpPos.X - tPos.X, 0, hrpPos.Z - tPos.Z)
	local baseAngle = flatDelta.Magnitude > 0.2 and math.atan2(flatDelta.Z, flatDelta.X) or (math.pi * 0.5)
	for step = 0, 7 do
		local ang = baseAngle + step * (math.pi * 0.25)
		local cand = Vector3.new(tPos.X + math.cos(ang) * standDist, floorY, tPos.Z + math.sin(ang) * standDist)
		if #workspace:GetPartBoundsInBox(CFrame.new(cand), Vector3.new(3.0, 4.8, 3.0), ov) == 0 then
			return cand
		end
	end
	return Vector3.new(tPos.X + math.cos(baseAngle) * standDist, floorY, tPos.Z + math.sin(baseAngle) * standDist)
end

local function findBestTreeOrSpot()
	local tz = workspace:FindFirstChild("Lobby") and workspace.Lobby:FindFirstChild("TreeZones")
	if not tz then
		return nil, nil
	end
	local _, hrp = getCharParts()
	local myPos = hrp and hrp.Position or Vector3.zero
	local preferValue = Hub.Config.TreePriority == "Highest Value"

	for _, z in ipairs(getZoneScopeList()) do
		local zFolder = tz:FindFirstChild("Zone" .. tostring(z))
		if not zFolder then
			streamAround(Vector3.new(ZONE_X[z] or 128, 3, 0))
			zFolder = tz:FindFirstChild("Zone" .. tostring(z))
		end
		if zFolder then
			local trees = zFolder:FindFirstChild("Trees")
			if trees and #trees:GetChildren() == 0 then
				streamAround(Vector3.new(ZONE_X[z] or 128, 3, 0))
			end
			local bestTree, bestMetric = nil, (preferValue and -math.huge or math.huge)
			if trees then
				for _, t in ipairs(trees:GetChildren()) do
					if t:IsA("Model") and t:GetAttribute("State") == "Standing" and t:GetAttribute("RescueHidden") ~= true then
						local onlyFor = t:GetAttribute("OnlyFor")
						if onlyFor == nil or onlyFor == LocalPlayer.UserId then
							local fName = t:GetAttribute("Fruit")
							local mut = t:GetAttribute("Mutation")
							local gVal = tonumber(t:GetAttribute("Giant")) or 0
							if matchesFilter(fName, mut, gVal) then
								local d = (t:GetPivot().Position - myPos).Magnitude
								if preferValue then
									local score = (gVal > 0 and 1e6 or 0) + ((mut and mut ~= "Normal") and 5e5 or 0) - d
									if score > bestMetric then
										bestMetric = score
										bestTree = t
									end
								elseif d < bestMetric then
									bestMetric = d
									bestTree = t
								end
							end
						end
					end
				end
			end
			if bestTree then
				return bestTree, bestTree:GetPivot().Position
			end
			if Hub.Config.UseRespawnSpots then
				local spots = zFolder:FindFirstChild("TreeSpots")
				if spots then
					local bestSpot, spotDist = nil, math.huge
					for _, s in ipairs(spots:GetChildren()) do
						local p = s:IsA("BasePart") and s.Position or (s:IsA("Model") and s:GetPivot().Position)
						if p then
							local d = (p - myPos).Magnitude
							if d < spotDist then
								spotDist = d
								bestSpot = p
							end
						end
					end
					if bestSpot then
						return nil, bestSpot
					end
				end
				return nil, Vector3.new(ZONE_X[z] or 128, 3.5, 0)
			end
		end
	end
	return nil, nil
end

local function findBestGroundFruit()
	local gf = workspace:FindFirstChild("GroundFruits")
	if not gf then
		return nil
	end
	local now = os.clock()
	local _, hrp = getCharParts()
	local myPos = hrp and hrp.Position or Vector3.zero
	local zScope = parseZoneNumber(Hub.Config.TargetZone)
	local best, bestScore = nil, -math.huge
	for _, f in ipairs(gf:GetChildren()) do
		if f:IsA("Model") and (Hub.State.SkipFruitUntil[f] or 0) <= now then
			local onlyFor = f:GetAttribute("OnlyFor")
			if onlyFor == nil or onlyFor == LocalPlayer.UserId then
				local pr = f:FindFirstChildWhichIsA("ProximityPrompt", true)
				if pr and pr.Enabled then
					local par = pr.Parent
					local fPos = (par and par:IsA("Attachment") and par.WorldPosition) or (par and par:IsA("BasePart") and par.Position) or f:GetPivot().Position
					local fZone = inferZoneFromX(fPos.X)
					local zoneOk = (not zScope or fZone == zScope) and (not Hub.Config.RespectForceGates or isZoneUnlocked(fZone))
					if zoneOk then
						local fName = f:GetAttribute("Fruit") or f.Name
						local mut = f:GetAttribute("Mutation") or "Normal"
						local gVal = tonumber(f:GetAttribute("Giant")) or 0
						if matchesFilter(fName, mut, gVal) then
							local xp = tonumber(f:GetAttribute("XP")) or 1
							local dist = (fPos - myPos).Magnitude
							local score
							if Hub.Config.FruitPriority == "Nearest" then
								score = -dist
							else
								local bonus = (gVal > 0 and 1e12 or 0) + ((mut ~= "Normal") and 5e11 or 0)
								score = xp + bonus - dist * 2
							end
							if score > bestScore then
								bestScore = score
								best = f
							end
						end
					end
				end
			end
		end
	end
	return best
end

local function findTargetIncubator(forFeed)
	local plot = getMyPlot()
	if not plot then
		return nil, nil
	end
	local incs = plot:FindFirstChild("Incubators")
	if not incs then
		return nil, nil
	end
	local choice = Hub.Config.TargetIncubator
	local slots = {}
	if choice == "All" then
		slots = { 1, 2, 3, 4 }
	else
		local s = tonumber(choice)
		if s then
			slots = { s }
		end
	end
	local fallbackInc, fallbackEp = nil, nil
	for _, s in ipairs(slots) do
		local inc = incs:FindFirstChild("Incubator" .. tostring(s))
		if inc and inc:GetAttribute("Locked") ~= true and inc:GetAttribute("EggInside") == true then
			local ep = inc:FindFirstChild("EggPrompt", true)
			if ep and ep:IsA("ProximityPrompt") then
				if forFeed then
					if inc:GetAttribute("Ready") ~= true then
						return inc, ep
					elseif not fallbackInc then
						fallbackInc = inc
						fallbackEp = ep
					end
				elseif ep.Enabled and (inc:GetAttribute("Ready") == true or ep.ActionText:find("Hatch")) then
					return inc, ep
				end
			end
		end
	end
	if forFeed and fallbackInc then
		return fallbackInc, fallbackEp
	end
	return nil, nil
end

local function getPromptPosition(prompt)
	local par = prompt and prompt.Parent
	if not par then
		return nil
	end
	if par:IsA("Attachment") then
		return par.WorldPosition
	elseif par:IsA("BasePart") then
		return par.Position
	elseif par:IsA("Model") then
		return par:GetPivot().Position
	end
	return nil
end

local function bankCarriedFruitToSafeZone()
	if LocalPlayer:GetAttribute("CarriedFruit") == nil and LocalPlayer:GetAttribute("CarriedGift") == nil then
		return true
	end
	local _, hrp = getCharParts()
	if not hrp then
		return false
	end
	local safeTarget = getCurtainSafePos(hrp.Position)
	if Hub.Config.SmoothFlyReturn and isInPvPZone(hrp.Position) and Hub.Config.MoveMode ~= "Pivot Curtain" then
		flyArcTo(safeTarget, math.clamp(Hub.Config.CarrySpeed, 24, 140), true)
	else
		moveToPosition(safeTarget, Hub.Config.ReturnHeight > 0, 2.0)
	end
	local t0 = os.clock()
	while os.clock() - t0 < 1.0 do
		if LocalPlayer:GetAttribute("CarriedFruit") == nil and LocalPlayer:GetAttribute("CarriedGift") == nil then
			break
		end
		task.wait(0.05)
	end
	return LocalPlayer:GetAttribute("CarriedFruit") == nil and LocalPlayer:GetAttribute("CarriedGift") == nil
end

local function feedHeldOrCarriedFruit()
	local plot = getMyPlot()
	if not plot then
		return false
	end
	if LocalPlayer:GetAttribute("CarriedFruit") ~= nil then
		if not bankCarriedFruitToSafeZone() then
			return false
		end
	end
	local tool = getCarriedFruitTool(false)
	if not tool then
		return false
	end
	local inc, ep = findTargetIncubator(true)
	if not (inc and ep) then
		return false
	end
	local epPos = getPromptPosition(ep)
	if not epPos then
		return false
	end

	local _, hrp = getCharParts()
	local flatD = hrp and (Vector3.new(hrp.Position.X, 0, hrp.Position.Z) - Vector3.new(epPos.X, 0, epPos.Z)).Magnitude or 999
	if flatD > 8.5 then
		local standDir = hrp and Vector3.new(hrp.Position.X - epPos.X, 0, hrp.Position.Z - epPos.Z) or Vector3.new(0, 0, 1)
		local unitDir = standDir.Magnitude > 0.2 and standDir.Unit or Vector3.new(0, 0, 1)
		moveToPosition(Vector3.new(epPos.X, 3.2, epPos.Z) + unitDir * 4.5, false, 2.0)
	end

	tool = getCarriedFruitTool(false)
	local char, _, hum = getCharParts()
	if not (tool and char and hum and hum.Health > 0) then
		return false
	end
	if tool.Parent ~= char then
		pcall(function() hum:EquipTool(tool) end)
	end

	local waitReadyT = os.clock()
	while Hub.Active and Hub.Config.AutoReturnFeed and os.clock() - waitReadyT < 1.85 do
		if tool.Parent == nil then
			return true
		end
		if tool.Parent ~= char and hum.Parent then
			pcall(function() hum:EquipTool(tool) end)
		end
		if ep.Parent and ep.Enabled and ep.ActionText:find("Feed") then
			break
		end
		task.wait(0.05)
	end

	if ep.Parent and ep.Enabled and ep.ActionText:find("Feed") then
		triggerPrompt(ep, false)
		local consumeT = os.clock()
		while os.clock() - consumeT < 0.45 do
			if tool.Parent == nil then
				return true
			end
			task.wait(0.04)
		end
		if tool.Parent ~= nil and ep.Parent and ep.Enabled then
			pcall(function()
				ep:InputHoldBegin()
				task.wait(0.08)
				ep:InputHoldEnd()
			end)
			local t2 = os.clock()
			while os.clock() - t2 < 0.45 do
				if tool.Parent == nil then
					return true
				end
				task.wait(0.04)
			end
		end
	end
	if Hub.Config.AutoChop and getCarriedFruitTool(false) == nil then
		equipToolByTagOrName("EggGameAxe", "Axe")
	end
	return tool.Parent == nil
end

local function setFlyState(enabled)
	local char, hrp, hum = getCharParts()
	if Hub.State.FlyMover then
		pcall(function() Hub.State.FlyMover:Destroy() end)
		Hub.State.FlyMover = nil
	end
	if Hub.State.FlyAtt then
		pcall(function() Hub.State.FlyAtt:Destroy() end)
		Hub.State.FlyAtt = nil
	end
	if not enabled then
		if hum and hum.Parent then
			hum.PlatformStand = false
			pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end)
		end
		return
	end
	if not (char and hrp and hum) then
		return
	end
	local att = Instance.new("Attachment")
	att.Name = "VeronFlyAtt"
	att.Parent = hrp
	local lv = Instance.new("LinearVelocity")
	lv.Name = "VeronFlyLV"
	lv.Attachment0 = att
	lv.RelativeTo = Enum.ActuatorRelativeTo.World
	lv.MaxForce = math.huge
	lv.VectorVelocity = Vector3.zero
	lv.Parent = hrp
	Hub.State.FlyAtt = att
	Hub.State.FlyMover = lv
end

local function clearEsp()
	for _, c in ipairs(EspFolder:GetChildren()) do
		c:Destroy()
	end
end

local function refreshStealEsp()
	clearEsp()
	if not Hub.Config.EggStealEsp then
		return
	end
	local plots = workspace:FindFirstChild("Plots")
	if not plots then
		return
	end
	for _, plot in ipairs(plots:GetChildren()) do
		if plot:GetAttribute("OwnerUserId") ~= LocalPlayer.UserId then
			local incs = plot:FindFirstChild("Incubators")
			if incs then
				for _, inc in ipairs(incs:GetChildren()) do
					if inc:GetAttribute("EggInside") == true then
						local sp = inc:FindFirstChild("StealPrompt", true)
						if sp and sp:IsA("ProximityPrompt") and sp.Enabled then
							local hl = Instance.new("Highlight")
							hl.Adornee = inc
							hl.FillColor = Color3.fromRGB(225, 29, 72)
							hl.OutlineColor = Color3.fromRGB(255, 200, 210)
							hl.FillTransparency = 0.55
							hl.Parent = EspFolder

							local bb = Instance.new("BillboardGui")
							bb.Adornee = inc
							bb.Size = UDim2.fromOffset(150, 44)
							bb.StudsOffset = Vector3.new(0, 6, 0)
							bb.AlwaysOnTop = true
							bb.Parent = EspFolder

							local lbl = Instance.new("TextLabel")
							lbl.Size = UDim2.fromScale(1, 1)
							lbl.BackgroundColor3 = Color3.fromRGB(15, 9, 13)
							lbl.BackgroundTransparency = 0.25
							lbl.TextColor3 = Color3.fromRGB(255, 235, 240)
							lbl.Font = Enum.Font.GothamBold
							lbl.TextSize = 11
							lbl.Text = string.format("%s [%s]", tostring(inc:GetAttribute("EggTier") or "Egg"), tostring(inc:GetAttribute("EggMutation") or "Normal"))
							lbl.Parent = bb
							Instance.new("UICorner", lbl).CornerRadius = UDim.new(0, 6)
						end
					end
				end
			end
		end
	end
end

local function isPetProtected(tool)
	local tier = tool:GetAttribute("PetTier") or "Common"
	local mut = tool:GetAttribute("PetMutation") or "Normal"
	local giant = tonumber(tool:GetAttribute("PetGiant")) or 0
	if Hub.Config.ProtectGiantPets and giant > 0 then
		return true
	end
	if Hub.Config.ProtectMutatedPets and mut ~= "" and mut ~= "Normal" then
		return true
	end
	if Hub.Config.ProtectSecretPlus then
		if tier == "Secret" or tier == "Supreme" or tier == "Celestial" or tier == "Cosmic" then
			return true
		end
	end
	return false
end

local function buildHomeTab()
	local tab = Window:CreateTab({ name = "Home", icon = "lucide:flame" })
	UI.Tabs.Home = tab
	tab:CreateSection("VeronHub • Live Status")
	UI.Labels.Status = tab:CreateText({
		name = "Account & Plot Status",
		text = "Memuat status pemain...",
	})
	tab:CreateDivider()
	tab:CreateSection("Red & Black Theme")
	tab:CreateDropdown({
		name = "Theme Variant",
		options = { "Crimson Obsidian", "Blood Velvet", "Neon Scarlet" },
		value = "Crimson Obsidian",
		callback = function(opt)
			local picked = type(opt) == "table" and opt[1] or opt
			local chosen = Themes[picked]
			if chosen and type(Window.ChangeTheme) == "function" then
				elevateThread()
				pcall(function() Window:ChangeTheme(chosen) end)
				fixWindowBranding()
			end
		end,
	})
end

local function buildFarmTab()
	local tab = Window:CreateTab({ name = "Farm & Trees", icon = "lucide:trees" })
	UI.Tabs.Farm = tab
	tab:CreateSection("Live Auto Chop / Collect Status")
	UI.Labels.FarmStatus = tab:CreateText({
		name = "Farm Cycle Status",
		text = "Idle • Fruits Secured: 0",
	})
	tab:CreateDivider()
	tab:CreateSection("Target Filters")
	tab:CreateDropdown({
		name = "Target Zone",
		options = ZONE_DROPDOWN,
		value = "Best Unlocked",
		callback = function(v)
			Hub.Config.TargetZone = type(v) == "table" and v[1] or v
		end,
	})
	tab:CreateDropdown({
		name = "Target Fruit",
		options = FRUIT_LIST,
		value = "Any",
		callback = function(v)
			Hub.Config.TargetFruit = type(v) == "table" and v[1] or v
		end,
	})
	tab:CreateDropdown({
		name = "Target Mutation",
		options = MUTATIONS,
		value = "Any",
		callback = function(v)
			Hub.Config.TargetMutation = type(v) == "table" and v[1] or v
		end,
	})
	tab:CreateDropdown({
		name = "Tree Priority",
		options = { "Nearest", "Highest Value" },
		value = "Nearest",
		callback = function(v)
			Hub.Config.TreePriority = type(v) == "table" and v[1] or v
		end,
	})
	tab:CreateDropdown({
		name = "Fruit Priority",
		options = { "Highest XP", "Nearest" },
		value = "Highest XP",
		callback = function(v)
			Hub.Config.FruitPriority = type(v) == "table" and v[1] or v
		end,
	})
	tab:CreateToggle({
		name = "Giant Trees / Fruits Only",
		description = "Hanya target pohon atau buah berukuran Giant",
		value = false,
		callback = function(v) Hub.Config.GiantOnly = v end,
	})
	tab:CreateToggle({
		name = "Wait in SafeZone When No Trees",
		description = "Kembali & tunggu aman di SafeZone sampai pohon berikutnya muncul (seperti video)",
		value = true,
		callback = function(v) Hub.Config.WaitSafeOnEmpty = v end,
	})
	tab:CreateToggle({
		name = "Wait at Respawn Coords (TreeSpots)",
		description = "Jika SafeZone Wait mati, berdiri di titik respawn pohon terdekat",
		value = false,
		callback = function(v) Hub.Config.UseRespawnSpots = v end,
	})

	tab:CreateDivider()
	tab:CreateSection("Automation")
	UI.Toggles.AutoChop = tab:CreateToggle({
		name = "Auto Chop Trees",
		description = "Otomatis equip Axe, glide ke pohon/respawn spot, dan tebang",
		value = false,
		callback = function(v) Hub.Config.AutoChop = v end,
	})
	UI.Toggles.AutoCollectFruits = tab:CreateToggle({
		name = "Auto Collect Ground Fruits",
		description = "Ambil buah yang jatuh sesuai filter",
		value = false,
		callback = function(v) Hub.Config.AutoCollectFruits = v end,
	})
	UI.Toggles.AutoReturnFeed = tab:CreateToggle({
		name = "Auto Return & Feed Incubator",
		description = "Pulang aman (Elevated Glide) saat bawa buah lalu feed ke Incubator",
		value = false,
		callback = function(v) Hub.Config.AutoReturnFeed = v end,
	})
	tab:CreateToggle({
		name = "Auto Bank Fruit (Safe Zone)",
		description = "Amankan buah ke Backpack lewat Safe Zone agar Auto Farm terus jalan",
		value = true,
		callback = function(v) Hub.Config.AutoBankSafe = v end,
	})
	UI.Toggles.SmoothFlyReturn = tab:CreateToggle({
		name = "Smooth Fly Return to SafeZone",
		description = "Terbang mulus di atas pohon (LinearVelocity + Arc) saat bawa buah ke SafeZone",
		value = true,
		callback = function(v) Hub.Config.SmoothFlyReturn = v end,
	})
	UI.Toggles.AutoTrain = tab:CreateToggle({
		name = "Auto Train Strength",
		description = "Berdiri di TrainingPad base dan latih Force otomatis",
		value = false,
		callback = function(v) Hub.Config.AutoTrain = v end,
	})
end

local function buildBaseTab()
	local tab = Window:CreateTab({ name = "Base & Pets", icon = "lucide:egg" })
	UI.Tabs.Base = tab
	tab:CreateSection("Incubators & Eggs")
	tab:CreateDropdown({
		name = "Target Incubator",
		options = { "All", "1", "2", "3", "4" },
		value = "All",
		callback = function(v) Hub.Config.TargetIncubator = type(v) == "table" and v[1] or v end,
	})
	UI.Toggles.AutoTakeHatch = tab:CreateToggle({
		name = "Auto Take & Hatch Ready Eggs",
		description = "Ambil egg penuh dari Incubator dan tetaskan egg yang siap",
		value = false,
		callback = function(v) Hub.Config.AutoTakeHatchEggs = v end,
	})
	UI.Toggles.AutoMoonEgg = tab:CreateToggle({
		name = "Auto Open Moon Egg",
		description = "Buka Moon Egg di base otomatis saat cooldown selesai",
		value = false,
		callback = function(v) Hub.Config.AutoMoonEgg = v end,
	})
	UI.Toggles.AutoGarden = tab:CreateToggle({
		name = "Auto Mutation Garden",
		description = "Trigger GardenPrompt di base saat aktif",
		value = false,
		callback = function(v) Hub.Config.AutoGarden = v end,
	})

	tab:CreateDivider()
	tab:CreateSection("Upgrades & Pet Management")
	UI.Toggles.AutoEquipBest = tab:CreateToggle({
		name = "Auto Equip Best Pets",
		description = "Otomatis pasang pet terbaik ke Pen setiap 5 detik",
		value = false,
		callback = function(v) Hub.Config.AutoEquipBest = v end,
	})
	UI.Toggles.AutoUpgradeAll = tab:CreateToggle({
		name = "Auto Upgrade Base (Training / Pen / Inc)",
		description = "Upgrade Training, Pen, dan Incubator jika Cash mencukupi",
		value = false,
		callback = function(v) Hub.Config.AutoUpgradeAll = v end,
	})
	tab:CreateToggle({
		name = "Protect Secret / Supreme / Celestial / Cosmic",
		description = "Jangan jual pet tier tinggi saat Auto Sell aktif",
		value = true,
		callback = function(v) Hub.Config.ProtectSecretPlus = v end,
	})
	tab:CreateToggle({
		name = "Protect Giant Pets",
		description = "Jangan jual pet berukuran Giant",
		value = true,
		callback = function(v) Hub.Config.ProtectGiantPets = v end,
	})
	tab:CreateToggle({
		name = "Protect Mutated Pets",
		description = "Jangan jual pet yang memiliki mutasi",
		value = true,
		callback = function(v) Hub.Config.ProtectMutatedPets = v end,
	})
	UI.Toggles.AutoSellPets = tab:CreateToggle({
		name = "Auto Sell Unprotected Pets",
		description = "Jual pet di Backpack yang tidak termasuk daftar proteksi",
		value = false,
		callback = function(v) Hub.Config.AutoSellPets = v end,
	})
end

local function buildMovementTab()
	local tab = Window:CreateTab({ name = "Movement & TP", icon = "lucide:navigation" })
	UI.Tabs.Movement = tab
	tab:CreateSection("Anti-Cheat Safe Transport")
	tab:CreateDropdown({
		name = "Movement Mode",
		options = { "Instant Tree + Fly Return", "Smooth Fly", "Physics Walk", "Pivot Curtain", "Safe Glide", "Instant Micro" },
		value = "Instant Tree + Fly Return",
		callback = function(v) Hub.Config.MoveMode = type(v) == "table" and v[1] or v end,
	})
	tab:CreateSlider({
		name = "Smooth Fly / Glide Speed",
		range = { 40, 220 },
		increment = 5,
		value = 72,
		suffix = " st/s",
		callback = function(v) Hub.Config.GlideSpeed = v end,
	})
	tab:CreateSlider({
		name = "Carry Fruit Return Speed",
		range = { 24, 140 },
		increment = 2,
		value = 65,
		suffix = " st/s",
		callback = function(v) Hub.Config.CarrySpeed = v end,
	})
	tab:CreateSlider({
		name = "Elevated Return Height",
		range = { 0, 26 },
		increment = 1,
		value = 20,
		suffix = " st",
		callback = function(v) Hub.Config.ReturnHeight = v end,
	})
	tab:CreateToggle({
		name = "Respect Forest Curtain",
		description = "Tunggu tirai ForestCurtain terbuka otomatis (anti-kick)",
		value = true,
		callback = function(v) Hub.Config.RespectCurtain = v end,
	})
	tab:CreateToggle({
		name = "Respect ForceGate Lock",
		description = "Batasi auto farm hanya di zona sesuai Force (anti-kick)",
		value = true,
		callback = function(v) Hub.Config.RespectForceGates = v end,
	})
	UI.Toggles.BypassGates = tab:CreateToggle({
		name = "Bypass Client ForceGates",
		description = "Nonaktifkan tabrakan gerbang ForceGate secara lokal",
		value = false,
		callback = function(v)
			Hub.Config.BypassForceGates = v
			if not v then
				for part, orig in pairs(Hub.State.OriginalGateCollide) do
					if part and part.Parent then
						part.CanCollide = orig
					end
				end
				table.clear(Hub.State.OriginalGateCollide)
			end
		end,
	})

	tab:CreateDivider()
	tab:CreateSection("Zone & Landmark Teleports")
	local zOnly = {}
	for i = 1, 29 do
		table.insert(zOnly, ZONE_NAMES[i])
	end
	tab:CreateDropdown({
		name = "Select Zone (1-29)",
		options = zOnly,
		value = ZONE_NAMES[1],
		callback = function(v) Hub.Config.SelectedTpZone = type(v) == "table" and v[1] or v end,
	})
	tab:CreateButton({
		name = "Teleport to Zone (Respawn Spot)",
		info = "Stream zona lalu transport aman ke titik TreeSpots zona pilihan",
		callback = function()
			local z = parseZoneNumber(Hub.Config.SelectedTpZone) or 1
			if Hub.Config.RespectForceGates and not isZoneUnlocked(z) then
				Window:Notify({ title = "VeronHub", content = "Force belum cukup untuk Zone " .. tostring(z) .. ". Matikan Respect ForceGate jika memaksa.", duration = 3 })
				return
			end
			task.spawn(function()
				local tz = workspace:FindFirstChild("Lobby") and workspace.Lobby:FindFirstChild("TreeZones")
				local dest = Vector3.new(ZONE_X[z] or 128, 3.5, 0)
				streamAround(dest)
				task.wait(0.25)
				local zf = tz and tz:FindFirstChild("Zone" .. tostring(z))
				local spots = zf and zf:FindFirstChild("TreeSpots")
				if spots then
					local first = spots:GetChildren()[1]
					if first then
						local p = first:IsA("BasePart") and first.Position or (first:IsA("Model") and first:GetPivot().Position)
						if p then dest = p + Vector3.new(0, 3.5, 0) end
					end
				end
				moveToPosition(dest, false)
			end)
		end,
	})
	tab:CreateDropdown({
		name = "Select Landmark",
		options = LANDMARK_NAMES,
		value = "My Base",
		callback = function(v) Hub.Config.SelectedLandmark = type(v) == "table" and v[1] or v end,
	})
	tab:CreateButton({
		name = "Teleport to Landmark",
		info = "Menuju lokasi toko, altar, event, atau base sendiri",
		callback = function()
			local fn = LANDMARKS[Hub.Config.SelectedLandmark]
			if fn then
				local pos = fn({ getMyPlot = getMyPlot })
				task.spawn(moveToPosition, pos, false)
			end
		end,
	})

	tab:CreateDivider()
	tab:CreateSection("Character Modifiers")
	UI.Toggles.WalkSpeed = tab:CreateToggle({
		name = "Custom WalkSpeed",
		description = "Terapkan kecepatan jalan kustom secara live",
		value = false,
		callback = function(v)
			Hub.Config.WalkSpeedEnabled = v
			local _, _, hum = getCharParts()
			if hum and not v and Hub.State.OriginalWalkSpeed then
				hum.WalkSpeed = Hub.State.OriginalWalkSpeed
			end
		end,
	})
	tab:CreateSlider({
		name = "WalkSpeed Value",
		range = { 16, 65 },
		increment = 1,
		value = 25,
		suffix = " ws",
		callback = function(v) Hub.Config.WalkSpeed = v end,
	})
	UI.Toggles.Fly = tab:CreateToggle({
		name = "Free Fly (LinearVelocity)",
		description = "Terbang bebas dengan WASD + Space/LeftControl",
		value = false,
		callback = function(v)
			Hub.Config.FlyEnabled = v
			setFlyState(v)
		end,
	})
	tab:CreateSlider({
		name = "Fly Speed",
		range = { 20, 120 },
		increment = 5,
		value = 80,
		suffix = " st/s",
		callback = function(v) Hub.Config.FlySpeed = v end,
	})
	UI.Toggles.Noclip = tab:CreateToggle({
		name = "Noclip",
		description = "Tembus dinding dan pepohonan",
		value = false,
		callback = function(v)
			Hub.Config.NoclipEnabled = v
			if not v then
				setCharNoclip(LocalPlayer.Character, false)
			end
		end,
	})
	UI.Toggles.InfJump = tab:CreateToggle({
		name = "Infinite Jump",
		description = "Lompat berulang kali di udara",
		value = false,
		callback = function(v) Hub.Config.InfJumpEnabled = v end,
	})
end

local function buildCombatTab()
	local tab = Window:CreateTab({ name = "Combat & Steal", icon = "lucide:swords" })
	UI.Tabs.Combat = tab
	tab:CreateSection("Bat PvP & Base Defense")
	tab:CreateDropdown({
		name = "Bat Target Filter",
		options = { "Fruit Carriers", "All Players", "Near My Plot" },
		value = "Fruit Carriers",
		callback = function(v) Hub.Config.BatTargetMode = type(v) == "table" and v[1] or v end,
	})
	tab:CreateSlider({
		name = "Bat Aura Range",
		range = { 6, 13 },
		increment = 1,
		value = 11,
		suffix = " st",
		callback = function(v) Hub.Config.BatRange = v end,
	})
	UI.Toggles.AutoBat = tab:CreateToggle({
		name = "Auto Bat Aura",
		description = "Otomatis equip Bat dan pukul target sesuai filter",
		value = false,
		callback = function(v) Hub.Config.AutoBatAura = v end,
	})
	UI.Toggles.AntiKnockback = tab:CreateToggle({
		name = "Anti-Knockback",
		description = "Reset paksa velocity & PlatformStand saat terpukul Bat",
		value = false,
		callback = function(v) Hub.Config.AntiKnockback = v end,
	})

	tab:CreateDivider()
	tab:CreateSection("Egg Steal Utilities")
	UI.Toggles.EggEsp = tab:CreateToggle({
		name = "Egg Steal ESP",
		description = "Tampilkan highlight & info egg yang bisa dicuri di plot lain",
		value = false,
		callback = function(v)
			Hub.Config.EggStealEsp = v
			refreshStealEsp()
		end,
	})
	tab:CreateButton({
		name = "Teleport to Nearest Stealable Egg",
		info = "Menuju StealPrompt aktif di plot pemain lain",
		callback = function()
			local plots = workspace:FindFirstChild("Plots")
			local _, hrp = getCharParts()
			if not (plots and hrp) then return end
			local bestPos, bestDist = nil, math.huge
			for _, p in ipairs(plots:GetChildren()) do
				if p:GetAttribute("OwnerUserId") ~= LocalPlayer.UserId then
					local incs = p:FindFirstChild("Incubators")
					if incs then
						for _, inc in ipairs(incs:GetChildren()) do
							local sp = inc:FindFirstChild("StealPrompt", true)
							if sp and sp:IsA("ProximityPrompt") and sp.Enabled then
								local pos = getPromptPosition(sp)
								if pos and (pos - hrp.Position).Magnitude < bestDist then
									bestDist = (pos - hrp.Position).Magnitude
									bestPos = pos
								end
							end
						end
					end
				end
			end
			if bestPos then
				task.spawn(moveToPosition, bestPos + Vector3.new(0, 3, 3), false)
			end
		end,
	})
end

local function fmtClock(sec)
	local s = math.max(0, math.floor(tonumber(sec) or 0))
	local h = math.floor(s / 3600)
	local m = math.floor((s % 3600) / 60)
	local r = s % 60
	if h > 0 then
		return string.format("%dh %02dm %02ds", h, m, r)
	end
	return string.format("%02d:%02d", m, r)
end

local function buildEventStatusText()
	local now = workspace:GetServerTimeNow()
	local hol = ReplicatedStorage:FindFirstChild("Holiday")
	local hNow = now + (hol and tonumber(hol:GetAttribute("Offset")) or 0)
	local scText = "Tidak tersedia"
	if hol then
		local open = hol:GetAttribute("Open") == true
		local kind = tostring(hol:GetAttribute("Kind") or "")
		local toT = tonumber(hol:GetAttribute("To")) or 0
		local nextT = tonumber(hol:GetAttribute("Next")) or 0
		local nextK = tostring(hol:GetAttribute("NextKind") or "")
		if open and toT > hNow then
			scText = string.format("LIVE (%s) • Sisa %s", kind ~= "" and kind or "Event", fmtClock(toT - hNow))
		elseif nextT > hNow then
			scText = string.format("Muncul %s (%s)", fmtClock(nextT - hNow), nextK ~= "" and nextK or "Next")
		else
			scText = "Berakhir / Menunggu siklus"
		end
	end

	local gt = ReplicatedStorage:FindFirstChild("GiantTree")
	local gtText = "Menunggu jadwal / Admin"
	if workspace:FindFirstChild("GiantTree") ~= nil or (gt and gt:GetAttribute("Id") ~= nil and gt:GetAttribute("FallAt") == nil) then
		local chops = (gt and tonumber(gt:GetAttribute("TreeChops"))) or 0
		local req = (ShGiantTree.World and tonumber(ShGiantTree.World.Chops)) or 500
		gtText = string.format("LIVE! (%d/%d Chops)", chops, req)
	elseif gt then
		local startAt = tonumber(gt:GetAttribute("StartAt")) or tonumber(gt:GetAttribute("SpawnAt")) or 0
		if startAt > now then
			gtText = "Muncul " .. fmtClock(startAt - now)
		end
	end

	local ge = ReplicatedStorage:FindFirstChild("GiantEgg")
	local geText = "Idle"
	if ge then
		local phase = tostring(ge:GetAttribute("Phase") or "Off")
		local cnt = tonumber(ge:GetAttribute("Count")) or 0
		local tgt = tonumber(ge:GetAttribute("Target")) or 0
		local fEnd = tonumber(ge:GetAttribute("FightEnds")) or 0
		local bEnd = tonumber(ge:GetAttribute("BoostEnds")) or 0
		if phase == "Titan" and fEnd > now then
			geText = string.format("BOSS TITAN LIVE! Sisa %s", fmtClock(fEnd - now))
		elseif phase ~= "Off" and phase ~= "" then
			geText = string.format("Aktif: %s (%s/%s)", phase, fmtNum(cnt), fmtNum(tgt))
		else
			geText = string.format("Idle (%s/%s Meteor)", fmtNum(cnt), fmtNum(tgt))
		end
		if bEnd > now then
			geText = geText .. " • Boost " .. fmtClock(bEnd - now)
		end
	end

	local nextSpin = (math.floor(hNow / 3600) + 1) * 3600 - hNow
	local spins = tonumber(LocalPlayer:GetAttribute("HolidaySpins")) or 0
	local keys = tonumber(LocalPlayer:GetAttribute("HolidayKeys")) or 0
	local gobReady = tonumber(LocalPlayer:GetAttribute("GoblinReadyAt")) or 0
	local gobStr = gobReady > now and ("Goblin " .. fmtClock(gobReady - now)) or (gobReady > 0 and "Goblin READY" or ("Keys: " .. tostring(keys)))
	local snParts = tonumber(LocalPlayer:GetAttribute("SnowParts")) or 0
	local snEnds = tonumber(ReplicatedStorage:GetAttribute("SnowmanEnds")) or (ShSnowman.Ends or 0)
	local snStr = (snEnds > 0 and snEnds <= now) and "Selesai" or string.format("Part %d/6", snParts)

	return string.format(
		"Sleigh Crash: %s\nGiant Tree: %s\nGiant Egg / Titan: %s\nFree Spin: %s (Punya: %d) | %s | Snowman: %s",
		scText, gtText, geText, fmtClock(nextSpin), spins, gobStr, snStr
	)
end

local function buildEventsTab()
	local tab = Window:CreateTab({ name = "Events & Boss", icon = "lucide:snowflake" })
	UI.Tabs.Events = tab
	tab:CreateSection("Live Event & Boss Schedule")
	UI.Labels.EventsStatus = tab:CreateText({
		name = "Jadwal & Status Event",
		text = "Memuat status event & boss...",
	})
	tab:CreateDivider()
	tab:CreateSection("Christmas & Sleigh Crash")
	UI.Toggles.HolidayTrees = tab:CreateToggle({
		name = "Auto Chop Holiday Trees",
		description = "Tebang pohon Natal & ChristmasTree saat Sleigh Crash aktif",
		value = false,
		callback = function(v) Hub.Config.AutoHolidayTrees = v end,
	})
	UI.Toggles.HolidayGifts = tab:CreateToggle({
		name = "Auto Collect & Open Holiday Gifts",
		description = "Ambil Lost Gift saat crash, bawa ke SafeZone, & buka kado siap di Plot",
		value = false,
		callback = function(v) Hub.Config.AutoHolidayGifts = v end,
	})
	UI.Toggles.AutoGoblin = tab:CreateToggle({
		name = "Auto Goblin Keys & Collect",
		description = "Setor Holiday Key dan klaim hadiah Holiday Goblin otomatis",
		value = false,
		callback = function(v) Hub.Config.AutoGoblin = v end,
	})
	UI.Toggles.AutoSnowman = tab:CreateToggle({
		name = "Auto Rebuild Snowman",
		description = "Bangun bagian Snowman berikutnya otomatis saat Snow mencukupi",
		value = false,
		callback = function(v) Hub.Config.AutoSnowman = v end,
	})
	UI.Toggles.AutoSpin = tab:CreateToggle({
		name = "Auto Christmas Spin",
		description = "Dekati Lobby Wheel (<=18st) dan putar otomatis saat memiliki HolidaySpins",
		value = false,
		callback = function(v) Hub.Config.AutoChristmasSpin = v end,
	})
	UI.Toggles.AutoRescue = tab:CreateToggle({
		name = "Auto Reindeer Rescue (All Phases)",
		description = "Tebang pohon, kumpul cookie/kado, feed Reindeer, & isi Santa Sack",
		value = false,
		callback = function(v) Hub.Config.AutoReindeerRescue = v end,
	})

	tab:CreateDivider()
	tab:CreateSection("Giant Tree & Titan Boss")
	UI.Toggles.AutoGiantTree = tab:CreateToggle({
		name = "Auto Chop Giant Tree & Claim",
		description = "Terbang ke Giant Tree saat aktif, tebang, dan klaim Christmas Present",
		value = false,
		callback = function(v) Hub.Config.AutoGiantTree = v end,
	})
	UI.Toggles.AutoFeedGiantEgg = tab:CreateToggle({
		name = "Auto Collect & Feed Meteor Fruit",
		description = "Kumpulkan Meteor Fruit dan antar ke Giant Egg otomatis",
		value = false,
		callback = function(v) Hub.Config.AutoFeedGiantEgg = v end,
	})
	UI.Toggles.AutoTitan = tab:CreateToggle({
		name = "Auto Titan Fight & Dodge (Quake/Slam)",
		description = "Dekati Giant Egg Titan, serang otomatis, & hindari Quake/Slam",
		value = false,
		callback = function(v) Hub.Config.AutoTitanFight = v end,
	})
end

local function buildShopTab()
	local tab = Window:CreateTab({ name = "Shop & Rewards", icon = "lucide:shopping-bag" })
	UI.Tabs.Shop = tab
	tab:CreateSection("Auto Claims & Codes")
	UI.Toggles.AutoQuests = tab:CreateToggle({
		name = "Auto Claim Quests",
		description = "Klaim otomatis semua quest yang selesai",
		value = false,
		callback = function(v) Hub.Config.AutoClaimQuests = v end,
	})
	UI.Toggles.AutoRewards = tab:CreateToggle({
		name = "Auto Claim Daily & Free Gift",
		description = "Klaim hadiah harian dan peti Free Gift otomatis",
		value = false,
		callback = function(v) Hub.Config.AutoClaimRewards = v end,
	})
	UI.Toggles.AutoIndex = tab:CreateToggle({
		name = "Auto Claim Index Rewards",
		description = "Klaim hadiah Index tier yang terbuka",
		value = false,
		callback = function(v) Hub.Config.AutoClaimIndex = v end,
	})
	tab:CreateInput({
		name = "Redeem Code",
		placeholderText = "Masukkan kode promo...",
		removeTextAfterFocusLost = false,
		callback = function(text) Hub.Config.CustomCode = text end,
	})
	tab:CreateButton({
		name = "Submit Redeem Code",
		info = "Kirim kode ke server via Code remote",
		callback = function()
			local codeStr = tostring(Hub.Config.CustomCode or ""):gsub("%s+", "")
			if codeStr ~= "" and Rem.Code then
				task.spawn(function()
					local ok, res = pcall(function() return Rem.Code:InvokeServer(codeStr) end)
					Window:Notify({ title = "VeronHub", content = ok and ("Code: " .. tostring(res)) or "Gagal redeem code", duration = 2.5 })
				end)
			end
		end,
	})

	tab:CreateDivider()
	tab:CreateSection("Gear, Mounts & Skins")
	UI.Toggles.AutoBuyAxe = tab:CreateToggle({
		name = "Auto Buy & Equip Best Axe",
		description = "Beli dan pakai kapak berurutan saat TimePoints cukup",
		value = false,
		callback = function(v) Hub.Config.AutoBuyAxe = v end,
	})
	UI.Toggles.AutoBuyTrail = tab:CreateToggle({
		name = "Auto Buy & Equip Next Trail",
		description = "Beli dan pakai trail berikutnya otomatis saat Cash cukup",
		value = false,
		callback = function(v) Hub.Config.AutoBuyTrail = v end,
	})

	local mountNames = {}
	for _, m in ipairs(EgMounts.List or EgMounts.Mounts or EgMounts or {}) do
		if type(m) == "table" and type(m.Key) == "string" then
			table.insert(mountNames, m.Key)
		end
	end
	if #mountNames == 0 then
		mountNames = { "Pony", "Ostrich", "Stag", "WarBoar", "ShadowPanther" }
	end
	Hub.Config.SelectedMount = mountNames[1]
	tab:CreateDropdown({
		name = "Select Mount",
		options = mountNames,
		value = mountNames[1],
		callback = function(v) Hub.Config.SelectedMount = type(v) == "table" and v[1] or v end,
	})
	tab:CreateButton({
		name = "Buy / Equip Selected Mount",
		info = "Beli jika cukup Cash, lalu equip mount pilihan",
		callback = function()
			if Rem.MountShop then
				task.spawn(function()
					local ok = pcall(function() return Rem.MountShop:InvokeServer("Buy", Hub.Config.SelectedMount) end)
					pcall(function() return Rem.MountShop:InvokeServer("Equip", Hub.Config.SelectedMount) end)
					Window:Notify({ title = "VeronHub", content = ok and ("Mount: " .. Hub.Config.SelectedMount) or "Mount shop error", duration = 2 })
				end)
			end
		end,
	})

	local skinNames = { "", "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic", "Secret", "Supreme", "Celestial", "Cosmic", "Christmas", "Titan" }
	tab:CreateDropdown({
		name = "Base Skin",
		options = skinNames,
		value = "",
		callback = function(v) Hub.Config.SelectedSkin = type(v) == "table" and v[1] or v end,
	})
	tab:CreateButton({
		name = "Wear Selected Base Skin",
		info = "Pasang skin base yang sudah dimiliki",
		callback = function()
			if Rem.BaseSkin then
				pcall(function() Rem.BaseSkin:FireServer("Wear", Hub.Config.SelectedSkin) end)
			end
		end,
	})
end

local function stopAllFeatures()
	for _, tog in pairs(UI.Toggles) do
		if tog and type(tog.Set) == "function" then
			pcall(function() tog:Set(false) end)
		end
	end
	Hub.Config.AutoChop = false
	Hub.Config.AutoCollectFruits = false
	Hub.Config.AutoReturnFeed = false
	Hub.Config.AutoTrain = false
	Hub.Config.AutoTakeHatchEggs = false
	Hub.Config.AutoMoonEgg = false
	Hub.Config.AutoGarden = false
	Hub.Config.AutoEquipBest = false
	Hub.Config.AutoUpgradeAll = false
	Hub.Config.AutoSellPets = false
	Hub.Config.WalkSpeedEnabled = false
	Hub.Config.FlyEnabled = false
	Hub.Config.NoclipEnabled = false
	Hub.Config.InfJumpEnabled = false
	Hub.Config.AutoBatAura = false
	Hub.Config.EggStealEsp = false
	Hub.Config.AntiKnockback = false
	Hub.Config.AutoHolidayTrees = false
	Hub.Config.AutoHolidayGifts = false
	Hub.Config.AutoSnowman = false
	Hub.Config.AutoChristmasSpin = false
	Hub.Config.AutoReindeerRescue = false
	Hub.Config.AutoGiantTree = false
	Hub.Config.AutoTitanFight = false
	Hub.Config.AutoFeedGiantEgg = false
	Hub.Config.AutoGoblin = false
	Hub.Config.AutoClaimQuests = false
	Hub.Config.AutoClaimRewards = false
	Hub.Config.AutoClaimIndex = false
	Hub.Config.AutoBuyAxe = false
	Hub.Config.AutoBuyTrail = false
	clearReturnFly()
	setFlyState(false)
	setCharNoclip(LocalPlayer.Character, false)
	clearEsp()
end

local function buildSettingsTab()
	local tab = Window:CreateTab({ name = "Settings", icon = "lucide:settings" })
	UI.Tabs.Settings = tab
	tab:CreateSection("Discord Community")
	tab:CreateText({
		name = "VeronHub Discord",
		text = "https://discord.gg/bEP7nQdsJw",
	})
	tab:CreateButton({
		name = "Copy Discord Invite",
		info = "Salin link server Discord VeronHub ke clipboard",
		callback = function()
			local url = "https://discord.gg/bEP7nQdsJw"
			local copyFn = setclipboard or toclipboard or (type(Clipboard) == "table" and Clipboard.set)
			if type(copyFn) == "function" then
				pcall(copyFn, url)
				Window:Notify({ title = "VeronHub", content = "Link Discord disalin: " .. url, duration = 3 })
			else
				Window:Notify({ title = "VeronHub Discord", content = url, duration = 4 })
			end
		end,
	})
	tab:CreateDivider()
	tab:CreateSection("Controls & Session")
	tab:CreateButton({
		name = "Stop All Features",
		info = "Matikan seluruh toggle aktif sekaligus",
		callback = function()
			stopAllFeatures()
			Window:Notify({ title = "VeronHub", content = "Semua fitur dihentikan.", duration = 2 })
		end,
	})
	tab:CreateButton({
		name = "Server Hop (Public)",
		info = "Pindah ke server publik lain dengan slot kosong",
		callback = function()
			task.spawn(function()
				local ok, res = pcall(function()
					return HttpService:JSONDecode(game:HttpGet(("https://games.roblox.com/v1/games/%d/servers/Public?limit=100"):format(game.PlaceId)))
				end)
				if ok and type(res) == "table" and type(res.data) == "table" then
					for _, s in ipairs(res.data) do
						if s.id ~= game.JobId and (s.playing or 0) < (s.maxPlayers or 0) then
							pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, s.id, LocalPlayer) end)
							return
						end
					end
				end
				pcall(function() TeleportService:Teleport(game.PlaceId, LocalPlayer) end)
			end)
		end,
	})
	tab:CreateButton({
		name = "Unload VeronHub",
		info = "Hapus UI, putus semua loop & kembalikan state karakter",
		callback = function()
			if type(genv.VeronHub_Cleanup) == "function" then
				pcall(genv.VeronHub_Cleanup)
				genv.VeronHub_Cleanup = nil
			end
		end,
	})
end

buildHomeTab()
buildFarmTab()
buildBaseTab()
buildMovementTab()
buildCombatTab()
buildEventsTab()
buildShopTab()
buildSettingsTab()

for _, tab in ipairs(Window.tabs or {}) do
	local btn = tab.topbarItemInteract or tab.tabButton
	if btn and btn:IsA("GuiButton") then
		trackConn(btn.MouseButton1Click:Connect(function()
			task.defer(fixAllTabLayouts)
		end))
	end
end

fixWindowBranding()
buildFloatingToggle()
fixAllTabLayouts()
task.delay(0.25, fixAllTabLayouts)
task.delay(1.1, fixWindowBranding)

pcall(function()
	for _, fnName in ipairs({ "ToggleMinimise", "Hide", "Show", "ToggleHide" }) do
		if type(Window[fnName]) == "function" then
			local origFn = Window[fnName]
			Window[fnName] = function(self, ...)
				elevateThread()
				local r = origFn(self, ...)
				task.delay(0.05, fixWindowBranding)
				task.delay(0.2, fixWindowBranding)
				task.delay(0.45, fixWindowBranding)
				return r
			end
		end
	end
	if Window.collapsedInteract and Window.collapsedInteract:IsA("GuiButton") then
		trackConn(Window.collapsedInteract.MouseButton1Click:Connect(function()
			task.delay(0.05, fixWindowBranding)
			task.delay(0.4, fixWindowBranding)
		end))
	end
end)

trackConn(LocalPlayer:GetAttributeChangedSignal("CarriedFruit"):Connect(function()
	local hasNow = LocalPlayer:GetAttribute("CarriedFruit") ~= nil
	if Hub.State.PrevCarriedState and not hasNow then
		local _, curHrp = getCharParts()
		if curHrp and not isInPvPZone(curHrp.Position) then
			Hub.State.FruitsSecured += 1
		end
	end
	Hub.State.PrevCarriedState = hasNow
end))

trackConn(UserInputService.InputBegan:Connect(function(input, gp)
	if gp then return end
	if input.KeyCode == Enum.KeyCode.RightAlt then
		elevateThread()
		pcall(function()
			if type(Window.ToggleMinimise) == "function" then
				Window:ToggleMinimise()
			elseif Window.screenGui then
				Window.screenGui.Enabled = not Window.screenGui.Enabled
			end
		end)
		task.defer(fixWindowBranding)
	end
end))

trackConn(UserInputService.JumpRequest:Connect(function()
	if not Hub.Active or not Hub.Config.InfJumpEnabled then
		return
	end
	local _, _, hum = getCharParts()
	if hum and hum.Health > 0 then
		hum:ChangeState(Enum.HumanoidStateType.Jumping)
	end
end))

trackConn(RunService.Heartbeat:Connect(function()
	if not Hub.Active then
		return
	end
	local char, hrp, hum = getCharParts()
	if not (char and hrp and hum and hum.Health > 0) then
		return
	end

	if Hub.Config.WalkSpeedEnabled then
		if Hub.State.OriginalWalkSpeed == nil then
			Hub.State.OriginalWalkSpeed = hum.WalkSpeed
		end
		hum.WalkSpeed = Hub.Config.WalkSpeed
	end

	if Hub.Config.NoclipEnabled then
		setCharNoclip(char, true)
	end

	if Hub.Config.FlyEnabled then
		if not (Hub.State.FlyMover and Hub.State.FlyMover.Parent == hrp) then
			setFlyState(true)
		end
		if Hub.State.FlyMover then
			hum.PlatformStand = true
			local cam = workspace.CurrentCamera
			local moveVec = Vector3.zero
			if cam then
				if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveVec += cam.CFrame.LookVector end
				if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveVec -= cam.CFrame.LookVector end
				if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveVec += cam.CFrame.RightVector end
				if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveVec -= cam.CFrame.RightVector end
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveVec += Vector3.yAxis end
			if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then moveVec -= Vector3.yAxis end
			Hub.State.FlyMover.VectorVelocity = moveVec.Magnitude > 0 and (moveVec.Unit * Hub.Config.FlySpeed) or Vector3.zero
		end
	end

	if Hub.Config.AntiKnockback and hum.PlatformStand and not Hub.Config.FlyEnabled then
		hum.PlatformStand = false
		hrp.AssemblyLinearVelocity = Vector3.zero
		hrp.AssemblyAngularVelocity = Vector3.zero
	end

	if Hub.Config.BypassForceGates then
		local fg = workspace:FindFirstChild("ForceGates")
		if fg then
			for _, part in ipairs(fg:GetChildren()) do
				if part:IsA("BasePart") then
					if Hub.State.OriginalGateCollide[part] == nil then
						Hub.State.OriginalGateCollide[part] = part.CanCollide
					end
					part.CanCollide = false
				end
			end
		end
	end
end))

task.spawn(function()
	while Hub.Active do
		local statusCard = UI.Labels.Status
		if statusCard and statusCard.body then
			elevateThread()
			local plot = getMyPlot()
			local pName = plot and plot.Name or "None"
			local carried = LocalPlayer:GetAttribute("CarriedFruit") or LocalPlayer:GetAttribute("CarriedGift") or "None"
			local choc = LocalPlayer:GetAttribute("Chocolate") or 0
			statusCard.body.Text = string.format(
				"Plot: %s | Best Zone: %d | Force: %s\nCash: $%s | Chocolate: %s | Carrying: %s",
				pName, getBestUnlockedZone(), fmtNum(getForce()), fmtNum(getCash()), fmtNum(choc), tostring(carried)
			)
		end
		local evCard = UI.Labels.EventsStatus
		if evCard and evCard.body then
			elevateThread()
			evCard.body.Text = buildEventStatusText()
		end
		local farmCard = UI.Labels.FarmStatus
		if farmCard and farmCard.body then
			elevateThread()
			local treeStr = ""
			local ct = Hub.State.ChoppingTree
			if ct and ct.Parent and ct:GetAttribute("State") == "Standing" then
				local hp = tonumber(ct:GetAttribute("Health")) or 0
				local mhp = tonumber(ct:GetAttribute("MaxHealth")) or hp
				local fn = tostring(ct:GetAttribute("Fruit") or "Tree")
				treeStr = string.format(" | %s HP %s/%s", fn, fmtNum(hp), fmtNum(mhp))
			end
			farmCard.body.Text = string.format("Status: %s | Fruits: %d%s", tostring(Hub.State.FarmStatus or "Idle"), Hub.State.FruitsSecured or 0, treeStr)
		end
		if Hub.Config.EggStealEsp then
			refreshStealEsp()
		end
		task.wait(1.0)
	end
end)

local function pickupGroundFruit(gf)
	if not (gf and gf.Parent) then
		return false
	end
	local _, hrp = getCharParts()
	if not hrp then
		return false
	end
	local pr = gf:FindFirstChildWhichIsA("ProximityPrompt", true)
	if not (pr and pr.Enabled) then
		return false
	end
	local pos = getPromptPosition(pr) or gf:GetPivot().Position
	local maxAct = math.min((pr.MaxActivationDistance or 10) - 1.5, 7.5)
	local dFlat = (Vector3.new(hrp.Position.X, 0, hrp.Position.Z) - Vector3.new(pos.X, 0, pos.Z)).Magnitude
	if dFlat > maxAct or math.abs(hrp.Position.Y - (math.max(pos.Y, 0) + 3.2)) > 6 then
		local dirOut = Vector3.new(hrp.Position.X - pos.X, 0, hrp.Position.Z - pos.Z)
		local unitOut = dirOut.Magnitude > 0.2 and dirOut.Unit or Vector3.new(0, 0, 1)
		moveToPosition(Vector3.new(pos.X, math.max(pos.Y, 0) + 3.2, pos.Z) + unitOut * 2.5, false, 2, pos)
	end
	if gf.Parent and pr.Enabled and LocalPlayer:GetAttribute("CarriedFruit") == nil then
		triggerPrompt(pr, true)
		local waitT = os.clock()
		local maxW = math.max(pr.HoldDuration or 0.5, 0.5) + 0.35
		while os.clock() - waitT < maxW do
			if LocalPlayer:GetAttribute("CarriedFruit") ~= nil or not gf.Parent then
				break
			end
			task.wait(0.03)
		end
		if LocalPlayer:GetAttribute("CarriedFruit") == nil and gf.Parent and pr.Enabled then
			pr:InputHoldBegin()
			local holdW = os.clock()
			local holdMax = math.max(pr.HoldDuration or 0.5, 0.5) + 0.12
			while os.clock() - holdW < holdMax do
				if LocalPlayer:GetAttribute("CarriedFruit") ~= nil or not gf.Parent then
					break
				end
				task.wait(0.03)
			end
			pr:InputHoldEnd()
		end
		if LocalPlayer:GetAttribute("CarriedFruit") == nil and gf.Parent then
			Hub.State.SkipFruitUntil[gf] = os.clock() + 3.5
			return false
		end
		return LocalPlayer:GetAttribute("CarriedFruit") ~= nil
	end
	return false
end

local function getHolidaySpinTarget()
	local hs = workspace:FindFirstChild("Lobby") and workspace.Lobby:FindFirstChild("HolidaySpin")
	if not hs then
		return nil, nil
	end
	local pad = hs:FindFirstChild("Pad")
	local hsPos = (pad and pad:IsA("BasePart") and pad.Position) or hs:GetPivot().Position
	return hsPos + Vector3.new(0, 3.4, 11), hsPos
end

local function findDroppedFruitNear(originPos, maxDist)
	local gf = workspace:FindFirstChild("GroundFruits")
	if not gf then
		return nil
	end
	local now = os.clock()
	local best, bestD = nil, maxDist or 26
	for _, f in ipairs(gf:GetChildren()) do
		if f:IsA("Model") and (Hub.State.SkipFruitUntil[f] or 0) <= now then
			local onlyFor = f:GetAttribute("OnlyFor")
			if onlyFor == nil or onlyFor == LocalPlayer.UserId then
				local pr = f:FindFirstChildWhichIsA("ProximityPrompt", true)
				if pr and pr.Enabled then
					local d = originPos and (f:GetPivot().Position - originPos).Magnitude or 0
					if (onlyFor == LocalPlayer.UserId and d <= 45) or d <= bestD then
						bestD = d
						best = f
					end
				end
			end
		end
	end
	return best
end

task.spawn(function()
	while Hub.Active do
		local cfg = Hub.Config
		local char, hrp, hum = getCharParts()
		if char and hrp and hum and hum.Health > 0 and not Hub.State.Moving then
			local carryingPvp = LocalPlayer:GetAttribute("CarriedFruit") ~= nil or LocalPlayer:GetAttribute("CarriedGift") ~= nil
			local didAction = false

			if carryingPvp and (cfg.AutoReturnFeed or cfg.AutoBankSafe or cfg.AutoCollectFruits or cfg.AutoChop or cfg.AutoHolidayGifts) then
				Hub.State.FarmStatus = "Returning"
				bankCarriedFruitToSafeZone()
				if LocalPlayer:GetAttribute("CarriedFruit") == nil and LocalPlayer:GetAttribute("CarriedGift") == nil then
					Hub.State.FelledWaitUntil = 0
					if cfg.AutoReturnFeed and getCarriedFruitTool(false) ~= nil then
						Hub.State.FarmStatus = "Feeding"
						feedHeldOrCarriedFruit()
					end
				end
				didAction = true
			elseif cfg.AutoReturnFeed and getCarriedFruitTool(false) ~= nil then
				local inc = findTargetIncubator(true)
				if inc then
					Hub.State.FarmStatus = "Feeding"
					didAction = feedHeldOrCarriedFruit()
				end
			end

			if not didAction and not carryingPvp then
				if cfg.AutoReindeerRescue and Rem.ReindeerRescue then
					local rt = workspace:FindFirstChild("RescueTargets")
					if rt and not rt:GetAttribute("Blocked") then
						for _, t in ipairs(rt:GetChildren()) do
							if t:IsA("Model") and t:GetAttribute("RescueIndex") then
								local pos = t:GetPivot().Position
								if (hrp.Position - pos).Magnitude > 11 then
									moveToPosition(pos + Vector3.new(0, 3.2, 4), false, 2)
								end
								equipToolByTagOrName("EggGameAxe", "Axe")
								pcall(function() Rem.ReindeerRescue:FireServer(t:GetAttribute("Round"), "Chop", t:GetAttribute("RescueIndex")) end)
								didAction = true
								break
							end
						end
					end
					if not didAction then
						local rw = workspace:FindFirstChild("RescueWorld") or workspace
						for _, pr in ipairs(rw:GetDescendants()) do
							if pr:IsA("ProximityPrompt") and pr.Enabled and (pr.Name == "Deposit" or pr.Name == "Feed" or pr.Name == "Collect") then
								local pPos = getPromptPosition(pr)
								if pPos then
									if (hrp.Position - pPos).Magnitude > math.min((pr.MaxActivationDistance or 10) - 1, 8) then
										moveToPosition(pPos + Vector3.new(0, 3, 2), false, 2)
									end
									triggerPrompt(pr, false)
									didAction = true
									break
								end
							end
						end
					end
				end

				if not didAction and cfg.AutoGiantTree and Rem.GiantTree then
					local gtAttr = ReplicatedStorage:FindFirstChild("GiantTree")
					local hasTree = (workspace:FindFirstChild("GiantTree") ~= nil) or (gtAttr and gtAttr:GetAttribute("Id") ~= nil and gtAttr:GetAttribute("FallAt") == nil)
					if hasTree then
						local center = ShGiantTree.Center or Vector3.new(-47.32, 0, 0)
						local trunkR = ShGiantTree.TrunkRadius or 11
						local reach = (ShGiantTree.Reach or 40) - 5
						local flatD = (Vector3.new(hrp.Position.X, 0, hrp.Position.Z) - Vector3.new(center.X, 0, center.Z)).Magnitude
						if flatD > reach or flatD < trunkR + 2 then
							moveToPosition(center + Vector3.new(trunkR + 6, 3.2, 0), false, 2.5)
						end
						if type(ShGiantTree.CanChop) ~= "function" or ShGiantTree.CanChop(hrp.Position) then
							equipToolByTagOrName("EggGameAxe", "Axe")
							pcall(function() Rem.GiantTree:FireServer("Chop") end)
						end
						didAction = true
					elseif gtAttr and gtAttr:GetAttribute("FallAt") ~= nil then
						pcall(function() Rem.GiantTree:FireServer("ClaimPresent") end)
					end
				end

				if not didAction and cfg.AutoFeedGiantEgg then
					local gTool = getCarriedFruitTool(true)
					local gName = (EgConfig.GiantEgg and EgConfig.GiantEgg.Fruit and EgConfig.GiantEgg.Fruit.Name) or "Meteor Fruit"
					if gTool and (gTool:GetAttribute("GiantEggId") ~= nil or gTool:GetAttribute("Fruit") == gName) then
						local ge = ReplicatedStorage:FindFirstChild("GiantEgg")
						if ge and tostring(ge:GetAttribute("Phase") or "") ~= "Off" then
							local spot = Vector3.new(70, 3.2, 0)
							if (hrp.Position - spot).Magnitude > 14 then
								moveToPosition(spot, false, 3)
							end
							if gTool.Parent ~= char then
								pcall(function() hum:EquipTool(gTool) end)
							end
							didAction = true
						end
					else
						local gf = workspace:FindFirstChild("GroundFruits")
						if gf then
							for _, f in ipairs(gf:GetChildren()) do
								if f:GetAttribute("GiantEggId") ~= nil or f:GetAttribute("Fruit") == gName then
									local pr = f:FindFirstChildWhichIsA("ProximityPrompt", true)
									local pos = pr and getPromptPosition(pr) or f:GetPivot().Position
									if pr and pr.Enabled and pos then
										if (hrp.Position - pos).Magnitude > 7.5 then
											moveToPosition(Vector3.new(pos.X, math.max(pos.Y, 0) + 3.2, pos.Z), false, 2)
										end
										triggerPrompt(pr, true)
										didAction = true
										break
									end
								end
							end
						end
					end
				end

				if not didAction and cfg.AutoHolidayTrees and Rem.HolidayWorld and os.clock() - Hub.State.LastHolidayChop >= 0.35 then
					local hol = ReplicatedStorage:FindFirstChild("Holiday")
					local hTrees = CollectionService:GetTagged("HolidayTree")
					for _, t in ipairs(hTrees) do
						if t:IsA("Model") and t.Parent and t:GetAttribute("FellAt") == nil then
							local tPos = t:GetPivot().Position
							if (hrp.Position - tPos).Magnitude > 10.5 then
								moveToPosition(tPos + Vector3.new(0, 3.2, 5), false, 2)
							end
							equipToolByTagOrName("EggGameAxe", "Axe")
							Hub.State.LastHolidayChop = os.clock()
							pcall(function() Rem.HolidayWorld:FireServer("Chop", t) end)
							didAction = true
							break
						end
					end
					if not didAction and hol and hol:GetAttribute("Open") == true then
						local xmasTree = workspace:FindFirstChild("Lobby") and workspace.Lobby:FindFirstChild("Christmas") and workspace.Lobby.Christmas:FindFirstChild("ChristmasTree")
						if xmasTree and xmasTree:GetAttribute("FellAt") == nil then
							local tPos = xmasTree:GetPivot().Position
							if (hrp.Position - tPos).Magnitude > 12 then
								moveToPosition(tPos + Vector3.new(6, 3.2, 6), false, 2)
							end
							equipToolByTagOrName("EggGameAxe", "Axe")
							Hub.State.LastHolidayChop = os.clock()
							pcall(function() Rem.HolidayWorld:FireServer("Chop", xmasTree) end)
							didAction = true
						end
					end
				end

				if not didAction and cfg.AutoHolidayGifts and (Rem.HolidayGifts or Rem.HolidayWorld) then
					local nowSrv = workspace:GetServerTimeNow()
					local groundFolder = workspace:FindFirstChild("MyHolidayGifts")
					if groundFolder then
						for _, g in ipairs(groundFolder:GetChildren()) do
							local pr = g:FindFirstChild("Carry", true) or g:FindFirstChildWhichIsA("ProximityPrompt", true)
							if pr and pr.Enabled then
								local gPos = getPromptPosition(pr)
								if gPos then
									if (hrp.Position - gPos).Magnitude > math.min((pr.MaxActivationDistance or 10) - 1, 8) then
										moveToPosition(gPos + Vector3.new(0, 3, 2), false, 2)
									end
									triggerPrompt(pr, true)
									didAction = true
									break
								end
							end
						end
					end
					if not didAction and Rem.HolidayGifts then
						local myPlot = getMyPlot()
						local plotGifts = myPlot and myPlot:FindFirstChild("HolidayGifts")
						if plotGifts then
							for _, g in ipairs(plotGifts:GetChildren()) do
								local gid = g:GetAttribute("GiftId")
								local rAt = tonumber(g:GetAttribute("ReadyAt")) or 0
								if type(gid) == "string" and g:GetAttribute("OpenedAt") == nil and rAt <= nowSrv then
									local pr = g:FindFirstChild("OpenPrompt", true)
									local gPos = (pr and getPromptPosition(pr)) or g:GetPivot().Position
									if gPos and (hrp.Position - gPos).Magnitude > 14 then
										moveToPosition(gPos + Vector3.new(0, 3, 3), false, 2.5)
									end
									if pr and pr.Enabled then
										triggerPrompt(pr, false)
									else
										pcall(function() Rem.HolidayGifts:FireServer("Open", gid) end)
									end
									didAction = true
									break
								end
							end
						end
					end
				end

				if not didAction and cfg.AutoChristmasSpin and Rem.HolidaySpin and os.clock() - Hub.State.LastSpin >= 5.2 then
					local spins = tonumber(LocalPlayer:GetAttribute("HolidaySpins")) or 0
					local hAttr = ReplicatedStorage:FindFirstChild("Holiday")
					local hOffset = (hAttr and tonumber(hAttr:GetAttribute("Offset"))) or 0
					local hEnds = (hAttr and tonumber(hAttr:GetAttribute("Ends"))) or (ShConfig.Holiday and ShConfig.Holiday.Ends) or 0
					local hNow = workspace:GetServerTimeNow() + hOffset
					if spins > 0 and (hEnds == 0 or hNow < hEnds) then
						local spinSpot, hsPos = getHolidaySpinTarget()
						if spinSpot and hsPos then
							Hub.State.FarmStatus = "Spinning Wheel"
							if (hrp.Position - spinSpot).Magnitude > 5.5 then
								moveToPosition(spinSpot, false, 3, hsPos)
							end
							local _, curHrp = getCharParts()
							if curHrp and (curHrp.Position - hsPos).Magnitude <= 16.5 then
								local count = math.min(math.floor(spins), 10)
								Hub.State.LastSpin = os.clock()
								local okSpin, resSpin = pcall(function() return Rem.HolidaySpin:InvokeServer("spin", count) end)
								if okSpin and type(resSpin) == "table" then
									if resSpin.ok == true then
										local wonSlot = type(resSpin.results) == "table" and resSpin.results[1] and resSpin.results[1].slot or "OK"
										Window:Notify({ title = "VeronHub Spin", content = string.format("Holiday Spin x%d: %s", count, tostring(wonSlot)), duration = 3 })
									elseif resSpin.why == "Wait" then
										Hub.State.LastSpin = os.clock() - 2.2
									elseif resSpin.why == "Far" then
										Hub.State.LastSpin = os.clock() - 3.5
									end
								end
							end
							didAction = true
						end
					end
				end

				if not didAction and cfg.AutoGoblin and Rem.HolidayGoblin and os.clock() - Hub.State.LastGoblin >= 2.0 then
					local nowSrv = workspace:GetServerTimeNow()
					local gobReady = LocalPlayer:GetAttribute("GoblinReadyAt")
					local keys = tonumber(LocalPlayer:GetAttribute("HolidayKeys")) or 0
					local wantCollect = type(gobReady) == "number" and gobReady <= nowSrv
					local wantGive = gobReady == nil and keys > 0
					if wantCollect or wantGive then
						local gobPos = Vector3.new(71, 3.2, 67)
						if (hrp.Position - gobPos).Magnitude > 12 then
							moveToPosition(gobPos - Vector3.new(5, 0, 0), false, 2.5)
						end
						Hub.State.LastGoblin = os.clock()
						pcall(function() Rem.HolidayGoblin:FireServer(wantCollect and "Collect" or "Give") end)
						didAction = true
					end
				end

				if not didAction and (cfg.AutoCollectFruits or (cfg.AutoChop and cfg.AutoBankSafe)) then
					local gf = cfg.AutoCollectFruits and findBestGroundFruit() or nil
					if not gf and cfg.AutoChop and Hub.State.FelledWaitPos and os.clock() < Hub.State.FelledWaitUntil then
						gf = findDroppedFruitNear(Hub.State.FelledWaitPos, 26)
					end
					if gf then
						Hub.State.FelledWaitUntil = 0
						Hub.State.FarmStatus = "Picking Fruit"
						pickupGroundFruit(gf)
						didAction = true
					elseif cfg.AutoChop and Hub.State.ChoppingTree then
						local ct = Hub.State.ChoppingTree
						if ct.Parent == nil or ct:GetAttribute("State") ~= "Standing" then
							Hub.State.FelledWaitPos = ct:GetPivot().Position
							Hub.State.FelledWaitUntil = os.clock() + 1.45
							Hub.State.ChoppingTree = nil
							didAction = true
						end
					elseif cfg.AutoChop and os.clock() < Hub.State.FelledWaitUntil and Hub.State.FelledWaitPos then
						Hub.State.FarmStatus = "Waiting Drop"
						didAction = true
					end
				end

				if not didAction and cfg.AutoChop then
					local tree, spotPos = findBestTreeOrSpot()
					if tree then
						Hub.State.ChoppingTree = tree
						Hub.State.FarmStatus = "Chopping"
						local tPos = tree:GetPivot().Position
						local trunkRad = tonumber(tree:GetAttribute("TrunkRadius")) or 2.4
						local maxReach = (EgTrees.Reach or 12) + trunkRad - 2.0
						local flatDist = (Vector3.new(hrp.Position.X, 0, hrp.Position.Z) - Vector3.new(tPos.X, 0, tPos.Z)).Magnitude
						if flatDist > maxReach or flatDist < trunkRad + 1.2 or math.abs(hrp.Position.Y - (math.max(tPos.Y, 0) + 3.2)) > 6 then
							moveToPosition(getTreeStandPos(tree, hrp.Position), false, 1.5, tPos)
						end
						local _, curHrp = getCharParts()
						if curHrp and (cfg.MoveMode == "Safe Glide" or cfg.MoveMode == "Instant Tree + Fly Return") then
							local flatLook = Vector3.new(tPos.X - curHrp.Position.X, 0, tPos.Z - curHrp.Position.Z)
							if flatLook.Magnitude > 0.5 and curHrp.CFrame.LookVector:Dot(flatLook.Unit) < 0.7 then
								curHrp.CFrame = CFrame.lookAt(curHrp.Position, curHrp.Position + flatLook)
							end
						end
						local axe = equipToolByTagOrName("EggGameAxe", "Axe")
						if Rem.TreeChop and os.clock() - Hub.State.LastChop >= (EgTrees.HitCooldown or 0.35) then
							Hub.State.LastChop = os.clock()
							pcall(function() Rem.TreeChop:FireServer(tree) end)
							if axe then
								pcall(function() axe:Activate() end)
							end
						end
						if tree.Parent == nil or tree:GetAttribute("State") ~= "Standing" then
							Hub.State.FelledWaitPos = tPos
							Hub.State.FelledWaitUntil = (cfg.AutoCollectFruits or cfg.AutoBankSafe) and (os.clock() + 1.45) or 0
							Hub.State.ChoppingTree = nil
						end
						didAction = true
					elseif cfg.WaitSafeOnEmpty then
						Hub.State.ChoppingTree = nil
						Hub.State.FarmStatus = "Waiting for Trees"
						if isInPvPZone(hrp.Position) then
							bankCarriedFruitToSafeZone()
							if isInPvPZone(hrp.Position) then
								local sp = getCurtainSafePos(hrp.Position)
								if cfg.MoveMode == "Instant Tree + Fly Return" then
									moveToPosition(sp, false, 2.5)
								elseif cfg.SmoothFlyReturn or cfg.MoveMode == "Smooth Fly" then
									flyArcTo(sp, math.clamp(cfg.CarrySpeed, 24, 140), true)
								else
									moveToPosition(sp, false, 2.5)
								end
							end
						end
						didAction = true
					elseif spotPos and cfg.UseRespawnSpots then
						Hub.State.ChoppingTree = nil
						Hub.State.FarmStatus = "Waiting at Spot"
						if (hrp.Position - spotPos).Magnitude > 9 then
							moveToPosition(spotPos + Vector3.new(0, 3.2, 5), false)
						end
						didAction = true
					end
				elseif not didAction and not cfg.AutoChop and not cfg.AutoCollectFruits then
					Hub.State.FarmStatus = "Idle"
				end

				if not didAction and (cfg.AutoTakeHatchEggs or cfg.AutoGarden) then
					local plot = getMyPlot()
					if plot then
						if cfg.AutoTakeHatchEggs then
							local inc, ep = findTargetIncubator(false)
							if inc and ep and ep.Enabled then
								local epPos = getPromptPosition(ep)
								if epPos then
									if (hrp.Position - epPos).Magnitude > 9 then
										moveToPosition(epPos + Vector3.new(0, 3.2, 4), false, 2)
									end
									triggerPrompt(ep, true)
									didAction = true
								end
							end
							local eggs = plot:FindFirstChild("Eggs")
							if eggs and Rem.HatchEgg then
								for _, egg in ipairs(eggs:GetChildren()) do
									if egg:GetAttribute("Ready") == true then
										local eid = egg:GetAttribute("EggId")
										if type(eid) == "string" then
											pcall(function() Rem.HatchEgg:FireServer(eid) end)
										end
									end
								end
							end
						end
						if not didAction and cfg.AutoGarden and EggGame:GetAttribute("GardenOn") == true then
							local gp = plot:FindFirstChild("Base") and plot.Base:FindFirstChild("Garden") and plot.Base.Garden:FindFirstChild("GardenPrompt", true)
							if gp and gp:IsA("ProximityPrompt") and gp.Enabled then
								local pos = getPromptPosition(gp)
								if pos then
									if (hrp.Position - pos).Magnitude > 9 then
										moveToPosition(pos + Vector3.new(0, 3.2, 3), false, 2)
									end
									triggerPrompt(gp, true)
									didAction = true
								end
							end
						end
					end
				end

				if not didAction and cfg.AutoTrain then
					local plot = getMyPlot()
					if plot then
						local tr = plot:FindFirstChild("Base") and plot.Base:FindFirstChild("Training")
						local log = tr and tr:FindFirstChild("TrainingLog")
						if not log then
							streamAround(plot:GetPivot().Position)
							local sp = plot:FindFirstChild("Spawn")
							if sp and (hrp.Position - sp.Position).Magnitude > 14 then
								moveToPosition(sp.Position + Vector3.new(0, 3.5, 0), false)
							end
						else
							local bbCF, bbSize = log:GetBoundingBox()
							local logCenter = bbCF.Position
							local halfSpan = math.max(bbSize.X, bbSize.Z) * 0.5
							local logRad = tonumber(log:GetAttribute("LogRadius")) or 2.8
							local pad = tr:FindFirstChild("TrainingPad")
							local standY = pad and (pad.Position.Y + pad.Size.Y * 0.5 + 3.2) or (logCenter.Y - bbSize.Y * 0.5 + 3.2)
							local safeMinDist = math.max(halfSpan + 2.4, logRad + 3.2)
							local idealDist = math.min(math.max(halfSpan + 3.1, 7.2), 8.2)
							local ov = OverlapParams.new()
							ov.FilterType = Enum.RaycastFilterType.Exclude
							local excl = { char }
							if pad then table.insert(excl, pad) end
							local ts = tr:FindFirstChild("TrainingSpot")
							if ts then table.insert(excl, ts) end
							ov.FilterDescendantsInstances = excl

							local overlaps = #workspace:GetPartBoundsInBox(CFrame.new(hrp.Position), Vector3.new(3.4, 5.2, 3.4), ov) > 0
							local flatDist = (Vector3.new(hrp.Position.X, 0, hrp.Position.Z) - Vector3.new(logCenter.X, 0, logCenter.Z)).Magnitude
							if overlaps or flatDist < safeMinDist or flatDist > 8.4 or math.abs(hrp.Position.Y - standY) > 4 or hrp.Anchored then
								hrp.Anchored = false
								hum.Sit = false
								hum.PlatformStand = false
								local standPos, bestD = nil, math.huge
								for _, distOff in ipairs({ idealDist, math.min(idealDist + 0.55, 8.35) }) do
									for step = 0, 11 do
										local ang = step * (math.pi / 6)
										local cand = Vector3.new(logCenter.X + math.cos(ang) * distOff, standY, logCenter.Z + math.sin(ang) * distOff)
										if #workspace:GetPartBoundsInBox(CFrame.new(cand), Vector3.new(3.6, 5.2, 3.6), ov) == 0 then
											local dCand = (cand - hrp.Position).Magnitude
											if dCand < bestD then
												bestD = dCand
												standPos = cand
											end
										end
									end
									if standPos then break end
								end
								standPos = standPos or Vector3.new(logCenter.X + idealDist, standY, logCenter.Z)
								if overlaps or hrp.Anchored then
									setCharNoclip(char, true)
									hrp.AssemblyLinearVelocity = Vector3.zero
									hrp.AssemblyAngularVelocity = Vector3.zero
									hrp.CFrame = CFrame.lookAt(standPos, Vector3.new(logCenter.X, standPos.Y, logCenter.Z))
									RunService.Heartbeat:Wait()
									if not Hub.Config.NoclipEnabled then
										setCharNoclip(char, false)
									end
								else
									moveToPosition(standPos, false, 0.75)
								end
							end
							local _, curHrp = getCharParts()
							if curHrp and cfg.MoveMode ~= "Physics Walk" then
								local flatLook = Vector3.new(logCenter.X - curHrp.Position.X, 0, logCenter.Z - curHrp.Position.Z)
								if flatLook.Magnitude > 0.5 and curHrp.CFrame.LookVector:Dot(flatLook.Unit) < 0.7 then
									curHrp.CFrame = CFrame.lookAt(curHrp.Position, curHrp.Position + flatLook)
								end
							end
							local axe = equipToolByTagOrName("EggGameAxe", "Axe")
							if os.clock() - Hub.State.LastTrain >= (EgTrees.HitCooldown or 0.35) then
								Hub.State.LastTrain = os.clock()
								if Rem.TrainHit then
									pcall(function() Rem.TrainHit:FireServer() end)
								end
								if axe then
									pcall(function() axe:Activate() end)
								end
							end
						end
					end
				end
			end
		end
		task.wait(0.06)
	end
end)

task.spawn(function()
	while Hub.Active do
		local cfg = Hub.Config
		if cfg.AutoBatAura and Rem.BatSwing and Rem.BatHit then
			local char, hrp, hum = getCharParts()
			if char and hrp and hum and hum.Health > 0 and LocalPlayer:GetAttribute("CarriedFruit") == nil and LocalPlayer:GetAttribute("CarriedGift") == nil then
				local now = os.clock()
				local cd = (EgConfig.Bat and EgConfig.Bat.Cooldown) or 1.0
				if now - Hub.State.LastBat >= cd then
					local myPlot = getMyPlot()
					local plotPlate = myPlot and myPlot:FindFirstChild("Plate")
					local targetPlayer, targetHrp = nil, nil
					local maxRange = math.clamp(cfg.BatRange, 6, (EgConfig.Bat and EgConfig.Bat.Range or 7) + (EgConfig.Bat and EgConfig.Bat.HitLeeway or 6))
					local bestD = maxRange
					for _, p in ipairs(Players:GetPlayers()) do
						if p ~= LocalPlayer and p.Character and p:GetAttribute("TutorialShield") ~= true and p:GetAttribute("TutorialStep") == nil and (Hub.State.BatTargetImmuneUntil[p] or 0) <= now then
							local eHrp = p.Character:FindFirstChild("HumanoidRootPart")
							local eHum = p.Character:FindFirstChildOfClass("Humanoid")
							if eHrp and eHum and eHum.Health > 0 and not eHum.PlatformStand and not eHrp:FindFirstChild("Knockdown") then
								if isInPvPZone(eHrp.Position) then
									local d = (eHrp.Position - hrp.Position).Magnitude
									if d <= bestD then
										local okMode = true
										if cfg.BatTargetMode == "Fruit Carriers" then
											okMode = p:GetAttribute("CarriedFruit") ~= nil or p:GetAttribute("CarriedGift") ~= nil
										elseif cfg.BatTargetMode == "Near My Plot" and plotPlate then
											okMode = (eHrp.Position - plotPlate.Position).Magnitude <= 90
										end
										if okMode then
											bestD = d
											targetPlayer = p
											targetHrp = eHrp
										end
									end
								end
							end
						end
					end
					if targetPlayer and targetHrp then
						local prevTool = char:FindFirstChildOfClass("Tool")
						local prevIsAxe = prevTool and CollectionService:HasTag(prevTool, "EggGameAxe")
						equipToolByTagOrName("EggGameBat", "Bat")
						if cfg.MoveMode ~= "Physics Walk" then
							local flatLook = Vector3.new(targetHrp.Position.X - hrp.Position.X, 0, targetHrp.Position.Z - hrp.Position.Z)
							if flatLook.Magnitude > 0.3 then
								hrp.CFrame = CFrame.lookAt(hrp.Position, hrp.Position + flatLook)
							end
						end
						Hub.State.LastBat = now
						local fallDur = (EgConfig.Bat and EgConfig.Bat.FallSeconds) or 1.8
						local immDur = (EgConfig.Bat and EgConfig.Bat.ImmuneAfter) or 0.5
						Hub.State.BatTargetImmuneUntil[targetPlayer] = now + fallDur + immDur - 0.1
						if char:GetAttribute("MountRidden") then
							char:SetAttribute("MountAttackLocal", now)
						end
						pcall(function() Rem.BatSwing:FireServer() end)
						pcall(function() Rem.BatHit:FireServer(targetPlayer) end)
						if prevIsAxe and cfg.AutoChop then
							task.delay(0.22, function()
								if Hub.Active and Hub.Config.AutoChop and LocalPlayer:GetAttribute("CarriedFruit") == nil then
									equipToolByTagOrName("EggGameAxe", "Axe")
								end
							end)
						end
					end
				end
			end
		end

		if cfg.AutoTitanFight and Rem.GiantEggTitanHit then
			local _, hrp, hum = getCharParts()
			local ge = ReplicatedStorage:FindFirstChild("GiantEgg")
			if hrp and hum and hum.Health > 0 and ge and ge:GetAttribute("Phase") == "Titan" then
				local spot = Vector3.new(70, 3.2, 0)
				local atk = type(ShTitanAttacks.decode) == "function" and ShTitanAttacks.decode(ge:GetAttribute("TitanAttack")) or nil
				if type(atk) == "table" and atk.kind == "Slam" then
					if (hrp.Position - spot).Magnitude < 24 then
						hum:MoveTo(spot + Vector3.new(-30, 0, 0))
					end
				elseif (hrp.Position - spot).Magnitude > 22 then
					moveToPosition(spot + Vector3.new(12, 0, 0), false, 3)
				end
				local stage = type(ShTitanAttacks.stageOf) == "function" and ShTitanAttacks.stageOf(ge, workspace:GetServerTimeNow()) or "Fight"
				if stage == "Fight" or stage == "Kneel" then
					equipToolByTagOrName("EggGameAxe", "Axe")
					if os.clock() - Hub.State.LastTitanHit >= 0.35 then
						Hub.State.LastTitanHit = os.clock()
						pcall(function() Rem.GiantEggTitanHit:FireServer() end)
					end
					if type(atk) == "table" and atk.kind == "Quake" then
						hum:ChangeState(Enum.HumanoidStateType.Jumping)
					end
				end
			end
		end
		task.wait(0.2)
	end
end)

task.spawn(function()
	while Hub.Active do
		local cfg = Hub.Config
		local now = os.clock()
		local plot = getMyPlot()

		if cfg.AutoMoonEgg and plot and Rem.MoonEgg and now - Hub.State.LastMoonEgg >= 3 then
			local me = plot:FindFirstChild("MoonEgg")
			local ends = me and me:GetAttribute("Ends")
			if type(ends) == "number" and ends <= workspace:GetServerTimeNow() and me:GetAttribute("Opening") ~= true then
				Hub.State.LastMoonEgg = now
				pcall(function() Rem.MoonEgg:FireServer("open") end)
			end
		end

		if cfg.AutoEquipBest and Rem.EquipBestPets and now - Hub.State.LastEquipBest >= 10 then
			Hub.State.LastEquipBest = now
			pcall(function() Rem.EquipBestPets:FireServer() end)
		end

		if cfg.AutoUpgradeAll and plot and now - Hub.State.LastUpgrade >= 2 then
			local cash = getCash()
			local spent = false
			local trSign = plot:FindFirstChild("Base") and plot.Base:FindFirstChild("Training") and plot.Base.Training:FindFirstChild("TrainingSign")
			if trSign and Rem.TrainUpgrade then
				local pr = trSign:GetAttribute("Price")
				if type(pr) == "number" and pr > 0 and cash >= pr then
					pcall(function() Rem.TrainUpgrade:FireServer() end)
					cash -= pr
					spent = true
				end
			end
			local incs = plot:FindFirstChild("Incubators")
			if incs then
				local penSign = incs:FindFirstChild("PenSign")
				if penSign and Rem.UpgradePen then
					local pr = penSign:GetAttribute("Price")
					if type(pr) == "number" and pr > 0 and cash >= pr then
						pcall(function() Rem.UpgradePen:FireServer() end)
						cash -= pr
						spent = true
					end
				end
				if Rem.UpgradeIncubator then
					for _, ch in ipairs(incs:GetChildren()) do
						if ch.Name:sub(1, 11) == "UpgradeSign" then
							local slot = ch:GetAttribute("Slot")
							local pr = ch:GetAttribute("Price")
							if type(slot) == "number" and type(pr) == "number" and pr > 0 and cash >= pr then
								pcall(function() Rem.UpgradeIncubator:FireServer(slot) end)
								cash -= pr
								spent = true
							end
						end
					end
				end
			end
			if spent then
				Hub.State.LastUpgrade = now
			end
		end

		if cfg.AutoSellPets and Rem.SellPets and now - Hub.State.LastSell >= 3 then
			local toSell = {}
			local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
			for _, cont in ipairs({ bp, LocalPlayer.Character }) do
				if cont then
					for _, t in ipairs(cont:GetChildren()) do
						if t:IsA("Tool") and type(t:GetAttribute("PetId")) == "string" and not isPetProtected(t) then
							table.insert(toSell, t:GetAttribute("PetId"))
						end
					end
				end
			end
			if #toSell > 0 then
				Hub.State.LastSell = now
				pcall(function() Rem.SellPets:FireServer(toSell) end)
			end
		end

		if cfg.AutoSnowman and Rem.Snowman then
			local snEnds = tonumber(ReplicatedStorage:GetAttribute("SnowmanEnds")) or (ShSnowman.Ends or 0)
			if snEnds == 0 or workspace:GetServerTimeNow() < snEnds then
				local parts = type(ShSnowman.Parts) == "table" and ShSnowman.Parts or {}
				local curPart = (tonumber(LocalPlayer:GetAttribute("SnowParts")) or 0) + 1
				local reqSnow = parts[curPart] and parts[curPart].Snow
				local snow = tonumber(LocalPlayer:GetAttribute("Snow")) or 0
				if type(reqSnow) == "number" and snow >= reqSnow then
					pcall(function() Rem.Snowman:FireServer("Rebuild") end)
				end
			end
		end

		if cfg.AutoClaimQuests and Rem.ClaimQuest then
			local qRaw = LocalPlayer:GetAttribute("Quests")
			if type(qRaw) == "string" then
				local ok, qList = pcall(HttpService.JSONDecode, HttpService, qRaw)
				if ok and type(qList) == "table" then
					for _, q in ipairs(qList) do
						if type(q) == "table" and q.done == true and type(q.id) == "string" then
							pcall(function() Rem.ClaimQuest:FireServer(q.id) end)
						end
					end
				end
			end
		end

		if cfg.AutoClaimRewards then
			if Rem.FreeGift and LocalPlayer:GetAttribute("FreeGiftClaimed") ~= true and now - Hub.State.LastFreeGift >= 12 then
				local chest = workspace:FindFirstChild("Lobby") and workspace.Lobby:FindFirstChild("FreeGiftChest")
				local _, hrp = getCharParts()
				if chest and hrp and (hrp.Position - chest:GetPivot().Position).Magnitude <= 35 then
					Hub.State.LastFreeGift = now
					pcall(function() Rem.FreeGift:FireServer("claim") end)
				end
			end
			if Rem.Daily then
				local dn = LocalPlayer:GetAttribute("DailyNext")
				if type(dn) == "number" and dn <= workspace:GetServerTimeNow() then
					pcall(function() Rem.Daily:InvokeServer("claim") end)
				end
			end
		end

		if cfg.AutoClaimIndex and Rem.ClaimIndex and (tonumber(LocalPlayer:GetAttribute("Hatched")) or 0) > 0 then
			local claimedSet = {}
			local rawIdx = LocalPlayer:GetAttribute("IndexClaimed")
			if type(rawIdx) == "string" then
				local ok, parsed = pcall(HttpService.JSONDecode, HttpService, rawIdx)
				if ok and type(parsed) == "table" then
					for _, k in ipairs(parsed) do
						claimedSet[tostring(k)] = true
					end
				end
			end
			for _, tier in ipairs(EgConfig.Tiers or {}) do
				if not claimedSet[tier] and now - (Hub.State.IndexAttemptedAt[tier] or 0) >= 25 then
					Hub.State.IndexAttemptedAt[tier] = now
					pcall(function() Rem.ClaimIndex:FireServer(tier) end)
					break
				end
			end
		end

		if cfg.AutoBuyAxe and Rem.AxeShop and EgConfig.Axes and EgConfig.Axes.List then
			local tp = tonumber(LocalPlayer:GetAttribute("TimePoints")) or 0
			local lvl = math.floor(tonumber(LocalPlayer:GetAttribute("AxeLevel")) or 0)
			local nextIdx = lvl + 1
			local axeInfo = EgConfig.Axes.List[nextIdx]
			if axeInfo and type(axeInfo.Price) == "number" and tp >= axeInfo.Price then
				local ok, bought = pcall(function() return Rem.AxeShop:InvokeServer("Buy", nextIdx) end)
				if ok and bought == true then
					pcall(function() return Rem.AxeShop:InvokeServer("Equip", nextIdx) end)
				end
			end
		end

		if cfg.AutoBuyTrail and Rem.Trail and type(ShConfig.Trails) == "table" and now - Hub.State.LastTrailCheck >= 2.5 then
			local ownedSet = {}
			local rawTrails = LocalPlayer:GetAttribute("Trails")
			if type(rawTrails) == "string" then
				local ok, parsed = pcall(HttpService.JSONDecode, HttpService, rawTrails)
				if ok and type(parsed) == "table" then
					for _, k in ipairs(parsed) do
						ownedSet[tostring(k)] = true
					end
				end
			end
			local cash = getCash()
			local bestOwnedKey = nil
			local nextTrail = nil
			for _, tr in ipairs(ShConfig.Trails) do
				if type(tr) == "table" and type(tr.Key) == "string" then
					if ownedSet[tr.Key] then
						bestOwnedKey = tr.Key
					elseif not nextTrail and type(tr.Price) == "number" then
						nextTrail = tr
					end
				end
			end
			if nextTrail and cash >= nextTrail.Price then
				Hub.State.LastTrailCheck = now
				pcall(function() Rem.Trail:FireServer("buy", nextTrail.Key) end)
				local buyKey = nextTrail.Key
				task.delay(0.35, function()
					if Hub.Active and Rem.Trail then
						pcall(function() Rem.Trail:FireServer("wear", buyKey) end)
					end
				end)
			elseif bestOwnedKey and LocalPlayer:GetAttribute("TrailLook") ~= bestOwnedKey then
				Hub.State.LastTrailCheck = now
				pcall(function() Rem.Trail:FireServer("wear", bestOwnedKey) end)
			end
		end
		task.wait(2.0)
	end
end)

genv.VeronHub_Cleanup = function()
	Hub.Active = false
	stopAllFeatures()
	for _, conn in ipairs(Hub.Connections) do
		pcall(function() conn:Disconnect() end)
	end
	table.clear(Hub.Connections)
	for part, orig in pairs(Hub.State.OriginalGateCollide) do
		if part and part.Parent then
			pcall(function() part.CanCollide = orig end)
		end
	end
	table.clear(Hub.State.OriginalGateCollide)
	if EspFolder and EspFolder.Parent then
		pcall(function() EspFolder:Destroy() end)
	end
	if ToggleGui and ToggleGui.Parent then
		pcall(function() ToggleGui:Destroy() end)
	end
	if logoEditable then
		pcall(function() logoEditable:Destroy() end)
		logoEditable = nil
	end
	genv.VeronHub = nil
	elevateThread()
	pcall(function()
		if Window and type(Window.Unload) == "function" then
			Window:Unload()
		end
	end)
end

Window:Notify({
	title = "VeronHub",
	content = "VeronHub berhasil dimuat! Tekan RightAlt untuk buka/tutup.",
	duration = 3,
})
