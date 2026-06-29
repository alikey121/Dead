local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- Crear ScreenGui
local screenGui = Instance.new("ScreenGui", game.CoreGui)
screenGui.Name = "DeadGui"

-- Crear el botón
local button = Instance.new("TextButton", screenGui)
button.Size = UDim2.new(0, 60, 0, 60)
button.Position = UDim2.new(0.5, -30, 0.5, -30)
button.Text = "Dead💀"
button.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
button.BorderSizePixel = 0
button.TextColor3 = Color3.new(10, 10, 10) 
button.TextScaled = true
button.Font = Enum.Font.GothamBold
button.Draggable = true -- Usamos el nativo para el movimiento

local uiCorner = Instance.new("UICorner", button)
uiCorner.CornerRadius = UDim.new(1, 0)

-- Variables para detectar la diferencia
local startTime = 0

button.MouseButton1Down:Connect(function()
    startTime = tick() -- Guardamos el momento en que presionas
end)

button.MouseButton1Up:Connect(function()
    -- Si pasó menos de 0.2 segundos, es un clic legítimo
    if (tick() - startTime) < 0.2 then
        local character = player.Character
        if character and character:FindFirstChild("Humanoid") then
            character.Humanoid.Health = 0
            if character:FindFirstChild("Head") then
                character.Head:Destroy()
            end
        end
    end
    -- Si pasó más tiempo, se asume que solo arrastraste y no hacemos nada
end)
