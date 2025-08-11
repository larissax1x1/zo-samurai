local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local parryRemote = game:GetService("ReplicatedStorage"):WaitForChild("event"):WaitForChild("combat"):FindFirstChild("parry")

local BlockDistance = 15
local Blocking = false

local function StartBlock()
    if not Blocking then
        Blocking = true
        parryRemote:FireServer()
        print("Bloqueio ativado")
    end
end

local function StopBlock()
    if Blocking then
        Blocking = false
        -- Aqui não precisa parar o parry, pois é um ataque instantâneo, mas se quiser, pode adicionar lógica
        print("Bloqueio desativado")
    end
end

RunService.Heartbeat:Connect(function()
    local shouldBlock = false
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local enemyHRP = player.Character.HumanoidRootPart
            local myHRP = Character:FindFirstChild("HumanoidRootPart")
            if myHRP and (enemyHRP.Position - myHRP.Position).Magnitude <= BlockDistance then
                shouldBlock = true
                break
            end
        end
    end

    if shouldBlock then
        StartBlock()
    else
        StopBlock()
    end
end)
