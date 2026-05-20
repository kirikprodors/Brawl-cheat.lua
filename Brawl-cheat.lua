-- Создаем основной экран
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "FakeCheatMenu"
screenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

-- Создаем главное окно
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 200, 0, 250)
frame.Position = UDim2.new(0.5, -100, 0.5, -125)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.Active = true
frame.Draggable = true -- Можно двигать мышкой
frame.Parent = screenGui

-- Список функций для "чита"
local cheatFunctions = {"Aimbot", "Wallhack", "SpeedHack", "Auto-Aim", "Infinite Ammo"}

-- Функция для создания кнопок
local function createButton(name, positionY)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 180, 0, 30)
    btn.Position = UDim2.new(0, 10, 0, positionY)
    btn.Text = name
    btn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.Parent = frame
    
    -- Имитация "работы" кнопки
    btn.MouseButton1Click:Connect(function()
        print("Включение функции: " .. name)
        btn.BackgroundColor3 = Color3.fromRGB(0, 200, 0) -- Становится зеленой
        btn.Text = name .. " [ON]"
        wait(1)
        btn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        btn.Text = name
    end)
end

-- Генерация кнопок
for i, name in ipairs(cheatFunctions) do
    createButton(name, (i - 1) * 40 + 20)
end
