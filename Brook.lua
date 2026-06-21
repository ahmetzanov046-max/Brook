-- [[ Звуковая панель v4.0 с эффектами скорости ]]

local Player = game:GetService("Players").LocalPlayer
local Mouse = Player:GetMouse()
local SoundService = game:GetService("SoundService")

-- Переменные
local selectedTarget = nil
local orbiting = false
local noclipEnabled = false
local espEnabled = false
local rainbowHouseActive = false
local nameAnimationActive = false
local rainbowNameActive = false
local currentSound = nil
local soundLoop = false
local soundSpeed = 1.0  -- Стандартная скорость

-- === СОЗДАЁМ GUI ===
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = Player.PlayerGui
screenGui.ResetOnSpawn = false

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 400, 0, 780)
mainFrame.Position = UDim2.new(0.5, -200, 0.5, -390)
mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
mainFrame.BackgroundTransparency = 0.15
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

-- Заголовок
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundColor3 = Color3.fromRGB(40, 40, 70)
title.Text = "🎵 Troll Panel v4 (Звук + Эффекты)"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.Parent = mainFrame

-- === ЗВУКОВАЯ ПАНЕЛЬ ===
local soundLabel = Instance.new("TextLabel")
soundLabel.Size = UDim2.new(0.9, 0, 0, 25)
soundLabel.Position = UDim2.new(0.05, 0, 0, 50)
soundLabel.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
soundLabel.Text = "🎵 Введите ID трека:"
soundLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
soundLabel.Font = Enum.Font.Gotham
soundLabel.TextSize = 13
soundLabel.Parent = mainFrame

-- Поле для ввода ID
local soundInput = Instance.new("TextBox")
soundInput.Size = UDim2.new(0.7, 0, 0, 30)
soundInput.Position = UDim2.new(0.05, 0, 0, 80)
soundInput.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
soundInput.Text = "139217596062629"
soundInput.TextColor3 = Color3.fromRGB(255, 255, 255)
soundInput.Font = Enum.Font.Gotham
soundInput.TextSize = 14
soundInput.ClearTextOnFocus = false
soundInput.Parent = mainFrame

-- Кнопка "Воспроизвести"
local playBtn = Instance.new("TextButton")
playBtn.Size = UDim2.new(0.2, 0, 0, 30)
playBtn.Position = UDim2.new(0.75, 0, 0, 80)
playBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 80)
playBtn.Text = "▶ Играть"
playBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
playBtn.Font = Enum.Font.GothamBold
playBtn.TextSize = 12
playBtn.Parent = mainFrame

-- Кнопка "Остановить"
local stopBtn = Instance.new("TextButton")
stopBtn.Size = UDim2.new(0.2, 0, 0, 30)
stopBtn.Position = UDim2.new(0.75, 0, 0, 115)
stopBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
stopBtn.Text = "⏹ Стоп"
stopBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
stopBtn.Font = Enum.Font.GothamBold
stopBtn.TextSize = 12
stopBtn.Parent = mainFrame

-- Кнопка "Зациклить"
local loopBtn = Instance.new("TextButton")
loopBtn.Size = UDim2.new(0.2, 0, 0, 30)
loopBtn.Position = UDim2.new(0.52, 0, 0, 115)
loopBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 200)
loopBtn.Text = "🔄 Зациклить"
loopBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
loopBtn.Font = Enum.Font.GothamBold
loopBtn.TextSize = 11
loopBtn.Parent = mainFrame

-- Кнопка "Для всех"
local globalBtn = Instance.new("TextButton")
globalBtn.Size = UDim2.new(0.2, 0, 0, 30)
globalBtn.Position = UDim2.new(0.29, 0, 0, 115)
globalBtn.BackgroundColor3 = Color3.fromRGB(200, 150, 0)
globalBtn.Text = "🌍 Для всех"
globalBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
globalBtn.Font = Enum.Font.GothamBold
globalBtn.TextSize = 11
globalBtn.Parent = mainFrame

-- === НОВАЯ СЕКЦИЯ: ЭФФЕКТЫ СКОРОСТИ ===
local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(0.9, 0, 0, 20)
speedLabel.Position = UDim2.new(0.05, 0, 0, 155)
speedLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
speedLabel.Text = "🪩 Эффекты скорости: 1.0x"
speedLabel.TextColor3 = Color3.fromRGB(200, 200, 255)
speedLabel.Font = Enum.Font.Gotham
speedLabel.TextSize = 12
speedLabel.Parent = mainFrame

-- Ползунок скорости
local speedSlider = Instance.new("TextButton")
speedSlider.Size = UDim2.new(0.7, 0, 0, 20)
speedSlider.Position = UDim2.new(0.05, 0, 0, 180)
speedSlider.BackgroundColor3 = Color3.fromRGB(80, 80, 120)
speedSlider.Text = "=== 🔵 ==== 1.0x ===="
speedSlider.TextColor3 = Color3.fromRGB(255, 255, 255)
speedSlider.Font = Enum.Font.Gotham
speedSlider.TextSize = 11
speedSlider.Parent = mainFrame

-- Кнопки быстрой скорости
local speeds = {
    {text = "🐢 0.25x", value = 0.25, x = 0.05},
    {text = "⏪ 0.5x", value = 0.5, x = 0.22},
    {text = "⏩ 2.0x", value = 2.0, x = 0.55},
    {text = "🚀 3.0x", value = 3.0, x = 0.72},
}

for _, spd in ipairs(speeds) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.15, 0, 0, 22)
    btn.Position = UDim2.new(spd.x, 0, 0, 210)
    btn.BackgroundColor3 = Color3.fromRGB(100, 100, 160)
    btn.Text = spd.text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 10
    btn.Parent = mainFrame
    
    btn.MouseButton1Click:Connect(function()
        soundSpeed = spd.value
        updateSpeedDisplay()
        applySpeedEffect()
    end)
end

-- Кнопка "Сбросить скорость"
local resetSpeedBtn = Instance.new("TextButton")
resetSpeedBtn.Size = UDim2.new(0.15, 0, 0, 22)
resetSpeedBtn.Position = UDim2.new(0.4, 0, 0, 210)
resetSpeedBtn.BackgroundColor3 = Color3.fromRGB(200, 100, 100)
resetSpeedBtn.Text = "↺ 1.0x"
resetSpeedBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
resetSpeedBtn.Font = Enum.Font.GothamBold
resetSpeedBtn.TextSize = 10
resetSpeedBtn.Parent = mainFrame

resetSpeedBtn.MouseButton1Click:Connect(function()
    soundSpeed = 1.0
    updateSpeedDisplay()
    applySpeedEffect()
end)

-- Статус звука
local soundStatus = Instance.new("TextLabel")
soundStatus.Size = UDim2.new(0.9, 0, 0, 20)
soundStatus.Position = UDim2.new(0.05, 0, 0, 240)
soundStatus.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
soundStatus.Text = "⏹ Без звука | Скорость: 1.0x"
soundStatus.TextColor3 = Color3.fromRGB(200, 200, 200)
soundStatus.Font = Enum.Font.Gotham
soundStatus.TextSize = 11
soundStatus.Parent = mainFrame

-- === ОСТАЛЬНЫЕ КНОПКИ (смещены вниз) ===
local otherButtons = {
    {text = "🏠 Радужный дом (вкл/выкл)", y = 275, color = Color3.fromRGB(200, 50, 200)},
    {text = "✨ Анимация имени (H→Haraguchi)", y = 315, color = Color3.fromRGB(50, 200, 200)},
    {text = "🌈 Радужное имя (без VIP)", y = 355, color = Color3.fromRGB(200, 200, 50)},
    {text = "🛋️ Fling Диваном", y = 400, color = Color3.fromRGB(200, 100, 100)},
    {text = "🛒 Fling Тележкой", y = 440, color = Color3.fromRGB(200, 150, 80)},
    {text = "👤 Выбрать цель", y = 480, color = Color3.fromRGB(100, 150, 200)},
    {text = "🌀 Orbit (кружение)", y = 520, color = Color3.fromRGB(150, 100, 200)},
    {text = "🔍 ESP (вкл/выкл)", y = 560, color = Color3.fromRGB(100, 200, 150)},
    {text = "🌀 Noclip (вкл/выкл)", y = 600, color = Color3.fromRGB(200, 200, 100)},
    {text = "📡 Слежка за целью", y = 640, color = Color3.fromRGB(200, 100, 150)},
    {text = "🔄 Сбросить всё", y = 685, color = Color3.fromRGB(200, 50, 50)},
}

for _, btnData in ipairs(otherButtons) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.9, 0, 0, 30)
    btn.Position = UDim2.new(0.05, 0, 0, btnData.y)
    btn.BackgroundColor3 = btnData.color
    btn.BackgroundTransparency = 0.3
    btn.Text = btnData.text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 12
    btn.Parent = mainFrame
    
    btn.MouseButton1Click:Connect(function()
        handleButtonClick(btnData.text)
    end)
end

-- Инфо строка
local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, 0, 0, 30)
info.Position = UDim2.new(0, 0, 1, -30)
info.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
info.Text = "Цель: не выбрана | Звук: нет | Скорость: 1.0x"
info.TextColor3 = Color3.fromRGB(200, 200, 200)
info.Font = Enum.Font.Gotham
info.TextSize = 11
info.Parent = mainFrame

-- === ФУНКЦИИ ДЛЯ ЭФФЕКТОВ СКОРОСТИ ===
function updateSpeedDisplay()
    local sliderText = "=== 🔵 ==== " .. string.format("%.2f", soundSpeed) .. "x ===="
    speedSlider.Text = sliderText
    speedLabel.Text = "🪩 Эффекты скорости: " .. string.format("%.2f", soundSpeed) .. "x"
    soundStatus.Text = "⏹ Без звука | Скорость: " .. string.format("%.2f", soundSpeed) .. "x"
    info.Text = "Цель: " .. (selectedTarget and selectedTarget.Name or "не выбрана") .. 
                " | Скорость: " .. string.format("%.2f", soundSpeed) .. "x"
end

function applySpeedEffect()
    if currentSound then
        -- Применяем эффект скорости
        currentSound.PlaybackSpeed = soundSpeed
        
        -- Если скорость < 0.5, добавляем эффект замедления (понижаем тон)
        if soundSpeed < 0.5 then
            currentSound.Pitch = 0.5 + (soundSpeed * 0.5)
        elseif soundSpeed > 1.5 then
            currentSound.Pitch = 1.0 + ((soundSpeed - 1.0) * 0.3)
        else
            currentSound.Pitch = 1.0
        end
        
        -- Обновляем статус
        local speedText = soundSpeed < 1.0 and "🐢 Замедленно" or 
                         (soundSpeed > 1.5 and "🚀 Ускоренно" or "🔄 Нормально")
        soundStatus.Text = "🎵 " .. speedText .. " (" .. string.format("%.2f", soundSpeed) .. "x)"
    end
end

-- === ОБРАБОТЧИКИ ДЛЯ ЗВУКА ===
local function playSound(soundId, loop, global)
    -- Останавливаем старый звук
    if currentSound then
        currentSound:Stop()
        currentSound:Destroy()
        currentSound = nil
    end
    
    -- Создаём новый звук
    currentSound = Instance.new("Sound")
    currentSound.SoundId = "rbxassetid://" .. soundId
    currentSound.Volume = 0.5
    currentSound.Looped = loop or false
    
    -- Применяем текущую скорость
    currentSound.PlaybackSpeed = soundSpeed
    
    -- Применяем эффект питча в зависимости от скорости
    if soundSpeed < 0.5 then
        currentSound.Pitch = 0.5 + (soundSpeed * 0.5)
    elseif soundSpeed > 1.5 then
        currentSound.Pitch = 1.0 + ((soundSpeed - 1.0) * 0.3)
    else
        currentSound.Pitch = 1.0
    end
    
    -- Выбор: для всех или только для игрока
    if global then
        currentSound.Parent = SoundService
        currentSound:Play()
        soundStatus.Text = "🌍 Для всех | Скорость: " .. string.format("%.2f", soundSpeed) .. "x"
    else
        currentSound.Parent = Player.Character and Player.Character:FindFirstChild("Head") or workspace
        currentSound:Play()
        local speedText = soundSpeed < 1.0 and "🐢 Замедленно" or 
                         (soundSpeed > 1.5 and "🚀 Ускоренно" or "🔄 Нормально")
        soundStatus.Text = "🎧 " .. speedText .. " (" .. string.format("%.2f", soundSpeed) .. "x)"
    end
    
    info.Text = "🎵 Звук: " .. soundId .. " | Скорость: " .. string.format("%.2f", soundSpeed) .. "x"
end

-- Кнопка "Играть"
playBtn.MouseButton1Click:Connect(function()
    local soundId = soundInput.Text
    if soundId == "" then
        soundStatus.Text = "❌ Введите ID трека!"
        return
    end
    
    playSound(soundId, soundLoop, false)
end)

-- Кнопка "Стоп"
stopBtn.MouseButton1Click:Connect(function()
    if currentSound then
        currentSound:Stop()
        currentSound:Destroy()
        currentSound = nil
        soundStatus.Text = "⏹ Звук остановлен | Скорость: " .. string.format("%.2f", soundSpeed) .. "x"
        info.Text = "Звук: нет | Скорость: " .. string.format("%.2f", soundSpeed) .. "x"
    end
end)

-- Кнопка "Зациклить"
loopBtn.MouseButton1Click:Connect(function()
    soundLoop = not soundLoop
    loopBtn.BackgroundColor3 = soundLoop and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(100, 100, 200)
    loopBtn.Text = soundLoop and "🔄 Зациклено" or "🔄 Зациклить"
    soundStatus.Text = soundLoop and "🔁 Зацикливание включено" or "🔁 Зацикливание выключено"
    
    if currentSound then
        currentSound.Looped = soundLoop
    end
end)

-- Кнопка "Для всех"
globalBtn.MouseButton1Click:Connect(function()
    local soundId = soundInput.Text
    if soundId == "" then
        soundStatus.Text = "❌ Введите ID трека!"
        return
    end
    
    playSound(soundId, soundLoop, true)
end)

-- === ОБРАБОТЧИК ОСТАЛЬНЫХ КНОПОК ===
function handleButtonClick(text)
    if text:find("Радужный дом") then
        toggleRainbowHouse()
    elseif text:find("Анимация имени") then
        animateName()
    elseif text:find("Радужное имя") then
        toggleRainbowName()
    elseif text:find("Fling Диваном") then
        flingWithItem("Диван")
    elseif text:find("Fling Тележкой") then
        flingWithItem("Тележка")
    elseif text:find("Выбрать цель") then
        selectTarget()
    elseif text:find("Orbit") then
        toggleOrbit()
    elseif text:find("ESP") then
        toggleESP()
    elseif text:find("Noclip") then
        toggleNoclip()
    elseif text:find("Слежка") then
        startTracking()
    elseif text:find("Сбросить") then
        resetAll()
    end
end

-- === ВСЕ ОСТАЛЬНЫЕ ФУНКЦИИ (из v2) ===
-- (Вставьте сюда все функции из предыдущей версии)

-- === ДОПОЛНИТЕЛЬНО: быстрый запуск с эффектами ===
local function quickPlay(id, looped, speed)
    if speed then soundSpeed = speed end
    if currentSound then
        currentSound:Stop()
        currentSound:Destroy()
    end
    
    currentSound = Instance.new("Sound")
    currentSound.SoundId = "rbxassetid://" .. id
    currentSound.Volume = 0.5
    currentSound.Looped = looped or false
    currentSound.PlaybackSpeed = soundSpeed
    currentSound.Parent = Player.Character and Player.Character:FindFirstChild("Head") or workspace
    currentSound:Play()
    
    updateSpeedDisplay()
    soundStatus.Text = "🎵 Играет: " .. id .. " | Скорость: " .. string.format("%.2f", soundSpeed) .. "x"
end

-- Пример быстрого запуска с эффектом:
-- quickPlay("139217596062629", true, 0.25)  -- Очень медленно
-- quickPlay("139217596062629", true, 2.5)   -- Быстро

print("✅ Troll Panel v4 загружен! Эффекты скорости активны!")
print("🪩 Используйте ползунок для замедления/ускорения звука")
print("🐢 0.25x - очень медленно | 🚀 3.0x - очень быстро")
