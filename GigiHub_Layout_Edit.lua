-- ts file was generated at discord.gg/25ms

local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Rain-Design/Unnamed/main/Library.lua'))()
if not u1 then error('Failed to load UI library') end
local _LocalPlayer = game.Players.LocalPlayer
local _leaderstats = _LocalPlayer:WaitForChild('leaderstats')
local _Earned = nil
local _Wins = nil
for _, stat in pairs(_leaderstats:GetChildren()) do
    if stat.Name:find('Earned') then _Earned = stat end
    if stat.Name:find('Wins') then _Wins = stat end
end

print(_Earned and _Earned.Value or 'Earned not found')

print(_Wins and _Wins.Value or 'Wins not found')

local _MarketplaceService = game:GetService('MarketplaceService')
local _ = _Earned.Value

u1.Theme = 'Dark'
u1.AccentColor = Color3.fromRGB(138, 43, 226)
u1.Size = UDim2.new(0, 480, 0, 340)

local _ = u1.Flags

function u1.Refresh(_, p6, p7)
    if p6.Clear and p6.Add then
        p6:Clear()

        if p7 then
            local v8, v9, v10 = pairs(p7)

            while true do
                local v11

                v10, v11 = v8(v9, v10)

                if v10 == nil then
                    break
                end

                p6:Add(tostring(v11))
            end
        end
    end
end
function Get_Type(p12)
    if pcall(function()
        game:GetService('MarketplaceService'):GetProductInfo(p12, Enum.InfoType.GamePass)
    end) then
        return tostring('Pass')
    end

    local v13, v14, v15 = pairs(game:GetService('MarketplaceService'):GetProductInfo(p12))
    local v16, _ = v13(v14, v15)

    if v16 ~= nil then
        return tostring('Shirt')
    end
end
function Hop()
    local v17, v18, v19 = pairs(game:GetService('HttpService'):JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. game.PlaceId .. '/servers/Public?sortOrder=Asc&limit=100')).data)
    local v20 = nil

    while true do
        local v21

        v19, v21 = v17(v18, v19)

        if v19 == nil then
            break
        end
        if type(v21) == 'table' and (v21.maxPlayers > v21.playing and v21.id ~= game.JobId) then
            v20 = v21.id
        end
    end

    if not v20 then
        return Hop()
    end

    game:GetService('TeleportService'):TeleportToPlaceInstance(game.PlaceId, v20)
end

local v22 = u1
local v23 = u1.Window(v22, {
    Text = '⭐️ Gigi Hub ⭐️',
}):Tab({
    Text = 'Main',
})
local v24 = v23:Section({
    Text = 'Configuration',
})

v24:Input({
    Text = 'Gamepass Price',
    Callback = function(p25)
        if tonumber(p25) then
            _G.Id = p25

            makefolder('Config')
            writefile('Config//' .. _G.Id .. '.txt', _G.Id)
            game:GetService('StarterGui'):SetCore('SendNotification', {
                Title = '⭐ Gigi Hub ⭐',
                Text = 'Created a file and a folder for your configuration.',
                Icon = 'rbxassetid://7733960981',
                Duration = 5,
            })

            _G.AssetType = Get_Type(_G.Id)

            if _G.AssetType ~= 'Shirt' then
                if _G.AssetType ~= 'Pass' then
                    if _G.AssetType == 'Pants' then
                        local v26 = _MarketplaceService:GetProductInfo(_G.Id, Enum.InfoType.Asset)

                        _G.Price = v26.PriceInRobux
                    end
                else
                    local v27 = _MarketplaceService:GetProductInfo(_G.Id, Enum.InfoType.GamePass)

                    _G.Price = v27.PriceInRobux
                end
            else
                local v28 = _MarketplaceService:GetProductInfo(_G.Id, Enum.InfoType.Asset)

                _G.Price = v28.PriceInRobux
            end

            game:GetService('StarterGui'):SetCore('SendNotification', {
                Title = '⭐ Gigi Hub ⭐',
                Text = 'Detected price is ' .. _G.Price,
                Icon = 'rbxassetid://7733960981',
                Duration = 5,
            })
        else
            game:GetService('StarterGui'):SetCore('SendNotification', {
                Title = '⭐ Gigi Hub ⭐',
                Text = 'Hey! Please select a valid number!',
                Icon = 'rbxassetid://7733960981',
                Duration = 5,
            })
        end
    end,
})

local u33 = v24:Dropdown({
    Text = 'Saved gamepasses',
    List = {},
    Callback = function(p29)
        _G.Id = string.match(tostring(p29), '%d+')
        _G.AssetType = Get_Type(_G.Id)

        if _G.AssetType ~= 'Shirt' then
            if _G.AssetType ~= 'Pass' then
                if _G.AssetType == 'Pants' then
                    local v30 = _MarketplaceService:GetProductInfo(_G.Id, Enum.InfoType.Asset)

                    _G.Price = v30.PriceInRobux
                end
            else
                local v31 = _MarketplaceService:GetProductInfo(_G.Id, Enum.InfoType.GamePass)

                _G.Price = v31.PriceInRobux
            end
        else
            local v32 = _MarketplaceService:GetProductInfo(_G.Id, Enum.InfoType.Asset)

            _G.Price = v32.PriceInRobux
        end

        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = '⭐ Gigi Hub ⭐',
            Text = 'Detected price is ' .. _G.Price,
            Icon = 'rbxassetid://7733960981',
            Duration = 5,
        })
    end,
})

v24:Button({
    Text = 'Delete configs files',
    Callback = function()
        local v34, v35, v36 = pairs(listfiles('Config'))

        while true do
            local v37

            v36, v37 = v34(v35, v36)

            if v36 == nil then
                break
            end

            delfile(v37)
        end

        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = '⭐ Gigi Hub ⭐',
            Text = 'Deleted all files.',
            Icon = 'rbxassetid://7733960981',
            Duration = 5,
        })
    end,
})
v24:Button({
    Text = 'Refresh Dropdown',
    Callback = function()
        if isfolder('Config') then
            wait()

            local v38, v39, v40 = pairs(listfiles('Config'))
            local v41 = {}

            while true do
                local v42

                v40, v42 = v38(v39, v40)

                if v40 == nil then
                    break
                end

                table.insert(v41, v42)
            end

            u1:Refresh(u33, v41)
            game:GetService('StarterGui'):SetCore('SendNotification', {
                Title = '⭐ Gigi Hub ⭐',
                Text = 'Dropdown refresh sucess',
                Icon = 'rbxassetid://7733960981',
                Duration = 5,
            })
        end
    end,
})
task.spawn(function()
    repeat
        wait()
    until game:IsLoaded()

    if isfolder('Config') then
        wait()

        local v43, v44, v45 = pairs(listfiles('Config'))
        local v46 = {}

        while true do
            local v47

            v45, v47 = v43(v44, v45)

            if v45 == nil then
                break
            end

            table.insert(v46, v47)
        end

        u1:Refresh(u33, v46)
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = '⭐ Gigi Hub ⭐',
            Text = 'Loaded saved gamepass',
            Icon = 'rbxassetid://7733960981',
            Duration = 5,
        })
    end
end)

local v48, v49, v50 = pairs({
    BlockDrop = false,
    Cups = false,
    Plinko = false,
    SwordFight = false,
    PriceIsRight = false,
})

while true do
    local v51

    v50, v51 = v48(v49, v50)

    if v50 == nil then
        break
    end

    getgenv()[v50] = v51
end

local v52 = {
    BlockDrop = game:GetService('Players').LocalPlayer.PlayerGui.BlockDrop,
    Cups = game:GetService('Players').LocalPlayer.PlayerGui.Cups,
    Plinko = game:GetService('Players').LocalPlayer.PlayerGui.Plinko,
    SwordFight = game:GetService('Players').LocalPlayer.PlayerGui.SwordFight,
    PriceIsRight = game:GetService('Players').LocalPlayer.PlayerGui.PriceIsRight,
}

function Click(p53)
    if firesignal then
        firesignal(p53)
    else
        local v54, v55, v56 = pairs(getconnections(p53))

        while true do
            local v57

            v56, v57 = v54(v55, v56)

            if v56 == nil then
                break
            end

            v57.Function()
        end
    end
end

local v58, v59, v60 = pairs(v52)
local u61 = false
local u62 = nil
local u63 = nil
local u64 = nil
local u65 = nil
local u66 = nil

while true do
    local u67, v68 = v58(v59, v60)

    if u67 == nil then
        break
    end

    v60 = u67

    if v68:FindFirstChild('Middle Middle Template') then
        v68.ChildAdded:Connect(function(p69)
            if p69.Name == 'Middle Middle Template' and not u61 then
                print('Start Game Detect : ' .. tostring(u67))

                u62 = tostring(u67)
            end
        end)
        v68.ChildAdded:Connect(function(p70)
            if p70.Name == 'End Game' then
                print('End Game Detect : ' .. tostring(u67))

                if u62 then
                    u62 = nil
                end
                if u61 then
                    u61 = false
                end
                if getgenv().Spin then
                    game:GetService('ReplicatedStorage').RemoteCalls.GameSpecific.DailySpinner.ClaimDailySpinner:InvokeServer()
                end
                if u63 then
                    u63:Disconnect()
                end
                if u64 then
                    u64:Disconnect()
                end
                if u65 then
                    u65:Disconnect()
                end
                if u66 then
                    u66:Disconnect()
                end
            end
        end)
    end
end

local v71, v72, v73 = pairs(game:GetService('Players').LocalPlayer.PlayerGui:WaitForChild('BattleResults'):WaitForChild('Middle Middle'):GetChildren())

while true do
    local u74, u75 = v71(v72, v73)

    if u74 == nil then
        break
    end

    v73 = u74

    if u75.Name == '_tmp' then
        u75:GetPropertyChangedSignal('Visible'):Connect(function()
            if u75.Visible == true then
                print('End Game Detect : ' .. tostring(u74) .. ' Player Left!')

                if getgenv().Spin then
                    game:GetService('ReplicatedStorage').RemoteCalls.GameSpecific.DailySpinner.ClaimDailySpinner:InvokeServer()
                end
                if u62 then
                    u62 = nil
                end
                if u61 then
                    u61 = false
                end
                if u63 then
                    u63:Disconnect()
                end
                if u64 then
                    u64:Disconnect()
                end
                if u65 then
                    u65:Disconnect()
                end
                if u66 then
                    u66:Disconnect()
                end
            end
        end)
    end
end

function Get_Enemy(p76)
    if u62 == 'Plinko' then
        task.wait(1)
    end

    local v77, v78, v79 = pairs(workspace.ArenasREAL:GetChildren())

    while true do
        local v80

        v79, v80 = v77(v78, v79)

        if v79 == nil then
            break
        end
        if v80:FindFirstChild('ArenaTemplate') and (v80.ArenaTemplate:FindFirstChild('Important') and (v80.ArenaTemplate:FindFirstChild('Red') and v80.ArenaTemplate:FindFirstChild('Blue'))) then
            if p76 == 'Color' then
                if tostring(v80.ArenaTemplate.Blue.Character:WaitForChild('Nametag').Frame.Username.Text) == '@' .. tostring(game:GetService('Players').LocalPlayer.Name) then
                    return 'Blue'
                end
                if tostring(v80.ArenaTemplate.Red.Character:WaitForChild('Nametag').Frame.Username.Text) == '@' .. tostring(game:GetService('Players').LocalPlayer.Name) then
                    return 'Red'
                end
            elseif p76 == 'Username' and tostring(v80.ArenaTemplate.Blue.Character:WaitForChild('Nametag').Frame.Username.Text) == '@' .. tostring(game:GetService('Players').LocalPlayer.Name) or tostring(v80.ArenaTemplate.Red.Character:WaitForChild('Nametag').Frame.Username.Text) == '@' .. tostring(game:GetService('Players').LocalPlayer.Name) then
                if tostring(v80.ArenaTemplate.Blue.Character:WaitForChild('Nametag').Frame.Username.Text) ~= '@' .. tostring(game:GetService('Players').LocalPlayer.Name) then
                    return v80.ArenaTemplate.Blue.Character:WaitForChild('Nametag').Frame.Username.Text:gsub('@', '')
                end
                if tostring(v80.ArenaTemplate.Red.Character:WaitForChild('Nametag').Frame.Username.Text) ~= '@' .. tostring(game:GetService('Players').LocalPlayer.Name) then
                    return v80.ArenaTemplate.Red.Character:WaitForChild('Nametag').Frame.Username.Text:gsub('@', '')
                end
            end
        end
    end
end
function Get_Closest_Enemy()
    local v81, v82, v83 = pairs(game:GetService('Players'):GetChildren())

    while true do
        local v84

        v83, v84 = v81(v82, v83)

        if v83 == nil then
            break
        end
        if v84.Character and (v84.Character:FindFirstChild('HumanoidRootPart') and (v84.Character:FindFirstChild('Humanoid') and v84.Character.Humanoid.Health > 0 and (v84.Name ~= game:GetService('Players').LocalPlayer.Name and v84.Name == tostring(Get_Enemy('Username'))))) then
            return v84
        end
    end
end
function Get_Cup_Folder(p85)
    local v86, v87, v88 = pairs(p85.Important:GetChildren())

    while true do
        local v89

        v88, v89 = v86(v87, v88)

        if v88 == nil then
            break
        end
        if v89.Name ~= 'CupPositions' and v89.Name ~= 'Diamonds' then
            return v89
        end
    end
end

task.spawn(function()
    while task.wait() do
        if not u61 and u62 then
            u61 = true

            if u62 ~= 'Plinko' or not getgenv()[u62] then
                if u62 ~= 'SwordFight' or not getgenv()[u62] then
                    if u62 ~= 'PriceIsRight' or not getgenv()[u62] then
                        if u62 ~= 'Cups' or not getgenv()[u62] then
                            if u62 == 'BlockDrop' and getgenv()[u62] then
                                local v90, v91, v92 = pairs(workspace.ArenasREAL:GetChildren())

                                while true do
                                    local v93

                                    v92, v93 = v90(v91, v92)

                                    if v92 == nil then
                                        break
                                    end

                                    local _Color = Get_Enemy('Color')

                                    if v93 == game:GetService('Players').LocalPlayer.DataSave.DontSave.MostRecentArena.Value and v93:FindFirstChild('ArenaTemplate') and (v93.ArenaTemplate:FindFirstChild(_Color) and v93.ArenaTemplate[_Color]:FindFirstChild('Board')) then
                                        local v95, v96, v97 = pairs(v93.ArenaTemplate[_Color].Board:GetChildren())

                                        while true do
                                            local v98

                                            v97, v98 = v95(v96, v97)

                                            if v97 == nil then
                                                break
                                            end

                                            local v99, v100, v101 = pairs(v98:GetChildren())

                                            while true do
                                                local u102

                                                v101, u102 = v99(v100, v101)

                                                if v101 == nil then
                                                    break
                                                end

                                                u66 = u102:GetPropertyChangedSignal('Color'):Connect(function()
                                                    if u102.Color == Color3.fromRGB(164, 164, 164) and tostring(u102.Name) == '3' then
                                                        if not game:GetService('Players').LocalPlayer.PlayerGui.BlockDrop['Bottom Middle'].Buttons.Drop_On.Visible then
                                                            return
                                                        end
                                                        if tonumber(u102.Parent.Name) < 5 or tonumber(u102.Parent.Name) >= 7 then
                                                            if tonumber(u102.Parent.Name) ~= 7 then
                                                                task.wait(0.3)
                                                            else
                                                                task.wait(0.1)
                                                            end
                                                        else
                                                            task.wait(0.2)
                                                        end

                                                        Click(game:GetService('Players').LocalPlayer.PlayerGui.BlockDrop['Bottom Middle'].Buttons.Drop_On.MouseButton1Click)
                                                    end
                                                end)
                                            end
                                        end
                                    end
                                end
                            end
                        else
                            local v103, v104, v105 = pairs(workspace.ArenasREAL:GetChildren())

                            while true do
                                local u106

                                v105, u106 = v103(v104, v105)

                                if v105 == nil then
                                    break
                                end
                                if u106 == game:GetService('Players').LocalPlayer.DataSave.DontSave.MostRecentArena.Value and u106:FindFirstChild('ArenaTemplate') and (u106.ArenaTemplate:FindFirstChild('Important') and (u106.ArenaTemplate:FindFirstChild('Red') and (u106.ArenaTemplate:FindFirstChild('Blue') and (tostring(u106.ArenaTemplate.Blue.Character:WaitForChild('Nametag').Frame.Username.Text) == '@' .. tostring(game.Players.LocalPlayer.Name) or tostring(u106.ArenaTemplate.Red.Character:WaitForChild('Nametag').Frame.Username.Text) == '@' .. tostring(game.Players.LocalPlayer.Name))))) then
                                    local v107, v108, v109 = pairs(u106.ArenaTemplate.Important.Diamonds:GetChildren())

                                    while true do
                                        local u110

                                        v109, u110 = v107(v108, v109)

                                        if v109 == nil then
                                            break
                                        end

                                        local u111 = Get_Cup_Folder(u106.ArenaTemplate)
                                        local u112 = {}

                                        u65 = u110:GetPropertyChangedSignal('Transparency'):Connect(function()
                                            if u110.Transparency == 1 then
                                                local v113 = u111
                                                local v114, v115, v116 = pairs(v113:GetChildren())

                                                while true do
                                                    local v117

                                                    v116, v117 = v114(v115, v116)

                                                    if v116 == nil then
                                                        break
                                                    end
                                                    if v117:FindFirstChild('Primary') and (v117.Primary.Position - u110.Position).Magnitude <= 1 then
                                                        table.insert(u112, v117)
                                                    end
                                                end

                                                task.wait(3)

                                                if workspace.CurrentCamera.CameraType ~= Enum.CameraType.Scriptable or (workspace.CurrentCamera.CFrame.Position - u106.ArenaTemplate.Important:FindFirstChild('GameView').Position).Magnitude > 1 then
                                                    table.clear(u112)

                                                    return
                                                end

                                                task.wait(2)

                                                repeat
                                                    task.wait()
                                                until not u106.ArenaTemplate.Arena.Desk2:FindFirstChild('SlideCup')

                                                local _Value = u112[1].Spot.Value

                                                repeat
                                                    task.wait()
                                                until game:GetService('Players').LocalPlayer.PlayerGui.Cups:FindFirstChild('Bottom Middle Play')

                                                task.wait(0.8)

                                                if game:GetService('Players').LocalPlayer.PlayerGui.Cups['Bottom Middle Play'].Buttons:FindFirstChild(tostring(_Value)) then
                                                    Click(game:GetService('Players').LocalPlayer.PlayerGui.Cups['Bottom Middle Play'].Buttons[tostring(_Value)].MouseButton1Click)
                                                end
                                            end
                                        end)
                                    end
                                end
                            end
                        end
                    else
                        local v119, v120, v121 = pairs(workspace.ArenasREAL:GetChildren())

                        while true do
                            local u122

                            v121, u122 = v119(v120, v121)

                            if v121 == nil then
                                break
                            end
                            if u122 == game:GetService('Players').LocalPlayer.DataSave.DontSave.MostRecentArena.Value and u122:FindFirstChild('ArenaTemplate') and (u122.ArenaTemplate:FindFirstChild('Important') and (u122.ArenaTemplate.Important:FindFirstChild('ItemImage') and (u122.ArenaTemplate.Important:FindFirstChild('GuessPrice') and (u122.ArenaTemplate.Important.ItemImage:FindFirstChild('SurfaceGui') and u122.ArenaTemplate.Important.ItemImage.SurfaceGui:FindFirstChild('ImageLabel'))))) then
                                u64 = u122.ArenaTemplate.Important.ItemImage.SurfaceGui.ImageLabel:GetPropertyChangedSignal('Image'):Connect(function()
                                    local v123 = game:GetService('HttpService'):JSONDecode(game:HttpGet('https://economy.roproxy.com/v1/assets/' .. string.match(u122.ArenaTemplate.Important.ItemImage.SurfaceGui.ImageLabel.Image, 'id=(%d+)') .. '/resale-data'))

                                    if u122.ArenaTemplate.Important.GuessPrice:FindFirstChild('SurfaceGui') and u122.ArenaTemplate.Important.GuessPrice.SurfaceGui:FindFirstChild('TextLabel') then
                                        local _D = u122.ArenaTemplate.Important.GuessPrice.SurfaceGui.TextLabel.Text:gsub('%D+', '')

                                        if tonumber(v123.recentAveragePrice) <= tonumber(_D) then
                                            Click(game:GetService('Players').LocalPlayer.PlayerGui.PriceIsRight:WaitForChild('Bottom Middle').Buttons.Lower.MouseButton1Click)
                                        else
                                            Click(game:GetService('Players').LocalPlayer.PlayerGui.PriceIsRight:WaitForChild('Bottom Middle').Buttons.Higher.MouseButton1Click)
                                        end
                                    end
                                end)
                            end
                        end
                    end
                else
                    repeat
                        task.wait()
                        pcall(function()
                            repeat
                                task.wait()
                            until Get_Closest_Enemy() and game:GetService('Players').LocalPlayer.Character

                            local _HumanoidRootPart = game:GetService('Players').LocalPlayer.Character.HumanoidRootPart

                            _HumanoidRootPart.CFrame = CFrame.new(_HumanoidRootPart.Position, Vector3.new(Get_Closest_Enemy().Character.HumanoidRootPart.Position.X, _HumanoidRootPart.Position.Y, Get_Closest_Enemy().Character.HumanoidRootPart.Position.Z)) * CFrame.fromEulerAnglesXYZ(0, 0.18, 0)

                            game:GetService('Players').LocalPlayer.Character.Humanoid:MoveTo(Get_Closest_Enemy().Character.HumanoidRootPart.Position)

                            game:GetService('Players').LocalPlayer.Character.Humanoid.AutoRotate = false

                            if (_HumanoidRootPart.Position - Get_Closest_Enemy().Character.HumanoidRootPart.Position).Magnitude <= 17 then
                                spawn(function()
                                    pcall(function()
                                        if Get_Closest_Enemy().Character.Humanoid:GetState() == Enum.HumanoidStateType.Freefall then
                                            game:GetService('Players').LocalPlayer.Character.Humanoid.Jump = true
                                        end
                                        if game:GetService('Players').LocalPlayer.Character:FindFirstChildWhichIsA('Tool') then
                                            game:GetService('Players').LocalPlayer.Character:FindFirstChildWhichIsA('Tool'):Activate()

                                            if firetouchinterest then
                                                firetouchinterest(game:GetService('Players').LocalPlayer.Character:FindFirstChildWhichIsA('Tool').Handle, Get_Closest_Enemy().Character.HumanoidRootPart, 0)
                                                firetouchinterest(game:GetService('Players').LocalPlayer.Character:FindFirstChildWhichIsA('Tool').Handle, Get_Closest_Enemy().Character.HumanoidRootPart, 1)
                                            end
                                        end
                                    end)
                                end)
                            end
                        end)
                    until u62 == nil

                    game:GetService('Players').LocalPlayer.Character.Humanoid.AutoRotate = true
                end
            else
                local _Color2 = Get_Enemy('Color')

                repeat
                    task.wait()
                until _Color2

                spawn(function()
                    while true do
                        task.wait()

                        if game:GetService('Players').LocalPlayer.PlayerGui.Plinko:FindFirstChild('Bottom Middle') then
                            Click(game:GetService('Players').LocalPlayer.PlayerGui.Plinko['Bottom Middle'].Buttons.Drop_On.MouseButton1Click)
                        end
                        if u62 == nil then
                            return
                        end
                    end
                end)

                local v127, v128, v129 = pairs(workspace.ArenasREAL:GetChildren())

                while true do
                    local v130, u131 = v127(v128, v129)

                    if v130 == nil then
                        break
                    end

                    v129 = v130

                    if u131 == game:GetService('Players').LocalPlayer.DataSave.DontSave.MostRecentArena.Value and u131:FindFirstChild('ArenaTemplate') and (u131.ArenaTemplate:FindFirstChild('Important') and (u131.ArenaTemplate.Important:FindFirstChild('Balls') and u131.ArenaTemplate.Important:FindFirstChild('HitGreen'))) then
                        if game:GetService('Players').LocalPlayer.PlayerGui.Plinko:FindFirstChild('Bottom Middle') then
                            Click(game:GetService('Players').LocalPlayer.PlayerGui.Plinko['Bottom Middle'].Buttons.Drop_On.MouseButton1Click)
                        end

                        u63 = u131.ArenaTemplate.Important.Balls.ChildAdded:Connect(function(p132)
                            if p132.Name == tostring(_Color2) then
                                repeat
                                    task.wait()
                                until (p132.Position - u131.ArenaTemplate.Important.HitGreen.Position).Magnitude <= 3

                                local v133 = game:GetService('TweenService'):Create(p132, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
                                    CFrame = u131.ArenaTemplate.Important.HitGreen.CFrame * CFrame.new(0, 0.6, 0),
                                })

                                v133:Play()
                                v133.Completed:Connect(function()
                                    game:GetService('TweenService'):Create(p132, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
                                        CFrame = u131.ArenaTemplate.Important.HitGreen.CFrame,
                                    }):Play()
                                end)
                            end
                        end)
                    end
                end
            end
        end
    end
end)

local v134 = v23:Section({
    Text = 'Games Tab',
})

v134:Toggle({
    Text = 'Cups',
    Callback = function(p135)
        getgenv().Cups = p135

        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = '⭐ Gigi Hub ⭐',
            Text = 'Cups script set to ' .. tostring(p135),
            Icon = 'rbxassetid://7733960981',
            Duration = 5,
        })
    end,
})
v134:Toggle({
    Text = 'Sword Fight',
    Callback = function(p136)
        print(p136)

        getgenv().SwordFight = p136

        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = '⭐ Gigi Hub ⭐',
            Text = 'Sword Fight script set to ' .. tostring(p136),
            Icon = 'rbxassetid://7733960981',
            Duration = 5,
        })
    end,
})
v134:Toggle({
    Text = 'Plinko',
    Callback = function(p137)
        getgenv().Plinko = p137

        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = '⭐ Gigi Hub ⭐',
            Text = 'Plinko script set to ' .. tostring(p137),
            Icon = 'rbxassetid://7733960981',
            Duration = 5,
        })
    end,
})
v134:Toggle({
    Text = 'Price Is Right',
    Callback = function(p138)
        getgenv().PriceIsRight = p138

        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = '⭐ Gigi Hub ⭐',
            Text = 'Price Is Right  script set to ' .. tostring(p138),
            Icon = 'rbxassetid://7733960981',
            Duration = 5,
        })
    end,
})
v134:Toggle({
    Text = 'Block Drop',
    Callback = function(p139)
        getgenv().BlockDrop = p139

        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = '⭐ Gigi Hub ⭐',
            Text = 'Block Drop script set to ' .. tostring(p139),
            Icon = 'rbxassetid://7733960981',
            Duration = 5,
        })
    end,
})

local u140 = {
    'Cups',
    'SwordFight',
    'Plinko',
    'PriceIsRight',
    'BlockDrop',
}

local function GetActiveGames()
    local active = {}
    for _, gameName in pairs(u140) do
        if getgenv()[gameName] == true then
            table.insert(active, gameName)
        end
    end
    if #active == 0 then
        return u140
    end
    return active
end

v134:Toggle({
    Text = '✦ Auto create selected Game ✦',
    Callback = function(p141)
        local _Wins2 = _Wins

        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = '⭐ Gigi Hub ⭐',
            Text = 'Auto create rooms set to ' .. tostring(p141),
            Icon = 'rbxassetid://7733960981',
            Duration = 5,
        })

        local v143games = GetActiveGames()
        local v143 = v143games[math.random(#v143games)]

        game:GetService('ReplicatedStorage').RemoteCalls.GameSpecific.Tickets.CreateRoom:InvokeServer(v143, _G.Price, {
            assetType = 'GamePass',
            assetId = _G.Id,
        }, true)
        _Wins2:GetPropertyChangedSignal('Value'):Connect(function()
            if p141 ~= 'false' then
                local v144games = GetActiveGames()
                local v144 = v144games[math.random(1, #v144games)]

                game:GetService('ReplicatedStorage').RemoteCalls.GameSpecific.Tickets.CreateRoom:InvokeServer(v144, _G.Price, {
                    assetType = 'GamePass',
                    assetId = _G.Id,
                }, true)
            end
        end)
    end,
})

local v145 = v23:Section({
    Text = 'Webhook',
})

local function u148(p146, p147)
    return string.sub(p146, 1, string.len(p147)) == p147
end

v145:Input({
    Text = 'Webhook url',
    Callback = function(p149)
        if u148(p149, 'https://discord.com/api/webhooks') then
            getgenv().Webhook = p149

            game:GetService('StarterGui'):SetCore('SendNotification', {
                Title = '⭐ Gigi Hub ⭐',
                Text = 'Webhook url is correct , sending a test message',
                Icon = 'rbxassetid://7733960981',
                Duration = 5,
            })

            local v150 = {
                content = '',
                avatar_url = 'https://cdn.discordapp.com/attachments/1129698267249258516/1131156501856256000/20230719_114041.jpg',
                username = 'Gigi Hub',
                embeds = {
                    {
                        title = '__**⭐ Gigi Hub ⭐**__',
                        description = ' @here Hey whatsup this a test message , pls dont cry nigger',
                        type = 'rich',
                        color = tonumber(16777215),
                        footer = {
                            text = ' Exploit : ' .. identifyexecutor(),
                            icon_url = 'https://cdn.discordapp.com/attachments/1129698267249258516/1131156501856256000/20230719_114041.jpg',
                        },
                        thumbnail = {
                            url = 'https://media.thenerdstash.com/wp-content/uploads/2023/03/Roblox-Double-Down-Codes-March-2023.jpg.webp',
                        },
                    },
                },
            }
            local v151 = game:GetService('HttpService'):JSONEncode(v150)

            request = http_request or request or HttpPost or syn.request

            local v152 = {
                Url = getgenv().Webhook,
                Body = v151,
                Method = 'POST',
                Headers = {
                    ['content-type'] = 'application/json',
                },
            }

            request(v152)
        else
            game:GetService('StarterGui'):SetCore('SendNotification', {
                Title = '⭐ Gigi Hub ⭐',
                Text = 'Invalid url !',
                Icon = 'rbxassetid://7733960981',
                Duration = 5,
            })
        end
    end,
})

_G.Amount = 0

v145:Toggle({
    Text = 'Send recap each win',
    Callback = function(p153)
        _G.W = p153

        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = '⭐ Gigi Hub ⭐',
            Text = 'Send message on win set to ' .. tostring(p153),
            Icon = 'rbxassetid://7733960981',
            Duration = 5,
        })

        local _Value2 = _Earned.Value

        _G.SAmount = 0

        _Wins:GetPropertyChangedSignal('Value'):Connect(function()
            if getgenv().Webhook ~= nil and _G.W ~= nil then
                local v155 = _Earned.Value - _Value2

                _G.SAmount = _G.SAmount + v155

                makefolder('Yo')

                local _YoEarned = isfile('Yo//Earned') and readfile('Yo//Earned') or '0'
                local v157 = tonumber(_YoEarned) + v155

                writefile('Yo//Earned', tostring(v157))

                local v158 = {
                    content = 'Yo you just earned ' .. v155 .. ' robux your rich asaf !',
                    avatar_url = 'https://cdn.discordapp.com/attachments/1129698267249258516/1131156501856256000/20230719_114041.jpg',
                    username = 'Gigi Hub',
                    embeds = {
                        {
                            title = '__**⭐ Gigi Hub ⭐**__',
                            description = '',
                            type = 'rich',
                            color = tonumber(16777215),
                            footer = {
                                text = ' Exploit : ' .. identifyexecutor(),
                                icon_url = 'https://cdn.discordapp.com/attachments/1129698267249258516/1131156501856256000/20230719_114041.jpg',
                            },
                            thumbnail = {
                                url = 'https://media.thenerdstash.com/wp-content/uploads/2023/03/Roblox-Double-Down-Codes-March-2023.jpg.webp',
                            },
                            fields = {
                                {
                                    name = 'Amount earned in this session',
                                    value = _G.SAmount,
                                    inline = true,
                                },
                                {
                                    name = 'Total amount earned with Gigi Hub',
                                    value = isfile('Yo//Earned') and readfile('Yo//Earned') or '0',
                                    inline = true,
                                },
                            },
                        },
                    },
                }
                local v159 = game:GetService('HttpService'):JSONEncode(v158)

                request = http_request or request or HttpPost or syn.request

                local v160 = {
                    Url = getgenv().Webhook,
                    Body = v159,
                    Method = 'POST',
                    Headers = {
                        ['content-type'] = 'application/json',
                    },
                }

                request(v160)
            end
        end)
    end,
})



v23:Select()
