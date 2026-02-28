-- MODEL FATAL BY SWX SILVA
-- OTIMIZADO PARA DELTA / MOBILE

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local KEY_CORRETA = "swxsilva"

-- REMOVER GUIS ANTIGAS SE RE-EXECUTAR
if player.PlayerGui:FindFirstChild("ModelFatalSystem") then
	player.PlayerGui.ModelFatalSystem:Destroy()
end

local screenGui = Instance.new("ScreenGui", player.PlayerGui)
screenGui.Name = "ModelFatalSystem"
screenGui.ResetOnSpawn = false

-------------------------------------------------------
-- TELA DE LOGIN (ESTILO DELTA)
-------------------------------------------------------
local loginFrame = Instance.new("Frame", screenGui)
loginFrame.Size = UDim2.new(0, 280, 0, 220)
loginFrame.Position = UDim2.new(0.5, -140, 0.5, -110)
loginFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
loginFrame.BorderSizePixel = 2
loginFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
Instance.new("UICorner", loginFrame)

local loginTitle = Instance.new("TextLabel", loginFrame)
loginTitle.Text = "LOGIN - MODEL FATAL"
loginTitle.Size = UDim2.new(1, 0, 0, 40)
loginTitle.TextColor3 = Color3.fromRGB(0, 85, 255)
loginTitle.Font = Enum.Font.GothamBold
loginTitle.TextSize = 16
loginTitle.BackgroundTransparency = 1

local keyInput = Instance.new("TextBox", loginFrame)
keyInput.PlaceholderText = "Insira a Key..."
keyInput.Text = ""
keyInput.Size = UDim2.new(0.85, 0, 0, 35)
keyInput.Position = UDim2.new(0.075, 0, 0.25, 0)
keyInput.BackgroundColor3 = Color3.fromRGB(240, 240, 240)
keyInput.TextColor3 = Color3.fromRGB(0, 0, 0)
keyInput.Font = Enum.Font.Gotham
Instance.new("UICorner", keyInput)

local confirmBtn = Instance.new("TextButton", loginFrame)
confirmBtn.Text = "CONFIRMAR"
confirmBtn.Size = UDim2.new(0.85, 0, 0, 35)
confirmBtn.Position = UDim2.new(0.075, 0, 0.45, 0)
confirmBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 0)
confirmBtn.TextColor3 = Color3.new(1, 1, 1)
confirmBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", confirmBtn)

local tiktokBtn = Instance.new("TextButton", loginFrame)
tiktokBtn.Text = "TIKTOK"
tiktokBtn.Size = UDim2.new(0.85, 0, 0, 35)
tiktokBtn.Position = UDim2.new(0.075, 0, 0.65, 0)
tiktokBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
tiktokBtn.TextColor3 = Color3.new(1, 1, 1)
tiktokBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", tiktokBtn)

local authorText = Instance.new("TextLabel", loginFrame)
authorText.Text = "by swx Silva"
authorText.Size = UDim2.new(1, 0, 0, 20)
authorText.Position = UDim2.new(0, 0, 0.85, 0)
authorText.TextColor3 = Color3.fromRGB(130, 0, 255)
authorText.BackgroundTransparency = 1
authorText.Font = Enum.Font.Gotham
authorText.TextSize = 11

-------------------------------------------------------
-- PAINEL PRINCIPAL (MODEL FATAL)
-------------------------------------------------------
local mainFrame = Instance.new("Frame", screenGui)
mainFrame.Size = UDim2.new(0, 240, 0, 130)
mainFrame.Position = UDim2.new(0.5, -120, 0.4, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
mainFrame.BorderSizePixel = 2
mainFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
mainFrame.Visible = false
Instance.new("UICorner", mainFrame)

local titleBar = Instance.new("Frame", mainFrame)
titleBar.Size = UDim2.new(1, 0, 0, 30)
titleBar.BackgroundColor3 = Color3.fromRGB(235, 235, 235)
titleBar.BorderSizePixel = 1
titleBar.BorderColor3 = Color3.fromRGB(0, 0, 0)

local titleLabel = Instance.new("TextLabel", titleBar)
titleLabel.Text = "MODEL FATAL"
titleLabel.Size = UDim2.new(0, 100, 1, 0)
titleLabel.Position = UDim2.new(0, 8, 0, 0)
titleLabel.TextColor3 = Color3.fromRGB(0, 85, 255)
titleLabel.BackgroundTransparency = 1
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 14

local creditLabel = Instance.new("TextLabel", titleBar)
creditLabel.Text = "by swx Silva"
creditLabel.Size = UDim2.new(0, 60, 1, 0)
creditLabel.Position = UDim2.new(0, 105, 0, 1)
creditLabel.TextColor3 = Color3.fromRGB(130, 0, 255)
creditLabel.BackgroundTransparency = 1
creditLabel.Font = Enum.Font.Gotham
creditLabel.TextSize = 9

local closeBtn = Instance.new("TextButton", titleBar)
closeBtn.Text = "X"
closeBtn.Position = UDim2.new(1, -25, 0, 2)
closeBtn.Size = UDim2.new(0, 22, 0, 22)
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
closeBtn.TextColor3 = Color3.new(1, 1, 1)

local miniBtn = Instance.new("TextButton", titleBar)
miniBtn.Text = "-"
miniBtn.Position = UDim2.new(1, -50, 0, 2)
miniBtn.Size = UDim2.new(0, 22, 0, 22)
miniBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
miniBtn.TextColor3 = Color3.new(1, 1, 1)

local godBtn = Instance.new("TextButton", mainFrame)
godBtn.Text = "GOD MODE: OFF"
godBtn.Size = UDim2.new(0.85, 0, 0, 40)
godBtn.Position = UDim2.new(0.075, 0, 0.45, 0)
godBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
godBtn.TextColor3 = Color3.new(1, 1, 1)
godBtn.Font = Enum.Font.GothamBold
godBtn.BorderSizePixel = 1
godBtn.BorderColor3 = Color3.fromRGB(0, 0, 0)
Instance.new("UICorner", godBtn)

-------------------------------------------------------
-- LÓGICA DO EXECUTOR
-------------------------------------------------------

tiktokBtn.MouseButton1Click:Connect(function()
	setclipboard("https://www.tiktok.com")
	authorText.Text = "LINK COPIADO!"
	wait(2)
	authorText.Text = "by swx Silva"
end)

confirmBtn.MouseButton1Click:Connect(function()
	if keyInput.Text == KEY_CORRETA then
		loginFrame.Visible = false
		mainFrame.Visible = true
	else
		keyInput.Text = ""
		keyInput.PlaceholderText = "KEY INVÁLIDA!"
	end
end)

local isActive = false
local visualClone = nil
local connection = nil

local function toggleGodMode()
	local char = player.Character
	if not char then return end
	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return end

	isActive = not isActive
	
	if isActive then
		godBtn.Text = "GOD MODE: ON"
		godBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 0)
		
		char.Archivable = true
		visualClone = char:Clone()
		char.Archivable = false
		visualClone.Parent = workspace
		
		root.CFrame = root.CFrame * CFrame.new(0, -10, 0)
		workspace.CurrentCamera.CameraSubject = visualClone:FindFirstChild("Humanoid")
		
		connection = RunService.Heartbeat:Connect(function()
			if visualClone and char:FindFirstChild("HumanoidRootPart") then
				visualClone.HumanoidRootPart.CFrame = root.CFrame * CFrame.new(0, 10, 0)
				visualClone.Humanoid:Move(char.Humanoid.MoveDirection)
				visualClone.Humanoid.Jump = char.Humanoid.Jump
			end
		end)
	else
		godBtn.Text = "GOD MODE: OFF"
		godBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
		
		if connection then connection:Disconnect() end
		if visualClone then visualClone:Destroy() end
		root.CFrame = root.CFrame * CFrame.new(0, 10, 0)
		workspace.CurrentCamera.CameraSubject = char:FindFirstChild("Humanoid")
	end
end

godBtn.MouseButton1Click:Connect(toggleGodMode)
closeBtn.MouseButton1Click:Connect(function() if isActive then toggleGodMode() end screenGui:Destroy() end)

local minimized = false
miniBtn.MouseButton1Click:Connect(function()
	minimized = not minimized
	mainFrame:TweenSize(minimized and UDim2.new(0, 240, 0, 30) or UDim2.new(0, 240, 0, 130), "Out", "Quart", 0.3, true)
	godBtn.Visible = not minimized
end)

-- SISTEMA DE DRAG (ARRASTAR) COMPATÍVEL COM CELULAR
local function makeDraggable(obj)
	local dragging = false
	local dragInput, dragStart, startPos
	obj.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true; dragStart = input.Position; startPos = obj.Position
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = input.Position - dragStart
			obj.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)
	obj.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
	end)
end

makeDraggable(loginFrame)
makeDraggable(mainFrame)
