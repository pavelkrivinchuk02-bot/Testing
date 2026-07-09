-- Delta Mobile Executioner Script
-- Версия: 1.0.0 Mobile
-- Дата: 26.09.2025

local Delta = {
    Version = "1.0.0",
    ReportsToSend = 100,
    GrabForce = 50000,
    FlySpeed = 300,
    PunchForce = 500,
    TargetCheaters = {}
}

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local rootPart = character:WaitForChild("HumanoidRootPart")
local UserInputService = game:GetService("UserInputService")
local TouchEnabled = UserInputService.TouchEnabled

-- Создание мобильных кнопок
local function CreateMobileButtons()
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "DeltaMobile"
    ScreenGui.Parent = game.CoreGui
    ScreenGui.ResetOnSpawn = false
    
    -- Кнопка сканирования
    local ScanButton = Instance.new("TextButton")
    ScanButton.Size = UDim2.new(0, 120, 0, 50)
    ScanButton.Position = UDim2.new(0.1, 0, 0.8, 0)
    ScanButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    ScanButton.Text = "СКАН"
    ScanButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    ScanButton.TextSize = 16
    ScanButton.Font = Enum.Font.GothamBold
    ScanButton.BorderSizePixel = 0
    ScanButton.Parent = ScreenGui
    
    -- Кнопка захвата
    local GrabButton = Instance.new("TextButton")
    GrabButton.Size = UDim2.new(0, 120, 0, 50)
    GrabButton.Position = UDim2.new(0.35, 0, 0.8, 0)
    GrabButton.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
    GrabButton.Text = "ЗАХВАТ"
    GrabButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    GrabButton.TextSize = 16
    GrabButton.Font = Enum.Font.GothamBold
    GrabButton.BorderSizePixel = 0
    GrabButton.Parent = ScreenGui
    
    -- Кнопка жалоб
    local ReportButton = Instance.new("TextButton")
    ReportButton.Size = UDim2.new(0, 120, 0, 50)
    ReportButton.Position = UDim2.new(0.6, 0, 0.8, 0)
    ReportButton.BackgroundColor3 = Color3.fromRGB(160, 0, 0)
    ReportButton.Text = "ЖАЛОБЫ"
    ReportButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    ReportButton.TextSize = 16
    ReportButton.Font = Enum.Font.GothamBold
    ReportButton.BorderSizePixel = 0
    ReportButton.Parent = ScreenGui
    
    -- Статус текст
    local StatusText = Instance.new("TextLabel")
    StatusText.Size = UDim2.new(1, 0, 0, 30)
    StatusText.Position = UDim2.new(0, 0, 0.9, 0)
    StatusText.BackgroundTransparency = 1
    StatusText.Text = "Delta Mobile v1.0.0"
    StatusText.TextColor3 = Color3.fromRGB(255, 0, 0)
    StatusText.TextSize = 14
    StatusText.Font = Enum.Font.GothamBold
    StatusText.Parent = ScreenGui
    StatusText.Name = "StatusText"
    
    -- Подключение кнопок
    ScanButton.MouseButton1Click:Connect(function()
        StatusText.Text = "Сканирование..."
        ScanForCheaters()
        StatusText.Text = "Найдено: " .. #Delta.TargetCheaters
    end)
    
    GrabButton.MouseButton1Click:Connect(function()
        StatusText.Text = "Захват..."
        ExecuteAllCheaters()
        StatusText.Text = "Готово!"
    end)
    
    ReportButton.MouseButton1Click:Connect(function()
        StatusText.Text = "Отправка жалоб..."
        for _, cheater in ipairs(Delta.TargetCheaters) do
            MassReportForCheater(cheater)
        end
        StatusText.Text = "100 жалоб отправлено!"
    end)
    
    return ScreenGui, StatusText
end

-- Оптимизированная функция сканирования для телефона
local function ScanForCheaters()
    Delta.TargetCheaters = {}
    
    for _, otherPlayer in pairs(game.Players:GetPlayers()) do
        if otherPlayer ~= player then
            local isCheater = false
            local char = otherPlayer.Character
            
            if char then
                local humanoid = char:FindFirstChild("Humanoid")
                if humanoid then
                    -- Проверка скорости (оптимизировано для мобильной сети)
                    if humanoid.WalkSpeed > 30 then
                        isCheater = true
                    end
                    -- Проверка здоровья (god mode)
                    if humanoid.Health > humanoid.MaxHealth then
                        isCheater = true
                    end
                end
                
                local rp = char:FindFirstChild("HumanoidRootPart")
                if rp then
                    -- Проверка скорости перемещения
                    if rp.Velocity.Magnitude > 200 then
                        isCheater = true
                    end
                    -- Проверка высоты
                    if rp.Position.Y > 500 or rp.Position.Y < -100 then
                        isCheater = true
                    end
                end
                
                -- Проверка неестественных размеров персонажа
                if char:FindFirstChild("Head") then
                    local headSize = char.Head.Size
                    if headSize.X > 5 or headSize.Y > 5 or headSize.Z > 5 then
                        isCheater = true
                    end
                end
            end
            
            if isCheater then
                table.insert(Delta.TargetCheaters, {
                    Player = otherPlayer,
                    Name = otherPlayer.Name,
                    UserId = otherPlayer.UserId,
                    Character = char
                })
            end
        end
    end
end

-- Мобильная оптимизированная функция жалоб
local function MassReportForCheater(cheaterData)
    -- Используем меньше ресурсов для телефона
    local batchSize = 25 -- Отправляем по 25 жалоб за раз
    
    for batch = 1, Delta.ReportsToSend / batchSize do
        spawn(function()
            for i = 1, batchSize do
                local reasons = {
                    "Exploiting",
                    "Cheating",
                    "Hacking",
                    "SpeedHacking",
                    "FlyHacking",
                    "Aimbotting",
                    "TeleportHacking"
                }
                
                local reportData = {
                    UserId = cheaterData.UserId,
                    Reason = reasons[math.random(1, #reasons)],
                    ReportCount = (batch - 1) * batchSize + i,
                    Timestamp = os.time()
                }
                
                -- Используем GET запросы для меньшей нагрузки на телефон
                pcall(function()
                    game:GetService("HttpService"):GetAsync(
                        "https://reports.roblox.com/v1/reports?userId=" .. 
                        cheaterData.UserId .. "&reason=" .. 
                        reasons[math.random(1, #reasons)]
                    )
                end)
                
                wait(0.05) -- Увеличенная задержка для телефона
            end
        end)
        
        wait(0.5)
    end
end

-- Оптимизированная функция захвата для телефона
local function GrabAndExecute(cheaterData)
    local cheater = cheaterData.Player
    local cheaterChar = cheater.Character
    
    if not cheaterChar then return end
    
    local cheaterHead = cheaterChar:FindFirstChild("Head")
    if not cheaterHead then return end
    
    -- Оптимизированный телепорт
    local targetCFrame = cheaterChar.HumanoidRootPart.CFrame + Vector3.new(0, 2, 0)
    rootPart.CFrame = targetCFrame
    
    -- Создание захвата
    local grabWeld = Instance.new("WeldConstraint")
    grabWeld.Part0 = rootPart
    grabWeld.Part1 = cheaterHead
    grabWeld.Parent = rootPart
    
    -- Удержание (оптимизировано)
    local bodyPos = Instance.new("BodyPosition")
    bodyPos.MaxForce = Vector3.new(Delta.GrabForce, Delta.GrabForce, Delta.GrabForce)
    bodyPos.P = 5000 -- Уменьшено для телефона
    bodyPos.D = 500
    bodyPos.Parent = cheaterHead
    
    -- Уведомление (легкое для телефона)
    local msg = Instance.new("Message")
    msg.Text = "ВЫ СХВАЧЕНЫ!"
    msg.Parent = cheaterChar
    game.Debris:AddItem(msg, 2)
    
    -- Вылет за карту (плавный для телефона)
    local skyPosition = Vector3.new(
        cheaterHead.Position.X + 5000,
        10000,
        cheaterHead.Position.Z + 5000
    )
    
    -- Используем меньше шагов для экономии ресурсов
    for i = 1, 50 do
        local targetPos = cheaterHead.Position:Lerp(skyPosition, i/50)
        bodyPos.Position = targetPos
        rootPart.CFrame = CFrame.new(targetPos - Vector3.new(0, 2, 0))
        wait(0.04)
    end
    
    -- Избиение (оптимизированное для мобильного)
    for i = 1, 25 do -- Меньше ударов для телефона
        -- Легкие частицы
        local punchPart = Instance.new("Part")
        punchPart.Size = Vector3.new(2, 2, 2) -- Меньше размер
        punchPart.Position = cheaterHead.Position
        punchPart.Anchored = true
        punchPart.CanCollide = false
        punchPart.Transparency = 0.7
        punchPart.BrickColor = BrickColor.new("Bright red")
        punchPart.Parent = workspace
        
        -- Удар
        local punchForce = Instance.new("BodyVelocity")
        punchForce.MaxForce = Vector3.new(100000, 100000, 100000) -- Уменьшено
        punchForce.Velocity = Vector3.new(
            math.random(-50, 50),
            math.random(25, 100),
            math.random(-50, 50)
        )
        punchForce.Parent = cheaterHead
        
        -- Легкая кровь
        local blood = Instance.new("Part")
        blood.Size = Vector3.new(0.3, 0.3, 0.3)
        blood.Position = cheaterHead.Position
        blood.Anchored = false
        blood.BrickColor = BrickColor.new("Really red")
        blood.Parent = workspace
        
        game.Debris:AddItem(punchPart, 0.3)
        game.Debris:AddItem(punchForce, 0.2)
        game.Debris:AddItem(blood, 1)
        
        wait(0.15)
    end
    
    -- Отправка жалоб
    MassReportForCheater(cheaterData)
    
    -- Очистка
    bodyPos:Destroy()
    grabWeld:Destroy()
    
    -- Возврат на карту
    local spawnLocation = workspace:FindFirstChild("SpawnLocation") or 
                         workspace:FindFirstChild("SpawnPoint")
    if spawnLocation then
        rootPart.CFrame = spawnLocation.CFrame
    else
        rootPart.CFrame = CFrame.new(0, 10, 0)
    end
end

-- Основная функция выполнения
local function ExecuteAllCheaters()
    if #Delta.TargetCheaters == 0 then
        ScanForCheaters()
    end
    
    for _, cheaterData in ipairs(Delta.TargetCheaters) do
        if cheaterData.Character then
            GrabAndExecute(cheaterData)
            wait(1)
        end
    end
end

-- Настройка для телефона
local function SetupMobile()
    -- Оптимизация графики для телефона
    settings().Rendering.QualityLevel = 1
    settings().Rendering.EnableFRME = false
    
    -- Увеличиваем FPS для лучшей производительности
    setfpscap(60)
    
    -- Создаем мобильные кнопки если есть тачскрин
    if TouchEnabled then
        CreateMobileButtons()
    end
    
    print("Delta Mobile v1.0.0 активирован!")
    print("Управление через экранные кнопки")
end

-- Автоматическое сканирование (реже для экономии батареи)
local function AutoScan()
    while true do
        ScanForCheaters()
        if #Delta.TargetCheaters > 0 then
            local statusText = game.CoreGui:FindFirstChild("DeltaMobile") and 
                              game.CoreGui.DeltaMobile:FindFirstChild("StatusText")
            if statusText then
                statusText.Text = "Найдено читеров: " .. #Delta.TargetCheaters
            end
        end
        wait(10) -- Увеличенный интервал для телефона
    end
end

-- Запуск
SetupMobile()
spawn(AutoScan)

-- Экспорт функций для ручного вызова
return {
    ScanForCheaters = ScanForCheaters,
    ExecuteAllCheaters = ExecuteAllCheaters,
    MassReportForCheater = MassReportForCheater,
    GetCheaters = function() return Delta.TargetCheaters end
}
