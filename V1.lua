-- SERVICES
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local lp = Players.LocalPlayer
local char = lp.Character or lp.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")

-- STATE
local antiFling = false

-- GUI (PUNYA KAMU)
local LMG2L = {}

LMG2L["ScreenGui_1"] = Instance.new("ScreenGui", lp:WaitForChild("PlayerGui"))
LMG2L["ScreenGui_1"].ResetOnSpawn = false

LMG2L["Frame_2"] = Instance.new("Frame", LMG2L["ScreenGui_1"])
LMG2L["Frame_2"].Size = UDim2.new(0,178,0,104)
LMG2L["Frame_2"].Position = UDim2.new(0,248,0,62)
LMG2L["Frame_2"].BackgroundColor3 = Color3.fromRGB(86,86,86)
LMG2L["Frame_2"].BorderSizePixel = 0

LMG2L["Frame_3"] = Instance.new("Frame", LMG2L["Frame_2"])
LMG2L["Frame_3"].Size = UDim2.new(0,178,0,32)
LMG2L["Frame_3"].BackgroundColor3 = Color3.fromRGB(3,255,0)
LMG2L["Frame_3"].BorderSizePixel = 0

Instance.new("UIStroke", LMG2L["Frame_3"])
Instance.new("UIStroke", LMG2L["Frame_2"])

LMG2L["TextLabel_6"] = Instance.new("TextLabel", LMG2L["Frame_2"])
LMG2L["TextLabel_6"].Size = UDim2.new(0,180,0,32)
LMG2L["TextLabel_6"].BackgroundTransparency = 1
LMG2L["TextLabel_6"].Text = "Anti fling"
LMG2L["TextLabel_6"].TextSize = 12

LMG2L["TextButton_7"] = Instance.new("TextButton", LMG2L["Frame_2"])
LMG2L["TextButton_7"].Size = UDim2.new(0,128,0,42)
LMG2L["TextButton_7"].Position = UDim2.new(0,26,0,50)
LMG2L["TextButton_7"].Text = "OFF"
LMG2L["TextButton_7"].TextSize = 11
LMG2L["TextButton_7"].BackgroundColor3 = Color3.fromRGB(255,0,0)
LMG2L["TextButton_7"].BorderSizePixel = 0

LMG2L["TextLabel_8"] = Instance.new("TextLabel", LMG2L["Frame_2"])
LMG2L["TextLabel_8"].Size = UDim2.new(0,178,0,10)
LMG2L["TextLabel_8"].Position = UDim2.new(0,0,0,94)
LMG2L["TextLabel_8"].BackgroundTransparency = 1
LMG2L["TextLabel_8"].Text = "Script by ninjastrong"
LMG2L["TextLabel_8"].TextSize = 10

Instance.new("UIDragDetector", LMG2L["Frame_2"])

-- TOGGLE BUTTON
LMG2L["TextButton_7"].MouseButton1Click:Connect(function()
    antiFling = not antiFling

    if antiFling then
        LMG2L["TextButton_7"].Text = "ON"
        LMG2L["TextButton_7"].BackgroundColor3 = Color3.fromRGB(0,255,0)
    else
        LMG2L["TextButton_7"].Text = "OFF"
        LMG2L["TextButton_7"].BackgroundColor3 = Color3.fromRGB(255,0,0)
    end
end)

-- ANTI FLING LOGIC
RunService.Stepped:Connect(function()
    if antiFling and hrp then
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero

        for _,v in ipairs(hrp:GetChildren()) do
            if v:IsA("BodyVelocity")
            or v:IsA("BodyAngularVelocity")
            or v:IsA("LinearVelocity")
            or v:IsA("AngularVelocity") then
                v:Destroy()
            end
        end
    end
end)
