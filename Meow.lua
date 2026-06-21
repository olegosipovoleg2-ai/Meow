-- Быстрый бег (Roblox)
local player = game.Players.LocalPlayer

local function setSpeed(speed)
    if player.Character and player.Character:FindFirstChild("Humanoid") then
        player.Character.Humanoid.WalkSpeed = speed
    end
end

-- Скорость (16 = обычная)
setSpeed(80)

-- Чтобы после смерти оставалось
player.CharacterAdded:Connect(function(char)
    repeat task.wait() until char:FindFirstChild("Humanoid")
    char.Humanoid.WalkSpeed = 80
end)
