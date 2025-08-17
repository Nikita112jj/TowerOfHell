-- By Neked
-- Tower of Hell Hub (Rayfield Edition)

local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

local Window = Rayfield:CreateWindow({
    Name = "Tower of Hell Hub",
    LoadingTitle = "TOH Script",
    LoadingSubtitle = "By Neked",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "TOH_Hub", -- папка для сохранений
        FileName = "PlayerConfig" -- имя конфига
    }
})

-- Вкладка Player
local PlayerTab = Window:CreateTab("Player", 4483362458)

-- God Mode через killbricksDisabled
PlayerTab:CreateToggle({
    Name = "God Mode",
    CurrentValue = false,
    Flag = "GodMode",
    Callback = function(Value)
        local rs = game:GetService("ReplicatedStorage")
        local killdisabled = rs:WaitForChild("GameValues"):WaitForChild("killbricksDisabled")
        killdisabled.Value = Value
    end,
})

-- Выдать все предметы
PlayerTab:CreateButton({
    Name = "Выдать все предметы",
    Callback = function()
        local Rep = game:GetService("ReplicatedStorage")
        local Player = game.Players.LocalPlayer
        if Rep:FindFirstChild("Assets") and Rep.Assets:FindFirstChild("Gear") then
            for _, item in pairs(Rep.Assets.Gear:GetChildren()) do
                local clone = item:Clone()
                clone.Parent = Player.Backpack
            end
        end
    end,
})

-- SpeedHack (слайдер от 1 до 100)
PlayerTab:CreateSlider({
    Name = "SpeedHack",
    Range = {1, 100},
    Increment = 1,
    Suffix = "Speed",
    CurrentValue = 16,
    Flag = "SpeedHack",
    Callback = function(Value)
        local char = game.Players.LocalPlayer.Character
        if char and char:FindFirstChildOfClass("Humanoid") then
            char:FindFirstChildOfClass("Humanoid").WalkSpeed = Value
        end
    end,
})

-- JumpPower (слайдер от 1 до 100)
PlayerTab:CreateSlider({
    Name = "JumpPower",
    Range = {1, 100},
    Increment = 1,
    Suffix = "Jump",
    CurrentValue = 50,
    Flag = "JumpPower",
    Callback = function(Value)
        local char = game.Players.LocalPlayer.Character
        if char and char:FindFirstChildOfClass("Humanoid") then
            char:FindFirstChildOfClass("Humanoid").JumpPower = Value
        end
    end,
})

-- Вкладка Gears
local GearTab = Window:CreateTab("Gears", 4483362458)

local Rep = game:GetService("ReplicatedStorage")
local GearFolder = Rep:WaitForChild("Assets"):WaitForChild("Gear")

local GearNames = {}
for _, item in pairs(GearFolder:GetChildren()) do
    table.insert(GearNames, item.Name)
end

local SelectedGear = nil

GearTab:CreateDropdown({
    Name = "Выберите предмет",
    Options = GearNames,
    CurrentOption = {},
    Flag = "GearDropdown",
    Callback = function(Value)
        SelectedGear = Value[1]
    end,
})

GearTab:CreateButton({
    Name = "Confirm",
    Callback = function()
        if SelectedGear then
            local Player = game.Players.LocalPlayer
            local Item = GearFolder:FindFirstChild(SelectedGear)
            if Item then
                local clone = Item:Clone()
                clone.Parent = Player.Backpack
            end
        else
            warn("Предмет не выбран!")
        end
    end,
})
