-- JJS Script - Created by Minh
local Player = game.Players.LocalPlayer
local VirtualUser = game:GetService("VirtualUser")

_G.AutoBlock = true
_G.InfStamina = true

-- 1. Anti-AFK (Chống văng game)
Player.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new())
end)

-- 2. Auto Block Logic (Tự động đỡ khi có đối thủ ở gần)
game:GetService("RunService").RenderStepped:Connect(function()
    if _G.AutoBlock and Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
        pcall(function()
            for _, enemy in pairs(game.Workspace:GetChildren()) do
                if enemy:FindFirstChild("Humanoid") and enemy.Name ~= Player.Name then
                    local dist = (Player.Character.HumanoidRootPart.Position - enemy.HumanoidRootPart.Position).Magnitude
                    if dist < 12 then
                        game:GetService("VirtualInputManager"):SendKeyEvent(true, Enum.KeyCode.F, false, game)
                    end
                end
            end
        end)
    end
end)

-- 3. Inf Stamina Logic (Vô hạn thể lực)
spawn(function()
    while _G.InfStamina do
        task.wait(0.5)
        pcall(function()
            if Player.Character and Player.Character:FindFirstChild("Stamina") then
                Player.Character.Stamina.Value = 100
            end
        end)
    end
end)

-- 4. Low Graphics (Tối ưu cho điện thoại, giảm lag)
for _, v in pairs(game.Workspace:GetDescendants()) do
    if v:IsA("Explosion") or v:IsA("ParticleEmitter") then
        v.Enabled = false
    end
end

print("Script JJS by Minh đã hoạt động mượt mà!")
