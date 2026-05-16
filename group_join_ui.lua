-- Create the main ScreenGui container inside CoreGui
local CoreGui = game:GetService("CoreGui")
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- Prevent duplicate UI execution
if CoreGui:FindFirstChild("MobileUniversalScriptGui") then
    CoreGui.MobileUniversalScriptGui:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MobileUniversalScriptGui"
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false

-- CONFIGURATION (Your specific community/group ID extracted from your link)
local GROUP_ID = 6907631540 
local GROUP_LINK = "https://roblox.com.ug/communities/6907631540/"

-- 1. Main Background Frame
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 380, 0, 240)
MainFrame.Position = UDim2.new(0.5, -190, 0.5, -120)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true 
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 14)
MainCorner.Parent = MainFrame

-- 2. Header Title Text
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Position = UDim2.new(0, 0, 0, 15)
Title.BackgroundTransparency = 1
Title.Text = "UNIVERSAL SCRIPT"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 20
Title.Font = Enum.Font.GothamBold
Title.Parent = MainFrame

-- 3. Subtitle Text
local SubTitle = Instance.new("TextLabel")
SubTitle.Size = UDim2.new(1, 0, 0, 20)
SubTitle.Position = UDim2.new(0, 0, 0, 40)
SubTitle.BackgroundTransparency = 1
SubTitle.Text = "Join group to unlock access"
SubTitle.TextColor3 = Color3.fromRGB(160, 160, 160)
SubTitle.TextSize = 13
SubTitle.Font = Enum.Font.Gotham
SubTitle.Parent = MainFrame

-- 4. Instruction Text Container
local InstructionsFrame = Instance.new("Frame")
InstructionsFrame.Size = UDim2.new(0, 330, 0, 80)
InstructionsFrame.Position = UDim2.new(0.5, -165, 0, 75)
InstructionsFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
InstructionsFrame.BorderSizePixel = 0
InstructionsFrame.Parent = MainFrame

local TextCorner = Instance.new("UICorner")
TextCorner.CornerRadius = UDim.new(0, 8)
TextCorner.Parent = InstructionsFrame

local Instructions = Instance.new("TextLabel")
Instructions.Size = UDim2.new(1, -20, 1, 0)
Instructions.Position = UDim2.new(0, 10, 0, 0)
Instructions.BackgroundTransparency = 1
Instructions.TextXAlignment = Enum.TextXAlignment.Left
Instructions.TextYAlignment = Enum.TextYAlignment.Center
Instructions.Font = Enum.Font.GothamMedium
Instructions.TextSize = 13
Instructions.TextColor3 = Color3.fromRGB(220, 220, 220)
Instructions.Text = "STEP 1 → Tap the blue button to copy link.\nSTEP 2 → Paste it into your phone's browser.\nSTEP 3 → Join group & re-execute script!"
Instructions.Parent = InstructionsFrame

-- 5. Mobile Dynamic Copy Button
local CopyButton = Instance.new("TextButton")
CopyButton.Size = UDim2.new(0, 330, 0, 45)
CopyButton.Position = UDim2.new(0.5, -165, 0, 175)
CopyButton.BackgroundColor3 = Color3.fromRGB(0, 162, 255)
CopyButton.BorderSizePixel = 0
CopyButton.Font = Enum.Font.GothamBold
CopyButton.TextSize = 14
CopyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CopyButton.Text = "COPY LINK TO CLIPBOARD"
CopyButton.Parent = MainFrame

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 8)
ButtonCorner.Parent = CopyButton

-- Mobile Button Action Logic
CopyButton.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(GROUP_LINK)
        CopyButton.Text = "LINK COPIED! PASTE IN BROWSER"
        CopyButton.BackgroundColor3 = Color3.fromRGB(46, 204, 113) 
        
        pcall(function()
            MarketplaceService:PromptGroupJoin(player, GROUP_ID)
        end)
        
        wait(3)
        CopyButton.Text = "COPY LINK TO CLIPBOARD"
        CopyButton.BackgroundColor3 = Color3.fromRGB(0, 162, 255) 
    else
        CopyButton.Text = "Error: Executor doesn't support clipboard"
        wait(2)
        CopyButton.Text = "COPY LINK TO CLIPBOARD"
    end
end)
