-- MM2 Role ESP Logic
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local function CreateHighlight(player, color)
    local char = player.Character
    if not char then return end

    -- Check for existing highlight or create new one
    local hl = char:FindFirstChild("RoleESP") or Instance.new("Highlight")
    hl.Name = "RoleESP"
    hl.Parent = char
    hl.FillColor = color
    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
    hl.FillTransparency = 0.5
end

local function UpdateESP()
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= Players.LocalPlayer and player.Character then
            local roleColor = Color3.fromRGB(0, 255, 0) -- Default: Green (Innocent)
            
            -- Check Backpack and Character for weapons
            local hasKnife = player.Backpack:FindFirstChild("Knife") or player.Character:FindFirstChild("Knife")
            local hasGun = player.Backpack:FindFirstChild("Gun") or player.Character:FindFirstChild("Gun")

            if hasKnife then
                roleColor = Color3.fromRGB(255, 0, 0) -- Red (Murderer)
            elseif hasGun then
                -- Logic to differentiate Sheriff vs Hero (Simple version: Blue)
                -- Most MM2 scripts treat anyone with a gun as Blue or Yellow
                roleColor = Color3.fromRGB(0, 0, 255) -- Blue (Sheriff)
            end

            CreateHighlight(player, roleColor)
        end
    end
end

-- Run the update every frame
RunService.RenderStepped:Connect(UpdateESP)
