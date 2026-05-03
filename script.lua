--[[
    Sistema de Aimbot com Interface Dark Theme
    Localização: StarterPlayerScripts ou StarterGui
--]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Camera = workspace.CurrentCamera

local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

-- Variáveis do sistema
local aimbotEnabled = false
local currentTarget = nil
local fovCircle = nil
local fovRadius = 150 -- Raio do FOV em pixels

-- Função para criar o Frame principal
local function CreateMainFrame()
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "AimbotGUI"
    screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    
    -- Frame principal
    local mainFrame = Instance.new("Frame")
    mainFrame.Name = "MainFrame"
    mainFrame.Size = UDim2.new(0, 300, 0, 400)
    mainFrame.Position = UDim2.new(0, 20, 0.5, -200)
    mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
    mainFrame.BackgroundTransparency = 0.05
    mainFrame.BorderSizePixel = 0
    mainFrame.Parent = screenGui
    
    -- Aplicar bordas arredondadas
    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(0, 12)
    uiCorner.Parent = mainFrame
    
    -- Sombra do frame
    local shadow = Instance.new("Frame")
    shadow.Name = "Shadow"
    shadow.Size = UDim2.new(1, 5, 1, 5)
    shadow.Position = UDim2.new(0, -2, 0, -2)
    shadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    shadow.BackgroundTransparency = 0.7
    shadow.BorderSizePixel = 0
    shadow.ZIndex = 0
    shadow.Parent = mainFrame
    
    local shadowCorner = Instance.new("UICorner")
    shadowCorner.CornerRadius = UDim.new(0, 12)
    shadowCorner.Parent = shadow
    
    -- Título
    local title = Instance.new("TextLabel")
    title.Name = "Title"
    title.Size = UDim2.new(1, 0, 0, 40)
    title.Position = UDim2.new(0, 0, 0, 0)
    title.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
    title.BackgroundTransparency = 0.1
    title.Text = "AIMBOT SYSTEM"
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.TextSize = 18
    title.Font = Enum.Font.GothamBold
    title.BorderSizePixel = 0
    title.Parent = mainFrame
    
    local titleCorner = Instance.new("UICorner")
    titleCorner.CornerRadius = UDim.new(0, 12)
    titleCorner.Parent = title
    
    -- Linha separadora
    local separator = Instance.new("Frame")
    separator.Size = UDim2.new(1, 0, 0, 1)
    separator.Position = UDim2.new(0, 0, 0, 40)
    separator.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
    separator.BorderSizePixel = 0
    separator.Parent = mainFrame
    
    return screenGui, mainFrame
end

-- Função para criar o botão Toggle estilizado
local function CreateToggleButton(parent)
    local toggleFrame = Instance.new("Frame")
    toggleFrame.Name = "ToggleButton"
    toggleFrame.Size = UDim2.new(0, 200, 0, 50)
    toggleFrame.Position = UDim2.new(0.5, -100, 0, 70)
    toggleFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
    toggleFrame.BackgroundTransparency = 0.2
    toggleFrame.BorderSizePixel = 0
    toggleFrame.Parent = parent
    
    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(0, 8)
    uiCorner.Parent = toggleFrame
    
    local toggleLabel = Instance.new("TextLabel")
    toggleLabel.Size = UDim2.new(0, 100, 1, 0)
    toggleLabel.Position = UDim2.new(0, 15, 0, 0)
    toggleLabel.BackgroundTransparency = 1
    toggleLabel.Text = "AIMBOT"
    toggleLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    toggleLabel.TextSize = 16
    toggleLabel.Font = Enum.Font.Gotham
    toggleLabel.TextXAlignment = Enum.TextXAlignment.Left
    toggleLabel.Parent = toggleFrame
    
    local toggleSwitch = Instance.new("Frame")
    toggleSwitch.Name = "Switch"
    toggleSwitch.Size = UDim2.new(0, 50, 0, 30)
    toggleSwitch.Position = UDim2.new(1, -60, 0.5, -15)
    toggleSwitch.BackgroundColor3 = Color3.fromRGB(80, 80, 85)
    toggleSwitch.BackgroundTransparency = 0.1
    toggleSwitch.BorderSizePixel = 0
    toggleSwitch.Parent = toggleFrame
    
    local switchCorner = Instance.new("UICorner")
    switchCorner.CornerRadius = UDim.new(1, 0)
    switchCorner.Parent = toggleSwitch
    
    local toggleCircle = Instance.new("Frame")
    toggleCircle.Name = "Circle"
    toggleCircle.Size = UDim2.new(0, 26, 0, 26)
    toggleCircle.Position = UDim2.new(0, 2, 0.5, -13)
    toggleCircle.BackgroundColor3 = Color3.fromRGB(220, 220, 220)
    toggleCircle.BorderSizePixel = 0
    toggleCircle.Parent = toggleSwitch
    
    local circleCorner = Instance.new("UICorner")
    circleCorner.CornerRadius = UDim.new(1, 0)
    circleCorner.Parent = toggleCircle
    
    -- Função de animação do toggle
    local function AnimateToggle(state)
        local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        
        if state then
            local bgTween = TweenService:Create(toggleSwitch, tweenInfo, {BackgroundColor3 = Color3.fromRGB(0, 200, 100)})
            local circleTween = TweenService:Create(toggleCircle, tweenInfo, {Position = UDim2.new(1, -28, 0.5, -13)})
            bgTween:Play()
            circleTween:Play()
        else
            local bgTween = TweenService:Create(toggleSwitch, tweenInfo, {BackgroundColor3 = Color3.fromRGB(80, 80, 85)})
            local circleTween = TweenService:Create(toggleCircle, tweenInfo, {Position = UDim2.new(0, 2, 0.5, -13)})
            bgTween:Play()
            circleTween:Play()
        end
    end
    
    -- Clique no toggle
    toggleFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            aimbotEnabled = not aimbotEnabled
            AnimateToggle(aimbotEnabled)
            
            -- Animação de clique
            local clickTween = TweenService:Create(toggleFrame, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(55, 55, 60)})
            clickTween:Play()
            clickTween.Completed:Connect(function()
                TweenService:Create(toggleFrame, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(45, 45, 50)}):Play()
            end)
            
            -- Mostrar/esconder FOV
            if aimbotEnabled then
                CreateFOVCircle()
            else
                if fovCircle then fovCircle:Destroy() end
                currentTarget = nil
            end
        end
    end)
    
    return toggleFrame
end

-- Função para criar a TextBox
local function CreateTextBox(parent)
    local textBoxFrame = Instance.new("Frame")
    textBoxFrame.Size = UDim2.new(0, 260, 0, 40)
    textBoxFrame.Position = UDim2.new(0.5, -130, 0, 140)
    textBoxFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
    textBoxFrame.BackgroundTransparency = 0.1
    textBoxFrame.BorderSizePixel = 0
    textBoxFrame.Parent = parent
    
    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(0, 6)
    uiCorner.Parent = textBoxFrame
    
    local textBox = Instance.new("TextBox")
    textBox.Size = UDim2.new(1, -20, 1, -10)
    textBox.Position = UDim2.new(0, 10, 0, 5)
    textBox.BackgroundTransparency = 1
    textBox.PlaceholderText = "Configurações futuras..."
    textBox.Text = ""
    textBox.TextColor3 = Color3.fromRGB(200, 200, 200)
    textBox.TextSize = 14
    textBox.Font = Enum.Font.Gotham
    textBox.ClearTextOnFocus = false
    textBox.Parent = textBoxFrame
    
    -- Animação de foco
    textBox.Focused:Connect(function()
        TweenService:Create(textBoxFrame, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(50, 50, 55)}):Play()
    end)
    
    textBox.FocusLost:Connect(function()
        TweenService:Create(textBoxFrame, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(40, 40, 45)}):Play()
    end)
    
    return textBoxFrame
end

-- Função para criar o círculo FOV
local function CreateFOVCircle()
    if fovCircle then fovCircle:Destroy() end
    
    local circleGui = Instance.new("ScreenGui")
    circleGui.Name = "FOVCircle"
    circleGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    circleGui.IgnoreGuiInset = true
    
    local circle = Instance.new("Frame")
    circle.Size = UDim2.new(0, fovRadius * 2, 0, fovRadius * 2)
    circle.Position = UDim2.new(0.5, -fovRadius, 0.5, -fovRadius)
    circle.BackgroundTransparency = 1
    circle.BorderSizePixel = 0
    circle.Parent = circleGui
    
    -- Desenhar o círculo (usando um frame com imagem ou union)
    local circleOutline = Instance.new("Frame")
    circleOutline.Size = UDim2.new(1, 0, 1, 0)
    circleOutline.BackgroundTransparency = 1
    circleOutline.BorderSizePixel = 0
    circleOutline.Parent = circle
    
    -- Criar borda circular
    local uiStroke = Instance.new("UIStroke")
    uiStroke.Thickness = 2
    uiStroke.Color = Color3.fromRGB(255, 50, 50)
    uiStroke.Transparency = 0.5
    uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    uiStroke.Parent = circleOutline
    
    local circleCorner = Instance.new("UICorner")
    circleCorner.CornerRadius = UDim.new(1, 0)
    circleCorner.Parent = circleOutline
    
    fovCircle = circleGui
    
    -- Animação de fade-in
    circle.BackgroundTransparency = 1
    TweenService:Create(circleOutline, TweenInfo.new(0.3), {BackgroundTransparency = 0}):Play()
end

-- Função para obter o jogador mais próximo do centro da tela
local function GetClosestPlayerInFOV()
    local closestPlayer = nil
    local closestDistance = fovRadius
    
    local centerScreen = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
            
            local head = player.Character:FindFirstChild("Head")
            if head then
                local headPos, onScreen = Camera:WorldToViewportPoint(head.Position)
                
                if onScreen then
                    local screenPos = Vector2.new(headPos.X, headPos.Y)
                    local distance = (screenPos - centerScreen).Magnitude
                    
                    if distance <= fovRadius and distance < closestDistance then
                        closestDistance = distance
                        closestPlayer = player
                    end
                end
            end
        end
    end
    
    return closestPlayer
end

-- Função para travar a câmera no alvo
local function LockOnTarget(target)
    if target and target.Character and target.Character:FindFirstChild("Head") then
        local head = target.Character.Head
        local headPos = head.Position
        
        -- Suavizar a movimentação da câmera
        local currentCFrame = Camera.CFrame
        local targetCFrame = CFrame.new(Camera.CFrame.Position, headPos)
        
        local tweenInfo = TweenInfo.new(0.05, Enum.EasingStyle.Linear)
        local tween = TweenService:Create(Camera, tweenInfo, {CFrame = targetCFrame})
        tween:Play()
    end
end

-- Loop principal do aimbot
RunService.RenderStepped:Connect(function()
    if aimbotEnabled then
        local target = GetClosestPlayerInFOV()
        
        if target then
            currentTarget = target
            LockOnTarget(currentTarget)
        else
            currentTarget = nil
        end
    end
end)

-- Inicializar a interface
local gui, mainFrame = CreateMainFrame()
CreateToggleButton(mainFrame)
CreateTextBox(mainFrame)

-- Informação de status
local statusText = Instance.new("TextLabel")
statusText.Size = UDim2.new(1, 0, 0, 30)
statusText.Position = UDim2.new(0, 0, 1, -40)
statusText.BackgroundTransparency = 1
statusText.Text = "Status: DESATIVADO"
statusText.TextColor3 = Color3.fromRGB(150, 150, 150)
statusText.TextSize = 12
statusText.Font = Enum.Font.Gotham
statusText.Parent = mainFrame

-- Atualizar status
local function UpdateStatus()
    while true do
        if aimbotEnabled then
            statusText.Text = "Status: ATIVADO ✓"
            statusText.TextColor3 = Color3.fromRGB(0, 200, 100)
        else
            statusText.Text = "Status: DESATIVADO"
            statusText.TextColor3 = Color3.fromRGB(150, 150, 150)
        end
        task.wait(0.1)
    end
end

coroutine.wrap(UpdateStatus)()

print("Sistema Aimbot carregado com sucesso!")
