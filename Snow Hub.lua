local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Galaxy Client",
   LoadingTitle = "Iniciando Sistema...",
   LoadingSubtitle = "by Gemini",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "GalaxyClientConfig",
      FileName = "BrainrotHub"
   }
})

local AutoSniperEnabled = false
local AutoCollectEnabled = false
local FlyEnabled = false
local CategoriaSelecionada = "Eterno"

local AreasTeleporte = {
    ["Celestial"] = Vector3.new(100, 10, 100),
    ["Divino 1"]  = Vector3.new(200, 10, 200),
    ["Divino 2"]  = Vector3.new(300, 10, 300),
    ["Eterno"]    = Vector3.new(400, 10, 400)
}

local MainTab = Window:CreateTab("Automações", 4483362458)

local Dropdown = MainTab:CreateDropdown({
   Name = "Categoria Sniper",
   Options = {"Celestial", "Divino 1", "Divino 2", "Eterno"},
   CurrentOption = {"Eterno"},
   MultipleOptions = false,
   Callback = function(Option)
      CategoriaSelecionada = Option[1]
      print("Categoria alterada para: " .. CategoriaSelecionada)
   end,
})

local ToggleSniper = MainTab:CreateToggle({
   Name = "Auto Sniper",
   CurrentValue = false,
   Flag = "ToggleSniper",
   Callback = function(Value)
      AutoSniperEnabled = Value
      
      if AutoSniperEnabled then
          task.spawn(function()
              while AutoSniperEnabled do
                  local player = game.Players.LocalPlayer
                  local character = player.Character or player.CharacterAdded:Wait()
                  local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
                  
                  if humanoidRootPart then
                      local alvoPos = AreasTeleporte[CategoriaSelecionada]
                      if alvoPos then
                          humanoidRootPart.CFrame = CFrame.new(alvoPos)
                      end
                  end
                  task.wait(0.5)
              end
          end)
      end
   end,
})

local ToggleCollect = MainTab:CreateToggle({
   Name = "Auto Colete Money",
   CurrentValue = false,
   Flag = "ToggleCollect",
   Callback = function(Value)
      AutoCollectEnabled = Value
      
      if AutoCollectEnabled then
          task.spawn(function()
              while AutoCollectEnabled do
                  local baseDinheiro = workspace:FindFirstChild("BaseDinheiro")
                  if baseDinheiro then
                      for _, moeda in pairs(baseDinheiro:GetChildren()) do
                          if moeda:IsA("BasePart") then
                              firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, moeda, 0)
                              task.wait(0.1)
                              firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, moeda, 1)
                          end
                      end
                  end
                  task.wait(1)
              end
          end)
      end
   end,
})

local MovementTab = Window:CreateTab("Movimentação", 4483362458)

local ToggleFly = MovementTab:CreateToggle({
   Name = "Fly (Voar)",
   CurrentValue = false,
   Flag = "ToggleFly",
   Callback = function(Value)
      FlyEnabled = Value
      local player = game.Players.LocalPlayer
      local character = player.Character or player.CharacterAdded:Wait()
      local bV = character.HumanoidRootPart:FindFirstChild("GalaxyFlyBV") or Instance.new("BodyVelocity")
      
      if FlyEnabled then
          bV.Name = "GalaxyFlyBV"
          bV.Velocity = Vector3.new(0, 0, 0)
          bV.MaxForce = Vector3.new(400000, 400000, 400000)
          bV.Parent = character.HumanoidRootPart
          
          task.spawn(function()
              while FlyEnabled do
                  bV.Velocity = Vector3.new(0, 1, 0)
                  task.wait(0.1)
              end
              bV:Destroy()
          end)
      else
          if character.HumanoidRootPart:FindFirstChild("GalaxyFlyBV") then
              character.HumanoidRootPart.GalaxyFlyBV:Destroy()
          end
      end
   end,
})

Rayfield:Notify({
   Title = "Galaxy Client",
   Content = "Injetado com sucesso! Divirta-se criando.",
   Duration = 5,
   Image = 4483362458,
})
