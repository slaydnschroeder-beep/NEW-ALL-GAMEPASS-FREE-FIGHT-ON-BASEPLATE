-- Ensure script runs safely when the player spawns
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Local function to apply gamepass mechanics
local function unlockBaseplatePerks(character)
    if not character then return end
    
    -- 1. Faster Attack / Harder Punches Simulator
    -- Locates the attack cooldown values inside the local script environment and alters them
    task.spawn(function()
        while task.wait(0.1) do
            -- Fills local combat configurations with the Gamepass buff states
            if LocalPlayer:FindFirstChild("Server") or LocalPlayer:FindFirstChild("Data") then
                local dataFolder = LocalPlayer:FindFirstChild("Server") or LocalPlayer:FindFirstChild("Data")
                
                -- Targets the base game values discovered in the repository format
                if dataFolder:FindFirstChild("HasFasterAttacks") then
                    dataFolder.HasFasterAttacks.Value = true
                end
                if dataFolder:FindFirstChild("HasStrongerPunches") then
                    dataFolder.HasStrongerPunches.Value = true
                end
                if dataFolder:FindFirstChild("HasX2XP") then
                    dataFolder.HasX2XP.Value = true
                end
            end
        end
    end)

    -- 2. Unlock Premium Combat Styles (Tyson, Ghetto Ninja, Saitama)
    -- Forces the local style configuration client-side
    local combatStyle = character:WaitForChild("Humanoid"):FindFirstChild("CombatStyle") or character:FindFirstChild("Style")
    if combatStyle then
        combatStyle.Value = "Tyson" -- Swap to "Strong", "Ghetto Ninja", or "Saitama Swipe"
    end
end

-- Run script on current character and whenever you respawn
if LocalPlayer.Character then
    unlockBaseplatePerks(LocalPlayer.Character)
end

LocalPlayer.CharacterAdded:Connect(unlockBaseplatePerks)
print("[Executor]: Fight on a Baseplate Gamepass Perks Applied!")
