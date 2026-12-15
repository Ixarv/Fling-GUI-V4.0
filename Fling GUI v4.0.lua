
-- Parry Fling | RAYFIELD v4.0
-- Fixes | Ragdoll Character (Humanoid State FallingDown)

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer

local Rayfield = loadstring(game:HttpGet(
    "https://sirius.menu/rayfield"
))()

local Window = Rayfield:CreateWindow({
    Name = "Parry Fling v4.0",
    LoadingTitle = "Parry Fling",
    LoadingSubtitle = "Cysmic",
    ConfigurationSaving = {
        Enabled = false
    }
})

local Tab = Window:CreateTab("Fling Controls", 4483362458)

-- SETTINGS
local power = 180
local verticalPower = 100
local spinPower = 90
local direction = "Up"

-- CHARACTER
local function getCharacter()
    local char = player.Character
    if not char then return end

    local hum = char:FindFirstChildOfClass("Humanoid")
    local root = char:FindFirstChild("HumanoidRootPart")

    if not hum or not root then return end

    if hum.RigType ~= Enum.HumanoidRigType.R6 then
        Rayfield:Notify({
            Title = "R6 Required",
            Content = "Please use an R6 character.",
            Duration = 3
        })
        return
    end

    return char, hum, root
end

-- FLING
local function fling()
    local char, hum, root = getCharacter()
    if not char then return end

    hum:ChangeState(Enum.HumanoidStateType.FallingDown)

    local directions = {
        Up = Vector3.new(0, 1, 0),
        Down = Vector3.new(0, -1, 0),
        Left = -root.CFrame.RightVector,
        Right = root.CFrame.RightVector,
        Forward = root.CFrame.LookVector,
        Backward = -root.CFrame.LookVector
    }

    local launchDirection = directions[direction]

    local velocity =
        launchDirection * power +
        Vector3.new(0, verticalPower, 0)

    root:ApplyImpulse(velocity * root.AssemblyMass)

    root:ApplyAngularImpulse(
        Vector3.new(spinPower, spinPower, spinPower)
        * root.AssemblyMass
    )
end

-- RECOVER
local function recover()
    local char, hum = getCharacter()
    if not char then return end

    hum:ChangeState(Enum.HumanoidStateType.GettingUp)
end

-- POWER SLIDER
Tab:CreateSlider({
    Name = "Fling Power",
    Range = {0, 2000},
    Increment = 10,
    CurrentValue = 180,
    Callback = function(value)
        power = value
    end
})

-- VERTICAL POWER
Tab:CreateSlider({
    Name = "Vertical Power",
    Range = {0, 2000},
    Increment = 10,
    CurrentValue = 100,
    Callback = function(value)
        verticalPower = value
    end
})

-- SPIN
Tab:CreateSlider({
    Name = "Spin Power",
    Range = {0, 2000},
    Increment = 10,
    CurrentValue = 90,
    Callback = function(value)
        spinPower = value
    end
})

-- DIRECTION DROPDOWN
Tab:CreateDropdown({
    Name = "Fling Direction",
    Options = {
        "Up",
        "Down",
        "Left",
        "Right",
        "Forward",
        "Backward"
    },
    CurrentOption = {"Forward"},
    MultipleOptions = false,
    Callback = function(option)
        direction = option[1]
    end
})

-- BUTTONS
Tab:CreateButton({
    Name = "Fling (Q)",
    Callback = fling
})

Tab:CreateButton({
    Name = "Recover (Z)",
    Callback = recover
})

-- KEYBINDS
UIS.InputBegan:Connect(function(input, processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.Q then
        fling()
    elseif input.KeyCode == Enum.KeyCode.Z then
        recover()
    end
end)

Rayfield:Notify({
    Title = "Parry Fling v4.0",
    Content = "Loaded! Q = Fling | Z = Recover",
    Duration = 5
})
