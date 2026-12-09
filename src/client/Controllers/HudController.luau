local Players = game:GetService("Players")
local humanoid = nil
-- timer + hp

local HudController = {}

local player = Players.LocalPlayer


local function onCharacterAdded(character)
        humanoid = character:WaitForChild("Humanoid")

        print("[HudController] Spawned, ",player.Name)


        humanoid.HealthChanged:Connect(function()
            local Hp, MaxHp = HudController.GetHealth()
            print("[HudController] ",player.Name.."'s current hp ",Hp ,player.Name.."'s max hp", MaxHp )
        end)       
end



function HudController.Start()
    --find local humanoid on spawn, listen for hp changes
      player.CharacterAdded:Connect(function()
        onCharacterAdded(player.Character)
        return
    end)

    if player.Character then
        onCharacterAdded(player.Character) --backup character spawning before connection made
    end
end




function HudController.GetHealth()
    -- return current/max hp
    if not humanoid then
        return
    end


    return humanoid.Health, humanoid.MaxHealth
end 
    



return HudController