-- XENON PREMIUM - Black & White Roblox GUI
-- Intended for a LocalScript in your own Roblox experience.
-- This is a UI demo; it does not inject into Roblox or execute remote scripts.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("XENON_Premium")
if old then old:Destroy() end

local C = {
    bg = Color3.fromRGB(9, 9, 11),
    panel = Color3.fromRGB(16, 16, 19),
    panel2 = Color3.fromRGB(24, 24, 28),
    hover = Color3.fromRGB(38, 38, 43),
    white = Color3.fromRGB(245, 245, 248),
    muted = Color3.fromRGB(145, 145, 153),
    line = Color3.fromRGB(48, 48, 54),
}

local gui = Instance.new("ScreenGui")
gui.Name = "XENON_Premium"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local function corner(parent, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 8)
    c.Parent = parent
end

local function outline(parent)
    local s = Instance.new("UIStroke")
    s.Color = C.line
    s.Thickness = 1
    s.Parent = parent
end

local function label(parent, text, size, position, dimensions, font, color)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Position = position
    l.Size = dimensions
    l.Font = font or Enum.Font.Gotham
    l.Text = text
    l.TextSize = size
    l.TextColor3 = color or C.white
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = parent
    return l
end

local function button(parent, text, position, dimensions)
    local b = Instance.new("TextButton")
    b.Position = position
    b.Size = dimensions
    b.BackgroundColor3 = C.panel2
    b.BorderSizePixel = 0
    b.AutoButtonColor = false
    b.Font = Enum.Font.GothamMedium
    b.Text = text
    b.TextSize = 13
    b.TextColor3 = C.white
    b.Parent = parent
    corner(b, 8)
    b.MouseEnter:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.12), {BackgroundColor3 = C.hover}):Play()
    end)
    b.MouseLeave:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.12), {BackgroundColor3 = C.panel2}):Play()
    end)
    return b
end

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0.92, 0, 0.84, 0)
main.Position = UDim2.new(0.04, 0, 0.08, 0)
main.BackgroundColor3 = C.bg
main.BorderSizePixel = 0
main.Parent = gui
corner(main, 14)
outline(main)

local sizeLimit = Instance.new("UISizeConstraint")
sizeLimit.MinSize = Vector2.new(340, 300)
sizeLimit.MaxSize = Vector2.new(1100, 760)
sizeLimit.Parent = main

-- Header
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 58)
header.BackgroundColor3 = C.bg
header.BorderSizePixel = 0
header.Parent = main
corner(header, 14)

label(header, "✦  XENON", 23, UDim2.fromOffset(20, 0), UDim2.new(0, 190, 1, 0), Enum.Font.GothamBold)
local status = label(header, "●  INTERFACE READY", 10, UDim2.new(1, -205, 0, 0), UDim2.fromOffset(150, 58), Enum.Font.GothamMedium, C.muted)
status.TextXAlignment = Enum.TextXAlignment.Right

local close = button(header, "×", UDim2.new(1, -43, 0, 12), UDim2.fromOffset(30, 30))
close.TextSize = 20
close.MouseButton1Click:Connect(function() gui:Destroy() end)

-- Main content layout
local sidebar = Instance.new("Frame")
sidebar.Position = UDim2.fromOffset(12, 68)
sidebar.Size = UDim2.new(0, 145, 1, -82)
sidebar.BackgroundColor3 = C.panel
sidebar.BorderSizePixel = 0
sidebar.Parent = main
corner(sidebar, 10)

label(sidebar, "WORKSPACE", 9, UDim2.fromOffset(14, 14), UDim2.new(1, -20, 0, 20), Enum.Font.GothamBold, C.muted)

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(169, 68)
content.Size = UDim2.new(1, -181, 1, -82)
content.BackgroundColor3 = C.panel
content.BorderSizePixel = 0
content.Parent = main
corner(content, 10)

local pageNames = {"Home", "Script Hub", "Library", "Settings", "About"}
local pages = {}
local currentPage

for _, name in ipairs(pageNames) do
    local page = Instance.new("Frame")
    page.Name = name:gsub("%s", "")
    page.Size = UDim2.fromScale(1, 1)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = content
    pages[name] = page
end

local function switchPage(name)
    currentPage = name
    for pageName, page in pairs(pages) do
        page.Visible = pageName == name
    end
    status.Text = "●  " .. string.upper(name)
end

for i, name in ipairs(pageNames) do
    local b = button(sidebar, name, UDim2.fromOffset(9, 43 + (i - 1) * 43), UDim2.new(1, -18, 0, 35))
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.Text = "   " .. name
    b.MouseButton1Click:Connect(function() switchPage(name) end)
end

local function pageTitle(page, titleText, subtitleText)
    label(page, titleText, 22, UDim2.fromOffset(20, 17), UDim2.new(1, -40, 0, 32), Enum.Font.GothamBold)
    label(page, subtitleText, 11, UDim2.fromOffset(21, 51), UDim2.new(1, -42, 0, 24), Enum.Font.Gotham, C.muted)
end

local function card(parent, titleText, bodyText, y, height)
    local f = Instance.new("Frame")
    f.Position = UDim2.fromOffset(20, y)
    f.Size = UDim2.new(1, -40, 0, height or 82)
    f.BackgroundColor3 = C.panel2
    f.BorderSizePixel = 0
    f.Parent = parent
    corner(f, 9)
    outline(f)
    label(f, titleText, 14, UDim2.fromOffset(14, 10), UDim2.new(1, -28, 0, 22), Enum.Font.GothamBold)
    label(f, bodyText, 11, UDim2.fromOffset(14, 37), UDim2.new(1, -28, 0, 30), Enum.Font.Gotham, C.muted)
    return f
end

-- Home
local home = pages.Home
pageTitle(home, "Welcome to XENON", "A clean monochrome workspace for your Roblox experience.")
card(home, "XENON Premium", "Your black-and-white interface is loaded and ready.", 91)
card(home, "System Status", "Local interface running for " .. player.DisplayName .. ".", 187)
card(home, "Quick Start", "Use the navigation on the left to explore the interface.", 283)

-- Script Hub (safe demo entries only)
local hub = pages["Script Hub"]
pageTitle(hub, "Script Hub", "Browse built-in demo actions for your own experience.")

local search = Instance.new("TextBox")
search.Position = UDim2.fromOffset(20, 86)
search.Size = UDim2.new(1, -40, 0, 36)
search.BackgroundColor3 = C.panel2
search.BorderSizePixel = 0
search.PlaceholderText = "Search demos..."
search.PlaceholderColor3 = C.muted
search.Text = ""
search.TextColor3 = C.white
search.Font = Enum.Font.Gotham
search.TextSize = 12
search.ClearTextOnFocus = false
search.Parent = hub
corner(search, 8)

local demoList = Instance.new("ScrollingFrame")
demoList.Position = UDim2.fromOffset(20, 133)
demoList.Size = UDim2.new(1, -40, 1, -153)
demoList.BackgroundTransparency = 1
demoList.BorderSizePixel = 0
demoList.ScrollBarThickness = 3
demoList.ScrollBarImageColor3 = C.muted
demoList.CanvasSize = UDim2.new()
demoList.AutomaticCanvasSize = Enum.AutomaticSize.Y
demoList.Parent = hub

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 9)
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Parent = demoList

local demos = {
    {name = "Welcome Message", description = "Show a welcome message in the XENON console."},
    {name = "Player Information", description = "Display your in-game display name and username."},
    {name = "UI Status Check", description = "Check that the XENON interface is responsive."},
}

local consoleLog
local function writeLog(message)
    if consoleLog then
        consoleLog.Text = consoleLog.Text .. "\n" .. os.date("%H:%M:%S") .. "  " .. message
    end
end

local demoRows = {}
for index, demo in ipairs(demos) do
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -4, 0, 75)
    row.BackgroundColor3 = C.panel2
    row.BorderSizePixel = 0
    row.LayoutOrder = index
    row.Parent = demoList
    corner(row, 8)
    outline(row)

    label(row, demo.name, 13, UDim2.fromOffset(12, 9), UDim2.new(1, -115, 0, 22), Enum.Font.GothamBold)
    label(row, demo.description, 10, UDim2.fromOffset(12, 34), UDim2.new(1, -115, 0, 25), Enum.Font.Gotham, C.muted)
    local open = button(row, "Run demo", UDim2.new(1, -94, 0.5, -15), UDim2.fromOffset(82, 30))
    open.MouseButton1Click:Connect(function()
        if demo.name == "Welcome Message" then
            writeLog("Welcome to XENON, " .. player.DisplayName .. ".")
        elseif demo.name == "Player Information" then
            writeLog("Player: " .. player.Name .. " | Display: " .. player.DisplayName)
        else
            writeLog("UI status check completed successfully.")
        end
    end)
    table.insert(demoRows, {frame = row, name = string.lower(demo.name), description = string.lower(demo.description)})
end

search:GetPropertyChangedSignal("Text"):Connect(function()
    local query = string.lower(search.Text)
    for _, item in ipairs(demoRows) do
        item.frame.Visible = query == "" or string.find(item.name, query, 1, true) ~= nil
            or string.find(item.description, query, 1, true) ~= nil
    end
end)

-- Library
local library = pages.Library
pageTitle(library, "Library", "Your saved items and custom entries.")
card(library, "No saved items yet", "Demo entries can be explored in the Script Hub tab.", 91)

-- Settings
local settings = pages.Settings
pageTitle(settings, "Settings", "Customize the local XENON interface.")
local compact = false
local compactButton = button(settings, "Window size: Normal", UDim2.fromOffset(20, 94), UDim2.fromOffset(210, 38))
compactButton.MouseButton1Click:Connect(function()
    compact = not compact
    if compact then
        main.Size = UDim2.new(0.78, 0, 0.72, 0)
        main.Position = UDim2.new(0.11, 0, 0.14, 0)
        compactButton.Text = "Window size: Compact"
    else
        main.Size = UDim2.new(0.92, 0, 0.84, 0)
        main.Position = UDim2.new(0.04, 0, 0.08, 0)
        compactButton.Text = "Window size: Normal"
    end
end)

-- About
local about = pages.About
pageTitle(about, "About XENON", "Project information.")
card(about, "XENON Premium", "Monochrome Roblox interface demo.", 91)
card(about, "Version", "1.0.0  |  Local UI build", 187)
card(about, "Compatibility", "Designed for a LocalScript in your own Roblox experience.", 283)

-- Console footer
local console = Instance.new("Frame")
console.Position = UDim2.new(0, 169, 1, -105)
console.Size = UDim2.new(1, -181, 0, 93)
console.BackgroundColor3 = C.panel
console.BorderSizePixel = 0
console.Parent = main
corner(console, 9)
outline(console)

label(console, "CONSOLE  /  OUTPUT", 9, UDim2.fromOffset(13, 8), UDim2.new(1, -26, 0, 17), Enum.Font.GothamBold, C.muted)

consoleLog = Instance.new("TextLabel")
consoleLog.Position = UDim2.fromOffset(13, 29)
consoleLog.Size = UDim2.new(1, -26, 1, -36)
consoleLog.BackgroundTransparency = 1
consoleLog.Text = os.date("%H:%M:%S") .. "  XENON interface initialized."
consoleLog.TextColor3 = C.white
consoleLog.TextSize = 10
consoleLog.Font = Enum.Font.Code
consoleLog.TextXAlignment = Enum.TextXAlignment.Left
consoleLog.TextYAlignment = Enum.TextYAlignment.Top
consoleLog.TextWrapped = true
consoleLog.Parent = console

-- Drag window using the header
local dragging = false
local dragInput, dragStart, startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)

header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale, startPosition.X.Offset + delta.X,
            startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
        )
    end
end)

switchPage("Home")
writeLog("Ready. Choose a page from the sidebar.")
