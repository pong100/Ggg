-- ===========================================================================
-- [ PHẦN 1: KHỞI TẠO GUI HOÀN CHỈNH - 2 TAB (THỦ CÔNG INSTANCE.NEW) ]
-- ===========================================================================

local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Xóa GUI cũ nếu đã tồn tại để tránh trùng lặp khi chạy lại script
if PlayerGui:FindFirstChild("GeminiHubCustom") then
    PlayerGui.GeminiHubCustom:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GeminiHubCustom"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 320, 0, 240)
MainFrame.Position = UDim2.new(0.5, -160, 0.4, -120)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

-- [GUI BOOT FIX]
pcall(function()
    ScreenGui.Enabled = true
    ScreenGui.DisplayOrder = 999999
    ScreenGui.IgnoreGuiInset = true
    MainFrame.Visible = true
    MainFrame.ZIndex = 100
    MainFrame.Position = UDim2.new(0.5, -160, 0.35, -120)
end)


local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(60, 60, 75)
MainStroke.Thickness = 1.5
MainStroke.Parent = MainFrame

local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, 0, 0, 35)
TabBar.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
TabBar.BorderSizePixel = 0
TabBar.Parent = MainFrame

local TabBarCorner = Instance.new("UICorner")
TabBarCorner.CornerRadius = UDim.new(0, 10)
TabBarCorner.Parent = TabBar

local MainTabBtn = Instance.new("TextButton")
MainTabBtn.Size = UDim2.new(0.2, 0, 1, 0)
MainTabBtn.BackgroundTransparency = 1
MainTabBtn.Text = "MAIN"
MainTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MainTabBtn.Font = Enum.Font.GothamBold
MainTabBtn.TextSize = 12
MainTabBtn.Parent = TabBar

local SettingsTabBtn = Instance.new("TextButton")
SettingsTabBtn.Size = UDim2.new(0.2, 0, 1, 0)
SettingsTabBtn.Position = UDim2.new(0.2, 0, 0, 0)
SettingsTabBtn.BackgroundTransparency = 1
SettingsTabBtn.Text = "SETTINGS"
SettingsTabBtn.TextColor3 = Color3.fromRGB(150, 150, 160)
SettingsTabBtn.Font = Enum.Font.GothamBold
SettingsTabBtn.TextSize = 12
SettingsTabBtn.Parent = TabBar

local PvPTabBtn = Instance.new("TextButton")
PvPTabBtn.Size = UDim2.new(0.2, 0, 1, 0)
PvPTabBtn.Position = UDim2.new(0.4, 0, 0, 0)
PvPTabBtn.BackgroundTransparency = 1
PvPTabBtn.Text = "PVP"
PvPTabBtn.TextColor3 = Color3.fromRGB(150, 150, 160)
PvPTabBtn.Font = Enum.Font.GothamBold
PvPTabBtn.TextSize = 12
PvPTabBtn.Parent = TabBar

local ItemTabBtn = Instance.new("TextButton")
ItemTabBtn.Size = UDim2.new(0.2, 0, 1, 0)
ItemTabBtn.Position = UDim2.new(0.6, 0, 0, 0)
ItemTabBtn.BackgroundTransparency = 1
ItemTabBtn.Text = "ITEM"
ItemTabBtn.TextColor3 = Color3.fromRGB(150, 150, 160)
ItemTabBtn.Font = Enum.Font.GothamBold
ItemTabBtn.TextSize = 12
ItemTabBtn.Parent = TabBar

local SeaTabBtn = Instance.new("TextButton")
SeaTabBtn.Size = UDim2.new(0.2, 0, 1, 0)
SeaTabBtn.Position = UDim2.new(0.8, 0, 0, 0)
SeaTabBtn.BackgroundTransparency = 1
SeaTabBtn.Text = "SEA"
SeaTabBtn.TextColor3 = Color3.fromRGB(150, 150, 160)
SeaTabBtn.Font = Enum.Font.GothamBold
SeaTabBtn.TextSize = 12
SeaTabBtn.Parent = TabBar

local TabLine = Instance.new("Frame")
TabLine.Size = UDim2.new(1, 0, 0, 2)
TabLine.Position = UDim2.new(0, 0, 1, -2)
TabLine.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
TabLine.BorderSizePixel = 0
TabLine.Parent = TabBar

local ContentFrame = Instance.new("Frame")
ContentFrame.Size = UDim2.new(1, 0, 1, -35)
ContentFrame.Position = UDim2.new(0, 0, 0, 35)
ContentFrame.BackgroundTransparency = 1
ContentFrame.Parent = MainFrame

local MainPage = Instance.new("Frame")
MainPage.Size = UDim2.new(1, 0, 1, 0)
MainPage.BackgroundTransparency = 1
MainPage.Visible = true
MainPage.Parent = ContentFrame

local SettingsPage = Instance.new("Frame")
SettingsPage.Size = UDim2.new(1, 0, 1, 0)
SettingsPage.BackgroundTransparency = 1
SettingsPage.Visible = false
SettingsPage.Parent = ContentFrame

local PvPPage = Instance.new("Frame")
PvPPage.Size = UDim2.new(1, 0, 1, 0)
PvPPage.BackgroundTransparency = 1
PvPPage.Visible = false
PvPPage.Parent = ContentFrame

local ItemPage = Instance.new("ScrollingFrame")
ItemPage.Size = UDim2.new(1, 0, 1, 0)
ItemPage.BackgroundTransparency = 1
ItemPage.BorderSizePixel = 0
ItemPage.ScrollBarThickness = 3
ItemPage.CanvasSize = UDim2.new(0, 0, 0, 600)
ItemPage.Visible = false
ItemPage.Parent = ContentFrame

local SeaPage = Instance.new("ScrollingFrame")
SeaPage.Size = UDim2.new(1, 0, 1, 0)
SeaPage.BackgroundTransparency = 1
SeaPage.BorderSizePixel = 0
SeaPage.ScrollBarThickness = 3
SeaPage.CanvasSize = UDim2.new(0, 0, 0, 1500)
SeaPage.Visible = false
SeaPage.Parent = ContentFrame

local AimBotButton = Instance.new("TextButton")
AimBotButton.Size = UDim2.new(0, 260, 0, 45)
AimBotButton.Position = UDim2.new(0.5, -130, 0.25, -20)
AimBotButton.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
AimBotButton.Text = "AIM BOT: TẮT"
AimBotButton.TextColor3 = Color3.fromRGB(255, 255, 255)
AimBotButton.Font = Enum.Font.GothamBold
AimBotButton.TextSize = 13
AimBotButton.Parent = PvPPage

local AimBotCorner = Instance.new("UICorner")
AimBotCorner.CornerRadius = UDim.new(0, 8)
AimBotCorner.Parent = AimBotButton

local AimModule
local AimBotEnabled = false
pcall(function()
    AimModule = loadstring(game:HttpGet("https://raw.githubusercontent.com/pong100/Aim/refs/heads/main/ii"))()
end)

-- Nút Auto Farm V1 (Tab MAIN)

local WeaponOptions = {"Blox Fruit", "Melee", "Sword"}
local SelectWeaponType = "Melee"
local SelectWeapon = nil
local WeaponDropdownOpen = false

local function FindWeaponByType(weaponType)
    local function Scan(container)
        if not container then return nil end

        for _, tool in ipairs(container:GetChildren()) do
            if tool:IsA("Tool") then
                local toolTip = string.lower(tostring(tool.ToolTip or ""))
                local category = tool:GetAttribute("WeaponType")
                    or tool:GetAttribute("Type")
                    or tool:GetAttribute("Category")
                category = string.lower(tostring(category or ""))

                local wanted = string.lower(weaponType)
                if toolTip == wanted or category == wanted then
                    return tool.Name
                end

                if weaponType == "Blox Fruit" then
                    if toolTip == "blox fruit" or toolTip == "fruit"
                    or category == "blox fruit" or category == "fruit" then
                        return tool.Name
                    end
                end
            end
        end

        return nil
    end

    return Scan(Player.Character) or Scan(Player:FindFirstChild("Backpack"))
end

function EquipTool(p181)
    if not p181 then return end

    local character = Player.Character
    local backpack = Player:FindFirstChild("Backpack")
    if not character or not backpack then return end

    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not humanoid or humanoid.Health <= 0 then return end

    -- Nếu đúng vũ khí đã cầm thì không EquipTool lại vô ích.
    if character:FindFirstChild(p181) then
        return
    end

    local v182 = backpack:FindFirstChild(p181)
    if v182 and v182:IsA("Tool") then
        humanoid:EquipTool(v182)
    end
end
function EquipTool(p181)
    if not p181 then return end

    local character = Player.Character
    local backpack = Player:FindFirstChild("Backpack")
    if not character or not backpack then return end

    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not humanoid or humanoid.Health <= 0 then return end

    -- Nếu đúng vũ khí đã cầm thì không EquipTool lại vô ích.
    if character:FindFirstChild(p181) then
        return
    end

    local v182 = backpack:FindFirstChild(p181)
    if v182 and v182:IsA("Tool") then
        humanoid:EquipTool(v182)
    end
end

local function GetWeaponInventory(WeaponName)
    local Success, Inventory = pcall(function()
        return ReplicatedStorage.Remotes.CommF_:InvokeServer(
            "getInventoryWeapons"
        )
    end)

    if not Success or type(Inventory) ~= "table" then
        return false
    end

    for _, WeaponData in pairs(Inventory) do
        if WeaponData
        and WeaponData.Name == WeaponName then
            return true
        end
    end

    return false
end

local WeaponDropdown = Instance.new("TextButton")
WeaponDropdown.Size = UDim2.new(0, 260, 0, 38)
WeaponDropdown.Position = UDim2.new(0.5, -130, 0, 5)
WeaponDropdown.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
WeaponDropdown.Text = "VŨ KHÍ: MELEE ▼"
WeaponDropdown.TextColor3 = Color3.fromRGB(255, 255, 255)
WeaponDropdown.Font = Enum.Font.GothamBold
WeaponDropdown.TextSize = 12
WeaponDropdown.ZIndex = 5
WeaponDropdown.Parent = MainPage

local WeaponDropdownCorner = Instance.new("UICorner")
WeaponDropdownCorner.CornerRadius = UDim.new(0, 8)
WeaponDropdownCorner.Parent = WeaponDropdown

local WeaponList = Instance.new("Frame")
WeaponList.Size = UDim2.new(0, 260, 0, 114)
WeaponList.Position = UDim2.new(0.5, -130, 0, 45)
WeaponList.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
WeaponList.Visible = false
WeaponList.ZIndex = 10
WeaponList.Parent = MainPage

local WeaponListCorner = Instance.new("UICorner")
WeaponListCorner.CornerRadius = UDim.new(0, 8)
WeaponListCorner.Parent = WeaponList

for index, weaponType in ipairs(WeaponOptions) do
    local option = Instance.new("TextButton")
    option.Size = UDim2.new(1, 0, 0, 38)
    option.Position = UDim2.new(0, 0, 0, (index - 1) * 38)
    option.BackgroundTransparency = 1
    option.Text = weaponType
    option.TextColor3 = Color3.fromRGB(235, 235, 235)
    option.Font = Enum.Font.Gotham
    option.TextSize = 12
    option.ZIndex = 11
    option.Parent = WeaponList

    option.MouseButton1Click:Connect(function()
        SelectWeaponType = weaponType
        SelectWeapon = FindWeaponByType(SelectWeaponType)
        WeaponDropdown.Text = "VŨ KHÍ: " .. string.upper(SelectWeaponType) .. " ▼"
        WeaponDropdownOpen = false
        WeaponList.Visible = false

        if _G.AutoFarmV1 and SelectWeapon then
            EquipTool(SelectWeapon)
        end
    end)
end

WeaponDropdown.MouseButton1Click:Connect(function()
    WeaponDropdownOpen = not WeaponDropdownOpen
    WeaponList.Visible = WeaponDropdownOpen
end)

SelectWeapon = FindWeaponByType(SelectWeaponType)

local FarmV1Button = Instance.new("TextButton")
FarmV1Button.Size = UDim2.new(0, 260, 0, 50)
FarmV1Button.Position = UDim2.new(0.5, -130, 0.35, -25)
FarmV1Button.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
FarmV1Button.Text = "AUTO FARM V1: TẮT"
FarmV1Button.TextColor3 = Color3.fromRGB(255, 255, 255)
FarmV1Button.Font = Enum.Font.GothamBold
FarmV1Button.TextSize = 13
FarmV1Button.Parent = MainPage

local FarmV1Corner = Instance.new("UICorner")
FarmV1Corner.CornerRadius = UDim.new(0, 8)
FarmV1Corner.Parent = FarmV1Button

-- Nút Fast Attack (Tab SETTINGS)
local FastAttackButton = Instance.new("TextButton")
FastAttackButton.Size = UDim2.new(0, 260, 0, 45)
FastAttackButton.Position = UDim2.new(0.5, -130, 0.25, -20)
FastAttackButton.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
FastAttackButton.Text = "FAST ATTACK: BẬT"
FastAttackButton.TextColor3 = Color3.fromRGB(255, 255, 255)
FastAttackButton.Font = Enum.Font.GothamBold
FastAttackButton.TextSize = 13
FastAttackButton.Parent = SettingsPage

local FastAttackCorner = Instance.new("UICorner")
FastAttackCorner.CornerRadius = UDim.new(0, 8)
FastAttackCorner.Parent = FastAttackButton

-- Biến toàn cục & Nút Gom Quái (Tab SETTINGS)
_G.BringMob = true

local BringMobButton = Instance.new("TextButton")
BringMobButton.Name = "BringMobButton"
BringMobButton.Size = UDim2.new(0, 260, 0, 45)
BringMobButton.Position = UDim2.new(0.5, -130, 0.55, -10) 
BringMobButton.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
BringMobButton.Text = "GOM QUÁI: BẬT"
BringMobButton.TextColor3 = Color3.fromRGB(255, 255, 255)
BringMobButton.Font = Enum.Font.GothamBold
BringMobButton.TextSize = 13
BringMobButton.Parent = SettingsPage

local BringMobCorner = Instance.new("UICorner")
BringMobCorner.CornerRadius = UDim.new(0, 8)
BringMobCorner.Parent = BringMobButton

local AutoHakiEnabled = true

function AutoHaki()
    local character = Player.Character
    if character and not character:FindFirstChild("HasBuso") then
        ReplicatedStorage.Remotes.CommF_:InvokeServer("Buso")
    end
end

local AutoHakiButton = Instance.new("TextButton")
AutoHakiButton.Size = UDim2.new(0, 260, 0, 45)
AutoHakiButton.Position = UDim2.new(0.5, -130, 0.78, -10)
AutoHakiButton.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
AutoHakiButton.Text = "AUTO HAKI: BẬT"
AutoHakiButton.TextColor3 = Color3.fromRGB(255,255,255)
AutoHakiButton.Font = Enum.Font.GothamBold
AutoHakiButton.TextSize = 13
AutoHakiButton.Parent = SettingsPage
Instance.new("UICorner", AutoHakiButton).CornerRadius = UDim.new(0,8)

AutoHakiButton.MouseButton1Click:Connect(function()
    AutoHakiEnabled = not AutoHakiEnabled
    AutoHakiButton.BackgroundColor3 = AutoHakiEnabled and Color3.fromRGB(50,180,50) or Color3.fromRGB(180,50,50)
    AutoHakiButton.Text = AutoHakiEnabled and "AUTO HAKI: BẬT" or "AUTO HAKI: TẮT"
end)

task.spawn(function()
    while task.wait(0.5) do
        if AutoHakiEnabled then pcall(AutoHaki) end
    end
end)
-- Đi Trên Nước (Tab SETTINGS)
_G.WalkonWater = true

local WalkonWaterButton = Instance.new("TextButton")
WalkonWaterButton.Size = UDim2.new(0, 260, 0, 45)
WalkonWaterButton.Position = UDim2.new(0.5, -130, 0.90, -10)
WalkonWaterButton.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
WalkonWaterButton.Text = "ĐI TRÊN NƯỚC: BẬT"
WalkonWaterButton.TextColor3 = Color3.fromRGB(255, 255, 255)
WalkonWaterButton.Font = Enum.Font.GothamBold
WalkonWaterButton.TextSize = 13
WalkonWaterButton.Parent = SettingsPage

local WalkonWaterCorner = Instance.new("UICorner")
WalkonWaterCorner.CornerRadius = UDim.new(0, 8)
WalkonWaterCorner.Parent = WalkonWaterButton

WalkonWaterButton.MouseButton1Click:Connect(function()
    _G.WalkonWater = not _G.WalkonWater

    WalkonWaterButton.BackgroundColor3 = _G.WalkonWater
        and Color3.fromRGB(50, 180, 50)
        or Color3.fromRGB(180, 50, 50)

    WalkonWaterButton.Text = _G.WalkonWater
        and "ĐI TRÊN NƯỚC: BẬT"
        or "ĐI TRÊN NƯỚC: TẮT"
end)

task.spawn(function()
    while task.wait() do
        pcall(function()
            if _G.WalkonWater then
                game:GetService("Workspace").Map["WaterBase-Plane"].Size =
                    Vector3.new(1000, 112, 1000)
            else
                game:GetService("Workspace").Map["WaterBase-Plane"].Size =
                    Vector3.new(1000, 80, 1000)
            end
        end)
    end
end)

local InfoLabel = Instance.new("TextLabel")
InfoLabel.Size = UDim2.new(1, 0, 0, 25)
InfoLabel.Position = UDim2.new(0, 0, 1, -25)
InfoLabel.BackgroundTransparency = 1
InfoLabel.Text = "Đang sẵn sàng cấu trúc Farm V1..."
InfoLabel.TextColor3 = Color3.fromRGB(120, 120, 130)
InfoLabel.Font = Enum.Font.SourceSansItalic
InfoLabel.TextSize = 12
InfoLabel.Parent = MainFrame

-- Chuyển đổi qua lại giữa các Tab
local function OpenTab(page, activeButton)
    MainPage.Visible = page == MainPage
    SettingsPage.Visible = page == SettingsPage
    PvPPage.Visible = page == PvPPage
    ItemPage.Visible = page == ItemPage
    SeaPage.Visible = page == SeaPage

    MainTabBtn.TextColor3 = activeButton == MainTabBtn and Color3.fromRGB(255,255,255) or Color3.fromRGB(150,150,160)
    SettingsTabBtn.TextColor3 = activeButton == SettingsTabBtn and Color3.fromRGB(255,255,255) or Color3.fromRGB(150,150,160)
    PvPTabBtn.TextColor3 = activeButton == PvPTabBtn and Color3.fromRGB(255,255,255) or Color3.fromRGB(150,150,160)
    ItemTabBtn.TextColor3 = activeButton == ItemTabBtn and Color3.fromRGB(255,255,255) or Color3.fromRGB(150,150,160)
    SeaTabBtn.TextColor3 = activeButton == SeaTabBtn and Color3.fromRGB(255,255,255) or Color3.fromRGB(150,150,160)
end

MainTabBtn.MouseButton1Click:Connect(function()
    OpenTab(MainPage, MainTabBtn)
end)

SettingsTabBtn.MouseButton1Click:Connect(function()
    OpenTab(SettingsPage, SettingsTabBtn)
end)

PvPTabBtn.MouseButton1Click:Connect(function()
    OpenTab(PvPPage, PvPTabBtn)
end)

ItemTabBtn.MouseButton1Click:Connect(function()
    OpenTab(ItemPage, ItemTabBtn)
end)

SeaTabBtn.MouseButton1Click:Connect(function()
    OpenTab(SeaPage, SeaTabBtn)
end)

OpenTab(MainPage, MainTabBtn)

-- ===========================================================================
-- [ TAB SEA - SECTION KÍTUNE ]
-- ===========================================================================

local SeaControlY = 10

local function CreateSeaSection(title)
    local Section = Instance.new("TextLabel")
    Section.Size = UDim2.new(1, -20, 0, 30)
    Section.Position = UDim2.new(0, 10, 0, SeaControlY)
    Section.BackgroundTransparency = 1
    Section.Text = title
    Section.TextColor3 = Color3.fromRGB(255, 255, 255)
    Section.Font = Enum.Font.GothamBold
    Section.TextSize = 14
    Section.TextXAlignment = Enum.TextXAlignment.Left
    Section.Parent = SeaPage

    SeaControlY = SeaControlY + 35
end

local function CreateSeaParagraph(title, desc)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, -20, 0, 55)
    Frame.Position = UDim2.new(0, 10, 0, SeaControlY)
    Frame.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    Frame.BorderSizePixel = 0
    Frame.Parent = SeaPage

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = Frame

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, -16, 0, 25)
    Title.Position = UDim2.new(0, 8, 0, 3)
    Title.BackgroundTransparency = 1
    Title.Text = title
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 12
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Parent = Frame

    local Desc = Instance.new("TextLabel")
    Desc.Size = UDim2.new(1, -16, 0, 20)
    Desc.Position = UDim2.new(0, 8, 0, 29)
    Desc.BackgroundTransparency = 1
    Desc.Text = desc
    Desc.TextColor3 = Color3.fromRGB(170, 170, 180)
    Desc.Font = Enum.Font.Gotham
    Desc.TextSize = 11
    Desc.TextXAlignment = Enum.TextXAlignment.Left
    Desc.Parent = Frame

    SeaControlY = SeaControlY + 61

    return Desc
end

local function CreateSeaButton(title, description, callback)
    if type(description) == "function" then
        callback = description
        description = nil
    end

    local ButtonHeight = description and 55 or 42

    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -20, 0, ButtonHeight)
    Button.Position = UDim2.new(0, 10, 0, SeaControlY)
    Button.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.Font = Enum.Font.GothamBold
    Button.TextSize = 12
    Button.TextWrapped = true
    Button.Parent = SeaPage

    if description then
        Button.Text = title .. "\n" .. description
    else
        Button.Text = title
    end

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = Button

    Button.MouseButton1Click:Connect(function()
        if callback then
            pcall(callback)
        end
    end)

    SeaControlY = SeaControlY + ButtonHeight + 6

    return Button
end

local function CreateSeaToggle(title, globalName)
    local Enabled = _G[globalName] == true

    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -20, 0, 42)
    Button.Position = UDim2.new(0, 10, 0, SeaControlY)
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.Font = Enum.Font.GothamBold
    Button.TextSize = 12
    Button.Parent = SeaPage

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = Button

    local function UpdateToggle()
        if Enabled then
            Button.Text = title .. " : BẬT"
            Button.BackgroundColor3 = Color3.fromRGB(50, 150, 90)
        else
            Button.Text = title .. " : TẮT"
            Button.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
        end
    end

    Button.MouseButton1Click:Connect(function()
        Enabled = not Enabled
        _G[globalName] = Enabled
        UpdateToggle()
    end)

    UpdateToggle()

    SeaControlY = SeaControlY + 48

    return Button
end

CreateSeaSection("Kítune")

local KitsuneStatus = CreateSeaParagraph(
    "Trạng Thái Đảo Cáo",
    "Đảo Cáo : ❌️"
)

spawn(function()
    while wait() do
        pcall(function()
            if game.Workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island") then
                KitsuneStatus.Text = "Đảo Cáo : ✅️"
            else
                KitsuneStatus.Text = "Đảo Cáo : ❌️"
            end
        end)
    end
end)

CreateSeaToggle(
    "Bay Vô Đảo Cáo",
    "TweenToKitsune"
)

spawn(function()
    local KitsuneIsland = nil

    while not KitsuneIsland do
        KitsuneIsland = game:GetService("Workspace")
            .Map
            :FindFirstChild("KitsuneIsland")

        wait(1)
    end

    while wait() do
        if _G.TweenToKitsune then
            pcall(function()
                local ShrineActive = KitsuneIsland:FindFirstChild(
                    "ShrineActive"
                )

                if ShrineActive then
                    for _, Object in pairs(
                        ShrineActive:GetDescendants()
                    ) do
                        if Object:IsA("BasePart")
                        and Object.Name:find("NeonShrinePart") then
                            Tween2(Object.CFrame)
                        end
                    end
                end
            end)
        end
    end
end)

CreateSeaToggle(
    "Nhặt Linh Hồn",
    "CollectAzure"
)

spawn(function()
    while wait() do
        if _G.CollectAzure then
            pcall(function()
                if game:GetService("Workspace")
                    :FindFirstChild("AttachedAzureEmber") then

                    Tween2(
                        game:GetService("Workspace")
                            :WaitForChild("EmberTemplate")
                            :FindFirstChild("Part")
                            .CFrame
                    )
                end
            end)
        end
    end
end)

CreateSeaButton(
    "Đổi Linh Hồn",
    function()
        game:GetService("ReplicatedStorage")
            :WaitForChild("Modules")
            :WaitForChild("Net")
            :WaitForChild("RF/KitsuneStatuePray")
            :InvokeServer()
    end
)

-- ===========================================================================
-- [ TAB SEA - SECTION SEA ]
-- ===========================================================================

CreateSeaSection("Sea")

CreateSeaButton(
    "Bay Đến Khu Vực Săn",
    function()
        Tween2(
            CFrame.new(
                -16917.154296875,
                7.757596015930176,
                511.8203125
            )
        )
    end
)

local SeaPlayers = game:GetService("Players")
local SeaRunService = game:GetService("RunService")
local SeaVirtualInputManager = game:GetService("VirtualInputManager")
local SeaWorkspace = game:GetService("Workspace")

local SeaLocalPlayer = SeaPlayers.LocalPlayer
local SeaCharacter = SeaLocalPlayer.Character
    or SeaLocalPlayer.CharacterAdded:Wait()

local SeaBoatSpeed = 350
local SeaDistanceCheck = 3000

local SeaOriginPosition = Vector3.new(
    -16665.191,
    104.596,
    1579.694
)

local SeaRotateAngles = {
    80,
    -50,
    -80,
    50
}

local SeaRotateIndex = 1

SeaLocalPlayer.CharacterAdded:Connect(function(Character)
    SeaCharacter = Character
end)

local function GetCurrentSeaBoat()
    for _, Boat in pairs(
        SeaWorkspace.Boats:GetChildren()
    ) do
        local VehicleSeat = Boat:FindFirstChild(
            "VehicleSeat"
        )

        if VehicleSeat then
            local Humanoid = SeaCharacter
                and SeaCharacter:FindFirstChild("Humanoid")

            if Humanoid
            and VehicleSeat.Occupant == Humanoid then
                return Boat
            end
        end
    end

    return nil
end

SeaRunService.RenderStepped:Connect(function()
    if SeaCharacter
    and SeaCharacter.PrimaryPart then

        local Distance = (
            SeaCharacter.PrimaryPart.Position
            - SeaOriginPosition
        ).Magnitude

        if SeaDistanceCheck
        <= math.floor(Distance / 10) then

            local Boat = GetCurrentSeaBoat()

            if Boat
            and Boat.PrimaryPart then

                local Angle = SeaRotateAngles[
                    SeaRotateIndex
                ]

                Boat:SetPrimaryPartCFrame(
                    Boat.PrimaryPart.CFrame
                    * CFrame.Angles(
                        0,
                        math.rad(Angle),
                        0
                    )
                )

                SeaRotateIndex = SeaRotateIndex + 1

                if SeaRotateIndex > #SeaRotateAngles then
                    SeaRotateIndex = 1
                end

                SeaDistanceCheck = SeaDistanceCheck + 1000
            end
        end
    end
end)

local SeaBoatSeats = {}

local SeaFindingSeat = false
local SeaFoundIsland = false

local SeaIslandDestroyList = {
    ["Prehistoric"] = {
        "ShipwreckIsland",
        "SandIsland",
        "TreeIsland",
        "TinyIsland",
        "MysticIsland",
        "KitsuneIsland",
        "FrozenDimension"
    },

    ["Mirage"] = {
        "ShipwreckIsland",
        "SandIsland",
        "TreeIsland",
        "TinyIsland",
        "PrehistoricIsland",
        "KitsuneIsland",
        "FrozenDimension"
    },

    ["Frozen"] = {
        "ShipwreckIsland",
        "SandIsland",
        "TreeIsland",
        "TinyIsland",
        "MysticIsland",
        "KitsuneIsland",
        "PrehistoricIsland"
    }
}

local function CreateSeaIslandFinder(
    Title,
    GlobalName,
    DestroyList,
    TargetIsland,
    FoundText
)

    CreateSeaToggle(
        Title,
        GlobalName
    )

    SeaRunService.RenderStepped:Connect(function()
        if _G[GlobalName] then

            local Humanoid = SeaCharacter
                and SeaCharacter:FindFirstChild(
                    "Humanoid"
                )

            if not Humanoid then
                return
            end

            local function TweenToFreeBoat()
                if SeaFindingSeat then
                    return
                end

                SeaFindingSeat = true

                for _, VehicleSeat in pairs(
                    SeaBoatSeats
                ) do
                    if VehicleSeat
                    and VehicleSeat.Parent
                    and VehicleSeat.Name == "VehicleSeat"
                    and not VehicleSeat.Occupant then

                        Tween2(
                            VehicleSeat.CFrame
                        )

                        break
                    end
                end

                SeaFindingSeat = false
            end

            local FoundBoat = false
            local CurrentVehicleSeat = nil

            for _, Boat in pairs(
                SeaWorkspace.Boats:GetChildren()
            ) do
                local VehicleSeat = Boat:FindFirstChild(
                    "VehicleSeat"
                )

                if VehicleSeat then
                    if VehicleSeat.Occupant == Humanoid then

                        SeaBoatSeats[Boat.Name] = VehicleSeat

                        CurrentVehicleSeat = VehicleSeat
                        FoundBoat = true

                    elseif VehicleSeat.Occupant == nil then

                        SeaBoatSeats[Boat.Name] = VehicleSeat

                        TweenToFreeBoat()
                    end
                end
            end

            if FoundBoat
            and CurrentVehicleSeat then

                CurrentVehicleSeat.MaxSpeed = SeaBoatSpeed

                CurrentVehicleSeat.CFrame =
                    CFrame.new(
                        CurrentVehicleSeat.Position
                    )
                    * CurrentVehicleSeat.CFrame.Rotation

                SeaVirtualInputManager:SendKeyEvent(
                    true,
                    "W",
                    false,
                    game
                )

                for _, Object in pairs(
                    SeaWorkspace.Boats:GetDescendants()
                ) do
                    if Object:IsA("BasePart") then
                        Object.CanCollide = false
                    end
                end

                for _, Object in pairs(
                    SeaCharacter:GetDescendants()
                ) do
                    if Object:IsA("BasePart") then
                        Object.CanCollide = false
                    end
                end

                for _, IslandName in ipairs(
                    DestroyList
                ) do
                    local Island = SeaWorkspace.Map
                        :FindFirstChild(IslandName)

                    if Island
                    and Island:IsA("Model") then
                        Island:Destroy()
                    end
                end

                if SeaWorkspace.Map
                    :FindFirstChild(TargetIsland) then

                    SeaVirtualInputManager:SendKeyEvent(
                        false,
                        "W",
                        false,
                        game
                    )

                    _G[GlobalName] = false

                    if not SeaFoundIsland then
                        pcall(function()
                            game:GetService("StarterGui")
                                :SetCore(
                                    "SendNotification",
                                    {
                                        Title = "Strix",
                                        Text = FoundText,
                                        Duration = 10
                                    }
                                )
                        end)

                        SeaFoundIsland = true
                    end
                end
            end

        else
            SeaFoundIsland = false
        end
    end)
end

CreateSeaIslandFinder(
    "Tìm Đảo Dung Nham",
    "AutoFindPrehistoric",
    SeaIslandDestroyList.Prehistoric,
    "PrehistoricIsland",
    "Đảo Dung Nham Tìm Thấy"
)

CreateSeaIslandFinder(
    "Tìm Đảo Bí Ẩn",
    "AutoFindMirage",
    SeaIslandDestroyList.Mirage,
    "MysticIsland",
    "Đảo Bí Ẩn Tìm Thấy"
)

CreateSeaIslandFinder(
    "Tìm Đảo Leviathan",
    "AutoFindFrozen",
    SeaIslandDestroyList.Frozen,
    "FrozenDimension",
    "Đảo Leviathan Tìm Thấy"
)

-- ===========================================================================
-- [ LÁI THUYỀN VỀ ĐẢO TIKI ]
-- ===========================================================================

CreateSeaToggle(
    "Lái Thuyền Về Đảo Tiki",
    "AutoComeTiki"
)

SeaRunService.RenderStepped:Connect(function()
    if not _G.AutoComeTiki then
        return
    end

    local Character = SeaPlayers.LocalPlayer.Character

    if not Character
    or not Character:FindFirstChild("Humanoid") then
        return
    end

    local Humanoid = Character.Humanoid
    local CurrentVehicleSeat = nil

    for _, Boat in pairs(
        SeaWorkspace.Boats:GetChildren()
    ) do
        local VehicleSeat = Boat:FindFirstChild(
            "VehicleSeat"
        )

        if VehicleSeat
        and VehicleSeat.Occupant == Humanoid then
            CurrentVehicleSeat = VehicleSeat
            break
        end
    end

    if CurrentVehicleSeat then
        CurrentVehicleSeat.MaxSpeed = SeaBoatSpeed

        local TargetCFrame = CFrame.new(
            -16217.7568359375,
            9.126761436462402,
            446.06536865234375
        )

        local CurrentPosition = CurrentVehicleSeat.Position
        local TargetPosition = TargetCFrame.Position

        local Difference = TargetPosition - CurrentPosition

        if Difference.Magnitude < 120 then
            _G.AutoComeTiki = false

            SeaVirtualInputManager:SendKeyEvent(
                false,
                "W",
                false,
                game
            )

            return
        end

        local Movement = Difference.Unit
            * CurrentVehicleSeat.MaxSpeed
            * SeaRunService.RenderStepped:Wait()

        CurrentVehicleSeat.CFrame =
            CurrentVehicleSeat.CFrame + Movement

        CurrentVehicleSeat.CFrame = CFrame.new(
            CurrentVehicleSeat.Position,
            TargetPosition
        )
    end
end)

-- ===========================================================================
-- [ LÁI THUYỀN VỀ ĐẢO HYDRA ]
-- ===========================================================================

CreateSeaToggle(
    "Lái Thuyền Về Đảo Hydra",
    "AutoComeHydra"
)

SeaRunService.RenderStepped:Connect(function()
    if not _G.AutoComeHydra then
        return
    end

    local Character = SeaPlayers.LocalPlayer.Character

    if not Character
    or not Character:FindFirstChild("Humanoid") then
        return
    end

    local Humanoid = Character.Humanoid
    local CurrentVehicleSeat = nil

    for _, Boat in pairs(
        SeaWorkspace.Boats:GetChildren()
    ) do
        local VehicleSeat = Boat:FindFirstChild(
            "VehicleSeat"
        )

        if VehicleSeat
        and VehicleSeat.Occupant == Humanoid then
            CurrentVehicleSeat = VehicleSeat
            break
        end
    end

    if CurrentVehicleSeat then
        CurrentVehicleSeat.MaxSpeed = SeaBoatSpeed

        local TargetCFrame = CFrame.new(
            5193.9375,
            -0.04690289497375488,
            1631.578369140625
        )

        local CurrentPosition = CurrentVehicleSeat.Position
        local TargetPosition = TargetCFrame.Position

        local Difference = TargetPosition - CurrentPosition

        if Difference.Magnitude < 120 then
            _G.AutoComeHydra = false

            SeaVirtualInputManager:SendKeyEvent(
                false,
                "W",
                false,
                game
            )

            return
        end

        local Movement = Difference.Unit
            * CurrentVehicleSeat.MaxSpeed
            * SeaRunService.RenderStepped:Wait()

        CurrentVehicleSeat.CFrame =
            CurrentVehicleSeat.CFrame + Movement

        CurrentVehicleSeat.CFrame = CFrame.new(
            CurrentVehicleSeat.Position,
            TargetPosition
        )
    end
end)

-- ===========================================================================
-- [ DROPDOWN CHỌN THUYỀN ]
-- ===========================================================================

local SeaSelectedBoat = "Beast Hunter"

local SeaBoatValues = {
    "Beast Hunter",
    "Sleigh",
    "Miracle",
    "The Sentinel",
    "Guardian",
    "Lantern",
    "Dinghy",
    "PirateSloop",
    "PirateBrigade",
    "PirateGrandBrigade",
    "MarineGrandBrigade",
    "MarineBrigade",
    "MarineSloop"
}

local function CreateSeaDropdown(
    Title,
    Values,
    DefaultValue,
    Callback
)
    local SelectedValue = DefaultValue
    local DropdownOpen = false

    local DropdownButton = Instance.new("TextButton")
    DropdownButton.Size = UDim2.new(1, -20, 0, 42)
    DropdownButton.Position = UDim2.new(
        0,
        10,
        0,
        SeaControlY
    )
    DropdownButton.BackgroundColor3 = Color3.fromRGB(
        45,
        45,
        55
    )
    DropdownButton.TextColor3 = Color3.fromRGB(
        255,
        255,
        255
    )
    DropdownButton.Font = Enum.Font.GothamBold
    DropdownButton.TextSize = 11
    DropdownButton.ZIndex = 20
    DropdownButton.Parent = SeaPage

    local DropdownCorner = Instance.new("UICorner")
    DropdownCorner.CornerRadius = UDim.new(0, 8)
    DropdownCorner.Parent = DropdownButton

    local DropdownList = Instance.new("ScrollingFrame")
    DropdownList.Size = UDim2.new(
        1,
        -20,
        0,
        180
    )
    DropdownList.Position = UDim2.new(
        0,
        10,
        0,
        SeaControlY + 44
    )
    DropdownList.BackgroundColor3 = Color3.fromRGB(
        30,
        30,
        40
    )
    DropdownList.BorderSizePixel = 0
    DropdownList.ScrollBarThickness = 3
    DropdownList.CanvasSize = UDim2.new(
        0,
        0,
        0,
        #Values * 34
    )
    DropdownList.Visible = false
    DropdownList.ZIndex = 30
    DropdownList.Parent = SeaPage

    local DropdownListCorner = Instance.new("UICorner")
    DropdownListCorner.CornerRadius = UDim.new(0, 8)
    DropdownListCorner.Parent = DropdownList

    local function UpdateDropdown()
        DropdownButton.Text =
            Title
            .. ": "
            .. tostring(SelectedValue)
            .. " ▼"
    end

    for Index, Value in ipairs(Values) do
        local OptionButton = Instance.new("TextButton")

        OptionButton.Size = UDim2.new(
            1,
            0,
            0,
            34
        )

        OptionButton.Position = UDim2.new(
            0,
            0,
            0,
            (Index - 1) * 34
        )

        OptionButton.BackgroundTransparency = 1
        OptionButton.Text = Value

        OptionButton.TextColor3 = Color3.fromRGB(
            235,
            235,
            235
        )

        OptionButton.Font = Enum.Font.Gotham
        OptionButton.TextSize = 11
        OptionButton.ZIndex = 31
        OptionButton.Parent = DropdownList

        OptionButton.MouseButton1Click:Connect(function()
            SelectedValue = Value
            DropdownOpen = false
            DropdownList.Visible = false

            UpdateDropdown()

            Callback(Value)
        end)
    end

    DropdownButton.MouseButton1Click:Connect(function()
        DropdownOpen = not DropdownOpen
        DropdownList.Visible = DropdownOpen
    end)

    UpdateDropdown()

    Callback(SelectedValue)

    SeaControlY = SeaControlY + 48

    return DropdownButton
end

CreateSeaDropdown(
    "Chọn Thuyền",
    SeaBoatValues,
    SeaSelectedBoat,
    function(Value)
        SeaSelectedBoat = Value
    end
)

-- ===========================================================================
-- [ MUA THUYỀN ]
-- ===========================================================================

local function SeaBuyBoat(BoatName)
    game:GetService("ReplicatedStorage")
        .Remotes
        .CommF_
        :InvokeServer(
            "BuyBoat",
            BoatName
        )

    task.delay(2, function()
        for _, Boat in pairs(
            SeaWorkspace.Boats:GetChildren()
        ) do
            if Boat:IsA("Model")
            and Boat.Name == BoatName then

                local VehicleSeat = Boat:FindFirstChild(
                    "VehicleSeat"
                )

                if VehicleSeat
                and not VehicleSeat.Occupant then

                    SeaBoatSeats[BoatName] = VehicleSeat
                end
            end
        end
    end)
end

-- ===========================================================================
-- [ BAY ĐẾN THUYỀN ]
-- ===========================================================================

local function SeaTweenToBoat()
    for _, VehicleSeat in pairs(
        SeaBoatSeats
    ) do
        if VehicleSeat
        and VehicleSeat.Parent
        and VehicleSeat.Name == "VehicleSeat"
        and not VehicleSeat.Occupant then

            Tween2(
                VehicleSeat.CFrame
            )
        end
    end
end

SeaRunService.RenderStepped:Connect(function()
    for BoatName, VehicleSeat in pairs(
        SeaBoatSeats
    ) do
        if VehicleSeat
        and VehicleSeat.Parent
        and VehicleSeat.Name == "VehicleSeat"
        and not VehicleSeat.Occupant then

            SeaBoatSeats[BoatName] = VehicleSeat
        end
    end
end)

CreateSeaButton(
    "Mua Thuyền",
    function()
        SeaBuyBoat(
            SeaSelectedBoat
        )
    end
)

CreateSeaButton(
    "Bay Đến Thuyền",
    function()
        SeaTweenToBoat()
    end
)

-- ===========================================================================
-- [ BAY ĐẾN KHU VỰC DRAGON DOJO ]
-- ===========================================================================

CreateSeaButton(
    "Bay Đến Khu Vực Dragon Dojo",
    function()
        game:GetService("ReplicatedStorage")
            .Remotes
            .CommF_
            :InvokeServer(
                "requestEntrance",
                Vector3.new(
                    5661.5322265625,
                    1013.0907592773438,
                    -334.9649963378906
                )
            )

        Tween2(
            CFrame.new(
                5814.42724609375,
                1208.3267822265625,
                884.5785522460938
            )
        )
    end
)

-- ===========================================================================
-- [ CHẾ TẠO VOLCANIC MAGNET ]
-- ===========================================================================

CreateSeaButton(
    "Chế Tạo Volcanic Magnet",
    "Cần 15 Lửa Đỏ + 10 Sắt",
    function()
        game:GetService("ReplicatedStorage")
            .Remotes
            .CommF_
            :InvokeServer(
                unpack({
                    "CraftItem",
                    "Craft",
                    "Volcanic Magnet"
                })
            )
    end
)

-- ===========================================================================
-- [ CHẾ TẠO DINO HOOD ]
-- ===========================================================================

CreateSeaButton(
    "Chế Tạo Dino Hood",
    "Cần 25 Xương Khủng Long + 10 Sừng Tê Giác",
    function()
        game:GetService("ReplicatedStorage")
            .Remotes
            .CommF_
            :InvokeServer(
                unpack({
                    "CraftItem",
                    "Craft",
                    "DinoHood"
                })
            )
    end
)

-- ===========================================================================
-- [ CHẾ TẠO T-REX SKULL ]
-- ===========================================================================

CreateSeaButton(
    "Chế Tạo T-Rex Skull",
    "Cần 8 Xương Khủng Long + 5 Vảy Rồng",
    function()
        game:GetService("ReplicatedStorage")
            .Remotes
            .CommF_
            :InvokeServer(
                unpack({
                    "CraftItem",
                    "Craft",
                    "TRexSkull"
                })
            )
    end
)

SeaPage.CanvasSize = UDim2.new(
    0,
    0,
    0,
    SeaControlY + 20
)

-- ===========================================================================
-- [ PHẦN 2: HỆ THỐNG DI CHUYỂN & CHỐNG KẸT ]
-- ===========================================================================

-- Di chuyển mượt mà tới tọa độ chỉ định (Tween2)
function Tween2(p170)
    local v171 = (
        p170.Position -
        game.Players.LocalPlayer.Character.HumanoidRootPart.Position
    ).Magnitude

    local v172 = 350

    local v173 = TweenInfo.new(
        v171 / v172,
        Enum.EasingStyle.Linear
    )

    local v174 = game:GetService("TweenService"):Create(
        game.Players.LocalPlayer.Character.HumanoidRootPart,
        v173,
        {
            ["CFrame"] = p170
        }
    )

    _G.Clip2 = true
    v174:Play()

    if _G.StopTween2 then
        v174:Cancel()
    end

    wait(v171 / v172)
    _G.Clip2 = false
end

-- BodyClip giữ nhân vật không bị rơi
spawn(function()
    while wait() do
        pcall(function()
            local v181 = game:GetService("Players").LocalPlayer
            local v182 = v181.Character

            if v182 and v182:FindFirstChild("HumanoidRootPart") then
                local v182Root = v182.HumanoidRootPart
                local v183 = v182Root:FindFirstChild("BodyClip")

                if _G.Clip2 then
                    if not v183 then
                        v183 = Instance.new("BodyVelocity")
                        v183.Name = "BodyClip"
                        v183.Parent = v182Root
                        v183.MaxForce = Vector3.new(100000, 100000, 100000)
                        v183.Velocity = Vector3.new(0, 0, 0)
                    end
                elseif v183 then
                    v183:Destroy()
                end
            end
        end)
    end
end)

-- Dịch chuyển tức thời / Khóa vị trí (BKP)
function BKP(p184)
    local v185 = game:GetService("Players").LocalPlayer
    local v186 = v185.Character

    if v186 and v186:FindFirstChild("HumanoidRootPart") then
        v186.HumanoidRootPart.CFrame = p184
    end
end
-- ===========================================================================
-- [ PHẦN 3: ĐỊNH NGHĨA BIẾN & LOGIC HÀM CHECKLEVEL() CHUẨN HOÀN CHỈNH ]
-- ===========================================================================

-- Hệ thống Quản lý Yêu cầu Gom Quái (BringMobRequest)
local BringMobRequest = {}

local function RequestBringMob(requestName, enabled, monsterName, farmPosition)
    if enabled then
        local targetCFrame = farmPosition
        if typeof(farmPosition) == "Vector3" then
            targetCFrame = CFrame.new(farmPosition)
        end
        
        BringMobRequest[requestName] = {
            Enabled = true,
            MonsterName = monsterName,
            FarmPosition = targetCFrame
        }
    else
        BringMobRequest[requestName] = nil
    end
end

_G.AutoFarmV1 = false

local Sea1 = false
local Sea2 = false
local Sea3 = false

if game.PlaceId == 2753915549 or game.PlaceId == 85211729168715 then
    Sea1 = true
elseif game.PlaceId == 4442272183 or game.PlaceId == 79091703265657 then
    Sea2 = true
elseif game.PlaceId == 7449423635 or game.PlaceId == 100117331123089 then
    Sea3 = true
end

local SelectMonster = ""

-- Các thông số cấu hình nhiệm vụ và quái
local Ms = ""
local NameQuest = ""
local QuestLv = 1
local NameMon = ""
local CFrameQ = CFrame.new()
local CFrameMon = CFrame.new()

local function CheckLevel()
    local v7 = game:GetService("Players").LocalPlayer.Data.Level.Value
    if Sea1 then
        if (v7 >= 1 and v7 <= 9) or SelectMonster == "Bandit" then
            Ms = "Bandit"
            NameQuest = "BanditQuest1"
            QuestLv = 1
            NameMon = "Bandit"
            CFrameQ = CFrame.new(1060.9383544922, 16.455066680908, 1547.7841796875)
            CFrameMon = CFrame.new(1038.5533447266, 41.296249389648, 1576.5098876953)
        elseif (v7 >= 10 and v7 <= 14) or SelectMonster == "Monkey" then
            Ms = "Monkey"
            NameQuest = "JungleQuest"
            QuestLv = 1
            NameMon = "Monkey"
            CFrameQ = CFrame.new(-1601.6553955078, 36.85213470459, 153.38809204102)
            CFrameMon = CFrame.new(-1448.1446533203, 50.851993560791, 63.60718536377)
        elseif (v7 >= 15 and v7 <= 29) or SelectMonster == "Gorilla" then
            Ms = "Gorilla"
            NameQuest = "JungleQuest"
            QuestLv = 2
            NameMon = "Gorilla"
            CFrameQ = CFrame.new(-1601.6553955078, 36.85213470459, 153.38809204102)
            CFrameMon = CFrame.new(-1142.6488037109, 40.462348937988, -515.39227294922)
        elseif (v7 >= 30 and v7 <= 39) or SelectMonster == "Pirate" then
            Ms = "Pirate"
            NameQuest = "BuggyQuest1"
            QuestLv = 1
            NameMon = "Pirate"
            CFrameQ = CFrame.new(-1140.1761474609, 4.752049446106, 3827.4057617188)
            CFrameMon = CFrame.new(-1201.0881347656, 40.628940582275, 3857.5966796875)
        elseif (v7 >= 40 and v7 <= 59) or SelectMonster == "Brute" then
            Ms = "Brute"
            NameQuest = "BuggyQuest1"
            QuestLv = 2
            NameMon = "Brute"
            CFrameQ = CFrame.new(-1140.1761474609, 4.752049446106, 3827.4057617188)
            CFrameMon = CFrame.new(-1387.5324707031, 24.592035293579, 4100.9575195313)
        elseif (v7 >= 60 and v7 <= 74) or SelectMonster == "Desert Bandit" then
            Ms = "Desert Bandit"
            NameQuest = "DesertQuest"
            QuestLv = 1
            NameMon = "Desert Bandit"
            CFrameQ = CFrame.new(896.51721191406, 6.4384617805481, 4390.1494140625)
            CFrameMon = CFrame.new(984.99896240234, 16.109552383423, 4417.91015625)
        elseif (v7 >= 75 and v7 <= 89) or SelectMonster == "Desert Officer" then
            Ms = "Desert Officer"
            NameQuest = "DesertQuest"
            QuestLv = 2
            NameMon = "Desert Officer"
            CFrameQ = CFrame.new(896.51721191406, 6.4384617805481, 4390.1494140625)
            CFrameMon = CFrame.new(1547.1510009766, 14.452038764954, 4381.8002929688)
        elseif (v7 >= 90 and v7 <= 99) or SelectMonster == "Snow Bandit" then
            Ms = "Snow Bandit"
            NameQuest = "SnowQuest"
            QuestLv = 1
            NameMon = "Snow Bandit"
            CFrameQ = CFrame.new(1386.8073730469, 87.272789001465, -1298.3576660156)
            CFrameMon = CFrame.new(1356.3028564453, 105.76865386963, -1328.2418212891)
        elseif (v7 >= 100 and v7 <= 119) or SelectMonster == "Snowman" then
            Ms = "Snowman"
            NameQuest = "SnowQuest"
            QuestLv = 2
            NameMon = "Snowman"
            CFrameQ = CFrame.new(1386.8073730469, 87.272789001465, -1298.3576660156)
            CFrameMon = CFrame.new(1218.7956542969, 138.01184082031, -1488.0262451172)
        elseif (v7 >= 120 and v7 <= 149) or SelectMonster == "Chief Petty Officer" then
            Ms = "Chief Petty Officer"
            NameQuest = "MarineQuest2"
            QuestLv = 1
            NameMon = "Chief Petty Officer"
            CFrameQ = CFrame.new(-5035.49609375, 28.677835464478, 4324.1840820313)
            CFrameMon = CFrame.new(-4931.1552734375, 65.793113708496, 4121.8393554688)
        elseif (v7 >= 150 and v7 <= 174) or SelectMonster == "Sky Bandit" then
            Ms = "Sky Bandit"
            NameQuest = "SkyQuest"
            QuestLv = 1
            NameMon = "Sky Bandit"
            CFrameQ = CFrame.new(-4842.1372070313, 717.69543457031, -2623.0483398438)
            CFrameMon = CFrame.new(-4955.6411132813, 365.46365356445, -2908.1865234375)
        elseif (v7 >= 175 and v7 <= 189) or SelectMonster == "Dark Master" then
            Ms = "Dark Master"
            NameQuest = "SkyQuest"
            QuestLv = 2
            NameMon = "Dark Master"
            CFrameQ = CFrame.new(-4842.1372070313, 717.69543457031, -2623.0483398438)
            CFrameMon = CFrame.new(-5148.1650390625, 439.04571533203, -2332.9611816406)
        elseif (v7 >= 190 and v7 <= 209) or SelectMonster == "Prisoner" then
            Ms = "Prisoner"
            NameQuest = "PrisonerQuest"
            QuestLv = 1
            NameMon = "Prisoner"
            CFrameQ = CFrame.new(5310.60547, 0.350014925, 474.946594)
            CFrameMon = CFrame.new(4937.31885, 0.332031399, 649.574524)
        elseif (v7 >= 210 and v7 <= 249) or SelectMonster == "Dangerous Prisoner" then
            Ms = "Dangerous Prisoner"
            NameQuest = "PrisonerQuest"
            QuestLv = 2
            NameMon = "Dangerous Prisoner"
            CFrameQ = CFrame.new(5310.60547, 0.350014925, 474.946594)
            CFrameMon = CFrame.new(5099.6626, 0.351562679, 1055.7583)
        elseif (v7 >= 250 and v7 <= 274) or SelectMonster == "Toga Warrior" then
            Ms = "Toga Warrior"
            NameQuest = "ColosseumQuest"
            QuestLv = 1
            NameMon = "Toga Warrior"
            CFrameQ = CFrame.new(-1577.7890625, 7.4151420593262, -2984.4838867188)
            CFrameMon = CFrame.new(-1872.5166015625, 49.080215454102, -2913.810546875)
        elseif (v7 >= 275 and v7 <= 299) or SelectMonster == "Gladiator" then
            Ms = "Gladiator"
            NameQuest = "ColosseumQuest"
            QuestLv = 2
            NameMon = "Gladiator"
            CFrameQ = CFrame.new(-1577.7890625, 7.4151420593262, -2984.4838867188)
            CFrameMon = CFrame.new(-1521.3740234375, 81.203170776367, -3066.3139648438)
        elseif (v7 >= 300 and v7 <= 324) or SelectMonster == "Military Soldier" then
            Ms = "Military Soldier"
            NameQuest = "MagmaQuest"
            QuestLv = 1
            NameMon = "Military Soldier"
            CFrameQ = CFrame.new(-5316.1157226563, 12.262831687927, 8517.00390625)
            CFrameMon = CFrame.new(-5369.0004882813, 61.24352645874, 8556.4921875)
        elseif (v7 >= 325 and v7 <= 374) or SelectMonster == "Military Spy" then
            Ms = "Military Spy"
            NameQuest = "MagmaQuest"
            QuestLv = 2
            NameMon = "Military Spy"
            CFrameQ = CFrame.new(-5316.1157226563, 12.262831687927, 8517.00390625)
            CFrameMon = CFrame.new(-5787.00293, 75.8262634, 8651.69922)
        elseif (v7 >= 375 and v7 <= 399) or SelectMonster == "Fishman Warrior" then
            Ms = "Fishman Warrior"
            NameQuest = "FishmanQuest"
            QuestLv = 1
            NameMon = "Fishman Warrior"
            CFrameQ = CFrame.new(61122.65234375, 18.497442245483, 1569.3997802734)
            CFrameMon = CFrame.new(60844.10546875, 98.462875366211, 1298.3985595703)
            if _G.AutoFarmV1 and Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") and (CFrameMon.Position - Player.Character.HumanoidRootPart.Position).Magnitude > 3000 then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(61163.8515625, 11.6796875, 1819.7841796875))
            end
        elseif (v7 >= 400 and v7 <= 449) or SelectMonster == "Fishman Commando" then
            Ms = "Fishman Commando"
            NameQuest = "FishmanQuest"
            QuestLv = 2
            NameMon = "Fishman Commando"
            CFrameQ = CFrame.new(61122.65234375, 18.497442245483, 1569.3997802734)
            CFrameMon = CFrame.new(61738.3984375, 64.207321166992, 1433.8375244141)
            if _G.AutoFarmV1 and Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") and (CFrameMon.Position - Player.Character.HumanoidRootPart.Position).Magnitude > 3000 then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(61163.8515625, 11.6796875, 1819.7841796875))
            end
        elseif (v7 >= 450 and v7 <= 474) or SelectMonster == "God's Guard" then
            Ms = "God's Guard"
            NameQuest = "SkyExp1Quest"
            QuestLv = 1
            NameMon = "God's Guard"
            CFrameQ = CFrame.new(-4721.8603515625, 845.30297851563, -1953.8489990234)
            CFrameMon = CFrame.new(-4628.0498046875, 866.92877197266, -1931.2352294922)
            if _G.AutoFarmV1 and Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") and (CFrameMon.Position - Player.Character.HumanoidRootPart.Position).Magnitude > 3000 then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-4607.82275, 872.54248, -1667.55688))
            end
        elseif (v7 >= 475 and v7 <= 524) or SelectMonster == "Shanda" then
            Ms = "Shanda"
            NameQuest = "SkyExp1Quest"
            QuestLv = 2
            NameMon = "Shanda"
            CFrameQ = CFrame.new(-7863.1596679688, 5545.5190429688, -378.42266845703)
            CFrameMon = CFrame.new(-7685.1474609375, 5601.0751953125, -441.38876342773)
            if _G.AutoFarmV1 and Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") and (CFrameMon.Position - Player.Character.HumanoidRootPart.Position).Magnitude > 3000 then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-7894.6176757813, 5547.1416015625, -380.29119873047))
            end
        elseif (v7 >= 525 and v7 <= 549) or SelectMonster == "Royal Squad" then
            Ms = "Royal Squad"
            NameQuest = "SkyExp2Quest"
            QuestLv = 1
            NameMon = "Royal Squad"
            CFrameQ = CFrame.new(-7903.3828125, 5635.9897460938, -1410.923828125)
            CFrameMon = CFrame.new(-7654.2514648438, 5637.1079101563, -1407.7550048828)
        elseif (v7 >= 550 and v7 <= 624) or SelectMonster == "Royal Soldier" then
            Ms = "Royal Soldier"
            NameQuest = "SkyExp2Quest"
            QuestLv = 2
            NameMon = "Royal Soldier"
            CFrameQ = CFrame.new(-7903.3828125, 5635.9897460938, -1410.923828125)
            CFrameMon = CFrame.new(-7760.4106445313, 5679.9077148438, -1884.8112792969)
        elseif (v7 >= 625 and v7 <= 649) or SelectMonster == "Galley Pirate" then
            Ms = "Galley Pirate"
            NameQuest = "FountainQuest"
            QuestLv = 1
            NameMon = "Galley Pirate"
            CFrameQ = CFrame.new(5258.2788085938, 38.526931762695, 4050.044921875)
            CFrameMon = CFrame.new(5557.1684570313, 152.32717895508, 3998.7758789063)
        elseif v7 >= 650 or SelectMonster == "Galley Captain" then
            Ms = "Galley Captain"
            NameQuest = "FountainQuest"
            QuestLv = 2
            NameMon = "Galley Captain"
            CFrameQ = CFrame.new(5258.2788085938, 38.526931762695, 4050.044921875)
            CFrameMon = CFrame.new(5677.6772460938, 92.786109924316, 4966.6323242188)
                end

    elseif Sea2 then
        if (v7 >= 700 and v7 <= 724) or SelectMonster == "Raider" then
            Ms = "Raider"
            NameQuest = "Area1Quest"
            QuestLv = 1
            NameMon = "Raider"
            CFrameQ = CFrame.new(-427.72567749023, 72.99634552002, 1835.9426269531)
            CFrameMon = CFrame.new(68.874565124512, 93.635643005371, 2429.6752929688)

        elseif (v7 >= 725 and v7 <= 774) or SelectMonster == "Mercenary" then
            Ms = "Mercenary"
            NameQuest = "Area1Quest"
            QuestLv = 2
            NameMon = "Mercenary"
            CFrameQ = CFrame.new(-427.72567749023, 72.99634552002, 1835.9426269531)
            CFrameMon = CFrame.new(-864.85009765625, 122.47104644775, 1453.1505126953)

        elseif (v7 >= 775 and v7 <= 799) or SelectMonster == "Swan Pirate" then
            Ms = "Swan Pirate"
            NameQuest = "Area2Quest"
            QuestLv = 1
            NameMon = "Swan Pirate"
            CFrameQ = CFrame.new(635.61151123047, 73.096351623535, 917.81298828125)
            CFrameMon = CFrame.new(1065.3669433594, 137.64012145996, 1324.3798828125)

        elseif (v7 >= 800 and v7 <= 874) or SelectMonster == "Factory Staff" then
            Ms = "Factory Staff"
            NameQuest = "Area2Quest"
            QuestLv = 2
            NameMon = "Factory Staff"
            CFrameQ = CFrame.new(635.61151123047, 73.096351623535, 917.81298828125)
            CFrameMon = CFrame.new(533.22045898438, 128.46876525879, 355.62615966797)

        elseif (v7 >= 875 and v7 <= 899) or SelectMonster == "Marine Lieutenant" then
            Ms = "Marine Lieutenant"
            NameQuest = "MarineQuest3"
            QuestLv = 1
            NameMon = "Marine Lieutenant"
            CFrameQ = CFrame.new(-2440.9934082031, 73.04190826416, -3217.7082519531)
            CFrameMon = CFrame.new(-2489.2622070313, 84.613594055176, -3151.8830566406)

        elseif (v7 >= 900 and v7 <= 949) or SelectMonster == "Marine Captain" then
            Ms = "Marine Captain"
            NameQuest = "MarineQuest3"
            QuestLv = 2
            NameMon = "Marine Captain"
            CFrameQ = CFrame.new(-2440.9934082031, 73.04190826416, -3217.7082519531)
            CFrameMon = CFrame.new(-2335.2026367188, 79.786659240723, -3245.8674316406)

        elseif (v7 >= 950 and v7 <= 974) or SelectMonster == "Zombie" then
            Ms = "Zombie"
            NameQuest = "ZombieQuest"
            QuestLv = 1
            NameMon = "Zombie"
            CFrameQ = CFrame.new(-5494.3413085938, 48.505931854248, -794.59094238281)
            CFrameMon = CFrame.new(-5536.4970703125, 101.08577728271, -835.59075927734)

        elseif (v7 >= 975 and v7 <= 999) or SelectMonster == "Vampire" then
            Ms = "Vampire"
            NameQuest = "ZombieQuest"
            QuestLv = 2
            NameMon = "Vampire"
            CFrameQ = CFrame.new(-5494.3413085938, 48.505931854248, -794.59094238281)
            CFrameMon = CFrame.new(-5806.1098632813, 16.722528457642, -1164.4384765625)

        elseif (v7 >= 1000 and v7 <= 1049) or SelectMonster == "Snow Trooper" then
            Ms = "Snow Trooper"
            NameQuest = "SnowMountainQuest"
            QuestLv = 1
            NameMon = "Snow Trooper"
            CFrameQ = CFrame.new(607.05963134766, 401.44781494141, -5370.5546875)
            CFrameMon = CFrame.new(535.21051025391, 432.74209594727, -5484.9165039063)

        elseif (v7 >= 1050 and v7 <= 1099) or SelectMonster == "Winter Warrior" then
            Ms = "Winter Warrior"
            NameQuest = "SnowMountainQuest"
            QuestLv = 2
            NameMon = "Winter Warrior"
            CFrameQ = CFrame.new(607.05963134766, 401.44781494141, -5370.5546875)
            CFrameMon = CFrame.new(1234.4449462891, 456.95419311523, -5174.130859375)

        elseif (v7 >= 1100 and v7 <= 1124) or SelectMonster == "Lab Subordinate" then
            Ms = "Lab Subordinate"
            NameQuest = "IceSideQuest"
            QuestLv = 1
            NameMon = "Lab Subordinate"
            CFrameQ = CFrame.new(-6061.841796875, 15.926671981812, -4902.0385742188)
            CFrameMon = CFrame.new(-5720.5576171875, 63.309471130371, -4784.6103515625)

        elseif (v7 >= 1125 and v7 <= 1174) or SelectMonster == "Horned Warrior" then
            Ms = "Horned Warrior"
            NameQuest = "IceSideQuest"
            QuestLv = 2
            NameMon = "Horned Warrior"
            CFrameQ = CFrame.new(-6061.841796875, 15.926671981812, -4902.0385742188)
            CFrameMon = CFrame.new(-6292.751953125, 91.181983947754, -5502.6499023438)

        elseif (v7 >= 1175 and v7 <= 1199) or SelectMonster == "Magma Ninja" then
            Ms = "Magma Ninja"
            NameQuest = "FireSideQuest"
            QuestLv = 1
            NameMon = "Magma Ninja"
            CFrameQ = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
            CFrameMon = CFrame.new(-5461.8388671875, 130.36347961426, -5836.4702148438)

        elseif (v7 >= 1200 and v7 <= 1249) or SelectMonster == "Lava Pirate" then
            Ms = "Lava Pirate"
            NameQuest = "FireSideQuest"
            QuestLv = 2
            NameMon = "Lava Pirate"
            CFrameQ = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
            CFrameMon = CFrame.new(-5251.1889648438, 55.164535522461, -4774.4096679688)

        elseif (v7 >= 1250 and v7 <= 1274) or SelectMonster == "Ship Deckhand" then
            Ms = "Ship Deckhand"
            NameQuest = "ShipQuest1"
            QuestLv = 1
            NameMon = "Ship Deckhand"
            CFrameQ = CFrame.new(1040.2927246094, 125.08293151855, 32911.0390625)
            CFrameMon = CFrame.new(921.12365722656, 125.9839553833, 33088.328125)

        elseif (v7 >= 1275 and v7 <= 1299) or SelectMonster == "Ship Engineer" then
            Ms = "Ship Engineer"
            NameQuest = "ShipQuest1"
            QuestLv = 2
            NameMon = "Ship Engineer"
            CFrameQ = CFrame.new(1040.2927246094, 125.08293151855, 32911.0390625)
            CFrameMon = CFrame.new(886.28179931641, 40.47790145874, 32800.83203125)

        elseif (v7 >= 1300 and v7 <= 1324) or SelectMonster == "Ship Steward" then
            Ms = "Ship Steward"
            NameQuest = "ShipQuest2"
            QuestLv = 1
            NameMon = "Ship Steward"
            CFrameQ = CFrame.new(971.42065429688, 125.08293151855, 33245.54296875)
            CFrameMon = CFrame.new(943.85504150391, 129.58183288574, 33444.3671875)

        elseif (v7 >= 1325 and v7 <= 1349) or SelectMonster == "Ship Officer" then
            Ms = "Ship Officer"
            NameQuest = "ShipQuest2"
            QuestLv = 2
            NameMon = "Ship Officer"
            CFrameQ = CFrame.new(971.42065429688, 125.08293151855, 33245.54296875)
            CFrameMon = CFrame.new(955.38458251953, 181.08335876465, 33331.890625)

        elseif (v7 >= 1350 and v7 <= 1374) or SelectMonster == "Arctic Warrior" then
            Ms = "Arctic Warrior"
            NameQuest = "FrostQuest"
            QuestLv = 1
            NameMon = "Arctic Warrior"
            CFrameQ = CFrame.new(5668.1372070313, 28.202531814575, -6484.6005859375)
            CFrameMon = CFrame.new(5935.4541015625, 77.26016998291, -6472.7568359375)

        elseif (v7 >= 1375 and v7 <= 1424) or SelectMonster == "Snow Lurker" then
            Ms = "Snow Lurker"
            NameQuest = "FrostQuest"
            QuestLv = 2
            NameMon = "Snow Lurker"
            CFrameQ = CFrame.new(5668.1372070313, 28.202531814575, -6484.6005859375)
            CFrameMon = CFrame.new(5628.482421875, 57.574996948242, -6618.3481445313)

        elseif (v7 >= 1425 and v7 <= 1449) or SelectMonster == "Sea Soldier" then
            Ms = "Sea Soldier"
            NameQuest = "ForgottenQuest"
            QuestLv = 1
            NameMon = "Sea Soldier"
            CFrameQ = CFrame.new(-3054.5827636719, 236.87213134766, -10147.790039063)
            CFrameMon = CFrame.new(-3185.0153808594, 58.789089202881, -9663.6064453125)

        elseif v7 >= 1450 or SelectMonster == "Water Fighter" then
            Ms = "Water Fighter"
            NameQuest = "ForgottenQuest"
            QuestLv = 2
            NameMon = "Water Fighter"
            CFrameQ = CFrame.new(-3054.5827636719, 236.87213134766, -10147.790039063)
            CFrameMon = CFrame.new(-3262.9301757813, 298.69036865234, -10552.529296875)
        end
    end
end
-- ===========================================================================
-- [ PHẦN 4: CORE AUTO FARM V1 - PHÂN CHIA TRẠNG THÁI & KHÓA CFRAME CHUẨN ]
-- ===========================================================================

local currentTween = nil
local currentTargetPos = nil
local farmSession = 0
local CurrentFarmPos = nil     -- ĐIỂM GOM QUÁI CỐ ĐỊNH (Kiểu CFrame)
local LastMonsterName = ""
local FarmState = "IDLE"       -- "IDLE" | "TRAVEL" | "FARMING"

-- Hủy Tween hiện tại chính xác
local function CancelFarmTween()
    if currentTween then
        pcall(function()
            currentTween:Cancel()
        end)
        currentTween = nil
        currentTargetPos = nil
    end
end

-- Hàm reset toàn bộ trạng thái phiên farm
local function ResetFarmState()
    CancelFarmTween()
    CurrentFarmPos = nil
    FarmState = "IDLE"
    RequestBringMob("AutoFarmV1", false)
end

-- Di chuyển thông minh bằng Tween
local function MoveFarm(targetCFrame)
    local character = Player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not root then return end

    local targetPos = targetCFrame.Position
    
    if not currentTween or not currentTargetPos or (currentTargetPos - targetPos).Magnitude > 2 then
        CancelFarmTween()
        currentTargetPos = targetPos
        
        local distance = (targetPos - root.Position).Magnitude
        if distance <= 5 then
            root.CFrame = targetCFrame
            currentTargetPos = nil
            return
        end
        
        local duration = distance / 250
        local tweenInfo = TweenInfo.new(duration, Enum.EasingStyle.Linear)
        currentTween = TweenService:Create(root, tweenInfo, {CFrame = targetCFrame})
        
        currentTween.Completed:Connect(function()
            currentTween = nil
            currentTargetPos = nil
        end)
        
        currentTween:Play()
    end
end

-- Vòng lặp Core Auto Farm V1
task.spawn(function()
    while task.wait(0.01) do
        if _G.AutoFarmV1 then
            pcall(function()
                CheckLevel()

                if LastMonsterName ~= Ms then
                    CurrentFarmPos = nil
                    LastMonsterName = Ms
                end

                local MainGui = Player.PlayerGui:FindFirstChild("Main")
                local QuestFrame = MainGui and MainGui:FindFirstChild("Quest")
                local hasQuest = QuestFrame ~= nil and QuestFrame.Visible == true

                -- Đọc text quest an toàn: QuestTitle có thể là Frame, TextLabel
                -- hoặc chứa TextLabel con tùy phiên bản GUI.
                local function GetCurrentQuestText()
                    if not QuestFrame then return "" end

                    local questTitle = QuestFrame:FindFirstChild("QuestTitle", true)
                    if questTitle then
                        if questTitle:IsA("TextLabel") or questTitle:IsA("TextButton") or questTitle:IsA("TextBox") then
                            return questTitle.Text or ""
                        end

                        for _, obj in ipairs(questTitle:GetDescendants()) do
                            if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
                                if obj.Text and obj.Text ~= "" then
                                    return obj.Text
                                end
                            end
                        end
                    end

                    for _, obj in ipairs(QuestFrame:GetDescendants()) do
                        if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
                            if obj.Text and obj.Text ~= "" then
                                return obj.Text
                            end
                        end
                    end

                    return ""
                end

                if hasQuest and FarmState == "IDLE" then
                    CancelFarmTween()
                    CurrentFarmPos = nil
                    FarmState = "TRAVEL"
                end

                local character = Player.Character
                local root = character and character:FindFirstChild("HumanoidRootPart")
                local humanoid = character and character:FindFirstChildOfClass("Humanoid")

                if not character or not root or not humanoid then
                    return
                end

                -- Chống trọng lực liên tục xuyên suốt TRAVEL và FARMING
local v183 = root:FindFirstChild("BodyClip")

if not v183 then
    v183 = Instance.new("BodyVelocity")
    v183.Name = "BodyClip"
    v183.Parent = root
    v183.MaxForce = Vector3.new(100000, 100000, 100000)
    v183.Velocity = Vector3.new(0, 0, 0)
end
                -- Liên tục triệt tiêu vận tốc rơi tự do và xoay vật lý
                root.AssemblyLinearVelocity = Vector3.zero
                root.AssemblyAngularVelocity = Vector3.zero

                if hasQuest then
                    local currentQuestText = GetCurrentQuestText()

                    -- Không tự Abandon quest chỉ vì GUI quest đổi cấu trúc hoặc đọc
                    -- nhầm TextLabel. Khi đang có quest dở, tiếp tục farm Ms hiện tại.
                    -- CheckLevel vẫn cập nhật Ms theo level.

                    -- Chống va chạm toàn diện cho nhân vật khi đang farm
                    for _, part in ipairs(character:GetDescendants()) do
                        if part:IsA("BasePart") then
                            part.CanCollide = false
                        end
                    end

                    -- Tìm quái còn sống trong danh mục Enemies
                    local monsterFound = nil
                    local Enemies = Workspace:FindFirstChild("Enemies")

                    if Enemies then
                        for _, monster in ipairs(Enemies:GetChildren()) do
                            local enemyHumanoid = monster:FindFirstChild("Humanoid")
                            local enemyRoot = monster:FindFirstChild("HumanoidRootPart")

                            if monster.Name == Ms
                            and enemyHumanoid
                            and enemyRoot
                            and enemyHumanoid.Health > 0 then
                                monsterFound = monster
                                break
                            end
                        end
                    end

                    -- KHỞI TẠO ĐIỂM GOM CỐ ĐỊNH
                    if not CurrentFarmPos then
                        if monsterFound then
                            CurrentFarmPos = monsterFound.HumanoidRootPart.CFrame
                        else
                            CurrentFarmPos = CFrameMon
                        end
                    end

                    -- Ép thẳng trục Y luôn đúng FarmPosY + 15 studs
                    local farmPosition = CurrentFarmPos.Position
                    local targetStandPos = CFrame.new(
                        farmPosition.X,
                        farmPosition.Y + 15,
                        farmPosition.Z
                    )
                    local distance = (targetStandPos.Position - root.Position).Magnitude

                    if distance > 35 then
                        if FarmState ~= "TRAVEL" then
                            FarmState = "TRAVEL"
                        end
                        RequestBringMob("AutoFarmV1", false) 
                        MoveFarm(targetStandPos)
                    else
                        if FarmState ~= "FARMING" then
                            FarmState = "FARMING"
                            CancelFarmTween()
                        end
                        
                        -- Đồng ý gửi tín hiệu yêu cầu gom quái
                        RequestBringMob("AutoFarmV1", true, Ms, CurrentFarmPos)

                        humanoid.WalkSpeed = 0
                        humanoid.JumpPower = 0
                        
                        -- Khóa chặt CFrame của nhân vật ngay trên không trung
                        root.CFrame = CFrame.new(
                            farmPosition.X,
                            farmPosition.Y + 15,
                            farmPosition.Z
                        )
                    end
                else
                    if FarmState ~= "TRAVEL" then
                        FarmState = "TRAVEL"
                    end
                    RequestBringMob("AutoFarmV1", false)
                    CurrentFarmPos = nil

                    local npcDistance = (CFrameQ.Position - root.Position).Magnitude

                    if npcDistance > 8 then
                        MoveFarm(CFrameQ)
                    else
                        CancelFarmTween()
                        task.wait(0.2)

                        if not _G.AutoFarmV1 then return end

                        ReplicatedStorage.Remotes.CommF_:InvokeServer("StartQuest", NameQuest, QuestLv)
                        task.wait(0.3)

                        if _G.AutoFarmV1 then
                            CheckLevel()

                            local monsterFound = nil
                            local Enemies = Workspace:FindFirstChild("Enemies")
                            if Enemies then
                                for _, monster in ipairs(Enemies:GetChildren()) do
                                    local enemyHumanoid = monster:FindFirstChild("Humanoid")
                                    local enemyRoot = monster:FindFirstChild("HumanoidRootPart")
                                    if monster.Name == Ms and enemyHumanoid and enemyRoot and enemyHumanoid.Health > 0 then
                                        monsterFound = monster
                                        break
                                    end
                                end
                            end

                            if monsterFound then
                                CurrentFarmPos = monsterFound.HumanoidRootPart.CFrame
                            else
                                CurrentFarmPos = CFrameMon
                            end

                            local farmPosition = CurrentFarmPos.Position
                            local startFarmPos = CFrame.new(
                                farmPosition.X,
                                farmPosition.Y + 15,
                                farmPosition.Z
                            )
                            RequestBringMob("AutoFarmV1", true, Ms, CurrentFarmPos)
                            MoveFarm(startFarmPos)
                        end
                    end
                end
            end)
        else
            if FarmState ~= "IDLE" then
                ResetFarmState()
                pcall(function()
                    local character = Player.Character
                    local root = character and character:FindFirstChild("HumanoidRootPart")
                    local humanoid = character and character:FindFirstChildOfClass("Humanoid")

                    if root and root:FindFirstChild("BodyClip") then
                        root.BodyClip:Destroy()
                    end

                    if humanoid then
                        humanoid.WalkSpeed = 16
                        humanoid.JumpPower = 50
                    end
                end)
            end
        end
    end
end)


-- ===========================================================================
-- [ PHẦN 5: TỰ ĐỘNG ĐÁNH NHANH (FAST ATTACK) ]
-- ===========================================================================

local FastAttackEnabled = true
local Modules = ReplicatedStorage:WaitForChild("Modules")
local Net = Modules.Net
local Register_Attack = Net:WaitForChild("RE/RegisterAttack")
local Register_Hit = Net:WaitForChild("RE/RegisterHit")

local function GetAttackTargets()
    local targets = {}
    local addedTargets = {}
    local myChar = Player.Character
    if not myChar or not myChar:FindFirstChild("HumanoidRootPart") then return targets end
    local myPos = myChar.HumanoidRootPart.Position

    local function AddTarget(v)
        if not v or v == myChar or addedTargets[v] then return end

        local humanoid = v:FindFirstChildOfClass("Humanoid")
        local rootPart = v:FindFirstChild("HumanoidRootPart")

        if humanoid and rootPart and humanoid.Health > 0 then
            if (rootPart.Position - myPos).Magnitude <= 75 then
                addedTargets[v] = true
                table.insert(targets, v)
            end
        end
    end

    local Enemies = Workspace:FindFirstChild("Enemies")
    if Enemies then
        for _, v in ipairs(Enemies:GetChildren()) do
            AddTarget(v)
        end
    end

    local Characters = Workspace:FindFirstChild("Characters")
    if Characters then
        for _, v in ipairs(Characters:GetChildren()) do
            AddTarget(v)
        end
    end

    for _, targetPlayer in ipairs(Players:GetPlayers()) do
        if targetPlayer ~= Player then
            AddTarget(targetPlayer.Character)
        end
    end

    return targets
end

task.spawn(function()
    while true do
        task.wait()
        if FastAttackEnabled then
            pcall(function()
                local targets = GetAttackTargets()
                if #targets > 0 then
                    local args = {
                        [1] = nil,
                        [2] = {},
                        [4] = "078da341"
                    }
                    
                    for i, v in ipairs(targets) do
                        Register_Attack:FireServer(0)
                        if not args[1] then
                            args[1] = v:FindFirstChild("Head") or v.HumanoidRootPart
                        end
                        args[2][i] = {
                            [1] = v,
                            [2] = v.HumanoidRootPart
                        }
                    end
                    Register_Hit:FireServer(unpack(args))
                end
            end)
        end
    end
end)


-- ===========================================================================
-- [ PHẦN 6: ĐĂNG KÝ SỰ KIỆN KÍCH HOẠT NÚT BẤM TRÊN GUI ]
-- ===========================================================================

FarmV1Button.MouseButton1Click:Connect(function()
    _G.AutoFarmV1 = not _G.AutoFarmV1
    farmSession += 1

    ResetFarmState()

    if _G.AutoFarmV1 then
        CheckLevel()
        SelectWeapon = FindWeaponByType(SelectWeaponType)
        if SelectWeapon then
            EquipTool(SelectWeapon)
        end

        -- Reset sạch cache phiên cũ và cho Core tự bắt lại nhiệm vụ hiện tại.
        LastMonsterName = Ms
        CurrentFarmPos = nil
        FarmState = "IDLE"
        CancelFarmTween()
        RequestBringMob("AutoFarmV1", false)

        FarmV1Button.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
        FarmV1Button.Text = "AUTO FARM V1: BẬT"
        InfoLabel.Text = "Đang chạy chiến thuật Farm V1..."
    else
        FarmV1Button.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
        FarmV1Button.Text = "AUTO FARM V1: TẮT"
        InfoLabel.Text = "Đã dừng Farm V1."

        local character = Player.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")

        if root and root:FindFirstChild("BodyClip") then
            root.BodyClip:Destroy()
        end

        if humanoid then
            humanoid.WalkSpeed = 16
            humanoid.JumpPower = 50
        end
    end
end)

FastAttackButton.MouseButton1Click:Connect(function()
    FastAttackEnabled = not FastAttackEnabled
    if FastAttackEnabled then
        FastAttackButton.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
        FastAttackButton.Text = "FAST ATTACK: BẬT"
    else
        FastAttackButton.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
        FastAttackButton.Text = "FAST ATTACK: TẮT"
    end
end)

BringMobButton.MouseButton1Click:Connect(function()
    _G.BringMob = not _G.BringMob
    if _G.BringMob then
        BringMobButton.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
        BringMobButton.Text = "GOM QUÁI: BẬT"
    else
        BringMobButton.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
        BringMobButton.Text = "GOM QUÁI: TẮT"
    end
end)


-- ===========================================================================
-- [ PHẦN 7: VÒNG LẶP HỆ THỐNG GOM QUÁI THỰC (CHỐNG BRING GIẢ TUYỆT ĐỐI) ]
-- ===========================================================================

-- Hàm liên tục chiếm quyền xử lý mạng (Network Ownership) để đồng bộ hóa tọa độ thật lên Server
local function ClaimNetworkControl()
    pcall(function()
        if settings then
            settings().Physics.AllowSleep = false
        end
        if sethiddenproperty then
            sethiddenproperty(Player, "SimulationRadius", 9e9)
            sethiddenproperty(Player, "MaxSimulationRadius", 9e9)
        elseif setsimulationradius then
            setsimulationradius(9e9)
        end
    end)
end

task.spawn(function()
    while task.wait(0.01) do
        if _G.BringMob and next(BringMobRequest) ~= nil then
            ClaimNetworkControl()
            
            pcall(function()
                local Enemies = Workspace:FindFirstChild("Enemies")
                local myRoot = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
                if not Enemies or not myRoot then return end

                for requestName, requestData in pairs(BringMobRequest) do
                    if requestData.Enabled and requestData.MonsterName and requestData.FarmPosition then
                        local targetName = requestData.MonsterName
                        local targetCFrame = requestData.FarmPosition
                        
                        for _, enemy in ipairs(Enemies:GetChildren()) do
                            if enemy.Name == targetName then
                                local humanoid = enemy:FindFirstChild("Humanoid")
                                local rootPart = enemy:FindFirstChild("HumanoidRootPart")
                                
                                if humanoid and rootPart and humanoid.Health > 0 then
                                    -- Không dịch chuyển nhân vật tới từng quái.

                                    -- Auto Farm giữ vị trí bay tại FarmPosition + 15 studs.

                                    -- Bring Mob chỉ khóa quái đúng tại FarmPosition.

                                    local dist = (rootPart.Position - targetCFrame.Position).Magnitude

                                    if dist > 15 then

                                        enemy:SetAttribute("HasAgro", true)

                                    end

                                    -- Vô hiệu hóa va chạm để các con quái không tự đẩy nhau văng đi
                                    rootPart.CanCollide = false
                                    for _, part in ipairs(enemy:GetChildren()) do
                                        if part:IsA("BasePart") then
                                            part.CanCollide = false
                                        end
                                    end
                                    
                                    if humanoid:FindFirstChild("Animator") then
                                        humanoid.Animator:Destroy()
                                    end
                                    
                                    humanoid.JumpPower = 0
                                    humanoid.WalkSpeed = 0
                                    
                                    -- Ép quái về trạng thái Physics để Server lắng nghe tọa độ đồng bộ từ Client
                                    humanoid:ChangeState(Enum.HumanoidStateType.Physics)
                                    
                                    -- Tiến hành khóa chặt vị trí quái ở tọa độ gom đích thật sự
                                    rootPart.CFrame = targetCFrame
                                    rootPart.Velocity = Vector3.zero
                                    rootPart.RotVelocity = Vector3.zero
                                    
                                    -- Mở rộng hitbox của quái để Fast Attack luôn chém trúng
                                    rootPart.Size = Vector3.new(60, 60, 60)
                                    rootPart.Transparency = 1
                                end
                            end
                        end
                    end
                end
            end)
        end
    end
end)


-- Giữ vũ khí đã chọn trong suốt quá trình Auto Farm.
-- Nếu game trả Tool về Backpack, đổi Tool hoặc respawn thì tự trang bị lại.
task.spawn(function()
    while task.wait(0.2) do
        if _G.AutoFarmV1 then
            pcall(function()
                SelectWeapon = FindWeaponByType(SelectWeaponType)
                if SelectWeapon then
                    EquipTool(SelectWeapon)
                end
            end)
        end
    end
end)



-- ITEM AUTO
_G.Fast_Delay = _G.Fast_Delay or 0.1
local Pos = CFrame.new(0, 30, 0)
local BossFlyAttachment
local BossFlyPosition
local BossFlyVelocity
local BossFlyOrientation

local function StopBossFly()
    if BossFlyPosition then
        BossFlyPosition:Destroy()
        BossFlyPosition = nil
    end

    if BossFlyVelocity then
        BossFlyVelocity:Destroy()
        BossFlyVelocity = nil
    end

    if BossFlyOrientation then
        BossFlyOrientation:Destroy()
        BossFlyOrientation = nil
    end

    if BossFlyAttachment then
        BossFlyAttachment:Destroy()
        BossFlyAttachment = nil
    end

    local Character = Player.Character

    if Character then
        local Humanoid =
            Character:FindFirstChildOfClass("Humanoid")

        if Humanoid then
            Humanoid.AutoRotate = true
        end
    end
end
local function HoldAboveBoss(TargetCFrame)
    local Character = Player.Character

    if not Character then
        StopBossFly()
        return
    end

    local Humanoid =
        Character:FindFirstChildOfClass("Humanoid")

    local Root =
        Character:FindFirstChild("HumanoidRootPart")

    if not Humanoid
    or not Root
    or Humanoid.Health <= 0 then
        StopBossFly()
        return
    end

    if not BossFlyAttachment
    or BossFlyAttachment.Parent ~= Root then

        StopBossFly()

        BossFlyAttachment = Instance.new("Attachment")
        BossFlyAttachment.Name = "ItemBossFlyAttachment"
        BossFlyAttachment.Parent = Root


        BossFlyPosition = Instance.new("AlignPosition")
        BossFlyPosition.Name = "ItemBossFlyPosition"

        BossFlyPosition.Mode =
            Enum.PositionAlignmentMode.OneAttachment

        BossFlyPosition.Attachment0 =
            BossFlyAttachment

        BossFlyPosition.MaxForce =
            math.huge

        BossFlyPosition.MaxVelocity =
            math.huge

        BossFlyPosition.Responsiveness =
            200

        BossFlyPosition.RigidityEnabled =
            true

        BossFlyPosition.ApplyAtCenterOfMass =
            true

        BossFlyPosition.Parent =
            Root


        BossFlyVelocity = Instance.new("LinearVelocity")
        BossFlyVelocity.Name = "ItemBossFlyVelocity"

        BossFlyVelocity.Attachment0 =
            BossFlyAttachment

        BossFlyVelocity.RelativeTo =
            Enum.ActuatorRelativeTo.World

        BossFlyVelocity.VelocityConstraintMode =
            Enum.VelocityConstraintMode.Vector

        BossFlyVelocity.VectorVelocity =
            Vector3.zero

        BossFlyVelocity.MaxForce =
            math.huge

        BossFlyVelocity.Parent =
            Root


        BossFlyOrientation =
            Instance.new("AlignOrientation")

        BossFlyOrientation.Name =
            "ItemBossFlyOrientation"

        BossFlyOrientation.Mode =
            Enum.OrientationAlignmentMode.OneAttachment

        BossFlyOrientation.Attachment0 =
            BossFlyAttachment

        BossFlyOrientation.MaxTorque =
            math.huge

        BossFlyOrientation.MaxAngularVelocity =
            math.huge

        BossFlyOrientation.Responsiveness =
            100

        BossFlyOrientation.RigidityEnabled =
            true

        BossFlyOrientation.Parent =
            Root
    end

    Humanoid.PlatformStand = false
    Humanoid.AutoRotate = false

    BossFlyPosition.Position =
        TargetCFrame.Position

    BossFlyVelocity.VectorVelocity =
        Vector3.zero

    BossFlyOrientation.CFrame =
        TargetCFrame.Rotation
end
task.spawn(function()
    while task.wait(0.1) do
        local IsItemFarming =
            _G.Auto_Saber
            or _G.Auto_PoleV1
            or _G.Auto_Saw
            or _G.Auto_Warden
            or AutoHallowSycthe
            or _G.Auto_Canvander
            or _G.Auto_MusketeerHat

        if not IsItemFarming then
            StopBossFly()
        end
    end
end)
local Auto_Quest_Yama_1 = false
local Auto_Quest_Yama_2 = false
local Auto_Quest_Yama_3 = false

local Auto_Quest_Tushita_1 = false
local Auto_Quest_Tushita_2 = false
local Auto_Quest_Tushita_3 = false

_G.Auto_DualKatana = false

local function GetMaterial(Name)
    local Player = game:GetService("Players").LocalPlayer
    local Count = 0

    local function Check(Container)
        if not Container then
            return
        end

        for _, Item in pairs(Container:GetChildren()) do
            if Item.Name == Name then
                local Amount = Item:FindFirstChild("Amount")

                if Amount and Amount:IsA("ValueBase") then
                    Count = Count + Amount.Value
                else
                    Count = Count + 1
                end
            end
        end
    end

    Check(Player.Backpack)
    Check(Player.Character)

    return Count
end
local function CreateItemToggle(title, y, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0,260,0,42)
    button.Position = UDim2.new(0.5,-130,0,y)
    button.BackgroundColor3 = Color3.fromRGB(180,50,50)
    button.Text = title .. ": TẮT"
    button.TextColor3 = Color3.fromRGB(255,255,255)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.Parent = ItemPage
    Instance.new("UICorner",button).CornerRadius = UDim.new(0,8)
    local enabled = false
    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        callback(enabled)
        button.BackgroundColor3 = enabled and Color3.fromRGB(50,180,50) or Color3.fromRGB(180,50,50)
        button.Text = title .. (enabled and ": BẬT" or ": TẮT")
    end)
end

local function FarmItemBoss(flagGetter, bossName, waitCFrame, hitbox)
    task.spawn(function()
        while task.wait() do
            if flagGetter() then
                pcall(function()
                    local enemies = Workspace:FindFirstChild("Enemies")
                    local boss = enemies and enemies:FindFirstChild(bossName)
                    if boss and boss:FindFirstChild("Humanoid") and boss:FindFirstChild("HumanoidRootPart") and boss.Humanoid.Health > 0 then
                        repeat
                            task.wait(_G.Fast_Delay)
                            AutoHaki()
                            SelectWeapon = FindWeaponByType(SelectWeaponType)
                            EquipTool(SelectWeapon)
                            boss.HumanoidRootPart.CanCollide = false
                            boss.Humanoid.WalkSpeed = 0
                            boss.HumanoidRootPart.Size = Vector3.new(hitbox,hitbox,hitbox)
                            local target = boss.HumanoidRootPart.CFrame * Pos
                            HoldAboveBoss(target)
                        until not flagGetter() or not boss.Parent or boss.Humanoid.Health <= 0
                    else
                        Tween2(waitCFrame)
                        local stored = ReplicatedStorage:FindFirstChild(bossName)
                        if stored and stored:FindFirstChild("HumanoidRootPart") then
                            local target = stored.HumanoidRootPart.CFrame * Pos
                            HoldAboveBoss(target)
                        end
                    end
                end)
            end
        end
    end)
end

_G.Auto_Saber=false
_G.Auto_PoleV1=false
_G.Auto_Saw=false
_G.Auto_Warden=false
local AutoHallowSycthe=false

CreateItemToggle("SABER", 8, function(v) _G.Auto_Saber=v end)
CreateItemToggle("POLE V1", 56, function(v) _G.Auto_PoleV1=v end)
CreateItemToggle("CƯA CÁ MẬP", 104, function(v) _G.Auto_Saw=v end)
CreateItemToggle("KIẾM QUẢN NGỤC", 152, function(v) _G.Auto_Warden=v end)
CreateItemToggle("LƯỠI HÁI", 200, function(v) AutoHallowSycthe=v end)
CreateItemToggle("CANVANDER", 248, function(v)
    _G.Auto_Canvander = v
end)

CreateItemToggle("MŨ LÍNH NGỰ LÂM", 296, function(v)
    _G.Auto_MusketeerHat = v
end)

CreateItemToggle("HAKI QUAN SÁT V2", 344, function(v)
    _G.Auto_ObservationV2 = v
end)
CreateItemToggle("SKULL GUITAR", 392, function(v)
    _G.Auto_SkullGuitar = v
end)
CreateItemToggle("BUDDY", 440, function(v)
    _G.Auto_Buddy = v

    if not v then
        StopBossFly()
    end
end)
-- ===========================================================================
-- [ SONG KIẾM / CURSED DUAL KATANA - PHẦN 1 ]
-- ===========================================================================

local Auto_Quest_Yama_1 = false
local Auto_Quest_Yama_2 = false
local Auto_Quest_Yama_3 = false

local Auto_Quest_Tushita_1 = false
local Auto_Quest_Tushita_2 = false
local Auto_Quest_Tushita_3 = false

_G.Auto_DualKatana = false


-- ===========================================================================
-- [ NÚT SONG KIẾM - TAB ITEM ]
-- ===========================================================================

local AutoDualKatanaButton = Instance.new("TextButton")
AutoDualKatanaButton.Size = UDim2.new(0, 260, 0, 45)
AutoDualKatanaButton.Position = UDim2.new(0.5, -130, 0, 488)
AutoDualKatanaButton.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
AutoDualKatanaButton.Text = "SONG KIẾM: TẮT"
AutoDualKatanaButton.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoDualKatanaButton.Font = Enum.Font.GothamBold
AutoDualKatanaButton.TextSize = 13
AutoDualKatanaButton.Parent = ItemPage

local AutoDualKatanaCorner = Instance.new("UICorner")
AutoDualKatanaCorner.CornerRadius = UDim.new(0, 8)
AutoDualKatanaCorner.Parent = AutoDualKatanaButton

AutoDualKatanaButton.MouseButton1Click:Connect(function()
    _G.Auto_DualKatana = not _G.Auto_DualKatana

    if _G.Auto_DualKatana then
        AutoDualKatanaButton.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
        AutoDualKatanaButton.Text = "SONG KIẾM: BẬT"
    else
        AutoDualKatanaButton.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
        AutoDualKatanaButton.Text = "SONG KIẾM: TẮT"

        Auto_Quest_Yama_1 = false
        Auto_Quest_Yama_2 = false
        Auto_Quest_Yama_3 = false

        Auto_Quest_Tushita_1 = false
        Auto_Quest_Tushita_2 = false
        Auto_Quest_Tushita_3 = false
    end
end)


-- ===========================================================================
-- [ TRANG BỊ TUSHITA / YAMA ]
-- ===========================================================================

spawn(function()
    while wait() do
        pcall(function()
            if _G.Auto_DualKatana then
                if game.Players.LocalPlayer.Character:FindFirstChild("Tushita")
                or (game.Players.LocalPlayer.Backpack:FindFirstChild("Tushita")
                or (game.Players.LocalPlayer.Character:FindFirstChild("Yama")
                or game.Players.LocalPlayer.Backpack:FindFirstChild("Yama"))) then

                    if game.Players.LocalPlayer.Character:FindFirstChild("Tushita")
                    or game.Players.LocalPlayer.Backpack:FindFirstChild("Tushita") then

                        if game.Players.LocalPlayer.Backpack:FindFirstChild("Tushita") then
                            EquipTool("Tushita")
                        end

                    elseif (
                        game.Players.LocalPlayer.Character:FindFirstChild("Yama")
                        or game.Players.LocalPlayer.Backpack:FindFirstChild("Yama")
                    )
                    and game.Players.LocalPlayer.Backpack:FindFirstChild("Yama") then

                        EquipTool("Yama")
                    end
                else
                    game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(
                        "LoadItem",
                        "Tushita"
                    )
                end
            end
        end)
    end
end)


-- ===========================================================================
-- [ KIỂM TRA ALUCARD FRAGMENT / CDK QUEST ]
-- ===========================================================================

spawn(function()
    while wait() do
        pcall(function()
            if _G.Auto_DualKatana then
                if GetMaterial("Alucard Fragment") ~= 0 then
                    if GetMaterial("Alucard Fragment") ~= 1 then
                        if GetMaterial("Alucard Fragment") ~= 2 then
                            if GetMaterial("Alucard Fragment") ~= 3 then
                                if GetMaterial("Alucard Fragment") ~= 4 then
                                    if GetMaterial("Alucard Fragment") ~= 5 then
                                        if GetMaterial("Alucard Fragment") == 6 then
                                            if game:GetService("Workspace").Enemies:FindFirstChild(
                                                "Cursed Skeleton Boss [Lv. 2025] [Boss]"
                                            )
                                            or game:GetService("Workspace").ReplicatedStorage:FindFirstChild(
                                                "Cursed Skeleton Boss [Lv. 2025] [Boss]"
                                            ) then

                                                Auto_Quest_Yama_1 = false
                                                Auto_Quest_Yama_2 = false
                                                Auto_Quest_Yama_3 = false
                                                Auto_Quest_Tushita_1 = false
                                                Auto_Quest_Tushita_2 = false
                                                Auto_Quest_Tushita_3 = false

                                                if game:GetService("Workspace").Enemies:FindFirstChild(
                                                    "Cursed Skeleton Boss [Lv. 2025] [Boss]"
                                                )
                                                or game:GetService("Workspace").Enemies:FindFirstChild(
                                                    "Cursed Skeleton [Lv. 2200]"
                                                ) then

                                                    local v768, v769, v770 = pairs(
                                                        game:GetService("Workspace").Enemies:GetChildren()
                                                    )

                                                    while true do
                                                        local v771
                                                        v770, v771 = v768(v769, v770)

                                                        if v770 == nil then
                                                            break
                                                        end

                                                        if (
                                                            v771.Name == "Cursed Skeleton Boss"
                                                            or v771.Name == "Cursed Skeleton"
                                                        )
                                                        and v771.Humanoid.Health > 0 then

                                                            EquipTool(Sword)

                                                            local _mc771 =
                                                                v771.HumanoidRootPart.CFrame * pos

                                                            if (
                                                                _mc771.Position -
                                                                game.Players.LocalPlayer.Character
                                                                    .HumanoidRootPart.Position
                                                            ).Magnitude > 5 then
                                                                BKP(_mc771)
                                                            end

                                                            v771.HumanoidRootPart.Size =
                                                                Vector3.new(60, 60, 60)

                                                            v771.HumanoidRootPart.Transparency = 1
                                                            v771.Humanoid.JumpPower = 0
                                                            v771.Humanoid.WalkSpeed = 0
                                                            v771.HumanoidRootPart.CanCollide = false

                                                            bringmob = true
                                                            FarmPos = v771.HumanoidRootPart.CFrame
                                                            MonFarm = v771.Name
                                                        end
                                                    end
                                                end

                                            elseif (
                                                CFrame.new(
                                                    -12361.7060546875,
                                                    603.3547973632812,
                                                    -6550.5341796875
                                                ).Position -
                                                game.Players.LocalPlayer.Character
                                                    .HumanoidRootPart.Position
                                            ).Magnitude > 100 then

                                                Tween2(CFrame.new(
                                                    -12361.7060546875,
                                                    603.3547973632812,
                                                    -6550.5341796875
                                                ))

                                            else
                                                game:GetService("ReplicatedStorage")
                                                    .Remotes.CommF_:InvokeServer(
                                                        "CDKQuest",
                                                        "Progress",
                                                        "Good"
                                                    )

                                                wait(1)

                                                game:GetService("ReplicatedStorage")
                                                    .Remotes.CommF_:InvokeServer(
                                                        "CDKQuest",
                                                        "Progress",
                                                        "Evil"
                                                    )

                                                wait(1)

                                                Tween2(CFrame.new(
                                                    -12361.7060546875,
                                                    603.3547973632812,
                                                    -6550.5341796875
                                                ))

                                                wait(1.5)

                                                game:GetService("VirtualInputManager"):SendKeyEvent(
                                                    true,
                                                    "E",
                                                    false,
                                                    game
                                                )

                                                wait(1.5)

                                                Tween2(CFrame.new(
                                                    -12253.5419921875,
                                                    598.8999633789062,
                                                    -6546.8388671875
                                                ))
                                            end
                                        end
                                    else
                                        Auto_Quest_Yama_1 = false
                                        Auto_Quest_Yama_2 = false
                                        Auto_Quest_Yama_3 = false
                                        Auto_Quest_Tushita_1 = false
                                        Auto_Quest_Tushita_2 = false
                                        Auto_Quest_Tushita_3 = true

                                        game:GetService("ReplicatedStorage")
                                            .Remotes.CommF_:InvokeServer(
                                                "CDKQuest",
                                                "Progress",
                                                "Good"
                                            )

                                        game:GetService("ReplicatedStorage")
                                            .Remotes.CommF_:InvokeServer(
                                                "CDKQuest",
                                                "Progress",
                                                "Evil"
                                            )

                                        game:GetService("ReplicatedStorage")
                                            .Remotes.CommF_:InvokeServer(
                                                "CDKQuest",
                                                "StartTrial",
                                                "Good"
                                            )
                                    end
                                else
                                    Auto_Quest_Yama_1 = false
                                    Auto_Quest_Yama_2 = false
                                    Auto_Quest_Yama_3 = false
                                    Auto_Quest_Tushita_1 = false
                                    Auto_Quest_Tushita_2 = true
                                    Auto_Quest_Tushita_3 = false

                                    game:GetService("ReplicatedStorage")
                                        .Remotes.CommF_:InvokeServer(
                                            "CDKQuest",
                                            "Progress",
                                            "Good"
                                        )

                                    game:GetService("ReplicatedStorage")
                                        .Remotes.CommF_:InvokeServer(
                                            "CDKQuest",
                                            "StartTrial",
                                            "Good"
                                        )
                                end
                            else
                                Auto_Quest_Yama_1 = false
                                Auto_Quest_Yama_2 = false
                                Auto_Quest_Yama_3 = false
                                Auto_Quest_Tushita_1 = true
                                Auto_Quest_Tushita_2 = false
                                Auto_Quest_Tushita_3 = false

                                game:GetService("ReplicatedStorage")
                                    .Remotes.CommF_:InvokeServer(
                                        "CDKQuest",
                                        "Progress",
                                        "Good"
                                    )

                                game:GetService("ReplicatedStorage")
                                    .Remotes.CommF_:InvokeServer(
                                        "CDKQuest",
                                        "StartTrial",
                                        "Good"
                                    )
                            end
                        else
                            Auto_Quest_Yama_1 = false
                            Auto_Quest_Yama_2 = false
                            Auto_Quest_Yama_3 = true
                            Auto_Quest_Tushita_1 = false
                            Auto_Quest_Tushita_2 = false
                            Auto_Quest_Tushita_3 = false

                            game:GetService("ReplicatedStorage")
                                .Remotes.CommF_:InvokeServer(
                                    "CDKQuest",
                                    "Progress",
                                    "Evil"
                                )

                            game:GetService("ReplicatedStorage")
                                .Remotes.CommF_:InvokeServer(
                                    "CDKQuest",
                                    "StartTrial",
                                    "Evil"
                                )
                        end
                    else
                        Auto_Quest_Yama_1 = false
                        Auto_Quest_Yama_2 = true
                        Auto_Quest_Yama_3 = false
                        Auto_Quest_Tushita_1 = false
                        Auto_Quest_Tushita_2 = false
                        Auto_Quest_Tushita_3 = false

                        game:GetService("ReplicatedStorage")
                            .Remotes.CommF_:InvokeServer(
                                "CDKQuest",
                                "Progress",
                                "Evil"
                            )

                        game:GetService("ReplicatedStorage")
                            .Remotes.CommF_:InvokeServer(
                                "CDKQuest",
                                "StartTrial",
                                "Evil"
                            )
                    end
                else
                    Auto_Quest_Yama_1 = true
                    Auto_Quest_Yama_2 = false
                    Auto_Quest_Yama_3 = false
                    Auto_Quest_Tushita_1 = false
                    Auto_Quest_Tushita_2 = false
                    Auto_Quest_Tushita_3 = false

                    game:GetService("ReplicatedStorage")
                        .Remotes.CommF_:InvokeServer(
                            "CDKQuest",
                            "Progress",
                            "Evil"
                        )

                    game:GetService("ReplicatedStorage")
                        .Remotes.CommF_:InvokeServer(
                            "CDKQuest",
                            "StartTrial",
                            "Evil"
                        )
                end
            end
        end)
    end
end)
-- ===========================================================================
-- [ SONG KIẾM / CURSED DUAL KATANA - PHẦN 2 ]
-- ===========================================================================


-- ===========================================================================
-- [ AUTO QUEST YAMA 1 ]
-- ===========================================================================

spawn(function()
    while wait() do
        if Auto_Quest_Yama_1 then
            pcall(function()
                if game:GetService("Workspace").Enemies:FindFirstChild("Mythological Pirate") then
                    local v772, v773, v774 = pairs(
                        game:GetService("Workspace").Enemies:GetChildren()
                    )

                    while true do
                        local v775

                        v774, v775 = v772(v773, v774)

                        if v774 == nil then
                            break
                        end

                        if v775.Name == "Mythological Pirate" then
                            repeat
                                wait()

                                Tween2(
                                    v775.HumanoidRootPart.CFrame *
                                    CFrame.new(0, 0, -2)
                                )

                            until _G.Auto_DualKatana == false
                            or Auto_Quest_Yama_1 == false

                            game:GetService("ReplicatedStorage")
                                .Remotes.CommF_:InvokeServer(
                                    "CDKQuest",
                                    "StartTrial",
                                    "Evil"
                                )
                        end
                    end
                else
                    Tween2(
                        CFrame.new(
                            -13451.46484375,
                            543.712890625,
                            -6961.0029296875
                        )
                    )
                end
            end)
        end
    end
end)


-- ===========================================================================
-- [ AUTO QUEST YAMA 2 ]
-- ===========================================================================

spawn(function()
    while wait() do
        pcall(function()
            if Auto_Quest_Yama_2 then
                local v776, v777, v778 = pairs(
                    game:GetService("Workspace").Enemies:GetChildren()
                )

                while true do
                    local v779

                    v778, v779 = v776(v777, v778)

                    if v778 == nil then
                        break
                    end

                    if v779:FindFirstChild("HazeESP") then
                        v779.HazeESP.Size = UDim2.new(
                            50,
                            50,
                            50,
                            50
                        )

                        v779.HazeESP.MaxDistance = "inf"
                    end
                end

                local v780, v781, v782 = pairs(
                    game:GetService("ReplicatedStorage"):GetChildren()
                )

                while true do
                    local v783

                    v782, v783 = v780(v781, v782)

                    if v782 == nil then
                        break
                    end

                    if v783:FindFirstChild("HazeESP") then
                        v783.HazeESP.Size = UDim2.new(
                            50,
                            50,
                            50,
                            50
                        )

                        v783.HazeESP.MaxDistance = "inf"
                    end
                end

                local v789, v790, v791 = pairs(
                    game:GetService("Workspace").Enemies:GetChildren()
                )

                while true do
                    local v792

                    v791, v792 = v789(v790, v791)

                    if v791 == nil then
                        return
                    end

                    if v792:FindFirstChild("HazeESP") then
                        repeat
                            wait()

                            if (
                                v792.HumanoidRootPart.Position -
                                game.Players.LocalPlayer.Character
                                    .HumanoidRootPart.Position
                            ).Magnitude <= 2000 then

                                EquipTool(Sword)

                                local _mc69 =
                                    v792.HumanoidRootPart.CFrame * Pos

                                if (
                                    v792.HumanoidRootPart.CFrame.Position -
                                    game.Players.LocalPlayer.Character
                                        .HumanoidRootPart.Position
                                ).Magnitude > 5 then

                                    BKP(_mc69)
                                end

                                v792.HumanoidRootPart.Size =
                                    Vector3.new(60, 60, 60)

                                v792.HumanoidRootPart.Transparency = 1
                                v792.Humanoid.JumpPower = 0
                                v792.Humanoid.WalkSpeed = 0
                                v792.HumanoidRootPart.CanCollide = false

                                FarmPos = v792.HumanoidRootPart.CFrame
                                MonFarm = v792.Name

                                if v792.Humanoid.Health <= 0
                                and v792.Humanoid:FindFirstChild("Animator") then

                                    v792.Humanoid.Animator:Destroy()
                                end
                            else
                                local _mc70 =
                                    v792.HumanoidRootPart.CFrame * Pos

                                if (
                                    v792.HumanoidRootPart.CFrame.Position -
                                    game.Players.LocalPlayer.Character
                                        .HumanoidRootPart.Position
                                ).Magnitude > 5 then

                                    BKP(_mc70)
                                end
                            end

                        until _G.Auto_DualKatana == false
                        or Auto_Quest_Yama_2 == false
                        or not v792.Parent
                        or v792.Humanoid.Health <= 0
                        or not v792:FindFirstChild("HazeESP")
                    end
                end
            end
        end)
    end
end)


-- ===========================================================================
-- [ AUTO QUEST YAMA 3 ]
-- ===========================================================================

spawn(function()
    while wait() do
        if Auto_Quest_Yama_3 then
            pcall(function()
                if game.Players.LocalPlayer.Backpack:FindFirstChild(
                    "Hallow Essence"
                ) then

                    Tween2(
                        game:GetService("Workspace")
                            .Map["Haunted Castle"]
                            .Summoner.Detection.CFrame
                    )
                end

                if not game:GetService("Workspace")
                    .Map:FindFirstChild("HellDimension") then

                    if game:GetService("Workspace")
                        .Enemies:FindFirstChild("Soul Reaper")
                    or game.ReplicatedStorage:FindFirstChild(
                        "Soul Reaper [Lv. 2100] [Raid Boss]"
                    ) then

                        if game:GetService("Workspace")
                            .Enemies:FindFirstChild("Soul Reaper") then

                            local v797, v798, v799 = pairs(
                                game:GetService("Workspace")
                                    .Enemies:GetChildren()
                            )

                            while true do
                                local v800

                                v799, v800 = v797(v798, v799)

                                if v799 == nil then
                                    break
                                end

                                if v800.Name == "Soul Reaper"
                                and v800.Humanoid.Health > 0 then

                                    repeat
                                        wait()

                                        local _mc71 =
                                            v800.HumanoidRootPart.CFrame * Pos

                                        if (
                                            v800.HumanoidRootPart.CFrame.Position -
                                            game.Players.LocalPlayer.Character
                                                .HumanoidRootPart.Position
                                        ).Magnitude > 5 then

                                            BKP(_mc71)
                                        end

                                    until _G.Auto_DualKatana == false
                                    or Auto_Quest_Yama_3 == false
                                    or game:GetService("Workspace")
                                        .Map:FindFirstChild("HellDimension")
                                end
                            end
                        else
                            Tween2(
                                CFrame.new(
                                    -9570.033203125,
                                    315.9346923828125,
                                    6726.89306640625
                                )
                            )
                        end
                    else
                        game:GetService("ReplicatedStorage")
                            .Remotes.CommF_:InvokeServer(
                                "Bones",
                                "Buy",
                                1,
                                1
                            )
                    end

                    return
                end

                wait()

                if not (
                    game:GetService("Workspace")
                        .Enemies:FindFirstChild(
                            "Cursed Skeleton [Lv. 2200]"
                        )
                    or game:GetService("Workspace")
                        .Enemies:FindFirstChild(
                            "Cursed Skeleton [Lv. 2200] [Boss]"
                        )
                    or game:GetService("Workspace")
                        .Enemies:FindFirstChild(
                            "Hell's Messenger [Lv. 2200] [Boss]"
                        )
                ) then

                    wait(5)

                    Tween2(
                        game:GetService("Workspace")
                            .Map.HellDimension.Torch1.CFrame
                    )

                    wait(1.5)

                    game:GetService("VirtualInputManager"):SendKeyEvent(
                        true,
                        "E",
                        false,
                        game
                    )

                    wait(1.5)

                    Tween2(
                        game:GetService("Workspace")
                            .Map.HellDimension.Torch2.CFrame
                    )

                    wait(1.5)

                    game:GetService("VirtualInputManager"):SendKeyEvent(
                        true,
                        "E",
                        false,
                        game
                    )

                    wait(1.5)

                    Tween2(
                        game:GetService("Workspace")
                            .Map.HellDimension.Torch3.CFrame
                    )

                    wait(1.5)

                    game:GetService("VirtualInputManager"):SendKeyEvent(
                        true,
                        "E",
                        false,
                        game
                    )

                    wait(1.5)

                    Tween2(
                        game:GetService("Workspace")
                            .Map.HellDimension.Exit.CFrame
                    )
                end
            end)
        end
    end
end)
FarmItemBoss(function() return _G.Auto_PoleV1 end, "Thunder God", CFrame.new(-7748.0185546875,5606.80615234375,-2305.898681640625), 50)
FarmItemBoss(function() return _G.Auto_Saw end, "The Saw", CFrame.new(-690.33081054688,15.09425163269,1582.2380371094), 50)
FarmItemBoss(function() return _G.Auto_Warden end, "Chief Warden", CFrame.new(5186.14697265625,24.86684226989746,832.1885375976562), 50)
-- ===========================================================================
-- AUTO CANVANDER
-- ===========================================================================

local CanvanderPosition = CFrame.new(
    5311.07421875,
    426.0243835449219,
    165.12762451171875
)

task.spawn(function()
    while task.wait() do
        if _G.Auto_Canvander then
            pcall(function()
                if Workspace.Enemies:FindFirstChild("Beautiful Pirate") then
                    for _, BeautifulPirate in pairs(Workspace.Enemies:GetChildren()) do
                        if BeautifulPirate.Name == "Beautiful Pirate"
                        and BeautifulPirate:FindFirstChild("Humanoid")
                        and BeautifulPirate:FindFirstChild("HumanoidRootPart")
                        and BeautifulPirate.Humanoid.Health > 0 then

                            repeat
                                task.wait(_G.Fast_Delay)

                                AutoHaki()

                                SelectWeapon = FindWeaponByType(SelectWeaponType)

                                EquipTool(SelectWeapon)

                                BeautifulPirate.HumanoidRootPart.CanCollide = false

                                BeautifulPirate.Humanoid.WalkSpeed = 0

                                BeautifulPirate.HumanoidRootPart.Size = Vector3.new(
                                    50,
                                    50,
                                    50
                                )

                                local BossPosition =
                                    BeautifulPirate.HumanoidRootPart.CFrame * Pos

                                HoldAboveBoss(BossPosition)

                            until not _G.Auto_Canvander
                            or not BeautifulPirate.Parent
                            or BeautifulPirate.Humanoid.Health <= 0
                        end
                    end
                else
                    Tween2(CanvanderPosition)

                    local ReplicatedBoss =
                        ReplicatedStorage:FindFirstChild("Beautiful Pirate")

                    if ReplicatedBoss
                    and ReplicatedBoss:FindFirstChild("HumanoidRootPart") then

                        local BossPosition =
                            ReplicatedBoss.HumanoidRootPart.CFrame * Pos

                        HoldAboveBoss(BossPosition)
                    end
                end
            end)
        end
    end
end)
-- ===========================================================================
-- AUTO MŨ LÍNH NGỰ LÂM / MUSKETEER HAT
-- ===========================================================================

task.spawn(function()
    while task.wait(0.1) do
        if _G.Auto_MusketeerHat then
            pcall(function()
                local CitizenProgress =
                    ReplicatedStorage.Remotes.CommF_:InvokeServer(
                        "CitizenQuestProgress"
                    )

                local QuestGui =
                    Player.PlayerGui.Main.Quest

                local QuestTitle =
                    QuestGui.Container.QuestTitle.Title.Text

                if Player.Data.Level.Value < 1800
                or CitizenProgress.KilledBandits ~= false then

                    if Player.Data.Level.Value < 1800
                    or CitizenProgress.KilledBoss ~= false then

                        if Player.Data.Level.Value >= 1800
                        and ReplicatedStorage.Remotes.CommF_:InvokeServer(
                            "CitizenQuestProgress",
                            "Citizen"
                        ) == 2 then

                            Tween2(
                                CFrame.new(
                                    -12512.138671875,
                                    340.39279174805,
                                    -9872.8203125
                                )
                            )
                        end

                    elseif QuestGui.Visible
                    and string.find(
                        QuestTitle,
                        "Captain Elephant"
                    ) then

                        if Workspace.Enemies:FindFirstChild(
                            "Captain Elephant"
                        ) then

                            for _, CaptainElephant in pairs(
                                Workspace.Enemies:GetChildren()
                            ) do

                                if CaptainElephant.Name == "Captain Elephant"
                                and CaptainElephant:FindFirstChild("Humanoid")
                                and CaptainElephant:FindFirstChild(
                                    "HumanoidRootPart"
                                )
                                and CaptainElephant.Humanoid.Health > 0 then

                                    local OldCFrameElephant =
                                        CaptainElephant.HumanoidRootPart.CFrame

                                    repeat
                                        task.wait(_G.Fast_Delay)

                                        pcall(function()
                                            SelectWeapon =
                                                FindWeaponByType(
                                                    SelectWeaponType
                                                )

                                            EquipTool(SelectWeapon)

                                            AutoHaki()

                                            CaptainElephant
                                                .HumanoidRootPart
                                                .CanCollide = false

                                            CaptainElephant
                                                .HumanoidRootPart
                                                .Size = Vector3.new(
                                                    50,
                                                    50,
                                                    50
                                                )

                                            local BossPosition =
                                                CaptainElephant
                                                    .HumanoidRootPart
                                                    .CFrame * Pos

                                            HoldAboveBoss(BossPosition)

                                            CaptainElephant
                                                .HumanoidRootPart
                                                .CanCollide = false

                                            CaptainElephant
                                                .HumanoidRootPart
                                                .CFrame =
                                                OldCFrameElephant
                                        end)

                                    until not _G.Auto_MusketeerHat
                                    or not CaptainElephant.Parent
                                    or CaptainElephant.Humanoid.Health <= 0
                                    or QuestGui.Visible == false
                                end
                            end

                        else
                            Tween2(
                                CFrame.new(
                                    -13374.889648438,
                                    421.27752685547,
                                    -8225.208984375
                                )
                            )
                        end

                    else
                        local CitizenPosition =
                            CFrame.new(
                                -12443.8671875,
                                332.40396118164,
                                -7675.4892578125
                            )

                        Tween2(CitizenPosition)

                        if (
                            CitizenPosition.Position
                            - Player.Character
                                .HumanoidRootPart.Position
                        ).Magnitude <= 4 then

                            task.wait(1.5)

                            ReplicatedStorage.Remotes.CommF_:InvokeServer(
                                "CitizenQuestProgress",
                                "Citizen"
                            )
                        end
                    end

                elseif QuestGui.Visible
                and string.find(
                    QuestTitle,
                    "Forest Pirate"
                )
                and string.find(
                    QuestTitle,
                    "50"
                ) then

                    if Workspace.Enemies:FindFirstChild(
                        "Forest Pirate"
                    ) then

                        for _, ForestPirate in pairs(
                            Workspace.Enemies:GetChildren()
                        ) do

                            if ForestPirate.Name == "Forest Pirate"
                            and ForestPirate:FindFirstChild("Humanoid")
                            and ForestPirate:FindFirstChild(
                                "HumanoidRootPart"
                            )
                            and ForestPirate.Humanoid.Health > 0 then

                                repeat
                                    task.wait(_G.Fast_Delay)

                                    pcall(function()
                                        SelectWeapon =
                                            FindWeaponByType(
                                                SelectWeaponType
                                            )

                                        EquipTool(SelectWeapon)

                                        AutoHaki()

                                        ForestPirate
                                            .HumanoidRootPart
                                            .Size = Vector3.new(
                                                50,
                                                50,
                                                50
                                            )

                                        ForestPirate
                                            .HumanoidRootPart
                                            .CanCollide = false

                                        local MobPosition =
                                            ForestPirate
                                                .HumanoidRootPart
                                                .CFrame * Pos

                                        HoldAboveBoss(MobPosition)

                                        PosMon =
                                            ForestPirate
                                                .HumanoidRootPart
                                                .CFrame

                                        MonFarm =
                                            ForestPirate.Name

                                        bringmob = true
                                    end)

                                until not _G.Auto_MusketeerHat
                                or not ForestPirate.Parent
                                or ForestPirate.Humanoid.Health <= 0
                                or QuestGui.Visible == false

                                bringmob = false
                            end
                        end

                    else
                        bringmob = false

                        Tween2(
                            CFrame.new(
                                -13206.452148438,
                                425.89199829102,
                                -7964.5537109375
                            )
                        )
                    end

                else
                    local CitizenQuestPosition =
                        CFrame.new(
                            -12443.8671875,
                            332.40396118164,
                            -7675.4892578125
                        )

                    Tween2(CitizenQuestPosition)

                    if (
                        CitizenQuestPosition.Position
                        - Player.Character
                            .HumanoidRootPart.Position
                    ).Magnitude <= 30 then

                        task.wait(1.5)

                        ReplicatedStorage.Remotes.CommF_:InvokeServer(
                            "StartQuest",
                            "CitizenQuest",
                            1
                        )
                    end
                end
            end)
        end
    end
end)
-- ===========================================================================
-- AUTO HAKI QUAN SÁT V2
-- ===========================================================================

task.spawn(function()
    while task.wait() do
        if _G.Auto_ObservationV2 then
            pcall(function()
                local CitizenProgress =
                    ReplicatedStorage.Remotes.CommF_:InvokeServer(
                        "CitizenQuestProgress",
                        "Citizen"
                    )

                if CitizenProgress ~= 3 then
                    _G.Auto_MusketeerHat = true

                else
                    _G.Auto_MusketeerHat = false

                    local Backpack = Player.Backpack

                    local HasBanana =
                        Backpack:FindFirstChild("Banana")

                    local HasApple =
                        Backpack:FindFirstChild("Apple")

                    local HasPineapple =
                        Backpack:FindFirstChild("Pineapple")

                    if HasBanana
                    and HasApple
                    and HasPineapple then

                        local CitizenPosition =
                            CFrame.new(
                                -12444.78515625,
                                332.40396118164,
                                -7673.1806640625
                            )

                        repeat
                            Tween2(CitizenPosition)

                            task.wait()

                        until not _G.Auto_ObservationV2
                        or (
                            Player.Character
                                .HumanoidRootPart.Position
                            - CitizenPosition.Position
                        ).Magnitude <= 10

                        task.wait(0.5)

                        ReplicatedStorage.Remotes.CommF_:InvokeServer(
                            "CitizenQuestProgress",
                            "Citizen"
                        )

                    elseif Backpack:FindFirstChild("Fruit Bowl")
                    or Player.Character:FindFirstChild(
                        "Fruit Bowl"
                    ) then

                        local HungryManPosition =
                            CFrame.new(
                                -10920.125,
                                624.20275878906,
                                -10266.995117188
                            )

                        repeat
                            Tween2(HungryManPosition)

                            task.wait()

                        until not _G.Auto_ObservationV2
                        or (
                            Player.Character
                                .HumanoidRootPart.Position
                            - HungryManPosition.Position
                        ).Magnitude <= 10

                        task.wait(0.5)

                        ReplicatedStorage.Remotes.CommF_:InvokeServer(
                            "KenTalk2",
                            "Start"
                        )

                        task.wait(1)

                        ReplicatedStorage.Remotes.CommF_:InvokeServer(
                            "KenTalk2",
                            "Buy"
                        )

                    else
                        for _, FruitItem in pairs(
                            Workspace:GetDescendants()
                        ) do

                            if FruitItem.Name == "Apple"
                            or FruitItem.Name == "Banana"
                            or FruitItem.Name == "Pineapple" then

                                if FruitItem:IsA("Tool")
                                and FruitItem:FindFirstChild(
                                    "Handle"
                                ) then

                                    Tween2(
                                        FruitItem.Handle.CFrame
                                    )
                                end
                            end
                        end
                    end
                end
            end)
        end
    end
end)
task.spawn(function()
    while task.wait() do
        if AutoHallowSycthe then
            pcall(function()
                local enemies=Workspace:FindFirstChild("Enemies")
                local boss=enemies and enemies:FindFirstChild("Soul Reaper")
                if boss and boss:FindFirstChild("Humanoid") and boss:FindFirstChild("HumanoidRootPart") and boss.Humanoid.Health>0 then
                    repeat
                        task.wait(_G.Fast_Delay)
                        AutoHaki()
                        SelectWeapon=FindWeaponByType(SelectWeaponType)
                        EquipTool(SelectWeapon)
                        boss.HumanoidRootPart.Size=Vector3.new(60,60,60)
                        boss.HumanoidRootPart.Transparency=1
                        HoldAboveBoss(boss.HumanoidRootPart.CFrame * Pos)
                        if sethiddenproperty then sethiddenproperty(Player,"SimulationRadius",math.huge) end
                    until not AutoHallowSycthe or not boss.Parent or boss.Humanoid.Health<=0
                elseif Player.Backpack:FindFirstChild("Hallow Essence") or Player.Character:FindFirstChild("Hallow Essence") then
                    Tween2(CFrame.new(-8932.322265625,146.83154296875,6062.55078125))
                    EquipTool("Hallow Essence")
                else
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("Bones","Buy",1,1)
                end
            end)
        end
    end
end)

task.spawn(function()
    while task.wait() do
        if _G.Auto_Saber and Player.Data.Level.Value >= 200 then
            pcall(function()
                local jungle=Workspace.Map.Jungle
                if jungle.Final.Part.Transparency ~= 0 then
                    local enemies=Workspace:FindFirstChild("Enemies")
                    local boss=enemies and enemies:FindFirstChild("Saber Expert")
                    if boss and boss:FindFirstChild("Humanoid") and boss:FindFirstChild("HumanoidRootPart") and boss.Humanoid.Health>0 then
                        repeat
                            task.wait(_G.Fast_Delay)
                            AutoHaki()
                            SelectWeapon=FindWeaponByType(SelectWeaponType)
                            EquipTool(SelectWeapon)
                            boss.HumanoidRootPart.Size=Vector3.new(60,60,60)
                            boss.HumanoidRootPart.Transparency=1
                            boss.Humanoid.JumpPower=0
                            boss.Humanoid.WalkSpeed=0
                            boss.HumanoidRootPart.CanCollide=false
                            HoldAboveBoss(boss.HumanoidRootPart.CFrame * Pos)
                        until not _G.Auto_Saber or not boss.Parent or boss.Humanoid.Health<=0
                        if boss.Humanoid.Health<=0 then
                            ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress","PlaceRelic")
                        end
                    end
                elseif jungle.QuestPlates.Door.Transparency ~= 0 then
                    if Workspace.Map.Desert.Burn.Part.Transparency ~= 0 then
                        if ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress","SickMan")==0 then
                            local rich=ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress","RichSon")
                            if rich==1 then
                                ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress","RichSon")
                                task.wait(.5)
                                EquipTool("Relic")
                                Tween2(CFrame.new(-1404.91504,29.9773273,3.80598116))
                            else
                                local enemies=Workspace:FindFirstChild("Enemies")
                                local boss=enemies and enemies:FindFirstChild("Mob Leader")
                                if boss and boss:FindFirstChild("Humanoid") and boss:FindFirstChild("HumanoidRootPart") and boss.Humanoid.Health>0 then
                                    repeat
                                        task.wait(_G.Fast_Delay)
                                        AutoHaki()
                                        SelectWeapon=FindWeaponByType(SelectWeaponType)
                                        EquipTool(SelectWeapon)
                                        boss.HumanoidRootPart.CanCollide=false
                                        boss.Humanoid.WalkSpeed=0
                                        boss.HumanoidRootPart.Size=Vector3.new(60,60,60)
                                        HoldAboveBoss(boss.HumanoidRootPart.CFrame * Pos)
                                    until not _G.Auto_Saber or not boss.Parent or boss.Humanoid.Health<=0
                                else
                                    Tween2(CFrame.new(-2967.59521,-4.91089821,5328.70703))
                                end
                            end
                        else
                            ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress","GetCup")
                            task.wait(.5)
                            EquipTool("Cup")
                            task.wait(.5)
                            local cup=Player.Character:FindFirstChild("Cup")
                            if cup then ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress","FillCup",cup) end
                            ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress","SickMan")
                        end
                    elseif Player.Backpack:FindFirstChild("Torch") or Player.Character:FindFirstChild("Torch") then
                        EquipTool("Torch")
                        Tween2(CFrame.new(1114.61475,5.04679728,4350.22803))
                    else
                        Tween2(CFrame.new(-1610.00757,11.5049858,164.001587))
                    end
                else
                    local plates=jungle.QuestPlates
                    for i=1,5 do
                        if not _G.Auto_Saber then break end
                        local plate=plates:FindFirstChild("Plate"..i)
                        if plate and plate:FindFirstChild("Button") then
                            Player.Character.HumanoidRootPart.CFrame=plate.Button.CFrame
                            task.wait(1)
                        end
                    end
                end
            end)
        end
    end
end)
-- ===========================================================================
-- AUTO SKULL GUITAR
-- ===========================================================================

local Quest2 = false
local Quest3 = false
local Quest4 = false

task.spawn(function()
    while task.wait() do
        pcall(function()
            if _G.Auto_SkullGuitar
            and GetWeaponInventory("Skull Guitar") == false then

                local Character = Player.Character

                if not Character then
                    return
                end

                local HumanoidRootPart =
                    Character:FindFirstChild("HumanoidRootPart")

                if not HumanoidRootPart then
                    return
                end

                local SkullGuitarPosition =
                    CFrame.new(
                        -9681.458984375,
                        6.139880657196045,
                        6341.3720703125
                    )

                if (
                    SkullGuitarPosition.Position
                    - HumanoidRootPart.Position
                ).Magnitude > 5000 then

                    Tween2(SkullGuitarPosition)

                elseif Workspace.NPCs:FindFirstChild(
                    "Skeleton Machine"
                ) then

                    ReplicatedStorage.Remotes.CommF_:InvokeServer(
                        "soulGuitarBuy",
                        true
                    )

                elseif Workspace.Map["Haunted Castle"]
                    .Candle1.Transparency ~= 0 then

                    local GraveStoneResult =
                        ReplicatedStorage.Remotes.CommF_:InvokeServer(
                            "gravestoneEvent",
                            2
                        )

                    if type(GraveStoneResult) == "string"
                    and string.find(
                        GraveStoneResult,
                        "Error"
                    ) then

                        Tween2(
                            CFrame.new(
                                -8653.2060546875,
                                140.98487854003906,
                                6160.033203125
                            )
                        )

                    elseif type(GraveStoneResult) == "string"
                    and string.find(
                        GraveStoneResult,
                        "Nothing"
                    ) then

                        -- Đợi điều kiện sự kiện / Full Moon.
                        -- Không di chuyển.

                    else
                        ReplicatedStorage.Remotes.CommF_:InvokeServer(
                            "gravestoneEvent",
                            2,
                            true
                        )
                    end

                elseif Workspace.Map["Haunted Castle"]
                    .Placard1.Left.Part.Transparency ~= 0 then

                    if Workspace.Map["Haunted Castle"]
                        .Tablet.Segment1:FindFirstChild(
                            "ClickDetector"
                        ) then

                        if Workspace.Map["Haunted Castle"]
                            ["Lab Puzzle"]
                            .ColorFloor.Model.Part1:FindFirstChild(
                                "ClickDetector"
                            ) then

                            Quest4 = true

                            local LabPosition =
                                CFrame.new(
                                    -9553.5986328125,
                                    65.62338256835938,
                                    6041.58837890625
                                )

                            repeat
                                task.wait()

                                Tween2(LabPosition)

                            until (
                                LabPosition.Position
                                - Player.Character
                                    .HumanoidRootPart.Position
                            ).Magnitude <= 3
                            or not _G.Auto_SkullGuitar

                            if not _G.Auto_SkullGuitar then
                                return
                            end

                            task.wait(1)

                            local ColorFloor =
                                Workspace.Map["Haunted Castle"]
                                ["Lab Puzzle"]
                                .ColorFloor.Model

                            Tween2(
                                ColorFloor.Part3.CFrame
                            )

                            task.wait(1)

                            fireclickdetector(
                                ColorFloor.Part3.ClickDetector
                            )

                            task.wait(1)

                            Tween2(
                                ColorFloor.Part4.CFrame
                            )

                            task.wait(1)

                            fireclickdetector(
                                ColorFloor.Part4.ClickDetector
                            )

                            task.wait(1)

                            fireclickdetector(
                                ColorFloor.Part4.ClickDetector
                            )

                            task.wait(1)

                            fireclickdetector(
                                ColorFloor.Part4.ClickDetector
                            )

                            task.wait(1)

                            Tween2(
                                ColorFloor.Part6.CFrame
                            )

                            task.wait(1)

                            fireclickdetector(
                                ColorFloor.Part6.ClickDetector
                            )

                            task.wait(1)

                            fireclickdetector(
                                ColorFloor.Part6.ClickDetector
                            )

                            task.wait(1)

                            Tween2(
                                ColorFloor.Part8.CFrame
                            )

                            task.wait(1)

                            fireclickdetector(
                                ColorFloor.Part8.ClickDetector
                            )

                            task.wait(1)

                            Tween2(
                                ColorFloor.Part10.CFrame
                            )

                            task.wait(1)

                            fireclickdetector(
                                ColorFloor.Part10.ClickDetector
                            )

                            task.wait(1)

                            fireclickdetector(
                                ColorFloor.Part10.ClickDetector
                            )

                            task.wait(1)

                            fireclickdetector(
                                ColorFloor.Part10.ClickDetector
                            )

                        else
                            Quest3 = true
                        end

                    else
                        if Workspace.NPCs:FindFirstChild(
                            "Ghost"
                        ) then

                            ReplicatedStorage.Remotes.CommF_:InvokeServer(
                                "GuitarPuzzleProgress",
                                "Ghost"
                            )
                        end

                        if Workspace.Enemies:FindFirstChild(
                            "Living Zombie"
                        ) then

                            for _, LivingZombie in pairs(
                                Workspace.Enemies:GetChildren()
                            ) do

                                if LivingZombie.Name == "Living Zombie"
                                and LivingZombie:FindFirstChild(
                                    "HumanoidRootPart"
                                )
                                and LivingZombie:FindFirstChild(
                                    "Humanoid"
                                )
                                and LivingZombie.Humanoid.Health > 0 then

                                    repeat
                                        task.wait(_G.Fast_Delay)

                                        AutoHaki()

                                        SelectWeapon =
                                            FindWeaponByType(
                                                SelectWeaponType
                                            )

                                        EquipTool(SelectWeapon)

                                        LivingZombie
                                            .HumanoidRootPart
                                            .Size = Vector3.new(
                                                60,
                                                60,
                                                60
                                            )

                                        LivingZombie
                                            .HumanoidRootPart
                                            .Transparency = 1

                                        LivingZombie
                                            .Humanoid
                                            .JumpPower = 0

                                        LivingZombie
                                            .Humanoid
                                            .WalkSpeed = 0

                                        LivingZombie
                                            .HumanoidRootPart
                                            .CanCollide = false

                                        LivingZombie
                                            .HumanoidRootPart
                                            .CFrame =
                                            Player.Character
                                            .HumanoidRootPart
                                            .CFrame
                                            * CFrame.new(
                                                0,
                                                20,
                                                0
                                            )

                                        local ZombieFarmPosition =
                                            CFrame.new(
                                                -10160.787109375,
                                                138.6616973876953,
                                                5955.03076171875
                                            )

                                        Tween2(
                                            ZombieFarmPosition
                                        )

                                        game:GetService(
                                            "VirtualUser"
                                        ):CaptureController()

                                        game:GetService(
                                            "VirtualUser"
                                        ):Button1Down(
                                            Vector2.new(
                                                1280,
                                                672
                                            )
                                        )

                                    until not _G.Auto_SkullGuitar
                                    or not LivingZombie.Parent
                                    or LivingZombie.Humanoid.Health <= 0
                                end
                            end

                        else
                            Tween2(
                                CFrame.new(
                                    -10160.787109375,
                                    138.6616973876953,
                                    5955.03076171875
                                )
                            )
                        end
                    end

                else
                    Quest2 = true

                    local PlacardPosition =
                        CFrame.new(
                            -8762.69140625,
                            176.84783935546875,
                            6171.3076171875
                        )

                    repeat
                        task.wait()

                        Tween2(
                            PlacardPosition
                        )

                    until (
                        PlacardPosition.Position
                        - Player.Character
                            .HumanoidRootPart.Position
                    ).Magnitude <= 3
                    or not _G.Auto_SkullGuitar

                    if not _G.Auto_SkullGuitar then
                        return
                    end

                    task.wait(1)

                    fireclickdetector(
                        Workspace.Map["Haunted Castle"]
                        .Placard7.Left.ClickDetector
                    )

                    task.wait(1)

                    fireclickdetector(
                        Workspace.Map["Haunted Castle"]
                        .Placard6.Left.ClickDetector
                    )

                    task.wait(1)

                    fireclickdetector(
                        Workspace.Map["Haunted Castle"]
                        .Placard5.Left.ClickDetector
                    )

                    task.wait(1)

                    fireclickdetector(
                        Workspace.Map["Haunted Castle"]
                        .Placard4.Right.ClickDetector
                    )

                    task.wait(1)

                    fireclickdetector(
                        Workspace.Map["Haunted Castle"]
                        .Placard3.Left.ClickDetector
                    )

                    task.wait(1)

                    fireclickdetector(
                        Workspace.Map["Haunted Castle"]
                        .Placard2.Right.ClickDetector
                    )

                    task.wait(1)

                    fireclickdetector(
                        Workspace.Map["Haunted Castle"]
                        .Placard1.Right.ClickDetector
                    )

                    task.wait(1)
                end
            end
        end)
    end
end)
-- ===========================================================================
-- AUTO BUDDY
-- ===========================================================================

local BuddySpawnPosition = CFrame.new(
    -731.2034301757812,
    381.5658874511719,
    -11198.4951171875
)

task.spawn(function()
    while task.wait() do
        if _G.Auto_Buddy then
            pcall(function()
                local Character = Player.Character

                if not Character then
                    StopBossFly()
                    return
                end

                local Root =
                    Character:FindFirstChild("HumanoidRootPart")

                local Humanoid =
                    Character:FindFirstChildOfClass("Humanoid")

                if not Root
                or not Humanoid
                or Humanoid.Health <= 0 then
                    StopBossFly()
                    return
                end

                local CakeQueen = nil

                for _, Enemy in pairs(
                    Workspace.Enemies:GetChildren()
                ) do
                    if Enemy.Name == "Cake Queen"
                    and Enemy:FindFirstChild("Humanoid")
                    and Enemy:FindFirstChild("HumanoidRootPart")
                    and Enemy.Humanoid.Health > 0 then
                        CakeQueen = Enemy
                        break
                    end
                end

                if CakeQueen then
                    repeat
                        task.wait(_G.Fast_Delay)

                        if not CakeQueen.Parent then
                            break
                        end

                        local BossHumanoid =
                            CakeQueen:FindFirstChild("Humanoid")

                        local BossRoot =
                            CakeQueen:FindFirstChild("HumanoidRootPart")

                        if not BossHumanoid
                        or not BossRoot
                        or BossHumanoid.Health <= 0 then
                            break
                        end

                        AutoHaki()

                        SelectWeapon =
                            FindWeaponByType(
                                SelectWeaponType
                            )

                        EquipTool(SelectWeapon)

                        BossRoot.CanCollide = false

                        BossHumanoid.WalkSpeed = 0

                        BossRoot.Size =
                            Vector3.new(
                                50,
                                50,
                                50
                            )

                        local BossPosition =
                            BossRoot.CFrame * Pos

                        HoldAboveBoss(BossPosition)

                    until not _G.Auto_Buddy
                    or not CakeQueen.Parent
                    or CakeQueen.Humanoid.Health <= 0

                    StopBossFly()

                else
                    StopBossFly()

                    local ReplicatedBoss =
                        ReplicatedStorage:FindFirstChild(
                            "Cake Queen"
                        )

                    if ReplicatedBoss
                    and ReplicatedBoss:FindFirstChild(
                        "HumanoidRootPart"
                    ) then

                        local ReplicatedPosition =
                            ReplicatedBoss
                            .HumanoidRootPart
                            .CFrame
                            * Pos

                        Tween2(ReplicatedPosition)

                    else
                        Tween2(BuddySpawnPosition)
                    end
                end
            end)
        else
            StopBossFly()
        end
    end
end)
-- Toggle Aim Bot (Tab PVP)
AimBotButton.MouseButton1Click:Connect(function()
    AimBotEnabled = not AimBotEnabled

    if not AimModule then
        pcall(function()
            AimModule = loadstring(game:HttpGet("https://raw.githubusercontent.com/pong100/Aim/refs/heads/main/ii"))()
        end)
    end

    if AimModule then
        pcall(function()
            AimModule:SetPlayerSilentAim(AimBotEnabled)
            AimModule:SetPrediction(AimBotEnabled)
            AimModule:SetAutoKen(AimBotEnabled)
            AimModule:SetZSkillorM1(AimBotEnabled)
        end)
    end

    if AimBotEnabled then
        AimBotButton.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
        AimBotButton.Text = "AIM BOT: BẬT"
    else
        AimBotButton.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
        AimBotButton.Text = "AIM BOT: TẮT"
    end
end)
