-- ConfiguraÃ§Ãµes iniciais
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- ConfiguraÃ§Ãµes ajustadas para mobile
local settings = {
    Enabled = true,
    TeamCheck = true,
    Smoothness = 0.2,
    FOV = 120,
    ShowFOV = true,
    FOVVisible = true,
    TargetPart = "Head",
    TriggerKey = Enum.KeyCode.ButtonR2,
    LockedTarget = nil,
    AutoLock = false
}

-- BLACK-LIST: Lista de jogadores a serem ignorados
local blacklist = {
    "MasterDig99" -- Adicione mais nomes aqui se necessário
}

-- Função para verificar se um jogador está na blacklist
local function IsBlacklisted(player)
    if not player or not player.Name then return false end
    for _, name in ipairs(blacklist) do
        if player.Name == name then
            return true
        end
    end
    return false
end

-- Cria a interface mobile
local AimGui = Instance.new("ScreenGui")
AimGui.Name = "MobileAimBotPro"
AimGui.ResetOnSpawn = false
AimGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
AimGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- FunÃ§Ã£o para criar botÃµes mÃ³veis
local function CreateMovableButton(name, text, position, size, color)
    local button = Instance.new("TextButton")
    button.Name = name
    button.Text = text
    button.Size = size
    button.Position = position
    button.BackgroundColor3 = color
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 14
    button.Active = true
    button.Draggable = true
    button.Parent = AimGui
    
    local dragStartPos, buttonStartPos
    
    button.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then
            dragStartPos = input.Position
            buttonStartPos = button.Position
            game:GetService("RunService").Heartbeat:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    return
                end
                local delta = input.Position - dragStartPos
                button.Position = UDim2.new(
                    buttonStartPos.X.Scale,
                    buttonStartPos.X.Offset + delta.X,
                    buttonStartPos.Y.Scale,
                    buttonStartPos.Y.Offset + delta.Y
                )
            end)
        end
    end)
    
    return button
end

-- BotÃµes mÃ³veis principais (arrastÃ¡veis)
local ToggleBtn = CreateMovableButton(
    "AimbotToggle",
    "AIMBOT: ON",
    UDim2.new(0, 10, 0, 10),
    UDim2.new(0, 120, 0, 50),
    Color3.fromRGB(0, 120, 255)
)

local OpenGuiBtn = CreateMovableButton(
    "OpenGUI",
    "âš™ï¸ CONFIG",
    UDim2.new(0, 10, 0, 70),
    UDim2.new(0, 120, 0, 50),
    Color3.fromRGB(60, 60, 60)
)

-- Frame principal (GUI de configuraÃ§Ãµes)
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 350, 0, 400)
MainFrame.Position = UDim2.new(0.5, -175, 0.5, -200)
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = false
MainFrame.Parent = AimGui

-- TÃ­tulo
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 50)
Title.Text = "Dkkkj HUB AugeðŸ”¥"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 20
Title.Parent = MainFrame

-- Slider de Smoothness
local SmoothnessLabel = Instance.new("TextLabel")
SmoothnessLabel.Size = UDim2.new(0.9, 0, 0, 25)
SmoothnessLabel.Position = UDim2.new(0.05, 0, 0.25, 0)
SmoothnessLabel.Text = "Smoothness: " .. settings.Smoothness
SmoothnessLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
SmoothnessLabel.BackgroundTransparency = 1
SmoothnessLabel.Font = Enum.Font.Gotham
SmoothnessLabel.TextSize = 14
SmoothnessLabel.TextXAlignment = Enum.TextXAlignment.Left
SmoothnessLabel.Parent = MainFrame

local SmoothnessSlider = Instance.new("Frame")
SmoothnessSlider.Size = UDim2.new(0.9, 0, 0, 15)
SmoothnessSlider.Position = UDim2.new(0.05, 0, 0.3, 0)
SmoothnessSlider.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
SmoothnessSlider.BorderSizePixel = 0
SmoothnessSlider.Parent = MainFrame

local SmoothnessFill = Instance.new("Frame")
SmoothnessFill.Size = UDim2.new(settings.Smoothness, 0, 1, 0)
SmoothnessFill.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
SmoothnessFill.BorderSizePixel = 0
SmoothnessFill.Parent = SmoothnessSlider

-- Slider de FOV
local FOVLabel = Instance.new("TextLabel")
FOVLabel.Size = UDim2.new(0.9, 0, 0, 25)
FOVLabel.Position = UDim2.new(0.05, 0, 0.35, 0)
FOVLabel.Text = "FOV Radius: " .. settings.FOV
FOVLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
FOVLabel.BackgroundTransparency = 1
FOVLabel.Font = Enum.Font.Gotham
FOVLabel.TextSize = 14
FOVLabel.TextXAlignment = Enum.TextXAlignment.Left
FOVLabel.Parent = MainFrame

local FOVSlider = Instance.new("Frame")
FOVSlider.Size = UDim2.new(0.9, 0, 0, 15)
FOVSlider.Position = UDim2.new(0.05, 0, 0.4, 0)
FOVSlider.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
FOVSlider.BorderSizePixel = 0
FOVSlider.Parent = MainFrame

local FOVFill = Instance.new("Frame")
FOVFill.Size = UDim2.new(settings.FOV / 200, 0, 1, 0)
FOVFill.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
FOVFill.BorderSizePixel = 0
FOVFill.Parent = FOVSlider

-- BotÃ£o de Auto Lock
local AutoLockBtn = Instance.new("TextButton")
AutoLockBtn.Size = UDim2.new(0.9, 0, 0, 40)
AutoLockBtn.Position = UDim2.new(0.05, 0, 0.5, 0)
AutoLockBtn.Text = "AUTO LOCK: OFF"
AutoLockBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoLockBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
AutoLockBtn.Font = Enum.Font.Gotham
AutoLockBtn.TextSize = 14
AutoLockBtn.Parent = MainFrame

-- BotÃ£o de Team Check
local TeamCheckBtn = Instance.new("TextButton")
TeamCheckBtn.Size = UDim2.new(0.9, 0, 0, 40)
TeamCheckBtn.Position = UDim2.new(0.05, 0, 0.6, 0)
TeamCheckBtn.Text = "TEAM CHECK: ON"
TeamCheckBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
TeamCheckBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
TeamCheckBtn.Font = Enum.Font.Gotham
TeamCheckBtn.TextSize = 14
TeamCheckBtn.Parent = MainFrame

-- Dropdown de Partes do Corpo
local validParts = {"Head", "HumanoidRootPart"}
local currentPartIndex = 1

local PartDropdown = Instance.new("TextButton")
PartDropdown.Size = UDim2.new(0.9, 0, 0, 40)
PartDropdown.Position = UDim2.new(0.05, 0, 0.7, 0)
PartDropdown.Text = "TARGET: " .. validParts[currentPartIndex]
PartDropdown.TextColor3 = Color3.fromRGB(255, 255, 255)
PartDropdown.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
PartDropdown.Font = Enum.Font.Gotham
PartDropdown.TextSize = 14
PartDropdown.Parent = MainFrame

-- BotÃ£o para Mostrar/Ocultar FOV
local ToggleFOVBtn = Instance.new("TextButton")
ToggleFOVBtn.Size = UDim2.new(0.9, 0, 0, 40)
ToggleFOVBtn.Position = UDim2.new(0.05, 0, 0.8, 0)
ToggleFOVBtn.Text = "MOSTRAR FOV: ON"
ToggleFOVBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleFOVBtn.BackgroundColor3 = settings.ShowFOV and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(60, 60, 60)
ToggleFOVBtn.Font = Enum.Font.Gotham
ToggleFOVBtn.TextSize = 14
ToggleFOVBtn.Parent = MainFrame

-- BotÃ£o de Bind de Tecla
local BindKeyBtn = Instance.new("TextButton")
BindKeyBtn.Size = UDim2.new(0.9, 0, 0, 40)
BindKeyBtn.Position = UDim2.new(0.05, 0, 0.9, 0)
BindKeyBtn.Text = "CLIQUE PARA BINDAR"
BindKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
BindKeyBtn.BackgroundColor3 = Color3.fromRGB(100, 50, 200)
BindKeyBtn.Font = Enum.Font.Gotham
BindKeyBtn.TextSize = 14
BindKeyBtn.Parent = MainFrame

local BindKeyLabel = Instance.new("TextLabel")
BindKeyLabel.Size = UDim2.new(0.9, 0, 0, 25)
BindKeyLabel.Position = UDim2.new(0.05, 0, 0.85, 0)
BindKeyLabel.Text = "Tecla de Toggle: " .. settings.TriggerKey.Name
BindKeyLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
BindKeyLabel.BackgroundTransparency = 1
BindKeyLabel.Font = Enum.Font.Gotham
BindKeyLabel.TextSize = 14
BindKeyLabel.TextXAlignment = Enum.TextXAlignment.Left
BindKeyLabel.Parent = MainFrame

-- CÃ­rculo de FOV (CENTRALIZADO)
local FOVCircle = Instance.new("Frame")
FOVCircle.Size = UDim2.new(0, settings.FOV * 2, 0, settings.FOV * 2)
FOVCircle.AnchorPoint = Vector2.new(0.5, 0.5)
FOVCircle.Position = UDim2.new(0.5, 0, 0.434, 0)
FOVCircle.BackgroundTransparency = 1
FOVCircle.BorderSizePixel = 0
FOVCircle.Visible = settings.ShowFOV and settings.FOVVisible
FOVCircle.Parent = AimGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(1, 0)
UICorner.Parent = FOVCircle

local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(0, 200, 100)
UIStroke.Thickness = 2
UIStroke.Parent = FOVCircle

-- VariÃ¡vel para controle de bind
local isBinding = false

-- FunÃ§Ã£o para verificar se o alvo ainda Ã© vÃ¡lido
local function IsTargetValid(target)
    if not target then return false end
    if not target.Character then return false end
    
    local humanoid = target.Character:FindFirstChild("Humanoid")
    if not humanoid or humanoid.Health <= 0 then return false end
    
    local targetPart = target.Character:FindFirstChild(settings.TargetPart)
    if not targetPart then return false end
    
    return true
end

-- FunÃ§Ã£o para verificar visibilidade (ANTI-WALLHACK)
local function IsTargetVisible(targetPart)
    if not targetPart then return false end
    
    local cameraPos = Camera.CFrame.Position
    local targetPos = targetPart.Position
    local direction = (targetPos - cameraPos).Unit
    
    local raycastParams = RaycastParams.new()
    raycastParams.FilterDescendantsInstances = {LocalPlayer.Character, targetPart.Parent}
    raycastParams.FilterType = Enum.RaycastFilterType.Blacklist
    
    local raycastResult = workspace:Raycast(cameraPos, direction * (targetPos - cameraPos).Magnitude, raycastParams)
    
    return not raycastResult
end

-- FunÃ§Ã£o para encontrar o alvo mais prÃ³ximo
local function FindClosestTarget()
    local closestPlayer = nil
    local shortestDistance = settings.FOV
    local viewportCenter = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)

    for _, player in pairs(Players:GetPlayers()) do
        -- Verifica blacklist primeiro
        if IsBlacklisted(player) then
            continue -- Pula completamente este jogador
        end
        
        if player == LocalPlayer then continue end
        if not IsTargetValid(player) then continue end
        
        local targetPart = player.Character:FindFirstChild(settings.TargetPart)
        if not targetPart then continue end
        
        if settings.TeamCheck and player.Team == LocalPlayer.Team then
            continue
        end

        local screenPoint, onScreen = Camera:WorldToViewportPoint(targetPart.Position)
        if not onScreen then continue end

        local screenPos = Vector2.new(screenPoint.X, screenPoint.Y)
        local distance = (screenPos - viewportCenter).Magnitude

        if distance < shortestDistance and IsTargetVisible(targetPart) then
            closestPlayer = player
            shortestDistance = distance
        end
    end

    return closestPlayer
end

-- FunÃ§Ã£o de lock-on (ORIGINAL + pequeno ajuste para sincronizar personagem)
local function LockOnTarget(target)
    if not target or not target.Character then return end
    
    -- Verifica blacklist antes de travar
    if IsBlacklisted(target) then
        ResetLockedTarget()
        return
    end
    
    local targetPart = target.Character:FindFirstChild(settings.TargetPart)
    if not targetPart then return end
    
    local cameraPos = Camera.CFrame.Position
    local targetPos = targetPart.Position
    local direction = (targetPos - cameraPos).Unit
    
    local currentLook = Camera.CFrame.LookVector
    local newLook = currentLook:Lerp(direction, settings.Smoothness)
    
    -- LOCK ORIGINAL DA CÃ‚MERA (nÃ£o alterado)
    Camera.CFrame = CFrame.new(cameraPos, cameraPos + newLook)
    
    -- SINCRONIZAÃ‡ÃƒO SUAVE DO PERSONAGEM (apenas para corrigir visual)
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local playerRootPart = LocalPlayer.Character.HumanoidRootPart
        local playerPos = playerRootPart.Position
        
        -- DireÃ§Ã£o horizontal (sem inclinaÃ§Ã£o vertical)
        local horizontalDirection = Vector3.new(newLook.X, 0, newLook.Z).Unit
        
        -- RotaÃ§Ã£o muito sutil do personagem (10x mais suave que a cÃ¢mera)
        local currentPlayerLook = playerRootPart.CFrame.LookVector
        local horizontalPlayerLook = Vector3.new(currentPlayerLook.X, 0, currentPlayerLook.Z).Unit
        local smoothedPlayerLook = horizontalPlayerLook:Lerp(horizontalDirection, settings.Smoothness * 0.1)
        
        -- Aplica rotaÃ§Ã£o suave no personagem
        playerRootPart.CFrame = CFrame.lookAt(playerPos, playerPos + smoothedPlayerLook)
    end
end

-- FunÃ§Ã£o para resetar o alvo travado
local function ResetLockedTarget()
    settings.LockedTarget = nil
    FOVCircle.UIStroke.Color = Color3.fromRGB(0, 200, 100)
end

-- Controles de UI
ToggleBtn.MouseButton1Click:Connect(function()
    settings.Enabled = not settings.Enabled
    ToggleBtn.Text = "AIMBOT: " .. (settings.Enabled and "ON" or "OFF")
    ToggleBtn.BackgroundColor3 = settings.Enabled and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(80, 80, 80)
    
    -- Reseta o alvo quando desativa
    if not settings.Enabled then
        ResetLockedTarget()
    end
end)

OpenGuiBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

-- Atualiza a parte do corpo selecionada
PartDropdown.MouseButton1Click:Connect(function()
    currentPartIndex = currentPartIndex + 1
    if currentPartIndex > #validParts then
        currentPartIndex = 1
    end
    PartDropdown.Text = "TARGET: " .. validParts[currentPartIndex]
    settings.TargetPart = validParts[currentPartIndex]
    ResetLockedTarget() -- Reseta o alvo quando muda a parte
end)

-- Controle para mostrar/ocultar FOV
ToggleFOVBtn.MouseButton1Click:Connect(function()
    settings.ShowFOV = not settings.ShowFOV
    ToggleFOVBtn.Text = "MOSTRAR FOV: " .. (settings.ShowFOV and "ON" or "OFF")
    ToggleFOVBtn.BackgroundColor3 = settings.ShowFOV and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(60, 60, 60)
    FOVCircle.Visible = settings.ShowFOV and settings.FOVVisible
end)

-- Slider de Smoothness
local isSmoothnessDragging = false
SmoothnessSlider.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        isSmoothnessDragging = true
        local mousePos = UserInputService:GetMouseLocation()
        local sliderAbsolutePos = SmoothnessSlider.AbsolutePosition.X
        local sliderSize = SmoothnessSlider.AbsoluteSize.X
        local relativeX = math.clamp(mousePos.X - sliderAbsolutePos, 0, sliderSize)
        local ratio = relativeX / sliderSize
        local newValue = 0.1 + (ratio * 0.9)

        settings.Smoothness = math.floor(newValue * 100) / 100
        SmoothnessFill.Size = UDim2.new(ratio, 0, 1, 0)
        SmoothnessLabel.Text = "Smoothness: " .. settings.Smoothness
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if isSmoothnessDragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local mousePos = input.Position
        local sliderAbsolutePos = SmoothnessSlider.AbsolutePosition.X
        local sliderSize = SmoothnessSlider.AbsoluteSize.X
        local relativeX = math.clamp(mousePos.X - sliderAbsolutePos, 0, sliderSize)
        local ratio = relativeX / sliderSize
        local newValue = 0.1 + (ratio * 0.9)

        settings.Smoothness = math.floor(newValue * 100) / 100
        SmoothnessFill.Size = UDim2.new(ratio, 0, 1, 0)
        SmoothnessLabel.Text = "Smoothness: " .. settings.Smoothness
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        isSmoothnessDragging = false
    end
end)

-- Slider de FOV
local isFOVDragging = false
FOVSlider.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        isFOVDragging = true
        local mousePos = UserInputService:GetMouseLocation()
        local sliderAbsolutePos = FOVSlider.AbsolutePosition.X
        local sliderSize = FOVSlider.AbsoluteSize.X
        local relativeX = math.clamp(mousePos.X - sliderAbsolutePos, 0, sliderSize)
        local ratio = relativeX / sliderSize
        local newValue = 50 + (ratio * 150)

        settings.FOV = math.floor(newValue)
        FOVFill.Size = UDim2.new(ratio, 0, 1, 0)
        FOVLabel.Text = "FOV Radius: " .. settings.FOV
        FOVCircle.Size = UDim2.new(0, settings.FOV * 2, 0, settings.FOV * 2)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if isFOVDragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local mousePos = input.Position
        local sliderAbsolutePos = FOVSlider.AbsolutePosition.X
        local sliderSize = FOVSlider.AbsoluteSize.X
        local relativeX = math.clamp(mousePos.X - sliderAbsolutePos, 0, sliderSize)
        local ratio = relativeX / sliderSize
        local newValue = 50 + (ratio * 150)

        settings.FOV = math.floor(newValue)
        FOVFill.Size = UDim2.new(ratio, 0, 1, 0)
        FOVLabel.Text = "FOV Radius: " .. settings.FOV
        FOVCircle.Size = UDim2.new(0, settings.FOV * 2, 0, settings.FOV * 2)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        isFOVDragging = false
    end
end)

AutoLockBtn.MouseButton1Click:Connect(function()
    settings.AutoLock = not settings.AutoLock
    AutoLockBtn.Text = "AUTO LOCK: " .. (settings.AutoLock and "ON" or "OFF")
    AutoLockBtn.BackgroundColor3 = settings.AutoLock and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(80, 80, 80)
    ResetLockedTarget() -- Reseta o alvo quando muda o modo auto lock
end)

TeamCheckBtn.MouseButton1Click:Connect(function()
    settings.TeamCheck = not settings.TeamCheck
    TeamCheckBtn.Text = "TEAM CHECK: " .. (settings.TeamCheck and "ON" or "OFF")
    ResetLockedTarget() -- Reseta o alvo quando muda o team check
end)

-- Sistema de Bind de Teclas
BindKeyBtn.MouseButton1Click:Connect(function()
    if not isBinding then
        isBinding = true
        BindKeyBtn.Text = "PRESSIONE UMA TECLA..."
        BindKeyBtn.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
    end
end)

-- Detecta teclas pressionadas para bind
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if isBinding then
        settings.TriggerKey = input.KeyCode
        BindKeyLabel.Text = "Tecla de Toggle: " .. input.KeyCode.Name
        BindKeyBtn.Text = "CLIQUE PARA BINDAR"
        BindKeyBtn.BackgroundColor3 = Color3.fromRGB(100, 50, 200)
        isBinding = false
    end
    
    -- Toggle do aimbot com a tecla bindada
    if input.KeyCode == settings.TriggerKey then
        settings.Enabled = not settings.Enabled
        ToggleBtn.Text = "AIMBOT: " .. (settings.Enabled and "ON" or "OFF")
        ToggleBtn.BackgroundColor3 = settings.Enabled and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(80, 80, 80)
        
        -- Reseta o alvo quando desativa
        if not settings.Enabled then
            ResetLockedTarget()
        end
    end
end)

-- Loop principal
RunService.RenderStepped:Connect(function()
    -- Atualiza UI
    FOVCircle.Visible = settings.ShowFOV and settings.FOVVisible
    FOVCircle.Size = UDim2.new(0, settings.FOV * 2, 0, settings.FOV * 2)
    
    -- Verifica se o alvo atual ainda Ã© vÃ¡lido
    if settings.LockedTarget and not IsTargetValid(settings.LockedTarget) then
        ResetLockedTarget()
    end
    
    -- Verifica se o alvo atual estÃ¡ na blacklist
    if settings.LockedTarget and IsBlacklisted(settings.LockedTarget) then
        ResetLockedTarget()
    end
    
    -- Sistema de aimbot
    if settings.Enabled then
        if settings.AutoLock and not settings.LockedTarget then
            settings.LockedTarget = FindClosestTarget()
        end
        
        if settings.LockedTarget then
            -- Verifica blacklist novamente antes de travar
            if IsBlacklisted(settings.LockedTarget) then
                ResetLockedTarget()
                return
            end
            
            local targetPart = settings.LockedTarget.Character:FindFirstChild(settings.TargetPart)
            if targetPart and IsTargetVisible(targetPart) then
                local screenPoint = Camera:WorldToViewportPoint(targetPart.Position)
                local viewportCenter = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
                local screenPos = Vector2.new(screenPoint.X, screenPoint.Y)
                local distance = (screenPos - viewportCenter).Magnitude

                if distance <= settings.FOV then
                    LockOnTarget(settings.LockedTarget)
                    FOVCircle.UIStroke.Color = Color3.fromRGB(255, 50, 50) -- Vermelho quando travado
                else
                    ResetLockedTarget()
                end
            else
                ResetLockedTarget()
            end
        else
            FOVCircle.UIStroke.Color = Color3.fromRGB(0, 200, 100) -- Verde quando nÃ£o travado
        end
    else
        FOVCircle.UIStroke.Color = Color3.fromRGB(0, 200, 100) -- Verde quando desativado
    end
end)

-- PrevenÃ§Ã£o de menu de contexto
GuiService.MenuOpened:Connect(function()
    GuiService:ClearError()
end)
