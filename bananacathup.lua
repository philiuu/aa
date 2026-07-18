local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local COLORS = {
    Background    = Color3.fromRGB(18, 18, 18),
    Background2   = Color3.fromRGB(25, 25, 25),
    TabActive     = Color3.fromRGB(35, 35, 35),
    Text          = Color3.fromRGB(255, 255, 255),
    TextGray      = Color3.fromRGB(200, 200, 200),
    Accent        = Color3.fromRGB(255, 215, 0),
    ButtonGrad1   = Color3.fromRGB(218, 165, 32),
    ButtonGrad2   = Color3.fromRGB(184, 134, 11),
    ButtonText    = Color3.fromRGB(0, 0, 0),
    BorderAccent  = Color3.fromRGB(255, 215, 0),
}

local function makeDraggable(topBarObject, object)
    local dragging = false
    local dragInput, dragStart, startPosition
    local uis = UserInputService

    topBarObject.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = object.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    topBarObject.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    uis.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            object.Position = UDim2.new(
                startPosition.X.Scale, startPosition.X.Offset + delta.X,
                startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
            )
        end
    end)
end

local function CreateMenuToggle()
    local toggleGui = Instance.new("ScreenGui")
    toggleGui.Name = "MenuToggle"
    toggleGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    toggleGui.Parent = CoreGui

    local toggleBtn = Instance.new("ImageButton")
    toggleBtn.Name = "ToggleButton"
    toggleBtn.Parent = toggleGui
    toggleBtn.AnchorPoint = Vector2.new(0, 0.5)
    toggleBtn.Size = UDim2.new(0, 55, 0, 55)
    toggleBtn.Position = UDim2.new(0, 10, 0.5, 0)
    toggleBtn.Image = "rbxassetid://123613996022560"
    toggleBtn.ScaleType = Enum.ScaleType.Fit
    toggleBtn.BackgroundTransparency = 1

    local stroke = Instance.new("UIStroke")
    stroke.Parent = toggleBtn
    stroke.Color = COLORS.Accent
    stroke.Thickness = 2.5
    stroke.Transparency = 0.2

    local shadow = Instance.new("ImageLabel")
    shadow.Name = "Shadow"
    shadow.Parent = toggleBtn
    shadow.Size = UDim2.new(1.3, 0, 1.3, 0)
    shadow.Position = UDim2.new(-0.15, 0, -0.15, 0)
    shadow.BackgroundTransparency = 1
    shadow.Image = "rbxassetid://5028857084"
    shadow.ImageTransparency = 0.6
    shadow.ScaleType = Enum.ScaleType.Slice
    shadow.SliceCenter = Rect.new(24, 24, 276, 276)
    shadow.ZIndex = -1

    toggleBtn.MouseEnter:Connect(function()
        TweenService:Create(toggleBtn, TweenInfo.new(0.2), { Size = UDim2.new(0, 60, 0, 60) }):Play()
    end)
    toggleBtn.MouseLeave:Connect(function()
        TweenService:Create(toggleBtn, TweenInfo.new(0.2), { Size = UDim2.new(0, 55, 0, 55) }):Play()
    end)

    return toggleBtn
end

local function CreateMainMenu()
    local mainGui = Instance.new("ScreenGui")
    mainGui.Name = "dumemay GUI"
    mainGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    mainGui.Parent = CoreGui
    mainGui.Enabled = false

    local mainFrame = Instance.new("Frame")
    mainFrame.Name = "MainFrame"
    mainFrame.Parent = mainGui
    mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    mainFrame.Size = UDim2.new(0, 780, 0, 480)
    mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
    mainFrame.BackgroundColor3 = COLORS.Background
    mainFrame.BackgroundTransparency = 0.15
    mainFrame.ClipsDescendants = true

    local corner = Instance.new("UICorner")
    corner.Parent = mainFrame
    corner.CornerRadius = UDim.new(0, 8)

    local border = Instance.new("UIStroke")
    border.Parent = mainFrame
    border.Color = COLORS.Accent
    border.Thickness = 1.5
    border.Transparency = 0.2

    local shadow = Instance.new("ImageLabel")
    shadow.Name = "Shadow"
    shadow.Parent = mainFrame
    shadow.Size = UDim2.new(1, 20, 1, 20)
    shadow.Position = UDim2.new(-0.01, 0, -0.01, 0)
    shadow.BackgroundTransparency = 1
    shadow.Image = "rbxassetid://5028857084"
    shadow.ImageTransparency = 0.7
    shadow.ScaleType = Enum.ScaleType.Slice
    shadow.SliceCenter = Rect.new(24, 24, 276, 276)
    shadow.ZIndex = -1

    local header = Instance.new("Frame")
    header.Name = "Header"
    header.Parent = mainFrame
    header.Size = UDim2.new(1, 0, 0, 44)
    header.BackgroundTransparency = 1
    header.BorderSizePixel = 0

    local title = Instance.new("TextLabel")
    title.Parent = header
    title.Size = UDim2.new(1, 0, 1, 0)
    title.BackgroundTransparency = 1
    title.RichText = true
    title.Text = '<font color="rgb(255,215,0)">Banana Cat Hub</font> <font color="rgb(255,255,255)">- Blox Fruit</font>'
    title.TextColor3 = COLORS.Accent
    title.Font = Enum.Font.GothamBold
    title.TextSize = 18
    title.TextXAlignment = Enum.TextXAlignment.Center
    title.TextYAlignment = Enum.TextYAlignment.Center

    local headerIcon = Instance.new("ImageLabel")
    headerIcon.Parent = header
    headerIcon.Size = UDim2.new(0, 26, 0, 26)
    headerIcon.Position = UDim2.new(0, 10, 0.5, -13)
    headerIcon.Image = "rbxassetid://123613996022560"
    headerIcon.BackgroundTransparency = 1

    local body = Instance.new("Frame")
    body.Parent = mainFrame
    body.Size = UDim2.new(1, 0, 1, -44)
    body.Position = UDim2.new(0, 0, 0, 44)
    body.BackgroundTransparency = 1

    local leftCol = Instance.new("Frame")
    leftCol.Name = "LeftCol"
    leftCol.Parent = body
    leftCol.Size = UDim2.new(0.25, 0, 1, 0)
    leftCol.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
    leftCol.BackgroundTransparency = 0.1

    local leftCorner = Instance.new("UICorner")
    leftCorner.Parent = leftCol
    leftCorner.CornerRadius = UDim.new(0, 8)

    local searchBox = Instance.new("TextBox")
    searchBox.Parent = leftCol
    searchBox.Size = UDim2.new(1, -16, 0, 30)
    searchBox.Position = UDim2.new(0, 8, 0, 8)
    searchBox.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    searchBox.BackgroundTransparency = 0.1
    searchBox.Text = ""
    searchBox.PlaceholderText = "Search section or Func"
    searchBox.PlaceholderColor3 = Color3.fromRGB(180, 180, 180)
    searchBox.TextColor3 = COLORS.Text
    searchBox.Font = Enum.Font.Gotham
    searchBox.TextSize = 13
    searchBox.TextXAlignment = Enum.TextXAlignment.Left
    searchBox.BorderSizePixel = 0

    local searchCorner = Instance.new("UICorner")
    searchCorner.Parent = searchBox
    searchCorner.CornerRadius = UDim.new(0, 6)

    local searchIcon = Instance.new("ImageLabel")
    searchIcon.Parent = searchBox
    searchIcon.Size = UDim2.new(0, 18, 0, 18)
    searchIcon.Position = UDim2.new(1, -28, 0.5, -9)
    searchIcon.BackgroundTransparency = 1
    searchIcon.Image = "rbxassetid://8154282545"
    searchIcon.ImageColor3 = Color3.fromRGB(180, 180, 180)

    local tabScroll = Instance.new("ScrollingFrame")
    tabScroll.Parent = leftCol
    tabScroll.Size = UDim2.new(1, 0, 1, -48)
    tabScroll.Position = UDim2.new(0, 0, 0, 46)
    tabScroll.BackgroundTransparency = 1
    tabScroll.ScrollBarThickness = 2
    tabScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    tabScroll.BorderSizePixel = 0

    local tabLayout = Instance.new("UIListLayout")
    tabLayout.Parent = tabScroll
    tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
    tabLayout.Padding = UDim.new(0, 2)

    tabLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        tabScroll.CanvasSize = UDim2.new(0, 0, 0, tabLayout.AbsoluteContentSize.Y + 8)
    end)

    local rightCol = Instance.new("Frame")
    rightCol.Name = "RightCol"
    rightCol.Parent = body
    rightCol.Size = UDim2.new(0.75, 0, 1, 0)
    rightCol.Position = UDim2.new(0.25, 0, 0, 0)
    rightCol.BackgroundColor3 = COLORS.Background2
    rightCol.BackgroundTransparency = 0.12

    local rightCorner = Instance.new("UICorner")
    rightCorner.Parent = rightCol
    rightCorner.CornerRadius = UDim.new(0, 8)

    local contentScroll = Instance.new("ScrollingFrame")
    contentScroll.Parent = rightCol
    contentScroll.Size = UDim2.new(1, -10, 1, -10)
    contentScroll.Position = UDim2.new(0, 5, 0, 5)
    contentScroll.BackgroundTransparency = 1
    contentScroll.ScrollBarThickness = 4
    contentScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    contentScroll.BorderSizePixel = 0

    local contentLayout = Instance.new("UIListLayout")
    contentLayout.Parent = contentScroll
    contentLayout.SortOrder = Enum.SortOrder.LayoutOrder
    contentLayout.Padding = UDim.new(0, 8)

    contentLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        contentScroll.CanvasSize = UDim2.new(0, 0, 0, contentLayout.AbsoluteContentSize.Y + 10)
    end)

    return mainGui, mainFrame, leftCol, rightCol, tabScroll, contentScroll, tabLayout, contentLayout, header
end

local TAB_NAMES = {
    "Shop",
    "Status And Server",
    "LocalPlayer",
    "Setting Farm",
    "Hold and Select Skill",
    "Farming",
    "Stack Farming",
    "Farming Other",
    "Fruit and Raid, Dungec",
    "Sea Event",
}

local function BuildTabs(mainFrame, leftCol, rightCol, tabScroll, contentScroll, tabLayout, contentLayout)
    local tabButtons = {}
    local tabContents = {}
    local selectedTab = nil

    for i, tabName in ipairs(TAB_NAMES) do
        local btn = Instance.new("TextButton")
        btn.Name = tabName .. "Tab"
        btn.Parent = tabScroll
        btn.Size = UDim2.new(1, -12, 0, 32)
        btn.Position = UDim2.new(0, 6, 0, (i-1)*34)
        btn.BackgroundColor3 = COLORS.Background
        btn.BackgroundTransparency = 0.3
        btn.Text = tabName
        btn.TextColor3 = COLORS.TextGray
        btn.Font = Enum.Font.Gotham
        btn.TextSize = 14
        btn.AutoButtonColor = false
        btn.BorderSizePixel = 0
        btn.TextXAlignment = Enum.TextXAlignment.Left
        btn.TextTransparency = 0.2

        local goldBar = Instance.new("Frame")
        goldBar.Parent = btn
        goldBar.Size = UDim2.new(0, 3, 1, -6)
        goldBar.Position = UDim2.new(0, 0, 0.5, -0.5)
        goldBar.BackgroundColor3 = COLORS.Accent
        goldBar.BackgroundTransparency = 1
        goldBar.BorderSizePixel = 0

        local btnCorner = Instance.new("UICorner")
        btnCorner.Parent = btn
        btnCorner.CornerRadius = UDim.new(0, 4)

        btn.MouseEnter:Connect(function()
            if selectedTab ~= tabName then
                TweenService:Create(btn, TweenInfo.new(0.1), {
                    BackgroundTransparency = 0.05,
                    TextTransparency = 0
                }):Play()
            end
        end)

        btn.MouseLeave:Connect(function()
            if selectedTab ~= tabName then
                TweenService:Create(btn, TweenInfo.new(0.1), {
                    BackgroundTransparency = 0.3,
                    TextTransparency = 0.2
                }):Play()
            end
        end)

        local content = Instance.new("ScrollingFrame")
        content.Name = tabName .. "Content"
        content.Parent = contentScroll
        content.Size = UDim2.new(1, 0, 1, 0)
        content.BackgroundTransparency = 1
        content.Visible = false
        content.ScrollBarThickness = 0
        content.CanvasSize = UDim2.new(0, 0, 0, 0)
        content.BorderSizePixel = 0

        local contentInnerLayout = Instance.new("UIListLayout")
        contentInnerLayout.Parent = content
        contentInnerLayout.SortOrder = Enum.SortOrder.LayoutOrder
        contentInnerLayout.Padding = UDim.new(0, 6)

        contentInnerLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            content.CanvasSize = UDim2.new(0, 0, 0, contentInnerLayout.AbsoluteContentSize.Y + 10)
        end)

        tabButtons[tabName] = btn
        tabContents[tabName] = {
            btn = btn,
            goldBar = goldBar,
            content = content,
            layout = contentInnerLayout,
        }

        btn.MouseButton1Click:Connect(function()
            SelectTab(tabName)
        end)
    end

    function SelectTab(tabName)
        if selectedTab == tabName then return end
        selectedTab = tabName

        for name, data in pairs(tabContents) do
            data.content.Visible = false
            TweenService:Create(data.btn, TweenInfo.new(0.1), {
                BackgroundTransparency = 0.3,
                TextTransparency = 0.2
            }):Play()
            TweenService:Create(data.goldBar, TweenInfo.new(0.1), {
                BackgroundTransparency = 1
            }):Play()
        end

        if tabContents[tabName] then
            local data = tabContents[tabName]
            data.content.Visible = true
            TweenService:Create(data.btn, TweenInfo.new(0.1), {
                BackgroundTransparency = 0.05,
                TextTransparency = 0
            }):Play()
            TweenService:Create(data.goldBar, TweenInfo.new(0.1), {
                BackgroundTransparency = 0
            }):Play()
        end
    end

    if TAB_NAMES[1] then
        SelectTab(TAB_NAMES[1])
    end

    return tabButtons, tabContents, SelectTab
end

local function CreateSectionTitle(parent, title, isSub)
    local frame = Instance.new("Frame")
    frame.Parent = parent
    frame.Size = UDim2.new(1, -10, 0, isSub and 30 or 40)
    frame.BackgroundTransparency = 1

    local label = Instance.new("TextLabel")
    label.Parent = frame
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = title
    label.TextColor3 = isSub and COLORS.Text or COLORS.Text
    label.Font = isSub and Enum.Font.GothamSemibold or Enum.Font.GothamBold
    label.TextSize = isSub and 15 or 16
    label.TextXAlignment = Enum.TextXAlignment.Center
    label.TextYAlignment = Enum.TextYAlignment.Center

    if isSub then
        local line = Instance.new("Frame")
        line.Parent = frame
        line.Size = UDim2.new(0.8, 0, 0, 2)
        line.Position = UDim2.new(0.1, 0, 1, -2)
        line.BackgroundColor3 = COLORS.Accent
        line.BorderSizePixel = 0
    end

    return frame
end

local function CreateFunctionRow(parent, labelText, callback)
    local row = Instance.new("Frame")
    row.Parent = parent
    row.Size = UDim2.new(1, -10, 0, 38)
    row.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
    row.BackgroundTransparency = 0.1

    local rowCorner = Instance.new("UICorner")
    rowCorner.Parent = row
    rowCorner.CornerRadius = UDim.new(0, 6)

    local label = Instance.new("TextLabel")
    label.Parent = row
    label.Size = UDim2.new(0.6, -10, 1, 0)
    label.Position = UDim2.new(0, 12, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = labelText
    label.TextColor3 = Color3.fromRGB(240, 240, 240)
    label.Font = Enum.Font.Gotham
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextYAlignment = Enum.TextYAlignment.Center

    local btn = Instance.new("TextButton")
    btn.Parent = row
    btn.AnchorPoint = Vector2.new(1, 0.5)
    btn.Size = UDim2.new(0, 90, 0, 28)
    btn.Position = UDim2.new(1, -10, 0.5, 0)
    btn.BackgroundColor3 = COLORS.ButtonGrad1
    btn.Text = "Click"
    btn.TextColor3 = COLORS.ButtonText
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.AutoButtonColor = false
    btn.BorderSizePixel = 0

    local btnCorner = Instance.new("UICorner")
    btnCorner.Parent = btn
    btnCorner.CornerRadius = UDim.new(0, 10)

    local btnBorder = Instance.new("UIStroke")
    btnBorder.Parent = btn
    btnBorder.Color = COLORS.Accent
    btnBorder.Thickness = 1
    btnBorder.Transparency = 0.3

    local grad = Instance.new("UIGradient")
    grad.Parent = btn
    grad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, COLORS.ButtonGrad1),
        ColorSequenceKeypoint.new(1, COLORS.ButtonGrad2),
    })
    grad.Rotation = 90

    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.1), {
            BackgroundColor3 = COLORS.Accent
        }):Play()
    end)

    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.1), {
            BackgroundColor3 = COLORS.ButtonGrad1
        }):Play()
    end)

    btn.MouseButton1Down:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.05), {
            Size = UDim2.new(0, 88, 0, 26)
        }):Play()
    end)

    btn.MouseButton1Up:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.05), {
            Size = UDim2.new(0, 90, 0, 28)
        }):Play()
    end)

    btn.MouseButton1Click:Connect(function()
        if callback then callback() end
    end)

    return row
end

local toggleBtn = CreateMenuToggle()
local mainGui, mainFrame, leftCol, rightCol, tabScroll, contentScroll, tabLayout, contentLayout, header = CreateMainMenu()
local tabButtons, tabContents, SelectTab = BuildTabs(mainFrame, leftCol, rightCol, tabScroll, contentScroll, tabLayout, contentLayout)

local shopContent = tabContents["Shop"].content
CreateSectionTitle(shopContent, "Shop", false)
CreateSectionTitle(shopContent, "Misc Shop", true)
CreateFunctionRow(shopContent, "Redeem Code", function() print("Redeem Code") end)
CreateFunctionRow(shopContent, "Buy Dual Flintlock", function() print("Buy Dual Flintlock") end)
CreateFunctionRow(shopContent, "Reroll Race", function() print("Reroll Race") end)

local statusContent = tabContents["Status And Server"].content
CreateSectionTitle(statusContent, "Status And Server", false)
CreateFunctionRow(statusContent, "Check Server", function() print("Check Server") end)
CreateFunctionRow(statusContent, "Rejoin Server", function() print("Rejoin Server") end)

local localContent = tabContents["LocalPlayer"].content
CreateSectionTitle(localContent, "LocalPlayer", false)
CreateFunctionRow(localContent, "Teleport Old World", function() print("Teleport Old World") end)
CreateFunctionRow(localContent, "Teleport New World", function() print("Teleport New World") end)
CreateFunctionRow(localContent, "Teleport Third Sea", function() print("Teleport Third Sea") end)

local settingContent = tabContents["Setting Farm"].content
CreateSectionTitle(settingContent, "Setting Farm", false)
CreateFunctionRow(settingContent, "Hold and Select Skill", function() print("Hold and Select Skill") end)

local holdContent = tabContents["Hold and Select Skill"].content
CreateSectionTitle(holdContent, "Hold and Select Skill", false)
CreateFunctionRow(holdContent, "Select Skill", function() print("Select Skill") end)

local farmingContent = tabContents["Farming"].content
CreateSectionTitle(farmingContent, "Farming", false)
CreateFunctionRow(farmingContent, "Auto Farm Level", function() print("Auto Farm Level") end)
CreateFunctionRow(farmingContent, "Auto Farm Boss", function() print("Auto Farm Boss") end)

local stackContent = tabContents["Stack Farming"].content
CreateSectionTitle(stackContent, "Stack Farming", false)
CreateFunctionRow(stackContent, "Start Stack Farm", function() print("Start Stack Farm") end)

local otherContent = tabContents["Farming Other"].content
CreateSectionTitle(otherContent, "Farming Other", false)
CreateFunctionRow(otherContent, "Farm Bones", function() print("Farm Bones") end)

local fruitContent = tabContents["Fruit and Raid, Dungec"].content
CreateSectionTitle(fruitContent, "Fruit and Raid, Dungec", false)
CreateFunctionRow(fruitContent, "Buy Random Fruit", function() print("Buy Random Fruit") end)
CreateFunctionRow(fruitContent, "Start Raid", function() print("Start Raid") end)

local seaContent = tabContents["Sea Event"].content
CreateSectionTitle(seaContent, "Sea Event", false)
CreateFunctionRow(seaContent, "Sail Boat", function() print("Sail Boat") end)

toggleBtn.MouseButton1Click:Connect(function()
    mainGui.Enabled = not mainGui.Enabled
    if mainGui.Enabled then
        TweenService:Create(mainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Back), {
            Size = UDim2.new(0, 780, 0, 480)
        }):Play()
    end
end)

makeDraggable(header, mainFrame)