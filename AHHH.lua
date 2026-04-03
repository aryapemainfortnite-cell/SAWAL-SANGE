
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _TweenService = game:GetService('TweenService')
local _UserInputService = game:GetService('UserInputService')
local _SoundService = game:GetService('SoundService')
local _LocalPlayer = _Players.LocalPlayer

while not _LocalPlayer do
    task.wait(0.05)

    _LocalPlayer = _Players.LocalPlayer
end

local _PlayerGui = _LocalPlayer:WaitForChild('PlayerGui')
local _CurrentCamera = workspace.CurrentCamera

local function u12(p9)
    local v10, v11 = pcall(function()
        return Instance.new(p9)
    end)

    if v10 then
        return v11
    else
        return nil
    end
end

local u13 = {
    AIM_RADIUS = 500,
    LOCK_PART = 'Head',
    AIM_MODE = 'Smooth',
    SMOOTHING = 0.35,
    USE_CAM_HEIGHT = true,
    CAM_HEIGHT = 2,
    SCREEN_TILT = -5,
    SWITCH_SENSITIVITY_YAW = 0.006,
    SWITCH_SENSITIVITY_PITCH = 0.02,
    SWITCH_COOLDOWN = 0.08,
    TARGET_PRIORITY = 'Angle',
    USE_FRIEND_FILTER = true,
    SHOW_FOV = true,
    FOV_PIXELS = 120,
    FOV_THICKNESS = 3,
    FOV_COLOR = Color3.fromRGB(255, 255, 255),
    TOGGLE_SOUND_ID = 'rbxassetid://1524549907',
    USE_PREDICTION = false,
    BULLET_SPEED = 1400,
    PREDICT_MULT = 1,
    ESP_ENABLED = false,
    ESP_ALWAYS_ON_TOP = true,
    ESP_SHOW_NAME = true,
    ESP_FILL = Color3.fromRGB(255, 0, 0),
    ESP_OUTLINE = Color3.fromRGB(0, 0, 0),
}
local u14 = false
local u15 = nil
local u16 = nil
local u17 = nil
local u18 = nil
local u19 = 0
local u24 = (function(p20)
    local v22, v23 = pcall(function()
        local _Sound = Instance.new('Sound')

        _Sound.SoundId = p20
        _Sound.Volume = 1
        _Sound.Parent = _SoundService

        return _Sound
    end)

    return v22 and v23 and v23 or nil
end)(u13.TOGGLE_SOUND_ID)
local _ScreenGui = u12('ScreenGui')

if _ScreenGui then
    _ScreenGui.Name = 'DeltaAim_UI'
    _ScreenGui.ResetOnSpawn = false
    _ScreenGui.IgnoreGuiInset = true
    _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    pcall(function()
        _ScreenGui.Parent = _PlayerGui
    end)

    local _TextLabel = Instance.new('TextLabel')

    _TextLabel.Name = 'Watermark'
    _TextLabel.Parent = _ScreenGui
    _TextLabel.AnchorPoint = Vector2.new(0.5, 0)
    _TextLabel.Position = UDim2.new(0.5, 0, 0, 6)
    _TextLabel.Size = UDim2.new(0, 140, 0, 16)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Text = 'SAWAL PENGOCOK'
    _TextLabel.Font = Enum.Font.GothamBold
    _TextLabel.TextSize = 12
    _TextLabel.TextColor3 = Color3.new(1, 1, 1)
    _TextLabel.TextTransparency = 0
    _TextLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
    _TextLabel.TextStrokeTransparency = 0.2
    _TextLabel.ZIndex = 100

    _LocalPlayer.CharacterAdded:Connect(function()
        if not _ScreenGui.Parent then
            pcall(function()
                _ScreenGui.Parent = _PlayerGui
            end)
        end
    end)

    local _Frame = u12('Frame')

    _Frame.Parent = _ScreenGui
    _Frame.Name = 'MainFrame'
    _Frame.Size = UDim2.new(0, 260, 0, 100)
    _Frame.Position = UDim2.new(0.5, -130, 0.12, 0)
    _Frame.AnchorPoint = Vector2.new(0.5, 0)
    _Frame.Active = true
    _Frame.Draggable = true
    _Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 12)
    Instance.new('UIStroke', _Frame).Color = Color3.fromRGB(75, 75, 75)

    local _TextLabel2 = u12('TextLabel')

    _TextLabel2.Parent = _Frame
    _TextLabel2.Size = UDim2.new(1, -40, 0, 28)
    _TextLabel2.Position = UDim2.new(0, 8, 0, 0)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.Font = Enum.Font.GothamBold
    _TextLabel2.TextSize = 18
    _TextLabel2.TextColor3 = Color3.new(1, 1, 1)
    _TextLabel2.Text = 'Pengontrol Aimlock'
    _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left

    local _TextButton = u12('TextButton')

    _TextButton.Parent = _Frame
    _TextButton.Size = UDim2.new(0, 28, 0, 28)
    _TextButton.Position = UDim2.new(1, -8, 0, 4)
    _TextButton.AnchorPoint = Vector2.new(1, 0)
    _TextButton.Text = '\u{fffd}\u{fffd}'
    _TextButton.Font = Enum.Font.GothamBold
    _TextButton.TextSize = 18
    _TextButton.TextColor3 = Color3.new(1, 1, 1)
    _TextButton.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(1, 0)
    Instance.new('UIStroke', _TextButton).Color = Color3.fromRGB(70, 70, 70)

    local _TextButton2 = u12('TextButton')

    _TextButton2.Parent = _Frame
    _TextButton2.Size = UDim2.new(0.7, 0, 0, 36)
    _TextButton2.Position = UDim2.new(0.05, 0, 0.52, 0)
    _TextButton2.Font = Enum.Font.GothamBold
    _TextButton2.TextSize = 16
    _TextButton2.Text = 'AIMBOT: NONAKTIF'
    _TextButton2.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    _TextButton2.TextColor3 = Color3.new(1, 1, 1)
    Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 8)

    local _Frame2 = u12('Frame')

    _Frame2.Parent = _Frame
    _Frame2.Size = UDim2.new(0, 18, 0, 18)
    _Frame2.Position = UDim2.new(0.8, 0, 0.55, 0)
    _Frame2.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
    Instance.new('UICorner', _Frame2).CornerRadius = UDim.new(1, 0)

    local _Frame3 = u12('Frame')

    _Frame3.Parent = _ScreenGui
    _Frame3.Size = UDim2.new(0, 0, 0, 0)
    _Frame3.Position = UDim2.new(0.5, -140, 0.12, 108)
    _Frame3.AnchorPoint = Vector2.new(0.5, 0)
    _Frame3.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    _Frame3.Visible = false
    _Frame3.Active = true
    _Frame3.Draggable = true
    Instance.new('UICorner', _Frame3).CornerRadius = UDim.new(0, 12)
    Instance.new('UIStroke', _Frame3).Color = Color3.fromRGB(80, 80, 80)

    local _UIPadding = Instance.new('UIPadding', _Frame3)

    _UIPadding.PaddingTop = UDim.new(0, 8)
    _UIPadding.PaddingLeft = UDim.new(0, 8)
    _UIPadding.PaddingRight = UDim.new(0, 8)

    local _UIListLayout = Instance.new('UIListLayout', _Frame3)

    _UIListLayout.Padding = UDim.new(0, 8)
    _UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    _UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Top

    local function u37(p35)
        local _TextButton3 = u12('TextButton')

        _TextButton3.Size = UDim2.new(1, 0, 0, 30)
        _TextButton3.Font = Enum.Font.Gotham
        _TextButton3.TextSize = 14
        _TextButton3.Text = p35
        _TextButton3.TextColor3 = Color3.new(1, 1, 1)
        _TextButton3.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
        Instance.new('UICorner', _TextButton3).CornerRadius = UDim.new(0, 6)
        Instance.new('UIStroke', _TextButton3).Color = Color3.fromRGB(70, 70, 70)

        return _TextButton3
    end
    local function v51(p38, p39, p40, p41, p42, p43)
        local _Frame4 = u12('Frame')

        _Frame4.Parent = _Frame3
        _Frame4.Size = UDim2.new(1, 0, 0, 28)
        _Frame4.BackgroundTransparency = 1

        local _TextLabel3 = u12('TextLabel')

        _TextLabel3.Parent = _Frame4
        _TextLabel3.Size = UDim2.new(0.62, 0, 1, 0)
        _TextLabel3.BackgroundTransparency = 1
        _TextLabel3.Font = Enum.Font.Gotham
        _TextLabel3.TextSize = 14
        _TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
        _TextLabel3.TextColor3 = Color3.new(1, 1, 1)

        local v46 = u37('-')

        v46.Parent = _Frame4
        v46.Size = UDim2.new(0, 26, 1, 0)
        v46.Position = UDim2.new(0.66, 4, 0, 0)

        local v47 = u37('+')

        v47.Parent = _Frame4
        v47.Size = UDim2.new(0, 26, 1, 0)
        v47.Position = UDim2.new(0.86, 4, 0, 0)

        local u48 = p42

        local function u50(p49)
            u48 = math.clamp(p49, p39, p40)
            _TextLabel3.Text = p38 .. ': ' .. string.format('%.1f', u48)

            pcall(p43, u48)
        end

        v46.MouseButton1Click:Connect(function()
            u50(u48 - p41)
        end)
        v47.MouseButton1Click:Connect(function()
            u50(u48 + p41)
        end)
        u50(p42)

        return _Frame4, _TextLabel3
    end
    local function v57(p52, p53, p54)
        local u55 = p53
        local u56 = u37(p52 .. ': ' .. (u55 and 'AKTIF' or 'NONAKTIF'))

        u56.MouseButton1Click:Connect(function()
            u55 = not u55
            u56.Text = p52 .. ': ' .. (u55 and 'AKTIF' or 'NONAKTIF')

            pcall(p54, u55)
        end)

        u56.Parent = _Frame3

        return u56
    end
    local function v68(p58, p59, p60, p61)
        local v62, v63, u64 = ipairs(p59)
        local v65 = 1

        while true do
            local v66

            u64, v66 = v62(v63, u64)

            if u64 == nil then
                u64 = v65

                break
            end
            if v66.value == p60 then
                break
            end
        end

        local u67 = u37(p58 .. ': ' .. p59[u64].label)

        u67.MouseButton1Click:Connect(function()
            u64 = u64 % #p59 + 1
            u67.Text = p58 .. ': ' .. p59[u64].label

            pcall(p61, p59[u64].value)
        end)

        u67.Parent = _Frame3

        return u67
    end

    local _Frame5 = u12('Frame')

    _Frame5.Parent = _ScreenGui
    _Frame5.Name = 'FOVFrame'
    _Frame5.AnchorPoint = Vector2.new(0.5, 0.5)
    _Frame5.Position = UDim2.new(0.5, 0, 0.5, 0)
    _Frame5.Size = UDim2.new(0, u13.FOV_PIXELS * 2, 0, u13.FOV_PIXELS * 2)
    _Frame5.BackgroundTransparency = 1
    _Frame5.Visible = u13.SHOW_FOV
    _Frame5.ZIndex = 2

    local _Frame6 = u12('Frame')

    _Frame6.Parent = _Frame5
    _Frame6.Size = UDim2.new(1, 0, 1, 0)
    _Frame6.BackgroundTransparency = 1
    Instance.new('UICorner', _Frame6).CornerRadius = UDim.new(1, 0)

    local _UIStroke = Instance.new('UIStroke', _Frame6)

    _UIStroke.Thickness = u13.FOV_THICKNESS
    _UIStroke.Color = u13.FOV_COLOR
    _UIStroke.Transparency = 0.5
    _UIStroke.LineJoinMode = Enum.LineJoinMode.Round

    local _TextButton4 = u12('TextButton')

    _TextButton4.Parent = _ScreenGui
    _TextButton4.AnchorPoint = Vector2.new(0, 1)
    _TextButton4.Position = UDim2.new(0, 12, 1, -80)
    _TextButton4.Size = UDim2.new(0, 52, 0, 52)
    _TextButton4.Text = 'AIM'
    _TextButton4.Font = Enum.Font.GothamBold
    _TextButton4.TextSize = 16
    _TextButton4.TextColor3 = Color3.new(1, 1, 1)
    _TextButton4.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    _TextButton4.Active = true
    _TextButton4.Draggable = true
    _TextButton4.ZIndex = 50
    Instance.new('UICorner', _TextButton4).CornerRadius = UDim.new(1, 0)
    Instance.new('UIStroke', _TextButton4).Color = Color3.fromRGB(80, 80, 80)

    v51('Kehalusan Aim (0..1)', 0, 1, 0.05, u13.SMOOTHING, function(p73)
        u13.SMOOTHING = p73
    end)
    v68('Mode Aim', {
        {
            label = 'Halus',
            value = 'Smooth',
        },
        {
            label = 'Snap',
            value = 'Snap',
        },
    }, u13.AIM_MODE, function(p74)
        u13.AIM_MODE = p74
    end)
    v57('Gunakan Prediksi', u13.USE_PREDICTION, function(p75)
        u13.USE_PREDICTION = p75
    end)
    v51('Kecepatan Peluru (prediksi)', 200, 5000, 50, u13.BULLET_SPEED, function(p76)
        u13.BULLET_SPEED = p76
    end)
    v51('Pengali Prediksi', 0, 3, 0.05, u13.PREDICT_MULT, function(p77)
        u13.PREDICT_MULT = p77
    end)
    v68('Prioritas Target', {
        {
            label = 'Sudut',
            value = 'Angle',
        },
        {
            label = 'Layar',
            value = 'Screen',
        },
        {
            label = 'Jarak',
            value = 'Distance',
        },
    }, u13.TARGET_PRIORITY, function(p78)
        u13.TARGET_PRIORITY = p78
    end)
    v68('Mode Ganti', {
        {
            label = 'Dengan Pandangan',
            value = 'ByLook',
        },
        {
            label = 'Terdekat',
            value = 'Closest',
        },
    }, 'ByLook', function(p79)
        if p79 then
            u13.SWITCH_MODE = p79
        end
    end)
    v51('Tilt Layar (derajat)', -15, 15, 1, u13.SCREEN_TILT, function(p80)
        u13.SCREEN_TILT = p80
    end)
    v51('Sensitivitas Ganti (yaw)', 0.001, 0.02, 0.001, u13.SWITCH_SENSITIVITY_YAW, function(p81)
        u13.SWITCH_SENSITIVITY_YAW = p81
    end)
    v51('Sensitivitas Ganti (pitch)', 0.005, 0.12, 0.005, u13.SWITCH_SENSITIVITY_PITCH, function(p82)
        u13.SWITCH_SENSITIVITY_PITCH = p82
    end)
    v51('Cooldown Ganti (s)', 0.02, 0.5, 0.01, u13.SWITCH_COOLDOWN, function(p83)
        u13.SWITCH_COOLDOWN = math.max(0.02, p83)
    end)
    v51('Ukuran FOV (px)', 20, 400, 5, u13.FOV_PIXELS, function(p84)
        u13.FOV_PIXELS = p84

        if _Frame5 then
            _Frame5.Size = UDim2.new(0, p84 * 2, 0, p84 * 2)
        end
    end)
    v57('Tampilkan Cincin FOV', u13.SHOW_FOV, function(p85)
        u13.SHOW_FOV = p85

        if _Frame5 then
            _Frame5.Visible = p85
        end
    end)
    v57('Filter Teman', u13.USE_FRIEND_FILTER, function(p86)
        u13.USE_FRIEND_FILTER = p86
    end)
    v57('Aktifkan ESP', u13.ESP_ENABLED, function(p87)
        u13.ESP_ENABLED = p87

        if p87 then
            local v88 = _Players
            local v89, v90, v91 = ipairs(v88:GetPlayers())

            while true do
                local u92

                v91, u92 = v89(v90, v91)

                if v91 == nil then
                    break
                end
                if u92 ~= _LocalPlayer then
                    spawn(function()
                        if u92.Character then
                            createESPForPlayer(u92)
                        end
                    end)
                end
            end
        else
            local v93 = _Players
            local v94, v95, v96 = ipairs(v93:GetPlayers())

            while true do
                local v97

                v96, v97 = v94(v95, v96)

                if v96 == nil then
                    break
                end

                removeESPForPlayer(v97)
            end
        end
    end)
    v57('ESP Tembus Dinding (SelaluDiAtas)', u13.ESP_ALWAYS_ON_TOP, function(p98)
        u13.ESP_ALWAYS_ON_TOP = p98

        local v99 = _Players
        local v100, v101, v102 = ipairs(v99:GetPlayers())

        while true do
            local v103

            v102, v103 = v100(v101, v102)

            if v102 == nil then
                break
            end

            local u104 = _ESP

            if u104 then
                u104 = _ESP[v103]
            end
            if u104 and u104.highlight then
                pcall(function()
                    u104.highlight.DepthMode = p98 and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded
                end)
            end
        end
    end)
    v57('Tampilkan Nama', u13.ESP_SHOW_NAME, function(p105)
        u13.ESP_SHOW_NAME = p105

        local v106 = _Players
        local v107, v108, v109 = ipairs(v106:GetPlayers())

        while true do
            local v110

            v109, v110 = v107(v108, v109)

            if v109 == nil then
                break
            end

            local v111 = _ESP

            if v111 then
                v111 = _ESP[v110]
            end
            if v111 and v111.billboard then
                v111.billboard.Enabled = u13.ESP_SHOW_NAME
            end
        end
    end)

    local function u114()
        for _ = 1, 6 do
            task.wait(0.01)
        end

        local v112, v113 = pcall(function()
            return _UIListLayout.AbsoluteContentSize.Y + 16
        end)

        return v112 and v113 and v113 or 120
    end

    _TextButton.MouseButton1Click:Connect(function()
        pcall(function()
            if u24 then
                u24:Play()
            end
        end)

        if _Frame3.Visible then
            _TweenService:Create(_Frame3, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Size = UDim2.new(0, 0, 0, 0),
            }):Play()
            task.delay(0.18, function()
                _Frame3.Visible = false
            end)
        else
            _Frame3.Visible = true

            local v115 = u114()

            _TweenService:Create(_Frame3, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Size = UDim2.new(0, 300, 0, v115),
            }):Play()
        end
    end)

    local function u116()
        _TextButton2.Text = u14 and 'AIMBOT: AKTIF' or 'AIMBOT: NONAKTIF'
        _TextButton2.TextColor3 = Color3.new(1, 1, 1)
        _Frame2.BackgroundColor3 = u14 and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(150, 0, 0)
    end

    u116()
    _TextButton2.MouseButton1Click:Connect(function()
        u14 = not u14
        u15 = nil
        u16 = nil

        pcall(function()
            if u24 then
                u24:Play()
            end
        end)
        u116()
    end)
    _TextButton4.MouseButton1Click:Connect(function()
        u14 = not u14
        u15 = nil
        u16 = nil

        pcall(function()
            if u24 then
                u24:Play()
            end
        end)
        u116()
    end)
    _UserInputService.InputBegan:Connect(function(p117, p118)
        if not p118 then
            if p117.UserInputType == Enum.UserInputType.Keyboard and p117.KeyCode == Enum.KeyCode.V then
                u14 = not u14
                u15 = nil
                u16 = nil

                pcall(function()
                    if u24 then
                        u24:Play()
                    end
                end)
                u116()
            end
        end
    end)

    _ESP = {}

    function createESPForPlayer(p119)
        if p119 and p119 ~= _LocalPlayer then
            if not _ESP[p119] then
                local u120 = {}

                _ESP[p119] = u120

                local function u131(p121)
                    if p121 then
                        if u120.highlight then
                            pcall(function()
                                u120.highlight:Destroy()
                            end)

                            u120.highlight = nil
                        end
                        if u120.billboard then
                            pcall(function()
                                u120.billboard:Destroy()
                            end)

                            u120.billboard = nil
                        end

                        local v123, v124 = pcall(function()
                            local _Highlight = Instance.new('Highlight')

                            _Highlight.FillColor = u13.ESP_FILL
                            _Highlight.OutlineColor = u13.ESP_OUTLINE
                            _Highlight.Adornee = p121
                            _Highlight.Parent = workspace
                            _Highlight.Enabled = u13.ESP_ENABLED
                            _Highlight.DepthMode = u13.ESP_ALWAYS_ON_TOP and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded

                            return _Highlight
                        end)

                        if v123 and v124 then
                            u120.highlight = v124
                        end

                        local u125 = p121:FindFirstChild('Head') or (p121:FindFirstChild('UpperTorso') or p121:FindFirstChild('HumanoidRootPart'))

                        if u125 then
                            local v129, v130 = pcall(function()
                                local _BillboardGui = Instance.new('BillboardGui')

                                _BillboardGui.Name = 'ESPName'
                                _BillboardGui.Adornee = u125
                                _BillboardGui.Size = UDim2.new(0, 140, 0, 36)
                                _BillboardGui.StudsOffset = Vector3.new(0, 1.6, 0)
                                _BillboardGui.AlwaysOnTop = true
                                _BillboardGui.Parent = p121

                                local _TextLabel4 = Instance.new('TextLabel', _BillboardGui)

                                _TextLabel4.Size = UDim2.new(1, 0, 1, 0)
                                _TextLabel4.BackgroundTransparency = 1
                                _TextLabel4.Text = p119.Name
                                _TextLabel4.TextColor3 = Color3.new(1, 1, 1)
                                _TextLabel4.Font = Enum.Font.GothamBold
                                _TextLabel4.TextScaled = true
                                _TextLabel4.ZIndex = 10
                                _TextLabel4.TextStrokeColor3 = Color3.new(0, 0, 0)
                                _TextLabel4.TextStrokeTransparency = 0.2

                                local _Frame7 = Instance.new('Frame', _BillboardGui)

                                _Frame7.AnchorPoint = Vector2.new(0.5, 0.5)
                                _Frame7.Size = UDim2.new(1.02, 0, 1.02, 0)
                                _Frame7.Position = UDim2.new(0.5, 0, 0.5, 0)
                                _Frame7.BackgroundTransparency = 0.95
                                _Frame7.BackgroundColor3 = Color3.new(0, 0, 0)
                                _Frame7.ZIndex = 9

                                return _BillboardGui
                            end)

                            if v129 and v130 then
                                u120.billboard = v130
                                u120.billboard.Enabled = u13.ESP_SHOW_NAME
                            end
                        end
                    end
                end

                u120.charConn = p119.CharacterAdded:Connect(function(p132)
                    task.wait(0.1)
                    u131(p132)
                end)

                if p119.Character then
                    u131(p119.Character)
                end

                function u120.remove()
                    pcall(function()
                        if u120.highlight then
                            u120.highlight:Destroy()
                        end
                        if u120.billboard then
                            u120.billboard:Destroy()
                        end
                        if u120.charConn then
                            u120.charConn:Disconnect()
                        end
                    end)

                    _ESP[p119] = nil
                end
            end
        else
            return
        end
    end
    function removeESPForPlayer(p133)
        local u134 = _ESP[p133]

        if u134 then
            pcall(function()
                if u134.highlight then
                    u134.highlight:Destroy()
                end
                if u134.billboard then
                    u134.billboard:Destroy()
                end
                if u134.charConn then
                    u134.charConn:Disconnect()
                end
            end)

            _ESP[p133] = nil
        end
    end

    _Players.PlayerAdded:Connect(function(p135)
        if u13.ESP_ENABLED and p135 ~= _LocalPlayer then
            task.wait(0.12)
            createESPForPlayer(p135)
        end
    end)
    _Players.PlayerRemoving:Connect(function(p136)
        removeESPForPlayer(p136)
    end)

    if u13.ESP_ENABLED then
        local v137, v138, v139 = ipairs(_Players:GetPlayers())

        while true do
            local v140, v141 = v137(v138, v139)

            if v140 == nil then
                break
            end

            v139 = v140

            if v141 ~= _LocalPlayer then
                createESPForPlayer(v141)
            end
        end
    end

    local function u145(p142)
        if p142 and p142 ~= _LocalPlayer then
            if u13.USE_FRIEND_FILTER and _LocalPlayer:IsFriendsWith(p142.UserId) then
                return false
            else
                local _Character = p142.Character

                if _Character then
                    local _Humanoid = _Character:FindFirstChildWhichIsA('Humanoid')

                    if _Humanoid and _Humanoid.Health > 0 then
                        return _Players:FindFirstChild(p142.Name) ~= nil
                    else
                        return false
                    end
                else
                    return false
                end
            end
        else
            return false
        end
    end
    local function u151(p146, p147)
        if not (u13.USE_PREDICTION and p147) then
            return p146.Position
        end

        local u148 = Vector3.new(0, 0, 0)

        pcall(function()
            if p147 and p147:IsA('BasePart') then
                u148 = p147.Velocity
            end
        end)

        local _Magnitude = (p146.Position - _CurrentCamera.CFrame.Position).Magnitude

        if u13.BULLET_SPEED <= 0 then
            return p146.Position
        end

        local v150 = _Magnitude / u13.BULLET_SPEED

        return p146.Position + u148 * v150 * u13.PREDICT_MULT
    end
    local function u172(p152)
        local _huge = math.huge
        local _CFrame = _CurrentCamera.CFrame
        local _LookVector = _CFrame.LookVector
        local v156 = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
        local v157 = _Players
        local v158, v159, v160 = ipairs(v157:GetPlayers())
        local v161 = nil
        local v162 = nil

        while true do
            local v163

            v160, v163 = v158(v159, v160)

            if v160 == nil then
                break
            end
            if u145(v163) then
                local _Character2 = v163.Character
                local v165

                if _Character2 then
                    v165 = _Character2:FindFirstChild(u13.LOCK_PART) or _Character2:FindFirstChild('HumanoidRootPart')
                else
                    v165 = _Character2
                end
                if _Character2 then
                    _Character2 = _Character2:FindFirstChild('HumanoidRootPart')
                end
                if v165 and _Character2 then
                    local _Magnitude2 = (v165.Position - _CFrame.Position).Magnitude

                    if _Magnitude2 <= u13.AIM_RADIUS then
                        local v167 = u151(v165, _Character2)
                        local v168 = v167 - _CFrame.Position

                        if v168.Magnitude > 0 then
                            local v169 = _LookVector:Dot(v168.Unit)

                            if u13.TARGET_PRIORITY ~= 'Angle' then
                                if u13.TARGET_PRIORITY == 'Screen' then
                                    local v170, v171 = _CurrentCamera:WorldToViewportPoint(v167)

                                    _Magnitude2 = not (v171 or p152) and 1000000 or (Vector2.new(v170.X, v170.Y) - v156).Magnitude + _Magnitude2 / 1000
                                end
                            else
                                _Magnitude2 = -v169 + _Magnitude2 / 10000
                            end
                            if _Magnitude2 < _huge then
                                v162 = _Character2
                                v161 = v165
                                _huge = _Magnitude2
                            end
                        end
                    end
                end
            end
        end

        u15 = v161
        u16 = v162

        return u15
    end
    local function u173()
        u172(true)
    end
    local function u178(p174)
        local _Position = _CurrentCamera.CFrame.Position

        if u13.USE_CAM_HEIGHT then
            _Position = _Position + Vector3.new(0, u13.CAM_HEIGHT, 0)
        end

        local u176 = CFrame.new(_Position, p174) * CFrame.Angles(math.rad(u13.SCREEN_TILT), 0, 0)

        if u13.AIM_MODE == 'Snap' or u13.SMOOTHING <= 0 then
            pcall(function()
                _CurrentCamera.CFrame = u176
            end)
        else
            local u177 = _CurrentCamera.CFrame:Lerp(u176, (math.clamp(u13.SMOOTHING, 0, 1)))

            pcall(function()
                _CurrentCamera.CFrame = u177
            end)
        end
    end

    _RunService.RenderStepped:Connect(function()
        if _Frame5 then
            pcall(function()
                _Frame5.Position = UDim2.new(0.5, 0, 0.5, 0)
                _Frame5.Size = UDim2.new(0, u13.FOV_PIXELS * 2, 0, u13.FOV_PIXELS * 2)
                _UIStroke.Thickness = u13.FOV_THICKNESS
                _UIStroke.Color = u13.FOV_COLOR
            end)
        end

        local _LookVector2 = _CurrentCamera.CFrame.LookVector
        local v180 = math.atan2(_LookVector2.X, _LookVector2.Z)
        local v181 = math.asin(-_LookVector2.Y)
        local v182 = tick()

        if u17 ~= nil then
            local v183 = math.abs(v180 - u17)

            if math.pi < v183 then
                v183 = math.abs(v183 - 2 * math.pi)
            end

            local v184 = math.abs(v181 - u18)

            if (u13.SWITCH_SENSITIVITY_YAW <= v183 or u13.SWITCH_SENSITIVITY_PITCH <= v184) and v182 - u19 >= u13.SWITCH_COOLDOWN then
                u173()

                u19 = v182
            end
        end

        u17 = v180
        u18 = v181

        if u14 then
            if not u15 or (not u16 or (u15.Position - _CurrentCamera.CFrame.Position).Magnitude > u13.AIM_RADIUS) then
                u172(false)
            end
            if u15 and u16 then
                u178((u151(u15, u16)))
            end
        end
    end)
    spawn(function()
        while task.wait(2) do
            if not _ScreenGui.Parent then
                pcall(function()
                    _ScreenGui.Parent = _PlayerGui
                end)
            end
        end
    end)
    print('[DeltaAim] Loaded.')
end
