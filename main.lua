-- BBChat main script (UI + logic)
-- Logic module: https://raw.githubusercontent.com/Artuom-max/BBChat/main/codechat.lua

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

-- StarterGui.BBChat
local BBChat = Instance.new("ScreenGui")
BBChat.Name = "BBChat"
BBChat.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
BBChat.ResetOnSpawn = false

-- protected container for executors, fallback to PlayerGui
local host = (gethui and gethui()) or game:GetService("CoreGui")
if host:FindFirstChild("BBChat") then host.BBChat:Destroy() end
local okParent = pcall(function() BBChat.Parent = host end)
if not okParent then
    BBChat.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

-- StarterGui.BBChat.Main
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Position = UDim2.new(0.049586765468120575, 0, 0.16585366427898407, 0)
Main.Size = UDim2.new(0, 464, 0, 202)
Main.BackgroundTransparency = 0.5
Main.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Main.BorderSizePixel = 0
Main.BorderColor3 = Color3.fromRGB(0, 0, 0)
Main.Transparency = 0.5
Main.Parent = BBChat

-- StarterGui.BBChat.Main.ChatFrame
local ChatFrame = Instance.new("Frame")
ChatFrame.Name = "ChatFrame"
ChatFrame.Position = UDim2.new(0, 0, 0.09900990128517151, 0)
ChatFrame.Size = UDim2.new(0, 464, 0, 147)
ChatFrame.BackgroundTransparency = 0.5
ChatFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
ChatFrame.BorderSizePixel = 0
ChatFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
ChatFrame.Transparency = 0.5
ChatFrame.Parent = Main

-- StarterGui.BBChat.Main.ChatFrame.Chat
local Chat = Instance.new("ScrollingFrame")
Chat.Name = "Chat"
Chat.Active = true
Chat.Position = UDim2.new(3.288532113288056e-08, 0, 0, 0)
Chat.Size = UDim2.new(0, 464, 0, 147)
Chat.BackgroundTransparency = 1
Chat.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Chat.BorderSizePixel = 0
Chat.BorderColor3 = Color3.fromRGB(0, 0, 0)
Chat.ScrollBarThickness = 5
Chat.Transparency = 1
Chat.Parent = ChatFrame

-- StarterGui.BBChat.Main.ChatFrame.Chat.UserName
local UserName = Instance.new("TextLabel")
UserName.Name = "UserName"
UserName.Position = UDim2.new(1.644266056644028e-08, 0, 0, 0)
UserName.Size = UDim2.new(0, 199, 0, 22)
UserName.BackgroundTransparency = 1
UserName.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
UserName.BorderSizePixel = 0
UserName.BorderColor3 = Color3.fromRGB(0, 0, 0)
UserName.Text = "Template:"
UserName.TextColor3 = Color3.fromRGB(255, 255, 255)
UserName.TextSize = 14
UserName.TextScaled = true
UserName.TextWrapped = true
UserName.TextXAlignment = Enum.TextXAlignment.Left
UserName.Font = Enum.Font.SourceSans
UserName.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
UserName.Transparency = 1
UserName.Parent = Chat

-- StarterGui.BBChat.Main.ChatFrame.Chat.UserMsg
local UserMsg = Instance.new("TextLabel")
UserMsg.Name = "UserMsg"
UserMsg.Position = UDim2.new(0.4288793206214905, 0, 0, 0)
UserMsg.Size = UDim2.new(0, 199, 0, 22)
UserMsg.BackgroundTransparency = 1
UserMsg.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
UserMsg.BorderSizePixel = 0
UserMsg.BorderColor3 = Color3.fromRGB(0, 0, 0)
UserMsg.Text = "Template"
UserMsg.TextColor3 = Color3.fromRGB(255, 255, 255)
UserMsg.TextSize = 14
UserMsg.TextScaled = true
UserMsg.TextWrapped = true
UserMsg.TextXAlignment = Enum.TextXAlignment.Left
UserMsg.Font = Enum.Font.SourceSans
UserMsg.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
UserMsg.Transparency = 1
UserMsg.Parent = Chat

-- StarterGui.BBChat.Main.Title
local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Size = UDim2.new(0, 200, 0, 20)
Title.BackgroundTransparency = 1
Title.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Title.BorderSizePixel = 0
Title.BorderColor3 = Color3.fromRGB(0, 0, 0)
Title.Text = "BBChat"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 14
Title.TextScaled = true
Title.TextWrapped = true
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.SourceSans
Title.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
Title.Transparency = 1
Title.Parent = Main

-- StarterGui.BBChat.Main.ChatPostMsg
local ChatPostMsg = Instance.new("TextBox")
ChatPostMsg.Name = "ChatPostMsg"
ChatPostMsg.Position = UDim2.new(0, 0, 0.8267326951026917, 0)
ChatPostMsg.Size = UDim2.new(0, 419, 0, 35)
ChatPostMsg.BackgroundTransparency = 0.5
ChatPostMsg.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
ChatPostMsg.BorderSizePixel = 0
ChatPostMsg.BorderColor3 = Color3.fromRGB(0, 0, 0)
ChatPostMsg.Text = ""
ChatPostMsg.PlaceholderText = "Message Here."
ChatPostMsg.TextColor3 = Color3.fromRGB(255, 255, 255)
ChatPostMsg.TextSize = 14
ChatPostMsg.TextScaled = true
ChatPostMsg.TextWrapped = true
ChatPostMsg.TextXAlignment = Enum.TextXAlignment.Left
ChatPostMsg.Font = Enum.Font.SourceSans
ChatPostMsg.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
ChatPostMsg.CursorPosition = -1
ChatPostMsg.Transparency = 0.5
ChatPostMsg.Parent = Main

-- StarterGui.BBChat.Main.PostMsg
local PostMsg = Instance.new("ImageLabel")
PostMsg.Name = "PostMsg"
PostMsg.Position = UDim2.new(0.9030172228813171, 0, 0.8267326951026917, 0)
PostMsg.Size = UDim2.new(0, 45, 0, 35)
PostMsg.BackgroundTransparency = 0.5
PostMsg.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
PostMsg.BorderSizePixel = 0
PostMsg.BorderColor3 = Color3.fromRGB(0, 0, 0)
PostMsg.Image = "rbxassetid://90498126097480"
PostMsg.Transparency = 0.5
PostMsg.Parent = Main

-- StarterGui.BBChat.Main.Close
local Close = Instance.new("TextLabel")
Close.Name = "Close"
Close.Position = UDim2.new(0.9418104290962219, 0, 0, 0)
Close.Size = UDim2.new(0, 27, 0, 20)
Close.BackgroundTransparency = 0.5
Close.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Close.BorderSizePixel = 0
Close.BorderColor3 = Color3.fromRGB(0, 0, 0)
Close.Text = "X"
Close.TextColor3 = Color3.fromRGB(255, 255, 255)
Close.TextSize = 14
Close.TextScaled = true
Close.TextWrapped = true
Close.Font = Enum.Font.SourceSans
Close.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
Close.Transparency = 0.5
Close.Parent = Main

-- StarterGui.BBChat.Main.minisize
local minisize = Instance.new("TextLabel")
minisize.Name = "minisize"
minisize.Position = UDim2.new(0.8836207389831543, 0, 0, 0)
minisize.Size = UDim2.new(0, 27, 0, 20)
minisize.BackgroundTransparency = 0.5
minisize.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
minisize.BorderSizePixel = 0
minisize.BorderColor3 = Color3.fromRGB(0, 0, 0)
minisize.Text = "_"
minisize.TextColor3 = Color3.fromRGB(255, 255, 255)
minisize.TextSize = 14
minisize.TextScaled = true
minisize.TextWrapped = true
minisize.Font = Enum.Font.SourceSans
minisize.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
minisize.Transparency = 0.5
minisize.Parent = Main

-- StarterGui.BBChat.minisized
local minisized = Instance.new("Frame")
minisized.Name = "minisized"
minisized.Position = UDim2.new(0.08008658140897751, 0, 0.7479674816131592, 0)
minisized.Size = UDim2.new(0, 50, 0, 50)
minisized.BackgroundTransparency = 1
minisized.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
minisized.BorderSizePixel = 0
minisized.BorderColor3 = Color3.fromRGB(0, 0, 0)
minisized.Transparency = 1
minisized.Parent = BBChat

-- StarterGui.BBChat.minisized.button
local button = Instance.new("ImageLabel")
button.Name = "button"
button.Size = UDim2.new(0, 50, 0, 50)
button.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
button.BorderSizePixel = 0
button.BorderColor3 = Color3.fromRGB(0, 0, 0)
button.Image = "rbxassetid://90498126097480"
button.Parent = minisized

-- StarterGui.BBChat.minisized.button.UICorner
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(1, 5)
UICorner.Parent = button

-- StarterGui.BBChat.minisized.UICorner
local UICorner_2 = Instance.new("UICorner")
UICorner_2.CornerRadius = UDim.new(1, 5)
UICorner_2.Parent = minisized

----------------------------------------------------------------
-- LOGIC
----------------------------------------------------------------
local LOGIC_URL = "https://raw.githubusercontent.com/Artuom-max/BBChat/main/codechat.lua"

local function httpGet(url)
    local f = request or http_request or (syn and syn.request) or (http and http.request)
    if f then
        local ok, res = pcall(f, { Url = url, Method = "GET" })
        if ok and res and res.StatusCode == 200 then
            return res.Body
        end
        error("HTTP " .. tostring(ok and res and res.StatusCode or "failed"))
    end
    return game:HttpGet(url)
end

local okLoad, ChatLogic = pcall(function()
    return loadstring(httpGet(LOGIC_URL))()
end)
local loadError
if not okLoad then
    loadError = ChatLogic
    local function noop() end
    ChatLogic = {
        onMessage = noop, onStatus = noop, onError = noop, start = noop, stop = noop,
        send = function() return false, "offline" end,
    }
end

local connections = {}
local function track(c)
    table.insert(connections, c)
    return c
end

local function onClick(obj, fn)
    obj.Active = true
    track(obj.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1
        or i.UserInputType == Enum.UserInputType.Touch then
            fn()
        end
    end))
end

-- drag support (mouse + touch); onTap fires if it was a click, not a drag
local function makeDraggable(target, handles, onTap)
    local dragging, moved = false, false
    local dragStart, startPos, dragInput

    local function onBegan(input)
        if dragging then return end
        if input.UserInputType ~= Enum.UserInputType.MouseButton1
        and input.UserInputType ~= Enum.UserInputType.Touch then return end
        dragging, moved = true, false
        dragStart, startPos = input.Position, target.Position
        local c
        c = input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
                c:Disconnect()
                if not moved and onTap then onTap() end
            end
        end)
    end

    for _, h in ipairs(handles) do
        track(h.InputBegan:Connect(onBegan))
        track(h.InputChanged:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch then
                dragInput = input
            end
        end))
    end

    track(UIS.InputChanged:Connect(function(input)
        if dragging and input == dragInput then
            local d = input.Position - dragStart
            if d.Magnitude > 5 then moved = true end
            if moved then
                target.Position = UDim2.new(
                    startPos.X.Scale, startPos.X.Offset + d.X,
                    startPos.Y.Scale, startPos.Y.Offset + d.Y
                )
            end
        end
    end))
end

-- ===== setup =====
UserName.Visible = false -- templates, we clone them
UserMsg.Visible = false
minisized.Visible = false
minisized.Active = true
Main.Active = true

-- invisible drag bar over the header (left of the minimize/close buttons)
local DragBar = Instance.new("Frame")
DragBar.Name = "DragBar"
DragBar.BackgroundTransparency = 1
DragBar.BorderSizePixel = 0
DragBar.Active = true
DragBar.Position = UDim2.new(0, 0, 0, 0)
DragBar.Size = UDim2.new(1, -60, 0, 20)
DragBar.Parent = Main

local layout = Instance.new("UIListLayout")
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Padding = UDim.new(0, 2)
layout.Parent = Chat
Chat.AutomaticCanvasSize = Enum.AutomaticSize.Y
Chat.CanvasSize = UDim2.new()

local NAME_W, MAX_ROWS = 120, 100
local rows, count = {}, 0

local function addMessage(name, text)
    count += 1
    local row = Instance.new("Frame")
    row.BackgroundTransparency = 1
    row.Size = UDim2.new(1, -8, 0, 0)
    row.AutomaticSize = Enum.AutomaticSize.Y
    row.LayoutOrder = count
    row.Parent = Chat

    local n = UserName:Clone()
    n.Visible = true
    n.TextScaled = false
    n.TextSize = 14
    n.TextTransparency = 0
    n.TextTruncate = Enum.TextTruncate.AtEnd
    n.Position = UDim2.new()
    n.Size = UDim2.new(0, NAME_W, 0, 18)
    n.Text = name .. ":"
    n.Parent = row

    local m = UserMsg:Clone()
    m.Visible = true
    m.TextScaled = false
    m.TextSize = 14
    m.TextTransparency = 0
    m.RichText = false -- messages are shown as plain text only
    m.TextWrapped = true
    m.TextYAlignment = Enum.TextYAlignment.Top
    m.Position = UDim2.fromOffset(NAME_W, 0)
    m.Size = UDim2.new(1, -NAME_W, 0, 0)
    m.AutomaticSize = Enum.AutomaticSize.Y
    m.Text = text
    m.Parent = row

    table.insert(rows, row)
    if #rows > MAX_ROWS then
        table.remove(rows, 1):Destroy()
    end

    task.delay(0.05, function()
        Chat.CanvasPosition = Vector2.new(0, 1e6)
    end)
end

-- ===== chat logic -> UI =====
ChatLogic.onMessage(addMessage)
ChatLogic.onStatus(function(online)
    if online then
        addMessage("system", "connected")
    else
        addMessage("system", "connection lost, retrying...")
    end
end)
ChatLogic.onError(function(reason)
    if reason == "send_failed" then
        addMessage("system", "failed to send message")
    end
end)

local function trySend()
    local ok, err = ChatLogic.send(ChatPostMsg.Text)
    if ok then
        ChatPostMsg.Text = ""
    elseif err == "too_long" then
        addMessage("system", "message is too long")
    elseif err == "cooldown" then
        addMessage("system", "slow down")
    end
end

track(ChatPostMsg.FocusLost:Connect(function(enter)
    if enter then trySend() end
end))
onClick(PostMsg, trySend)

-- ===== window controls =====
onClick(Close, function()
    ChatLogic.stop()
    for _, c in ipairs(connections) do
        pcall(function() c:Disconnect() end)
    end
    BBChat:Destroy()
end)

onClick(minisize, function()
    Main.Visible = false
    minisized.Visible = true
end)

makeDraggable(Main, { DragBar, Title })
makeDraggable(minisized, { minisized, button }, function() -- tap = restore
    minisized.Visible = false
    Main.Visible = true
end)

if loadError then
    addMessage("system", "failed to load chat logic: " .. tostring(loadError))
else
    addMessage("system", "connecting...")
    ChatLogic.start()
end
