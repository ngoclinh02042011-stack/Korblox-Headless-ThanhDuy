-- ThanhDuy Visual Troll Script (Client Only)

local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local plr = Players.LocalPlayer

-- Thông báo Roblox
pcall(function()
    StarterGui:SetCore("SendNotification", {
        Title = "ThanhDuy Hub",
        Text = "Following TikTok ThanhDuy đẳng cấp",
        Duration = 6
    })
end)

local function applyEffect(char)
    -- ❌ Cụt chân trái
    local leftLeg = char:FindFirstChild("Left Leg") or char:FindFirstChild("LeftLowerLeg")
    if leftLeg then
        leftLeg.Transparency = 1
        leftLeg.CanCollide = false
    end

    -- ❌ Ẩn đầu (nhưng vẫn giữ tóc)
    local head = char:FindFirstChild("Head")
    if head then
        head.Transparency = 1
        for _,v in pairs(head:GetChildren()) do
            if v:IsA("Decal") then
                v.Transparency = 1
            end
        end
    end

    -- ✅ Giữ tóc hiển thị
    for _,v in pairs(char:GetChildren()) do
        if v:IsA("Accessory") then
            local handle = v:FindFirstChild("Handle")
            if handle then
                handle.Transparency = 0
            end
        end
    end
end

-- Áp dụng khi spawn
if plr.Character then
    applyEffect(plr.Character)
end

plr.CharacterAdded:Connect(function(char)
    char:WaitForChild("Humanoid")
    task.wait(0.5)
    applyEffect(char)
end)