--// SERVICES
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

--// GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game.CoreGui

local Main = Instance.new("Frame")
Main.Parent = ScreenGui
Main.Size = UDim2.new(0, 350, 0, 180)
Main.Position = UDim2.new(0.5, -175, 0.5, -90)
Main.BackgroundColor3 = Color3.fromRGB(10,10,10)
Main.BorderSizePixel = 0

Instance.new("UICorner", Main).CornerRadius = UDim.new(0,12)

local Stroke = Instance.new("UIStroke", Main)
Stroke.Thickness = 2
Stroke.Color = Color3.fromRGB(255,0,0)

-- TITLE
local Title = Instance.new("TextLabel")
Title.Parent = Main
Title.Size = UDim2.new(1,0,0,40)
Title.BackgroundTransparency = 1
Title.Text = "KAWATAN LAGGER"
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.GothamBold
Title.TextScaled = true

-- STATUS
local Status = Instance.new("TextLabel")
Status.Parent = Main
Status.Position = UDim2.new(0,15,0,45)
Status.Size = UDim2.new(1,-30,0,20)
Status.BackgroundTransparency = 1
Status.TextXAlignment = Enum.TextXAlignment.Left
Status.Font = Enum.Font.Code
Status.TextSize = 14

-- PROGRESS BG
local ProgressBG = Instance.new("Frame")
ProgressBG.Parent = Main
ProgressBG.Position = UDim2.new(0,15,0,80)
ProgressBG.Size = UDim2.new(1,-30,0,8)
ProgressBG.BackgroundColor3 = Color3.fromRGB(40,40,40)
ProgressBG.BorderSizePixel = 0
Instance.new("UICorner", ProgressBG).CornerRadius = UDim.new(1,0)

-- BAR
local Bar = Instance.new("Frame")
Bar.Parent = ProgressBG
Bar.Size = UDim2.new(0,0,1,0)
Bar.BorderSizePixel = 0
Instance.new("UICorner", Bar).CornerRadius = UDim.new(1,0)

-- BUTTON (display only)
local Button = Instance.new("TextLabel")
Button.Parent = Main
Button.Size = UDim2.new(1,-30,0,40)
Button.Position = UDim2.new(0,15,1,-55)
Button.Font = Enum.Font.GothamBold
Button.TextScaled = true
Button.BackgroundColor3 = Color3.fromRGB(20,20,20)
Button.TextColor3 = Color3.new(1,1,1)

Instance.new("UICorner", Button).CornerRadius = UDim.new(0,10)

local BtnStroke = Instance.new("UIStroke", Button)
BtnStroke.Thickness = 2

--========================
-- 🔴 LOADING STATE
--========================
local function LoadingState()
	Stroke.Color = Color3.fromRGB(255,0,0)
	BtnStroke.Color = Color3.fromRGB(255,0,0)

	Status.Text = "> SYSTEM_STATUS: STANDBY"
	Status.TextColor3 = Color3.fromRGB(150,150,150)

	Button.Text = "INITIALIZING..."
	Bar.BackgroundColor3 = Color3.fromRGB(255,0,0)
	Bar.Size = UDim2.new(0,0,1,0)
end

--========================
-- 🟢 COMPLETED STATE
--========================
local function CompletedState()
	Stroke.Color = Color3.fromRGB(0,255,150)
	BtnStroke.Color = Color3.fromRGB(0,255,150)

	Status.Text = "> LOG: SERVER LAGGED SUCCESSFULLY."
	Status.TextColor3 = Color3.fromRGB(0,255,150)

	Button.Text = "COMPLETED"
	Bar.BackgroundColor3 = Color3.fromRGB(0,255,150)
end

--========================
-- ▶ LOADING SYSTEM (LEBIH LAMA + REALISTIS)
--========================
local function StartLoading()
	LoadingState()

	local steps = {
		{0.15, "> SYSTEM_STATUS: BOOTING MODULES..."},
		{0.3,  "> SYSTEM_STATUS: CONNECTING..."},
		{0.5,  "> SYSTEM_STATUS: INJECTING SCRIPT..."},
		{0.7,  "> SYSTEM_STATUS: BYPASSING SECURITY..."},
		{0.9,  "> SYSTEM_STATUS: FINALIZING..."},
		{1,    "> SYSTEM_STATUS: COMPLETING..."}
	}

	for _, step in ipairs(steps) do
		local progress = step[1]
		local text = step[2]

		Status.Text = text

		local tween = TweenService:Create(
			Bar,
			TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
			{Size = UDim2.new(progress, 0, 1, 0)}
		)

		tween:Play()
		tween.Completed:Wait()
	end

	wait(0.5)
	CompletedState()
end

--========================
-- 🖱 DRAG SYSTEM
--========================
local dragging = false
local dragInput, startPos, startFramePos

Main.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		startPos = input.Position
		startFramePos = Main.Position

		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

Main.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement then
		dragInput = input
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		local delta = input.Position - startPos
		Main.Position = UDim2.new(
			startFramePos.X.Scale,
			startFramePos.X.Offset + delta.X,
			startFramePos.Y.Scale,
			startFramePos.Y.Offset + delta.Y
		)
	end
end)

-- RUN AUTO
task.spawn(StartLoading)
