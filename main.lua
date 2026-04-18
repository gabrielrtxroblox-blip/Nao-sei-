-- [[ ＢＬＯＸ ＬＡＢ ｜ ＤＯＯＲＳ ＡＰＯＣＡＬＹＰＳＥ Ｖ６ ]] --
-- [[ OWNER: GABRIELRTXROBLOXRTX ]] --

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "🔥 BLOX LAB | V6 APOCALYPSE 🔥",
   LoadingTitle = "REESCREVENDO CÓDIGO FONTE...",
   LoadingSubtitle = "by GabrielrtxrobloxRtx",
   ConfigurationSaving = { Enabled = true, FolderName = "BloxLabV6" }
})

local lp = game.Players.LocalPlayer
local char = lp.Character or lp.CharacterAdded:Wait()
local root = char:WaitForChild("HumanoidRootPart")
local runService = game:GetService("RunService")

-- // SISTEMA DE LUZ TOTAL (BRANCO REAL) // --
local function AtivarLuzTotal()
    task.spawn(function()
        while _G.Fullbright do
            game.Lighting.Ambient = Color3.fromRGB(255, 255, 255)
            game.Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
            game.Lighting.Brightness = 2
            game.Lighting.ClockTime = 14
            game.Lighting.GlobalShadows = false
            task.wait(0.5)
        end
    end)
end

-- // TAB: VISUAIS & LUZ // --
local TabVisual = Window:CreateTab("Visuais/Luz", 4483362458)

TabVisual:CreateToggle({
   Name = "Luz Branca Total (No Dark)",
   CurrentValue = true,
   Callback = function(v)
      _G.Fullbright = v
      if v then AtivarLuzTotal() end
   end,
})

TabVisual:CreateToggle({
   Name = "3ª Pessoa (Camera Hack)",
   CurrentValue = false,
   Callback = function(v)
      lp.CameraMaxZoomDistance = v and 20 or 0.5
      lp.CameraMinZoomDistance = v and 20 or 0.5
      lp.CameraMode = v and Enum.CameraMode.Classic or Enum.CameraMode.LockFirstPerson
   end,
})

-- // TAB: ESP ROXO NEON // --
local TabESP = Window:CreateTab("ESP Especial", 4483362458)

local function CriarESPV6(obj, nome)
    if not obj:FindFirstChild("V6_ESP") then
        local hl = Instance.new("Highlight", obj)
        hl.Name = "V6_ESP"
        hl.FillColor = Color3.fromRGB(170, 0, 255)
        hl.OutlineColor = Color3.fromRGB(255, 255, 255)
        
        local b = Instance.new("BillboardGui", obj)
        b.AlwaysOnTop = true
        b.Size = UDim2.new(0, 100, 0, 30)
        b.Adornee = obj
        local t = Instance.new("TextLabel", b)
        t.Size = UDim2.new(1, 0, 1, 0)
        t.Text = "● " .. nome .. " ●"
        t.TextColor3 = Color3.fromRGB(200, 0, 255)
        t.BackgroundTransparency = 1
        t.Font = Enum.Font.GothamBold
        t.TextSize = 14
    end
end

TabESP:CreateToggle({
   Name = "ESP Roxo (Itens/Portas)",
   CurrentValue = true,
   Callback = function(v)
      _G.ESP = v
      runService.RenderStepped:Connect(function()
         if _G.ESP then
            for _, r in pairs(workspace.CurrentRooms:GetChildren()) do
               for _, o in pairs(r:GetDescendants()) do
                  if o.Name == "Key" or o.Name == "LeverForGate" then
                     CriarESPV6(o, o.Name:upper())
                  elseif o.Name == "Door" and o:FindFirstChild("Door") then
                     CriarESPV6(o, "SAÍDA")
                  end
               end
            end
         end
      end)
   end,
})

-- // TAB: AUTOMAÇÃO // --
local TabAuto = Window:CreateTab("Automação", 4483362458)

TabAuto:CreateToggle({
   Name = "Auto-Interact (Pegar Tudo)",
   CurrentValue = false,
   Callback = function(v)
      _G.AutoInteract = v
      task.spawn(function()
         while _G.AutoInteract do
            for _, obj in pairs(workspace.CurrentRooms:GetDescendants()) do
               if obj:IsA("ProximityPrompt") and lp:DistanceFromCharacter(obj.Parent.Position) < 12 then
                  fireproximityprompt(obj)
               end
            end
            task.wait(0.1)
         end
      end)
   end,
})

-- // NOTIFICADOR DE ENTIDADES // --
workspace.ChildAdded:Connect(function(child)
   local bixos = {["RushMoving"] = "RUSH", ["AmbushMoving"] = "AMBUSH", ["Eyes"] = "EYES"}
   if bixos[child.Name] then
      Rayfield:Notify({
         Title = "🚨 " .. bixos[child.Name] .. " DETECTADO!",
         Content = "CUIDADO! SE ESCONDA AGORA!",
         Duration = 8
      })
   end
end)

-- // TAB: MOVIMENTO // --
local TabMove = Window:CreateTab("Movimento", 4483362458)
TabMove:CreateSlider({
   Name = "Velocidade",
   Range = {16, 50},
   Increment = 1,
   CurrentValue = 16,
   Callback = function(v) char.Humanoid.WalkSpeed = v end,
})

Rayfield:Notify({Title = "BLOX LAB V6", Content = "PRONTO PARA GRAVAR!", Duration = 5})

