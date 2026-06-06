local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Variabile Globale
local NoclipEnabled = false
local InfiniteJumpEnabled = false

-- 1. FUNCȚII DE JOC (Cheat)
-- Noclip
RunService.Stepped:Connect(function()
    if NoclipEnabled and LocalPlayer.Character then
        for _, v in pairs(LocalPlayer.Character:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = false end
        end
    end
end)

-- Infinite Jump
UserInputService.JumpRequest:Connect(function()
    if InfiniteJumpEnabled then
        LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
    end
end)

-- Skin Changer (Fix)
local function ApplySkin()
    local char = LocalPlayer.Character
    if char then
        local tool = char:FindFirstChildOfClass("Tool")
        if tool then
            for _, v in pairs(tool:GetDescendants()) do
                if v:IsA("Texture") or v:IsA("Decal") then
                    v.Texture = "rbxassetid://7344933928"
                end
            end
        end
    end
end

-- 2. UI HUB (Sistemul cu X și Meniu)
local ScreenGui = Instance.new("ScreenGui", PlayerGui)
ScreenGui.Name = "KryptonHub"

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 200, 0, 300)
MainFrame.Position = UDim2.new(0.5, -100, 0.5, -150)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.Visible = false -- Ascuns la start
Instance.new("UICorner", MainFrame)

-- Toggle Meniu cu X
UserInputService.InputBegan:Connect(function(input, gpe)
    if not gpe and input.KeyCode == Enum.KeyCode.X then
        MainFrame.Visible = not MainFrame.Visible
    end
end)

-- Adăugare Butoane
local List = Instance.new("UIListLayout", MainFrame)
List.Padding = UDim.new(0, 5)

local function AddButton(name, callback)
    local btn = Instance.new("TextButton", MainFrame)
    btn.Size = UDim2.new(1, 0, 0, 40)
    btn.Text = name
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    btn.TextColor3 = Color3.new(1,1,1)
    btn.MouseButton1Click:Connect(callback)
end

AddButton("Noclip: OFF", function(btn)
    NoclipEnabled = not NoclipEnabled
    btn.Text = "Noclip: " .. (NoclipEnabled and "ON" or "OFF")
end)

AddButton("Inf Jump: OFF", function(btn)
    InfiniteJumpEnabled = not InfiniteJumpEnabled
    btn.Text = "Inf Jump: " .. (InfiniteJumpEnabled and "ON" or "OFF")
end)

AddButton("Apply Weapon Skin", function()
    ApplySkin()
end)

AddButton("ESP (Simple)", function()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local h = Instance.new("Highlight", p.Character)
            h.FillColor = Color3.new(1,0,0)
        end
    end
end)