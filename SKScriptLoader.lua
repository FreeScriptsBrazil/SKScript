--// JV - SCRIPT (RECRIADO IGUAL AO VÍDEO)

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

---------------------------------------------------
-- GUI
---------------------------------------------------
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game.CoreGui
ScreenGui.Name = "JVScriptHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true

local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 360, 0, 245)
Main.Position = UDim2.new(0.5, -180, 0.5, -120)
Main.BackgroundColor3 = Color3.fromRGB(15,15,15)
Main.BorderSizePixel = 0
Main.Active = true

local cornerMain = Instance.new("UICorner", Main)
cornerMain.CornerRadius = UDim.new(0, 12)

---------------------------------------------------
-- TÍTULO
---------------------------------------------------
local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1, -20, 0, 40)
Title.Position = UDim2.new(0, 10, 0, 5)
Title.BackgroundTransparency = 1
Title.Text = "SK - SCRIPT" -- MUDE AQUI SE QUISER
Title.TextColor3 = Color3.fromRGB(220,220,220)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.TextXAlignment = Enum.TextXAlignment.Left

---------------------------------------------------
-- STATUS
---------------------------------------------------
local Status = Instance.new("TextLabel", Main)
Status.Size = UDim2.new(1, -20, 0, 25)
Status.Position = UDim2.new(0, 10, 0, 45)
Status.BackgroundTransparency = 1
Status.Text = "Posição salva: nenhuma"
Status.TextColor3 = Color3.fromRGB(200,200,200)
Status.Font = Enum.Font.Gotham
Status.TextSize = 14
Status.TextXAlignment = Enum.TextXAlignment.Left

---------------------------------------------------
-- FUNÇÃO BOTÃO
---------------------------------------------------
local function CreateButton(text, y)
	local btn = Instance.new("TextButton", Main)
	btn.Size = UDim2.new(0.9, 0, 0, 40)
	btn.Position = UDim2.new(0.05, 0, 0, y)
	btn.BackgroundColor3 = Color3.fromRGB(145, 70, 255)
	btn.Text = text
	btn.TextColor3 = Color3.fromRGB(255,255,255)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 15
	btn.BorderSizePixel = 0
	
	local corner = Instance.new("UICorner", btn)
	corner.CornerRadius = UDim.new(0, 8)
	
	btn.MouseEnter:Connect(function()
		btn.BackgroundColor3 = Color3.fromRGB(165, 100, 255)
	end)
	btn.MouseLeave:Connect(function()
		btn.BackgroundColor3 = Color3.fromRGB(145, 70, 255)
	end)

	return btn
end

---------------------------------------------------
-- BOTÕES
---------------------------------------------------
local SaveBtn = CreateButton("Salvar posição", 80)
local TpBtn = CreateButton("Teleportar", 135)
local CrashBtn = CreateButton("Crash Server", 190)

---------------------------------------------------
-- MOVER HUB
---------------------------------------------------
local dragging = false
local dragStart
local startPos

Main.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = input.Position
		startPos = Main.Position
	end
end)

Main.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)

UIS.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = input.Position - dragStart
		Main.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end
end)

---------------------------------------------------
-- SISTEMA DE SALVAR POSIÇÃO
---------------------------------------------------
local savedCFrame = nil

SaveBtn.MouseButton1Click:Connect(function()
	local char = LocalPlayer.Character
	if char and char:FindFirstChild("HumanoidRootPart") then
		savedCFrame = char.HumanoidRootPart.CFrame
		Status.Text = "Posição salva: OK ✅"
	end
end)

TpBtn.MouseButton1Click:Connect(function()
	local char = LocalPlayer.Character
	if savedCFrame and char and char:FindFirstChild("HumanoidRootPart") then
		char.HumanoidRootPart.CFrame = savedCFrame
	end
end)

---------------------------------------------------
-- SIMULAR CRASH (VISUAL)
---------------------------------------------------
local function getNearestPlayer()
	local closest = nil
	local shortest = math.huge

	if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
		return nil
	end

	for _, plr in pairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
			local dist = (plr.Character.HumanoidRootPart.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
			if dist < shortest then
				shortest = dist
				closest = plr
			end
		end
	end

	return closest
end

CrashBtn.MouseButton1Click:Connect(function()
	local target = getNearestPlayer()

	if target and target.Character then
		for _, v in pairs(target.Character:GetDescendants()) do
			if v:IsA("BasePart") then
				v.Anchored = true
				v.Transparency = 1
			end
		end

		if target.Character:FindFirstChild("Humanoid") then
			target.Character.Humanoid.Health = 0
		end

		Status.Text = "Crash simulado no player mais próximo ⚠️"
	else
		Status.Text = "Nenhum player por perto"
	end
end)
