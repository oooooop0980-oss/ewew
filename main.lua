-- Roblox FPS Booster UI (Black & Red Clean Style)
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local ToggleBtn = Instance.new("TextButton")
local MinimizeBtn = Instance.new("TextButton")
local CloseBtn = Instance.new("TextButton")
local OpenBtn = Instance.new("TextButton")

-- ตั้งค่าหน้าจอ UI
ScreenGui.Name = "FPSBoosterGUI"
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ResetOnSpawn = false

-- หน้าต่างหลัก (Main Frame)
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20) -- สีดำเข้ม
MainFrame.BorderColor3 = Color3.fromRGB(255, 0, 0) -- ขอบแดง
MainFrame.BorderSizePixel = 2
MainFrame.Position = UDim2.new(0.05, 0, 0.4, 0)
MainFrame.Size = UDim2.new(0, 220, 0, 150)
MainFrame.Active = true
MainFrame.Draggable = true -- สามารถลากย้ายตำแหน่งบนจอได้

-- หัวข้อ (Title)
Title.Name = "Title"
Title.Parent = MainFrame
Title.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Font = Enum.Font.SourceSansBold
Title.Text = "  FPS BOOSTER V2"
Title.TextColor3 = Color3.fromRGB(255, 0, 0) -- ตัวอักษรสีแดง
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left

-- ปุ่มย่อหน้าต่าง (Minimize Button)
MinimizeBtn.Name = "MinimizeBtn"
MinimizeBtn.Parent = MainFrame
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
MinimizeBtn.Position = UDim2.new(0.75, 0, 0, 5)
MinimizeBtn.Size = UDim2.new(0, 20, 0, 20)
MinimizeBtn.Font = Enum.Font.SourceSansBold
MinimizeBtn.Text = "-"
MinimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeBtn.TextSize = 16

-- ปุ่มลบ UI ออก (Close Button)
CloseBtn.Name = "CloseBtn"
CloseBtn.Parent = MainFrame
CloseBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
CloseBtn.Position = UDim2.new(0.87, 0, 0, 5)
CloseBtn.Size = UDim2.new(0, 20, 0, 20)
CloseBtn.Font = Enum.Font.SourceSansBold
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 14

-- ปุ่มเปิด/ปิด บูสต์ FPS (Toggle Button)
ToggleBtn.Name = "ToggleBtn"
ToggleBtn.Parent = MainFrame
ToggleBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
ToggleBtn.BorderColor3 = Color3.fromRGB(255, 0, 0)
ToggleBtn.Position = UDim2.new(0.05, 0, 0.35, 0)
ToggleBtn.Size = UDim2.new(0, 198, 0, 50)
ToggleBtn.Font = Enum.Font.SourceSansBold
ToggleBtn.Text = "BOOST FPS : OFF"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.TextSize = 18

-- ปุ่มเล็กๆ สำหรับกดเปิดใหม่หลังจากย่อหน้าต่างลงไป (Open Button)
OpenBtn.Name = "OpenBtn"
OpenBtn.Parent = ScreenGui
OpenBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
OpenBtn.BorderColor3 = Color3.fromRGB(255, 0, 0)
OpenBtn.BorderSizePixel = 2
OpenBtn.Position = UDim2.new(0.05, 0, 0.4, 0)
OpenBtn.Size = UDim2.new(0, 80, 0, 30)
OpenBtn.Font = Enum.Font.SourceSansBold
OpenBtn.Text = "OPEN MENU"
OpenBtn.TextColor3 = Color3.fromRGB(255, 0, 0)
OpenBtn.TextSize = 14
OpenBtn.Visible = false

--- ระบบการทำงานภายในสคริปต์ ---
local isBoosted = false

-- ฟังก์ชันลดกราฟิกเมื่อกดเปิดใช้งาน
local function cleanUp(object)
    if not isBoosted then return end
    if object:IsA("Decal") or object:IsA("Texture") then
        object.Texture = ""
    elseif object:IsA("MeshPart") then
        object.MeshId = ""
        object.TextureID = ""
    elseif object:IsA("SpecialMesh") then
        object.MeshId = ""
        object.TextureId = ""
    elseif object:IsA("ParticleEmitter") or object:IsA("Trail") or object:IsA("Smoke") or object:IsA("Sparkles") or object:IsA("Fire") then
        object.Enabled = false
    end
end

-- ปุ่มกด เปิด/ปิด FPS Booster
ToggleBtn.MouseButton1Click:Connect(function()
    isBoosted = not isBoosted
    if isBoosted then
        ToggleBtn.Text = "BOOST FPS : ON"
        ToggleBtn.TextColor3 = Color3.fromRGB(0, 255, 0) -- เปลี่ยนเป็นสีเขียวเมื่อเปิด
        
        -- เริ่มทำงานลดกราฟิก
        local Terrain = workspace:FindFirstChildOfClass("Terrain")
        if Terrain then
            Terrain.WaterWaveSize = 0; Terrain.WaterWaveSpeed = 0; Terrain.WaterReflectance = 0; Terrain.WaterDetailSize = 0
        end
        game:GetService("Lighting").GlobalShadows = false
        for _, v in pairs(game:GetService("Lighting"):GetChildren()) do
            if v:IsA("DepthOfFieldEffect") or v:IsA("BlurEffect") or v:IsA("ColorCorrectionEffect") or v:IsA("SunRaysEffect") or v:IsA("BloomEffect") then
                v.Enabled = false
            end
        end
        for _, v in pairs(workspace:GetDescendants()) do cleanUp(v) end
        setfpscap(360)
    else
        ToggleBtn.Text = "BOOST FPS : OFF"
        ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        -- หมายเหตุ: กราฟิกที่ถูกลบไปแล้วในเซสชั่นนั้นจะไม่กลับมาจนกว่าจะเปลี่ยนแมพหรือเข้าเกมใหม่ครับ
    end
end)

-- ทำงานอัตโนมัติเมื่อมีโมเดลใหม่ๆ โหลดเข้ามาในเกม
workspace.DescendantAdded:Connect(function(v)
    if isBoosted then cleanUp(v) end
end)

-- ปุ่มย่อขนาดเมนู (Minimize)
MinimizeBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    OpenBtn.Visible = true
    OpenBtn.Position = MainFrame.Position -- ให้ปุ่มเปิดอยู่ตำแหน่งล่าสุดที่วางเมนูไว้
end)

-- ปุ่มขยายเมนูกลับมา (Open)
OpenBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = true
    OpenBtn.Visible = false
end)

-- ปุ่มลบ UI ทิ้งถาวร (Close)
CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)
