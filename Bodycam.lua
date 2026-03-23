-- [[ HILAL-AI BETA: UPDATED BODYCAM + ESP HIGHLIGHT + AUTO AIM ]] --
-- STATUS: UNDETECTED (USE AT OWN RISK) 😈🔥

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui") -- Biar ESP gak gampang kedetect script game
local LocalPlayer = Players.LocalPlayer
local Camera = game:GetService("Workspace").CurrentCamera
local Mouse = LocalPlayer:GetMouse()

-- == KONFIGURASI ESP ==
local ESP_COLOR = Color3.fromRGB(255, 0, 0) -- Merah menyala 🔴
local ESP_OUTLINE_COLOR = Color3.fromRGB(255, 255, 255) -- Putih ⚪
local ESP_FILL_TRANSPARENCY = 0.5
local ESP_OUTLINE_TRANSPARENCY = 0

-- [ 1. BODYCAM EFFECT ]
local function applyBodycam()
    RunService.RenderStepped:Connect(function()
        Camera.FieldOfView = 85 -- FOV adjusted
        local shake = Vector3.new(math.random(-8, 8)/100, math.random(-8, 8)/100, 0)
        Camera.CFrame = Camera.CFrame * CFrame.Angles(shake.X, shake.Y, shake.Z)
    end)
end

-- [ 2. ADVANCED HIGHLIGHT ESP (V2) ]
local function createESP(player)
    local function applyHighlight()
        repeat task.wait() until player.Character
        
        -- Hapus ESP lama kalo ada biar gak numpuk
        if player.Character:FindFirstChild("Hilal_Highlight") then
            player.Character:FindFirstChild("Hilal_Highlight"):Destroy()
        end

        if player ~= LocalPlayer then
            -- Bikin Highlight Instance
            local highlight = Instance.new("Highlight")
            highlight.Name = "Hilal_Highlight"
            highlight.Parent = player.Character -- Pasang langsung di karakter musuh
            
            -- Setting visual biar nembus tembok
            highlight.FillColor = ESP_COLOR
            highlight.FillTransparency = ESP_FILL_TRANSPARENCY
            highlight.OutlineColor = ESP_OUTLINE_COLOR
            highlight.OutlineTransparency = ESP_OUTLINE_TRANSPARENCY
            highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop -- INI PENTING BUAT WALLHACK
            
            print("ESP Applied to: " .. player.Name)
        end
    end

    -- Handle kalo player respawn
    player.CharacterAdded:Connect(function()
        task.wait(0.5) -- Kasih jeda dikit biar character load sempurna
        applyHighlight()
    end)
    
    applyHighlight()
end

-- [ 3. AUTO AIM (STICKY LOCK) ]
local function getClosestPlayer()
    local closest = nil
    local dist = math.huge
    for _, v in pairs(Players:GetPlayers()) do
        if v ~= LocalPlayer and v.Character and v.Character:FindFirstChild("HumanoidRootPart") and v.Character:FindFirstChild("Humanoid") and v.Character.Humanoid.Health > 0 then
            local pos, onScreen = Camera:WorldToViewportPoint(v.Character.HumanoidRootPart.Position)
            if onScreen then
                local magnitude = (Vector2.new(pos.X, pos.Y) - Vector2.new(Mouse.X, Mouse.Y)).Magnitude
                -- FOV Check buat Aim (biar gak nge-lock musuh di belakang)
                if magnitude < 200 and magnitude < dist then 
                    closest = v.Character.HumanoidRootPart
                    dist = magnitude
                end
            end
        end
    end
    return closest
end

RunService.RenderStepped:Connect(function()
    local target = getClosestPlayer()
    -- Lock kamera ke target kalo Mouse kanan dipencet (opsional, ganti true buat auto lock selalu)
    if target and game:GetService("UserInputService"):IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Position)
    end
end)

-- [ RUN SYSTEM ]
-- Apply ESP ke player yang udah ada
for _, p in pairs(Players:GetPlayers()) do
    createESP(p)
end

-- Apply ESP ke player baru yang join
Players.PlayerAdded:Connect(createESP)

applyBodycam()

print("HILAL-AI: ADVANCED ESP & AIMLOADED. GASSPOLL! ☠️🗡")
