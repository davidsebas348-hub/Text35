-- =========================================
-- AUTO RECOGER PIXELS | COLOR OR DIE CH 3
-- =========================================

if not game:IsLoaded() then game.Loaded:Wait() end

-- Servicios
local Players = game:GetService("Players")
local VirtualInputManager = game:GetService("VirtualInputManager")

local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local HRP = Character:WaitForChild("HumanoidRootPart")

-- ===== LISTA DE PIXELS (CHAPTER 3) =====
local pixels = {
    {name="Pixel 1",  pos=Vector3.new(134, 6, -98)},
    {name="Pixel 2",  pos=Vector3.new(-107, 6, -47)},
    {name="Pixel 3",  pos=Vector3.new(-70, 2, -151)},
    {name="Pixel 4",  pos=Vector3.new(66, 6, -210)},
    {name="Pixel 5",  pos=Vector3.new(26, 6, -182)},
    {name="Pixel 6",  pos=Vector3.new(41, 6, -295)},
    {name="Pixel 7",  pos=Vector3.new(90, 6, -343)},
    {name="Pixel 8",  pos=Vector3.new(-49, 6, -294)},
    {name="Pixel 9",  pos=Vector3.new(-97, 29, -319)},
    {name="Pixel 10", pos=Vector3.new(159, 6, -314)},
    {name="Pixel 11", pos=Vector3.new(-63, 6, -224)},
    {name="Pixel 12", pos=Vector3.new(-609, 133, -562)},
    {name="Pixel 13", pos=Vector3.new(-34, 6, -154)},
    {name="Pixel 14", pos=Vector3.new(58, 6, -293)},
    {name="Pixel 15", pos=Vector3.new(-146, 6, -135)},
    {name="Pixel 16", pos=Vector3.new(245, 6, -209)},
}

-- ===== SPAM TECLA E =====
local spamE = true

task.spawn(function()
    while spamE do
        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
        task.wait(0.1)
    end
end)

-- ===== AUTO TELEPORT PIXELS =====
task.spawn(function()
    for _, pixel in ipairs(pixels) do
        if HRP and HRP.Parent then
            HRP.CFrame = CFrame.new(pixel.pos)
            print("Recolectando:", pixel.name)
            task.wait(1)
        end
    end

    spamE = false
    print("✅ Todos los pixels del Chapter 3 recolectados")
end)
