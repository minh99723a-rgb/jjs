-- JJS Script - By Minh
local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()

_G.AutoBlock = true
_G.InfStamina = true

-- Auto Block Logic
game:GetService("RunService").RenderStepped:Connect(function()
    if _G.AutoBlock then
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

-- Inf Stamina Logic
spawn(function()
    while _G.InfStamina do
        task.wait(0.5)
        pcall(function()
            if Player.Character:FindFirstChild("Stamina") then
                Player.Character.Stamina.Value = 100
            end
        end)
    end
end)
-- Anti-AFK (Thêm đoạn này để không bị văng game)
local VirtualUser = game:GetService("VirtualUser")
game:GetService("Players").LocalPlayer.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new())
end)
print("Script JJS đã hoạt động!")
