-- [[ NGIABAO HUB - REDZ HUB UI ]] --

local RedzLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/realredz/RedzLibV5/main/Source.lua"))()

-- Tạo Cửa Sổ Chính (Window)
local Window = RedzLib:MakeWindow({
    Title = "NGIABAO HUB",
    SubTitle = "by NgiaBao",
    SaveConfig = true,
    ConfigFolder = "NgiaBaoHubConfig"
})

-- Tạo Tab Mới
local MainTab = Window:CreateTab("Main", "automation")
local TeleportTab = Window:CreateTab("Teleport", "map")
local MiscTab = Window:CreateTab("Misc", "settings")

-- [[ PHẦN MAIN TAB ]] --
MainTab:CreateSection("Auto Farm")

local AutoFarmToggle = false
MainTab:CreateToggle({
    Name = "Auto Farm Level",
    Default = false,
    Callback = function(Value)
        AutoFarmToggle = Value
        spawn(function()
            while AutoFarmToggle do
                task.wait(0.1)
                -- Code Auto Farm của bạn bỏ vào đây
                -- Ví dụ: print("Đang farm...")
            end
        end)
    end
})

MainTab:CreateSlider({
    Name = "Tốc độ chạy (WalkSpeed)",
    Min = 16,
    Max = 250,
    Default = 16,
    Callback = function(Value)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
    end
})

-- [[ PHẦN TELEPORT TAB ]] --
TeleportTab:CreateSection("Di Chuyển Nhanh")

TeleportTab:CreateButton({
    Name = "Teleport tới Sea 1",
    Callback = function()
        -- Code dịch chuyển Sea 1
        print("Dịch chuyển tới Sea 1")
    end
})

TeleportTab:CreateButton({
    Name = "Teleport tới Sea 2",
    Callback = function()
        -- Code dịch chuyển Sea 2
        print("Dịch chuyển tới Sea 2")
    end
})

-- [[ PHẦN MISC TAB ]] --
MiscTab:CreateSection("Tính Năng Khác")

MiscTab:CreateButton({
    Name = "Mở Thùng Đồ (Open Inventory)",
    Callback = function()
        print("Đang mở kho đồ...")
    end
})

-- Thông báo khi Hub chạy thành công
RedzLib:SetTheme("Dark") -- Bạn có thể đổi thành "Light", "TokyoNight", v.v.