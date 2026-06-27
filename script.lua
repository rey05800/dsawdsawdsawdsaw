-- ==========================================================
-- JAWA BARAT HUB - SOUTH BRONX EXACT REPLICA UI & AUTO COOK
-- ==========================================================

if not game:IsLoaded() then 
    game.Loaded:Wait() 
end

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local CoreGui = game:GetService("CoreGui")

-- Bersihkan UI lama agar tidak menumpuk saat di-execute ulang
if CoreGui:FindFirstChild("JawaBaratHub") then
    CoreGui.JawaBaratHub:Destroy()
end

-- ==========================================================
-- PEMBUATAN INTERFACE (REPLICA JAWA HUB / image_7c4662.png)
-- ==========================================================
local JawaHub = Instance.New("ScreenGui")
JawaHub.Name = "JawaBaratHub"
JawaHub.Parent = CoreGui

local MainFrame = Instance.New("Frame")
MainFrame.Name = "Main"
MainFrame.Size = UDim2.new(0, 340, 0, 360)
MainFrame.Position = UDim2.new(0.5, -170, 0.5, -180)
MainFrame.BackgroundColor3 = Color3.fromRGB(24, 24, 24) -- Hitam Pekat sesuai foto
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = JawaHub

local Corner = Instance.New("UICorner")
Corner.CornerRadius = UDim.new(0, 6)
Corner.Parent = MainFrame

-- Judul Utama (Nama diubah menjadi Jawa Barat Hub)
local Title = Instance.New("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Position = UDim2.new(0, 0, 0, 10)
Title.BackgroundTransparency = 1
Title.Text = "Jawa Barat Hub Auto Marshmallow"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 18
Title.Font = Enum.Font.SourceSansBold
Title.Parent = MainFrame

-- Sisa MS (Warna Kuning Soft)
local SisaMS_Label = Instance.New("TextLabel")
SisaMS_Label.Size = UDim2.new(1, 0, 0, 30)
SisaMS_Label.Position = UDim2.new(0, 0, 0, 45)
SisaMS_Label.BackgroundTransparency = 1
SisaMS_Label.Text = "Sisa MS: 0"
SisaMS_Label.TextColor3 = Color3.fromRGB(255, 245, 150)
SisaMS_Label.TextSize = 18
SisaMS_Label.Font = Enum.Font.SourceSansBold
SisaMS_Label.Parent = MainFrame

-- Indikator Status Aktivitas
local Status_Label = Instance.New("TextLabel")
Status_Label.Size = UDim2.new(1, -20, 0, 20)
Status_Label.Position = UDim2.new(0, 15, 0, 75)
Status_Label.BackgroundTransparency = 1
Status_Label.Text = "Status: Idle"
Status_Label.TextColor3 = Color3.fromRGB(180, 180, 180)
Status_Label.TextSize = 13
Status_Label.TextXAlignment = Enum.TextXAlignment.Left
Status_Label.Font = Enum.Font.SourceSansItalic
Status_Label.Parent = MainFrame

-- Container Statistik Hasil (Warna Hijau Muda)
local StatsFrame = Instance.New("Frame")
StatsFrame.Size = UDim2.new(1, -30, 0, 80)
StatsFrame.Position = UDim2.new(0, 15, 0, 100)
StatsFrame.BackgroundTransparency = 1
StatsFrame.Parent = MainFrame

local function createGreenLabel(text, pos, parent)
    local lbl = Instance.New("TextLabel")
    lbl.Size = UDim2.new(1, 0, 0, 18)
    lbl.Position = pos
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(150, 220, 140)
    lbl.TextSize = 15
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Font = Enum.Font.SourceSans
    lbl.Parent = parent
    return lbl
end

local MSJadi_Label = createGreenLabel("MS Sudah Jadi:", UDim2.new(0, 0, 0, 0), StatsFrame)
local Small_Label = createGreenLabel("Small: 0", UDim2.new(0, 0, 0, 18), StatsFrame)
local Medium_Label = createGreenLabel("Medium: 0", UDim2.new(0, 0, 0, 36), StatsFrame)
local Large_Label = createGreenLabel("Large: 0", UDim2.new(0, 0, 0, 54), StatsFrame)

-- Container Informasi Bahan Baku (Warna Ungu/Biru Soft)
local ItemsFrame = Instance.New("Frame")
ItemsFrame.Size = UDim2.new(1, -30, 0, 60)
ItemsFrame.Position = UDim2.new(0, 15, 0, 190)
ItemsFrame.BackgroundTransparency = 1
ItemsFrame.Parent = MainFrame

local function createPurpleLabel(text, pos, parent)
    local lbl = Instance.New("TextLabel")
    lbl.Size = UDim2.new(1, 0, 0, 18)
    lbl.Position = pos
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(160, 160, 210)
    lbl.TextSize = 15
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Font = Enum.Font.SourceSans
    lbl.Parent = parent
    return lbl
end

local Water_Label = createPurpleLabel("Water: 0", UDim2.new(0, 0, 0, 0), ItemsFrame)
local Sugar_Label = createPurpleLabel("Sugar Block Bag: 0", UDim2.new(0, 0, 0, 18), ItemsFrame)
local Gelatin_Label = createPurpleLabel("Gelatin: 0", UDim2.new(0, 0, 0, 36), ItemsFrame)

-- Tombol Start Utama (Hijau Besar di Bawah sesuai gambar)
local StartButton = Instance.New("TextButton")
StartButton.Name = "StartAutoMS"
StartButton.Size = UDim2.new(1, -20, 0, 50)
StartButton.Position = UDim2.new(0, 10, 1, -60)
StartButton.BackgroundColor3 = Color3.fromRGB(0, 180, 10)
StartButton.Text = "Start AutoMS"
StartButton.TextColor3 = Color3.fromRGB(255, 255, 255)
StartButton.TextSize = 22
StartButton.Font = Enum.Font.SourceSansBold
StartButton.Parent = MainFrame

local ButtonCorner = Instance.New("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 12)
ButtonCorner.Parent = StartButton

-- ==========================================================
-- SISTEM BACKEND / OTOMATISASI GAMEPLAY
-- ==========================================================
local count_Water, count_Sugar, count_Gelatin = 0, 0, 0
_G.AutoMS = false

-- Fungsi Equip dan Menggunakan Item secara fisik (Klik item)
local function useTool(toolName)
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("Humanoid") then return false end
    
    local tool = char:FindFirstChild(toolName)
    if not tool and backpack then
        tool = backpack:FindFirstChild(toolName)
        if tool then
            char.Humanoid:EquipTool(tool)
            task.wait(0.4)
        end
    end
    
    if tool then
        tool:Activate()
        task.wait(0.3)
        return true
    end
    return false
end

-- Fungsi Mengetuk Tombol E (ProximityPrompt)
local function triggerPromptNearMe(keyword)
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return false end
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("ProximityPrompt") and obj.Enabled then
            local pName = string.lower(obj.Parent.Name)
            if string.find(pName, keyword) then
                local distance = (char.HumanoidRootPart.Position - obj.Parent:GetPosition()).Magnitude
                if distance < obj.MaxActivationDistance then
                    fireproximityprompt(obj)
                    return true
                end
            end
        end
    end
    return false
end

-- Thread Pemantau Isi Tas Player (Inventory Scanner)
task.spawn(function()
    while task.wait(0.5) do
        local backpack = LocalPlayer:FindFirstChild("Backpack")
        local character = LocalPlayer.Character
        
        local t_Water, t_Sugar, t_Gelatin = 0, 0, 0
        local t_Small, t_Medium, t_Large = 0, 0, 0
        
        local function scan(container)
            if container then
                for _, item in pairs(container:GetChildren()) do
                    if item:IsA("Tool") then
                        if item.Name == "Water" then t_Water = t_Water + 1
                        elseif item.Name == "Sugar Block Bag" then t_Sugar = t_Sugar + 1
                        elseif item.Name == "Gelatin" then t_Gelatin = t_Gelatin + 1
                        elseif string.find(string.lower(item.Name), "small") then t_Small = t_Small + 1
                        elseif string.find(string.lower(item.Name), "medium") then t_Medium = t_Medium + 1
                        elseif string.find(string.lower(item.Name), "large") then t_Large = t_Large + 1
                        end
                    end
                end
            end
        end
        scan(backpack)
        scan(character)
        
        count_Water, count_Sugar, count_Gelatin = t_Water, t_Sugar, t_Gelatin
        
        Small_Label.Text = "Small: " .. tostring(t_Small)
        Medium_Label.Text = "Medium: " .. tostring(t_Medium)
        Large_Label.Text = "Large: " .. tostring(t_Large)
        SisaMS_Label.Text = "Sisa MS: " .. tostring(t_Small + t_Medium + t_Large)
        
        Water_Label.Text = "Water: " .. tostring(t_Water)
        Sugar_Label.Text = "Sugar Block Bag: " .. tostring(t_Sugar)
        Gelatin_Label.Text = "Gelatin: " .. tostring(t_Gelatin)
    end
end)

-- Thread Siklus Utama Memasak Otomatis
task.spawn(function()
    while true do
        task.wait(0.5)
        
        if _G.AutoMS then
            -- 1. Tuang Water & Jalankan Masak Awal
            Status_Label.Text = "Status: Menyiapkan Water..."
            if useTool("Water") then
                Status_Label.Text = "Status: Memasukkan Water ke Kompor..."
                triggerPromptNearMe("stove") or triggerPromptNearMe("cook") or triggerPromptNearMe("marshmallow")
                
                for i = 30, 1, -1 do
                    if not _G.AutoMS then break end
                    Status_Label.Text = "Status: Memasak awal ("..i.."s)..."
                    task.wait(1)
                end
            else
                Status_Label.Text = "Status: Menunggu Water/Bahan Siap..."
                task.wait(2)
                continue
            end
            
            if not _G.AutoMS then continue end
            
            -- 2. Tambah Gula
            Status_Label.Text = "Status: Memasukkan Sugar Block Bag..."
            if useTool("Sugar Block Bag") then
                triggerPromptNearMe("stove") or triggerPromptNearMe("cook") or triggerPromptNearMe("marshmallow")
                task.wait(1.5)
            end
            
            if not _G.AutoMS then continue end
            
            -- 3. Tambah Gelatin
            Status_Label.Text = "Status: Memasukkan Gelatin..."
            if useTool("Gelatin") then
                triggerPromptNearMe("stove") or triggerPromptNearMe("cook") or triggerPromptNearMe("marshmallow")
                task.wait(1.5)
            end
            
            if not _G.AutoMS then continue end
            
            -- 4. Fase Pengentalan Marshmallow
            for i = 45, 1, -1 do
                if not _G.AutoMS then break end
                Status_Label.Text = "Status: Menunggu MS Mengental ("..i.."s)..."
                task.wait(1)
            end
            
            if not _G.AutoMS then continue end
            
            -- 5. Ambil Hasil Akhir
            Status_Label.Text = "Status: Mengambil Marshmallow..."
            useTool("Empty Bag") or useTool("Bag")
            triggerPromptNearMe("stove") or triggerPromptNearMe("cook") or triggerPromptNearMe("marshmallow")
            task.wait(2)
        else
            Status_Label.Text = "Status: Idle"
        end
    end
end)

-- Handler Tombol Start/Stop
StartButton.MouseButton1Click:Connect(function()
    _G.AutoMS = not _G.AutoMS
    if _G.AutoMS then
        StartButton.BackgroundColor3 = Color3.fromRGB(180, 0, 10) -- Merah saat aktif
        StartButton.Text = "Stop AutoMS"
    else
        StartButton.BackgroundColor3 = Color3.fromRGB(0, 180, 10) -- Hijau kembali jika mati
        StartButton.Text = "Start AutoMS"
    end
end)

-- Tombol K untuk Menyembunyikan/Menampilkan UI
local UserInputService = game:GetService("UserInputService")
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end 
    if input.KeyCode == Enum.KeyCode.K then
        MainFrame.Visible = not MainFrame.Visible
    end
end)
