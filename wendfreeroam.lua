-- WEND STORE | FREECAM + GUI HIDER (Clean & Lightweight)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local guiName = "WEND_FreeCam_GuiHide"
if playerGui:FindFirstChild(guiName) then
	playerGui[guiName]:Destroy()
end

local IMAGE_ID = "rbxassetid://114362558590715"
local DISCORD_INVITE = "https://discord.gg/8v543YKURs"

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = guiName
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = playerGui

-- Floating Reopen Button
local OpenBtn = Instance.new("TextButton")
OpenBtn.Size = UDim2.new(0, 115, 0, 36)
OpenBtn.Position = UDim2.new(0, 16, 0.5, -18)
OpenBtn.BackgroundColor3 = Color3.fromRGB(16, 16, 22)
OpenBtn.TextColor3 = Color3.fromRGB(0, 200, 255)
OpenBtn.Font = Enum.Font.GothamBlack
OpenBtn.TextSize = 13
OpenBtn.Text = "OPEN WEND"
OpenBtn.Visible = false
OpenBtn.Parent = ScreenGui
Instance.new("UICorner", OpenBtn).CornerRadius = UDim.new(0, 9)
local openStroke = Instance.new("UIStroke", OpenBtn)
openStroke.Color = Color3.fromRGB(0, 200, 255)
openStroke.Thickness = 1.4

-- Main Window
local FULL_SIZE = UDim2.new(0, 520, 0, 355)
local MIN_SIZE = UDim2.new(0, 520, 0, 42)

local MainFrame = Instance.new("Frame")
MainFrame.Size = FULL_SIZE
MainFrame.Position = UDim2.new(0.5, -260, 0.5, -177)
MainFrame.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 14)

local mainStroke = Instance.new("UIStroke", MainFrame)
mainStroke.Color = Color3.fromRGB(0, 200, 255)
mainStroke.Thickness = 1.5

local BgImage = Instance.new("ImageLabel")
BgImage.Size = UDim2.new(1, 0, 1, 0)
BgImage.BackgroundTransparency = 1
BgImage.Image = IMAGE_ID
BgImage.ScaleType = Enum.ScaleType.Stretch
BgImage.ZIndex = 1
BgImage.Parent = MainFrame
Instance.new("UICorner", BgImage).CornerRadius = UDim.new(0, 14)

local DarkOverlay = Instance.new("Frame")
DarkOverlay.Size = UDim2.new(1, 0, 1, 0)
DarkOverlay.BackgroundColor3 = Color3.fromRGB(8, 8, 12)
DarkOverlay.BackgroundTransparency = 0.68
DarkOverlay.BorderSizePixel = 0
DarkOverlay.ZIndex = 2
DarkOverlay.Parent = MainFrame
Instance.new("UICorner", DarkOverlay).CornerRadius = UDim.new(0, 14)

-- Top Bar
local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 42)
TopBar.BackgroundColor3 = Color3.fromRGB(16, 16, 22)
TopBar.BackgroundTransparency = 0.45
TopBar.BorderSizePixel = 0
TopBar.ZIndex = 4
TopBar.Parent = MainFrame
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 14)

local StatusLbl = Instance.new("TextLabel")
StatusLbl.Size = UDim2.new(0, 360, 0, 26)
StatusLbl.Position = UDim2.new(0, 12, 0.5, -13)
StatusLbl.BackgroundColor3 = Color3.fromRGB(22, 22, 30)
StatusLbl.BackgroundTransparency = 0.25
StatusLbl.TextColor3 = Color3.fromRGB(220, 235, 255)
StatusLbl.Font = Enum.Font.GothamBold
StatusLbl.TextSize = 11
StatusLbl.TextXAlignment = Enum.TextXAlignment.Left
StatusLbl.Text = "   FREECAM: OFF  |  GUI: SHOWN"
StatusLbl.ZIndex = 5
StatusLbl.Parent = TopBar
Instance.new("UICorner", StatusLbl).CornerRadius = UDim.new(0, 7)

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 30, 0, 26)
MinBtn.Position = UDim2.new(1, -72, 0.5, -13)
MinBtn.BackgroundColor3 = Color3.fromRGB(32, 32, 42)
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 16
MinBtn.Text = "-"
MinBtn.ZIndex = 5
MinBtn.Parent = TopBar
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 6)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 26)
CloseBtn.Position = UDim2.new(1, -36, 0.5, -13)
CloseBtn.BackgroundColor3 = Color3.fromRGB(205, 45, 60)
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 13
CloseBtn.Text = "X"
CloseBtn.ZIndex = 5
CloseBtn.Parent = TopBar
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 6)

-- Body
local BodyFrame = Instance.new("Frame")
BodyFrame.Size = UDim2.new(1, 0, 1, -42)
BodyFrame.Position = UDim2.new(0, 0, 0, 42)
BodyFrame.BackgroundTransparency = 1
BodyFrame.ZIndex = 4
BodyFrame.Parent = MainFrame

local List = Instance.new("ScrollingFrame")
List.Size = UDim2.new(1, -24, 1, -16)
List.Position = UDim2.new(0, 12, 0, 8)
List.BackgroundTransparency = 1
List.ScrollBarThickness = 4
List.CanvasSize = UDim2.new(0, 0, 0, 0)
List.ZIndex = 5
List.Parent = BodyFrame

local lay = Instance.new("UIListLayout")
lay.Padding = UDim.new(0, 8)
lay.Parent = List
lay:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
	List.CanvasSize = UDim2.new(0, 0, 0, lay.AbsoluteContentSize.Y + 12)
end)

local function addBtn(text, cb)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, 0, 0, 38)
	b.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
	b.BackgroundTransparency = 0.2
	b.TextColor3 = Color3.fromRGB(255, 255, 255)
	b.Font = Enum.Font.GothamBold
	b.TextSize = 13
	b.Text = text
	b.ZIndex = 6
	b.Parent = List
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
	b.MouseButton1Click:Connect(function() if cb then cb(b) end end)
	return b
end

-- ==========================================
-- FREECAM + GUI HIDER LOGIC
-- ==========================================
local freeCamOn = false
local guiHidden = false
local savedGuis = {}
local camPos = Vector3.zero
local camYaw, camPitch = 0, 0
local camConn = nil

local function updateStatus()
	StatusLbl.Text = string.format(
		"   FREECAM: %s  |  GUI: %s",
		freeCamOn and "ON" or "OFF",
		guiHidden and "HIDDEN" or "SHOWN"
	)
end

local function stopFreeCam()
	freeCamOn = false
	if camConn then
		camConn:Disconnect()
		camConn = nil
	end
	local cam = Workspace.CurrentCamera
	if cam then
		pcall(function()
			cam.CameraType = Enum.CameraType.Custom
			local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
			if hum then cam.CameraSubject = hum end
		end)
	end
	updateStatus()
end

local function startFreeCam()
	stopFreeCam()
	freeCamOn = true
	local cam = Workspace.CurrentCamera
	if cam then
		camPos = cam.CFrame.Position
		local _, y, x = cam.CFrame:ToEulerAnglesYXZ()
		camYaw, camPitch = y, x
		pcall(function() cam.CameraType = Enum.CameraType.Scriptable end)
	end

	camConn = RunService.RenderStepped:Connect(function(dt)
		if not freeCamOn then return end
		cam = Workspace.CurrentCamera
		if not cam then return end

		local rot = CFrame.fromEulerAnglesYXZ(camPitch, camYaw, 0)
		local dir = Vector3.zero
		if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += rot.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= rot.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir += rot.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir -= rot.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0, 1, 0) end
		if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.new(0, 1, 0) end

		local speed = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) and 90 or 35
		if dir.Magnitude > 0 then
			camPos += dir.Unit * speed * dt
		end
		pcall(function() cam.CFrame = CFrame.new(camPos) * rot end)
	end)

	updateStatus()
end

UserInputService.InputChanged:Connect(function(inp, gp)
	if freeCamOn and not gp and inp.UserInputType == Enum.UserInputType.MouseMovement then
		camYaw -= inp.Delta.X * 0.0035
		camPitch = math.clamp(camPitch - inp.Delta.Y * 0.0035, math.rad(-85), math.rad(85))
	end
end)

local function setGameGuiHidden(hide)
	guiHidden = hide
	if hide then
		savedGuis = {}
		for _, g in ipairs(playerGui:GetChildren()) do
			if g:IsA("ScreenGui") and g ~= ScreenGui then
				savedGuis[g] = g.Enabled
				pcall(function() g.Enabled = false end)
			end
		end
	else
		for g, prev in pairs(savedGuis) do
			if g and g.Parent then
				pcall(function() g.Enabled = prev end)
			end
		end
		savedGuis = {}
	end
	updateStatus()
end

addBtn("Toggle FreeCam (WASD + Space/Ctrl)", function(b)
	if freeCamOn then
		stopFreeCam()
		b.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
	else
		startFreeCam()
		b.BackgroundColor3 = Color3.fromRGB(22, 118, 78)
	end
end)

addBtn("Hide / Show Game GUIs", function(b)
	if guiHidden then
		setGameGuiHidden(false)
		b.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
	else
		setGameGuiHidden(true)
		b.BackgroundColor3 = Color3.fromRGB(22, 118, 78)
	end
end)

addBtn("Hide WEND Window (RightShift to Show)", function()
	MainFrame.Visible = false
	OpenBtn.Visible = true
end)

addBtn("Copy Discord Link", function(b)
	if setclipboard then pcall(setclipboard, DISCORD_INVITE) end
	b.Text = "Copied!"
	task.wait(0.8)
	b.Text = "Copy Discord Link"
end)

local minimized = false
MinBtn.MouseButton1Click:Connect(function()
	minimized = not minimized
	BodyFrame.Visible = not minimized
	MainFrame.Size = minimized and MIN_SIZE or FULL_SIZE
	MinBtn.Text = minimized and "+" or "-"
end)

CloseBtn.MouseButton1Click:Connect(function()
	MainFrame.Visible = false
	OpenBtn.Visible = true
end)

OpenBtn.MouseButton1Click:Connect(function()
	MainFrame.Visible = true
	OpenBtn.Visible = false
	if minimized then
		minimized = false
		BodyFrame.Visible = true
		MainFrame.Size = FULL_SIZE
		MinBtn.Text = "-"
	end
end)

UserInputService.InputBegan:Connect(function(inp, gp)
	if not gp and inp.KeyCode == Enum.KeyCode.RightShift then
		local show = not MainFrame.Visible
		MainFrame.Visible = show
		OpenBtn.Visible = not show
	end
end)