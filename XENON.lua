end)
clearConsole.MouseButton1Click:Connect(function()
    consoleText.Text = "[XENON] Console cleared."
    outputText = "[OUTPUT] Cleared."
end)

-- Page navigation changes the center workspace content safely
local pages = {"Home", "Script Hub", "Library", "Settings", "About"}
local function navigate(name)
    statusPill:FindFirstChildOfClass("TextLabel").Text = "●  " .. string.upper(name)
    log("Opened " .. name .. ".")
    if name == "Script Hub" then
        consoleMode = "Script Hub"
        consoleText.Text = "[SCRIPT HUB] Use the editor for notes and code drafts.\n[DEMO] No remote execution is provided."
    elseif name == "Library" then
        consoleMode = "Console"
        log("Library is ready for saved local entries.")
    elseif name == "Settings" then
        consoleMode = "Console"
        log("Use the options panel to change interface toggles.")
    elseif name == "About" then
        consoleMode = "Console"
        log("XENON Premium UI demo, version 2.0.")
    else
        consoleMode = "Console"
        log("Home workspace selected.")
    end
end

for i, b in ipairs(navButtons) do
    local name = pages[i]
    b.MouseButton1Click:Connect(function()
        for j, other in ipairs(navButtons) do
            other.BackgroundColor3 = (i == j) and Color.panel3 or Color.panel2
        end
        navigate(name)
    end)
end

-- Editor tab and demo controls
addTab.MouseButton1Click:Connect(function()
    editor.Text = "-- New XENON tab\n"
    fileTab.Text = "▤  Script 2     ×"
    log("Created a new editor tab.")
end)

clearButton.MouseButton1Click:Connect(function()
    editor.Text = ""
    log("Editor contents cleared.")
end)

saveButton.MouseButton1Click:Connect(function()
    log("Draft saved for this session (not uploaded).")
end)

copyButton.MouseButton1Click:Connect(function()
    log("Use your device's text selection to copy editor contents.")
end)

demoButton.MouseButton1Click:Connect(function()
    log("UI demo action completed. Arbitrary code execution is disabled.")
end)

-- Show / hide console
local consoleVisible = true
local consoleToggle = optionStates
-- Toggle from the right-side option row by locating its button
for _, child in ipairs(options:GetChildren()) do
    if child:IsA("Frame") then
        local titleLabel = child:FindFirstChildOfClass("TextLabel")
        local toggle = child:FindFirstChildOfClass("TextButton")
        if titleLabel and titleLabel.Text == "Show console" and toggle then
            toggle.MouseButton1Click:Connect(function()
                consoleVisible = not consoleVisible
                bottom.Visible = consoleVisible
            end)
        elseif titleLabel and titleLabel.Text == "Line numbers" and toggle then
            toggle.MouseButton1Click:Connect(function()
                lineRail.Visible = not lineRail.Visible
                editor.Position = lineRail.Visible and UDim2.fromOffset(54, 8) or UDim2.fromOffset(12, 8)
                editor.Size = lineRail.Visible and UDim2.new(1, -64, 1, -16) or UDim2.new(1, -22, 1, -16)
            end)
        elseif titleLabel and titleLabel.Text == "Word wrap" and toggle then
            toggle.MouseButton1Click:Connect(function()
                editor.TextWrapped = not editor.TextWrapped
            end)
        end
    end
end

-- Drag window by header
local dragging, dragStart, startPos, dragInput = false, nil, nil, nil
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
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
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

log("XENON 2.0 workspace loaded.")
