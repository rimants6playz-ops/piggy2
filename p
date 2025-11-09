-- Piggy Auto Farm Script - Versão Bonitona
 
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
 
local player = Players.LocalPlayer
local rootPart = nil
 
-- Atualiza HumanoidRootPart mesmo após morrer
local function updateRootPart()
    local char = player.Character or player.CharacterAdded:Wait()
    rootPart = char:WaitForChild("HumanoidRootPart")
end
player.CharacterAdded:Connect(updateRootPart)
updateRootPart()
 
-- Posições CFrame
local positions = {
    Metro = CFrame.new(239.532608, 20.9830971, 60.5571022, 0.99995327, 0, 0.00966453925, 0, 1, 0, -0.00966453925, 0, 0.99995327),
    Carnival = CFrame.new(-385.523834, 77.8145065, 450.471985, -0.949365079, 0, -0.31417498, 0, 1, 0, 0.31417498, 0, -0.949365079)
}
 
local loopTP = false
local currentMap = nil
 
-- GUI base
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.ResetOnSpawn = false
 
-- Função Tween helper
local function tween(obj, props, time)
    TweenService:Create(obj, TweenInfo.new(time, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
end
 
-- Criar botão estilizado
local function createButton(parent, text, y, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.85, 0, 0, 35)
    btn.Position = UDim2.new(0.075, 0, y, 0)
    btn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    btn.BorderColor3 = Color3.fromRGB(0, 255, 0)
    btn.BorderSizePixel = 2
    btn.TextColor3 = Color3.fromRGB(0, 255, 0)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 16
    btn.Text = text
    btn.Parent = parent
 
    -- Efeito neon pulsante
    task.spawn(function()
        while btn.Parent do
            tween(btn, {TextColor3 = Color3.fromRGB(0, 255, 0)}, 0.5)
            task.wait(0.5)
            tween(btn, {TextColor3 = Color3.fromRGB(0, 180, 0)}, 0.5)
            task.wait(0.5)
        end
    end)
 
    -- Hover animation
    btn.MouseEnter:Connect(function() tween(btn, {BackgroundTransparency = 0.5}, 0.2) end)
    btn.MouseLeave:Connect(function() tween(btn, {BackgroundTransparency = 0}, 0.2) end)
    btn.MouseButton1Click:Connect(callback)
 
    return btn
end
 
-- Menu principal (centralizado)
local mainMenu = Instance.new("Frame", gui)
mainMenu.Size = UDim2.new(0, 300, 0, 200)
mainMenu.Position = UDim2.new(0.5, 0, 0.5, 0)
mainMenu.AnchorPoint = Vector2.new(0.5, 0.5)
mainMenu.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
mainMenu.BorderColor3 = Color3.fromRGB(0, 255, 0)
mainMenu.BorderSizePixel = 3
mainMenu.Visible = false
mainMenu.BackgroundTransparency = 1
 
local mainTitle = Instance.new("TextLabel", mainMenu)
mainTitle.Size = UDim2.new(1, 0, 0, 40)
mainTitle.BackgroundTransparency = 1
mainTitle.Text = "Piggy Auto Farm Script"
mainTitle.Font = Enum.Font.GothamBold
mainTitle.TextSize = 22
mainTitle.TextColor3 = Color3.fromRGB(0, 255, 0)
 
-- Submenu (centralizado)
local subMenu = Instance.new("Frame", gui)
subMenu.Size = UDim2.new(0, 300, 0, 200)
subMenu.Position = UDim2.new(0.5, 0, 0.5, 0)
subMenu.AnchorPoint = Vector2.new(0.5, 0.5)
subMenu.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
subMenu.BorderColor3 = Color3.fromRGB(0, 255, 0)
subMenu.BorderSizePixel = 3
subMenu.Visible = false
subMenu.BackgroundTransparency = 1
 
local subTitle = Instance.new("TextLabel", subMenu)
subTitle.Size = UDim2.new(1, 0, 0, 40)
subTitle.BackgroundTransparency = 1
subTitle.Font = Enum.Font.GothamBold
subTitle.TextSize = 20
subTitle.TextColor3 = Color3.fromRGB(0, 255, 0)
 
-- Botão loop TP no submenu
local loopBtn = createButton(subMenu, "Loop TP - OFF", 0.4, function()
    loopTP = not loopTP
    loopBtn.Text = loopTP and "Loop TP - ON" or "Loop TP - OFF"
end)
 
-- Botão voltar no submenu
createButton(subMenu, "← Back", 0.7, function()
    currentMap = nil
    subMenu.Visible = false
    mainMenu.Visible = true
    tween(mainMenu, {BackgroundTransparency = 0}, 0.3)
end)
 
-- Abrir submenu
local function openSubmenu(map)
    currentMap = map
    subTitle.Text = map
    subMenu.Visible = true
    mainMenu.Visible = false
    tween(subMenu, {BackgroundTransparency = 0}, 0.3)
end
 
-- Botões menu principal
createButton(mainMenu, "Metro", 0.3, function() openSubmenu("Metro") end)
createButton(mainMenu, "Carnival", 0.55, function() openSubmenu("Carnival") end)
 
-- Toggle (canto superior esquerdo)
local toggleBtn = Instance.new("TextButton", gui)
toggleBtn.Size = UDim2.new(0, 160, 0, 40)
toggleBtn.Position = UDim2.new(0, 20, 0, 20)
toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
toggleBtn.BorderColor3 = Color3.fromRGB(0, 255, 0)
toggleBtn.BorderSizePixel = 2
toggleBtn.TextColor3 = Color3.fromRGB(0, 255, 0)
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.TextSize = 16
toggleBtn.Text = "Open Piggy Menu"
 
toggleBtn.MouseButton1Click:Connect(function()
    local opening = not mainMenu.Visible
    mainMenu.Visible = opening
    subMenu.Visible = false
    if opening then
        tween(mainMenu, {BackgroundTransparency = 0}, 0.3)
        toggleBtn.Text = "Close Piggy Menu"
    else
        tween(mainMenu, {BackgroundTransparency = 1}, 0.3)
        toggleBtn.Text = "Open Piggy Menu"
    end
end)
 
-- Loop TP
RunService.RenderStepped:Connect(function()
    if loopTP and currentMap and rootPart then
        rootPart.CFrame = positions[currentMap]
    end
end)
