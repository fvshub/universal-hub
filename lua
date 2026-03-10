-- FVS Script Loading Intro (Rayfield Style)
-- Place this at the TOP of your script, before everything else

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "FVSIntro"
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.DisplayOrder = 999
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

-- Background Blur
local Blur = Instance.new("BlurEffect")
Blur.Size = 24
Blur.Parent = game:GetService("Lighting")

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(1, 0, 1, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

-- Particle / Grid Effect (subtle lines)
local Grid = Instance.new("Frame")
Grid.Size = UDim2.new(1, 0, 1, 0)
Grid.BackgroundTransparency = 1
Grid.Parent = MainFrame

for i = 1, 8 do
    local line = Instance.new("Frame")
    line.Size = UDim2.new(1, 0, 0, 1)
    line.Position = UDim2.new(0, 0, i / 9, 0)
    line.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    line.BackgroundTransparency = 0.94
    line.BorderSizePixel = 0
    line.Parent = Grid
end
for i = 1, 12 do
    local line = Instance.new("Frame")
    line.Size = UDim2.new(0, 1, 1, 0)
    line.Position = UDim2.new(i / 13, 0, 0, 0)
    line.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    line.BackgroundTransparency = 0.94
    line.BorderSizePixel = 0
    line.Parent = Grid
end

-- Glow Orb (center decoration)
local GlowOrb = Instance.new("Frame")
GlowOrb.Size = UDim2.new(0, 300, 0, 300)
GlowOrb.Position = UDim2.new(0.5, -150, 0.5, -150)
GlowOrb.BackgroundColor3 = Color3.fromRGB(100, 60, 255)
GlowOrb.BackgroundTransparency = 0.85
GlowOrb.BorderSizePixel = 0
GlowOrb.Parent = MainFrame
local GlowCorner = Instance.new("UICorner")
GlowCorner.CornerRadius = UDim.new(1, 0)
GlowCorner.Parent = GlowOrb

-- Card (center box)
local Card = Instance.new("Frame")
Card.Size = UDim2.new(0, 420, 0, 230)
Card.Position = UDim2.new(0.5, -210, 0.5, -115)
Card.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
Card.BackgroundTransparency = 0
Card.BorderSizePixel = 0
Card.Parent = MainFrame
local CardCorner = Instance.new("UICorner")
CardCorner.CornerRadius = UDim.new(0, 16)
CardCorner.Parent = Card

-- Card Stroke
local CardStroke = Instance.new("UIStroke")
CardStroke.Color = Color3.fromRGB(100, 60, 255)
CardStroke.Thickness = 1.5
CardStroke.Transparency = 0.5
CardStroke.Parent = Card

-- Top accent bar
local AccentBar = Instance.new("Frame")
AccentBar.Size = UDim2.new(1, 0, 0, 3)
AccentBar.Position = UDim2.new(0, 0, 0, 0)
AccentBar.BackgroundColor3 = Color3.fromRGB(120, 80, 255)
AccentBar.BorderSizePixel = 0
AccentBar.Parent = Card
local AccentBarCorner = Instance.new("UICorner")
AccentBarCorner.CornerRadius = UDim.new(0, 16)
AccentBarCorner.Parent = AccentBar

-- Badge: "WELCOME TO"
local Badge = Instance.new("TextLabel")
Badge.Size = UDim2.new(0, 160, 0, 26)
Badge.Position = UDim2.new(0.5, -80, 0, 28)
Badge.BackgroundColor3 = Color3.fromRGB(100, 60, 255)
Badge.BackgroundTransparency = 0.7
Badge.Text = "✦  WELCOME TO  ✦"
Badge.TextColor3 = Color3.fromRGB(200, 180, 255)
Badge.TextSize = 11
Badge.Font = Enum.Font.GothamBold
Badge.BorderSizePixel = 0
Badge.Parent = Card
local BadgeCorner = Instance.new("UICorner")
BadgeCorner.CornerRadius = UDim.new(0, 20)
BadgeCorner.Parent = Badge

-- Main Title
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -20, 0, 58)
Title.Position = UDim2.new(0, 10, 0, 56)
Title.BackgroundTransparency = 1
Title.Text = "FVS Script"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 46
Title.Font = Enum.Font.GothamBlack
Title.TextXAlignment = Enum.TextXAlignment.Center
Title.Parent = Card

-- Subtitle
local Subtitle = Instance.new("TextLabel")
Subtitle.Size = UDim2.new(1, -20, 0, 24)
Subtitle.Position = UDim2.new(0, 10, 0, 112)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "Universal Script Hub  •  Loading your experience..."
Subtitle.TextColor3 = Color3.fromRGB(140, 120, 200)
Subtitle.TextSize = 13
Subtitle.Font = Enum.Font.Gotham
Subtitle.TextXAlignment = Enum.TextXAlignment.Center
Subtitle.Parent = Card

-- Divider
local Divider = Instance.new("Frame")
Divider.Size = UDim2.new(0.85, 0, 0, 1)
Divider.Position = UDim2.new(0.075, 0, 0, 144)
Divider.BackgroundColor3 = Color3.fromRGB(80, 60, 140)
Divider.BackgroundTransparency = 0.5
Divider.BorderSizePixel = 0
Divider.Parent = Card

-- Progress Bar Background
local BarBG = Instance.new("Frame")
BarBG.Size = UDim2.new(0.85, 0, 0, 7)
BarBG.Position = UDim2.new(0.075, 0, 0, 160)
BarBG.BackgroundColor3 = Color3.fromRGB(40, 35, 65)
BarBG.BorderSizePixel = 0
BarBG.Parent = Card
local BarBGCorner = Instance.new("UICorner")
BarBGCorner.CornerRadius = UDim.new(1, 0)
BarBGCorner.Parent = BarBG

-- Progress Bar Fill
local BarFill = Instance.new("Frame")
BarFill.Size = UDim2.new(0, 0, 1, 0)
BarFill.BackgroundColor3 = Color3.fromRGB(120, 80, 255)
BarFill.BorderSizePixel = 0
BarFill.Parent = BarBG
local BarFillCorner = Instance.new("UICorner")
BarFillCorner.CornerRadius = UDim.new(1, 0)
BarFillCorner.Parent = BarFill

-- Status Label
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, -20, 0, 20)
StatusLabel.Position = UDim2.new(0, 10, 0, 172)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "Initializing..."
StatusLabel.TextColor3 = Color3.fromRGB(120, 100, 180)
StatusLabel.TextSize = 12
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.TextXAlignment = Enum.TextXAlignment.Center
StatusLabel.Parent = Card

-- Version label (bottom right of card)
local VersionLabel = Instance.new("TextLabel")
VersionLabel.Size = UDim2.new(0, 80, 0, 18)
VersionLabel.Position = UDim2.new(1, -88, 1, -24)
VersionLabel.BackgroundTransparency = 1
VersionLabel.Text = "v1.0.0"
VersionLabel.TextColor3 = Color3.fromRGB(80, 65, 120)
VersionLabel.TextSize = 11
VersionLabel.Font = Enum.Font.GothamBold
VersionLabel.TextXAlignment = Enum.TextXAlignment.Right
VersionLabel.Parent = Card

-- Animate in
Card.Position = UDim2.new(0.5, -210, 0.6, -115)
Card.BackgroundTransparency = 1
Title.TextTransparency = 1
Badge.BackgroundTransparency = 1
Badge.TextTransparency = 1
Subtitle.TextTransparency = 1

local function Tween(obj, props, t, style, dir)
    style = style or Enum.EasingStyle.Quart
    dir = dir or Enum.EasingDirection.Out
    TweenService:Create(obj, TweenInfo.new(t, style, dir), props):Play()
end

task.wait(0.2)
Tween(Card, {Position = UDim2.new(0.5, -210, 0.5, -115), BackgroundTransparency = 0}, 0.6)
task.wait(0.35)
Tween(Badge, {BackgroundTransparency = 0.7, TextTransparency = 0}, 0.4)
task.wait(0.2)
Tween(Title, {TextTransparency = 0}, 0.5)
task.wait(0.2)
Tween(Subtitle, {TextTransparency = 0}, 0.4)

-- Loading steps
local steps = {
    {text = "Loading modules...",      pct = 0.20},
    {text = "Connecting to server...", pct = 0.45},
    {text = "Fetching scripts...",     pct = 0.65},
    {text = "Applying patches...",     pct = 0.82},
    {text = "Ready!",                  pct = 1.00},
}

task.wait(0.3)

for _, step in ipairs(steps) do
    StatusLabel.Text = step.text
    Tween(BarFill, {Size = UDim2.new(step.pct, 0, 1, 0)}, 0.45, Enum.EasingStyle.Quart)
    task.wait(0.5)
end

task.wait(0.4)
StatusLabel.Text = "✦ Welcome, " .. LocalPlayer.DisplayName .. "! ✦"
task.wait(0.8)

-- Fade out
Tween(MainFrame, {BackgroundTransparency = 1}, 0.6)
Tween(Card, {BackgroundTransparency = 1, Position = UDim2.new(0.5, -210, 0.4, -115)}, 0.6)
Tween(Title, {TextTransparency = 1}, 0.4)
Tween(Subtitle, {TextTransparency = 1}, 0.4)
Tween(Badge, {TextTransparency = 1, BackgroundTransparency = 1}, 0.3)
Tween(StatusLabel, {TextTransparency = 1}, 0.3)

-- Remove blur
TweenService:Create(Blur, TweenInfo.new(0.6), {Size = 0}):Play()
task.wait(0.7)

ScreenGui:Destroy()
Blur:Destroy()

-- =============================
-- YOUR MAIN SCRIPT STARTS HERE
-- =============================
loadstring(game:HttpGet("https://raw.githubusercontent.com/fvshub/universal-hub-roblox-scripts/refs/heads/main/lua"))()
