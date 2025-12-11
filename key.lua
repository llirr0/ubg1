local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/llirr0/ubg/refs/heads/main/main.lua"))()
local Window = Library.CreateLib("Aurum Hub | Ultimate Battlegrounds (BETA)", "DarkTheme")
local linkData = game:HttpGet("https://raw.githubusercontent.com/llirr0/ubg/refs/heads/main/links.txt")
local lines = {}
for line in linkData:gmatch("[^\r\n]+") do table.insert(lines, line) end
local telegram = lines[1] or "Error"
local discord = lines[2] or "Error"
local status = lines[3] or "Error"
local TabInfo = Window:NewTab("Info")
local SectionInfo = TabInfo:NewSection("Contacts | Status: " .. status)
SectionInfo:NewButton("Telegram","",function() setclipboard(telegram) end)
SectionInfo:NewButton("Discord","",function() setclipboard(discord) end)
local TabPlayer = Window:NewTab("Combat")

local SectionAura = TabPlayer:NewSection("Kill aura")

-- Переменные для управления скриптами
local killAuraV1Enabled = false
local killAuraV2Enabled = false
local killAuraV3Enabled = false
local killAuraV1Cleanup = nil
local killAuraV2Cleanup = nil
local killAuraV3Cleanup = nil

-- V1 Kill Aura (без наведения и без телепортации, скорость 0.1)
local function startKillAuraV1()
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local LocalPlayer = Players.LocalPlayer

    local killAuraEnabled = true
    local attackRange = 99999
    local attackCooldown = 0.1
    local lastAttackTime = 0

    local cachedRemotes = {}
    local cachedCharacters = {}

    local function cacheRemotes()
        cachedRemotes.Combat = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Combat")
        cachedRemotes.Abilities = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Abilities")
        cachedRemotes.Ability = cachedRemotes.Abilities:WaitForChild("Ability")
        cachedRemotes.Action = cachedRemotes.Combat:WaitForChild("Action")
        cachedRemotes.Gon = game:GetService("ReplicatedStorage"):WaitForChild("Characters"):WaitForChild("Gon")
        cachedRemotes.WallCombo = cachedRemotes.Gon:WaitForChild("WallCombo")
    end

    cacheRemotes()

    local function findClosestPlayer()
        local closestPlayer = nil
        local closestDistance = attackRange
        local localCharacter = LocalPlayer.Character
        local localRoot = localCharacter and localCharacter:FindFirstChild("HumanoidRootPart")
        
        if not localRoot then return nil, attackRange end
        
        local localPos = localRoot.Position
        
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                local character = player.Character
                if character then
                    local humanoid = character:FindFirstChild("Humanoid")
                    local rootPart = character:FindFirstChild("HumanoidRootPart")
                    
                    if humanoid and humanoid.Health > 0 and rootPart then
                        local distance = (rootPart.Position - localPos).Magnitude
                        if distance < closestDistance then
                            closestPlayer = player
                            closestDistance = distance
                        end
                    end
                end
            end
        end
        
        return closestPlayer, closestDistance
    end

    local function executePowerfulAttack(target)
        local currentTime = tick()
        if currentTime - lastAttackTime < attackCooldown then return end
        lastAttackTime = currentTime
        
        local targetCharacter = target.Character
        local targetRoot = targetCharacter:FindFirstChild("HumanoidRootPart")
        local localCharacter = LocalPlayer.Character
        
        if not targetRoot or not localCharacter then return end
        
        local targetCFrame = targetRoot.CFrame
        local targetPos = targetRoot.Position
        local playerName = LocalPlayer.Name
        
        for i = 1, 3 do
            local args1 = {
                cachedRemotes.WallCombo,
                9999999999,
                {}
            }
            pcall(function()
                cachedRemotes.Ability:FireServer(unpack(args1))
            end)
            
            local args2 = {
                cachedRemotes.WallCombo,
                "Gon:WallCombo",
                2,
                9999999999,
                {
                    HitboxCFrames = {
                        targetCFrame,
                        targetCFrame,
                        targetCFrame,
                        targetCFrame
                    },
                    BestHitCharacter = targetCharacter,
                    HitCharacters = {
                        targetCharacter,
                        targetCharacter,
                        targetCharacter
                    },
                    Ignore = {},
                    DeathInfo = {},
                    Actions = {
                        ActionNumber1 = {
                            [playerName] = {
                                StartCFrameStr = tostring(targetCFrame),
                                Animation = "Punch2Hit",
                                Collision = false,
                                Seed = math.random(1, 1000000),
                                Preset = "Punch",
                                Velocity = Vector3.zero,
                                FromPosition = targetPos,
                                Local = true
                            }
                        },
                        ActionNumber2 = {
                            [playerName] = {
                                StartCFrameStr = tostring(targetCFrame),
                                Animation = "KickHit",
                                Collision = false,
                                Seed = math.random(1, 1000000),
                                Preset = "Kick",
                                Velocity = Vector3.zero,
                                FromPosition = targetPos,
                                Local = true
                            }
                        }
                    },
                    HitInfo = {
                        IsFacing = true,
                        IsInFront = true
                    },
                    BlockedCharacters = {},
                    ServerTime = math.floor(tick()),
                    FromCFrame = targetCFrame
                },
                "Action150",
                0
            }
            
            pcall(function()
                cachedRemotes.Action:FireServer(unpack(args2))
            end)
            
            local args3 = {
                cachedRemotes.WallCombo,
                "Gon:Ultimate",
                3,
                9999999999,
                {
                    HitboxCFrames = {
                        targetCFrame,
                        targetCFrame
                    },
                    BestHitCharacter = targetCharacter,
                    HitCharacters = {
                        targetCharacter,
                        targetCharacter
                    },
                    Ignore = {},
                    DeathInfo = {},
                    Actions = {
                        UltimateHit = {
                            [playerName] = {
                                StartCFrameStr = tostring(targetCFrame),
                                Animation = "UltimateHit",
                                Collision = false,
                                Seed = math.random(1, 1000000),
                                Preset = "Ultimate",
                                Velocity = Vector3.zero,
                                FromPosition = targetPos,
                                Local = true
                            }
                        }
                    },
                    HitInfo = {
                        IsFacing = true,
                        IsInFront = true
                    },
                    BlockedCharacters = {},
                    ServerTime = math.floor(tick()),
                    FromCFrame = targetCFrame
                },
                "Action200",
                0
            }
            
            pcall(function()
                cachedRemotes.Action:FireServer(unpack(args3))
            end)
        end
    end

    local function startOptimizedKillAura()
        local heartbeatConnection
        
        heartbeatConnection = RunService.Heartbeat:Connect(function()
            if not killAuraEnabled or not LocalPlayer.Character then
                return
            end
            
            local target, distance = findClosestPlayer()
            if target then
                executePowerfulAttack(target)
            end
        end)
        
        return function()
            if heartbeatConnection then
                heartbeatConnection:Disconnect()
            end
        end
    end

    local cleanupFunction = startOptimizedKillAura()

    LocalPlayer.CharacterAdded:Connect(function()
        if killAuraEnabled then
            wait(2)
            if cleanupFunction then
                cleanupFunction()
            end
            cleanupFunction = startOptimizedKillAura()
        end
    end)

    game:GetService("ReplicatedStorage").DescendantAdded:Connect(function(descendant)
        if descendant.Name == "Combat" or descendant.Name == "Abilities" then
            wait(1)
            cacheRemotes()
        end
    end)

    return function()
        killAuraEnabled = false
        if cleanupFunction then
            cleanupFunction()
        end
    end
end

-- V2 Kill Aura (как V1 но скорость 0.05)
local function startKillAuraV2()
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local LocalPlayer = Players.LocalPlayer

    local killAuraEnabled = true
    local attackRange = 999999
    local attackCooldown = 0.05 
    local lastAttackTime = 0

    local cachedRemotes = {}
    local cachedCharacters = {}

    local function cacheRemotes()
        cachedRemotes.Combat = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Combat")
        cachedRemotes.Abilities = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Abilities")
        cachedRemotes.Ability = cachedRemotes.Abilities:WaitForChild("Ability")
        cachedRemotes.Action = cachedRemotes.Combat:WaitForChild("Action")
        cachedRemotes.Gon = game:GetService("ReplicatedStorage"):WaitForChild("Characters"):WaitForChild("Gon")
        cachedRemotes.WallCombo = cachedRemotes.Gon:WaitForChild("WallCombo")
    end

    cacheRemotes()

    local function findClosestPlayer()
        local closestPlayer = nil
        local closestDistance = attackRange
        local localCharacter = LocalPlayer.Character
        local localRoot = localCharacter and localCharacter:FindFirstChild("HumanoidRootPart")
        
        if not localRoot then return nil, attackRange end
        
        local localPos = localRoot.Position
        
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                local character = player.Character
                if character then
                    local humanoid = character:FindFirstChild("Humanoid")
                    local rootPart = character:FindFirstChild("HumanoidRootPart")
                    
                    if humanoid and humanoid.Health > 0 and rootPart then
                        local distance = (rootPart.Position - localPos).Magnitude
                        if distance < closestDistance then
                            closestPlayer = player
                            closestDistance = distance
                        end
                    end
                end
            end
        end
        
        return closestPlayer, closestDistance
    end

    local function executePowerfulAttack(target)
        local currentTime = tick()
        if currentTime - lastAttackTime < attackCooldown then return end
        lastAttackTime = currentTime
        
        local targetCharacter = target.Character
        local targetRoot = targetCharacter:FindFirstChild("HumanoidRootPart")
        local localCharacter = LocalPlayer.Character
        
        if not targetRoot or not localCharacter then return end
        
        local targetCFrame = targetRoot.CFrame
        local targetPos = targetRoot.Position
        local playerName = LocalPlayer.Name
        
        for i = 1, 3 do
            local args1 = {
                cachedRemotes.WallCombo,
                9999999999,
                {}
            }
            pcall(function()
                cachedRemotes.Ability:FireServer(unpack(args1))
            end)
            
            local args2 = {
                cachedRemotes.WallCombo,
                "Gon:WallCombo",
                2,
                9999999999,
                {
                    HitboxCFrames = {
                        targetCFrame,
                        targetCFrame,
                        targetCFrame,
                        targetCFrame
                    },
                    BestHitCharacter = targetCharacter,
                    HitCharacters = {
                        targetCharacter,
                        targetCharacter,
                        targetCharacter
                    },
                    Ignore = {},
                    DeathInfo = {},
                    Actions = {
                        ActionNumber1 = {
                            [playerName] = {
                                StartCFrameStr = tostring(targetCFrame),
                                Animation = "Punch2Hit",
                                Collision = false,
                                Seed = math.random(1, 1000000),
                                Preset = "Punch",
                                Velocity = Vector3.zero,
                                FromPosition = targetPos,
                                Local = true
                            }
                        },
                        ActionNumber2 = {
                            [playerName] = {
                                StartCFrameStr = tostring(targetCFrame),
                                Animation = "KickHit",
                                Collision = false,
                                Seed = math.random(1, 1000000),
                                Preset = "Kick",
                                Velocity = Vector3.zero,
                                FromPosition = targetPos,
                                Local = true
                            }
                        }
                    },
                    HitInfo = {
                        IsFacing = true,
                        IsInFront = true
                    },
                    BlockedCharacters = {},
                    ServerTime = math.floor(tick()),
                    FromCFrame = targetCFrame
                },
                "Action150",
                0
            }
            
            pcall(function()
                cachedRemotes.Action:FireServer(unpack(args2))
            end)
            
            local args3 = {
                cachedRemotes.WallCombo,
                "Gon:Ultimate",
                3,
                9999999999,
                {
                    HitboxCFrames = {
                        targetCFrame,
                        targetCFrame
                    },
                    BestHitCharacter = targetCharacter,
                    HitCharacters = {
                        targetCharacter,
                        targetCharacter
                    },
                    Ignore = {},
                    DeathInfo = {},
                    Actions = {
                        UltimateHit = {
                            [playerName] = {
                                StartCFrameStr = tostring(targetCFrame),
                                Animation = "UltimateHit",
                                Collision = false,
                                Seed = math.random(1, 1000000),
                                Preset = "Ultimate",
                                Velocity = Vector3.zero,
                                FromPosition = targetPos,
                                Local = true
                            }
                        }
                    },
                    HitInfo = {
                        IsFacing = true,
                        IsInFront = true
                    },
                    BlockedCharacters = {},
                    ServerTime = math.floor(tick()),
                    FromCFrame = targetCFrame
                },
                "Action200",
                0
            }
            
            pcall(function()
                cachedRemotes.Action:FireServer(unpack(args3))
            end)
        end
    end

    local function startOptimizedKillAura()
        local heartbeatConnection
        
        heartbeatConnection = RunService.Heartbeat:Connect(function()
            if not killAuraEnabled or not LocalPlayer.Character then
                return
            end
            
            local target, distance = findClosestPlayer()
            if target then
                executePowerfulAttack(target)
            end
        end)
        
        return function()
            if heartbeatConnection then
                heartbeatConnection:Disconnect()
            end
        end
    end

    local cleanupFunction = startOptimizedKillAura()

    LocalPlayer.CharacterAdded:Connect(function()
        if killAuraEnabled then
            wait(2)
            if cleanupFunction then
                cleanupFunction()
            end
            cleanupFunction = startOptimizedKillAura()
        end
    end)

    game:GetService("ReplicatedStorage").DescendantAdded:Connect(function(descendant)
        if descendant.Name == "Combat" or descendant.Name == "Abilities" then
            wait(1)
            cacheRemotes()
        end
    end)

    return function()
        killAuraEnabled = false
        if cleanupFunction then
            cleanupFunction()
        end
    end
end

-- V3 Kill Aura (target)
local function startKillAuraV3()
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local LocalPlayer = Players.LocalPlayer

    local killAuraEnabled = true
    local attackRange = 50
    local attackCooldown = 0.05
    local lastAttackTime = 0
    local teleportDistance = 5

    local cachedRemotes = {}
    local cachedCharacters = {}

    local function cacheRemotes()
        cachedRemotes.Combat = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Combat")
        cachedRemotes.Abilities = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Abilities")
        cachedRemotes.Ability = cachedRemotes.Abilities:WaitForChild("Ability")
        cachedRemotes.Action = cachedRemotes.Combat:WaitForChild("Action")
        cachedRemotes.Gon = game:GetService("ReplicatedStorage"):WaitForChild("Characters"):WaitForChild("Gon")
        cachedRemotes.WallCombo = cachedRemotes.Gon:WaitForChild("WallCombo")
    end

    cacheRemotes()

    local function findClosestPlayer()
        local closestPlayer = nil
        local closestDistance = attackRange
        local localCharacter = LocalPlayer.Character
        local localRoot = localCharacter and localCharacter:FindFirstChild("HumanoidRootPart")
        
        if not localRoot then return nil, attackRange end
        
        local localPos = localRoot.Position
        
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                local character = player.Character
                if character then
                    local humanoid = character:FindFirstChild("Humanoid")
                    local rootPart = character:FindFirstChild("HumanoidRootPart")
                    
                    if humanoid and humanoid.Health > 0 and rootPart then
                        local distance = (rootPart.Position - localPos).Magnitude
                        if distance < closestDistance then
                            closestPlayer = player
                            closestDistance = distance
                        end
                    end
                end
            end
        end
        
        return closestPlayer, closestDistance
    end

    local function executePowerfulAttack(target)
        local currentTime = tick()
        if currentTime - lastAttackTime < attackCooldown then return end
        lastAttackTime = currentTime
        
        local targetCharacter = target.Character
        local targetRoot = targetCharacter:FindFirstChild("HumanoidRootPart")
        local localCharacter = LocalPlayer.Character
        local localRoot = localCharacter and localCharacter:FindFirstChild("HumanoidRootPart")
        
        if not targetRoot or not localRoot then return end
        
        local targetCFrame = targetRoot.CFrame
        local targetPos = targetRoot.Position
        local playerName = LocalPlayer.Name
        
        if (targetPos - localRoot.Position).Magnitude > teleportDistance then
            localRoot.CFrame = CFrame.new(targetPos + (localRoot.Position - targetPos).Unit * teleportDistance)
        end
        
        for i = 1, 3 do
            local args1 = {
                cachedRemotes.WallCombo,
                9999999999,
                {}
            }
            pcall(function()
                cachedRemotes.Ability:FireServer(unpack(args1))
            end)
            
            local args2 = {
                cachedRemotes.WallCombo,
                "Gon:WallCombo",
                2,
                9999999999,
                {
                    HitboxCFrames = {
                        targetCFrame,
                        targetCFrame,
                        targetCFrame,
                        targetCFrame
                    },
                    BestHitCharacter = targetCharacter,
                    HitCharacters = {
                        targetCharacter,
                        targetCharacter,
                        targetCharacter
                    },
                    Ignore = {},
                    DeathInfo = {},
                    Actions = {
                        ActionNumber1 = {
                            [playerName] = {
                                StartCFrameStr = tostring(targetCFrame),
                                Animation = "Punch2Hit",
                                Collision = false,
                                Seed = math.random(1, 1000000),
                                Preset = "Punch",
                                Velocity = Vector3.zero,
                                FromPosition = targetPos,
                                Local = true
                            }
                        },
                        ActionNumber2 = {
                            [playerName] = {
                                StartCFrameStr = tostring(targetCFrame),
                                Animation = "KickHit",
                                Collision = false,
                                Seed = math.random(1, 1000000),
                                Preset = "Kick",
                                Velocity = Vector3.zero,
                                FromPosition = targetPos,
                                Local = true
                            }
                        }
                    },
                    HitInfo = {
                        IsFacing = true,
                        IsInFront = true
                    },
                    BlockedCharacters = {},
                    ServerTime = math.floor(tick()),
                    FromCFrame = targetCFrame
                },
                "Action150",
                0
            }
            
            pcall(function()
                cachedRemotes.Action:FireServer(unpack(args2))
            end)
            
            local args3 = {
                cachedRemotes.WallCombo,
                "Gon:Ultimate",
                3,
                9999999999,
                {
                    HitboxCFrames = {
                        targetCFrame,
                        targetCFrame
                    },
                    BestHitCharacter = targetCharacter,
                    HitCharacters = {
                        targetCharacter,
                        targetCharacter
                    },
                    Ignore = {},
                    DeathInfo = {},
                    Actions = {
                        UltimateHit = {
                            [playerName] = {
                                StartCFrameStr = tostring(targetCFrame),
                                Animation = "UltimateHit",
                                Collision = false,
                                Seed = math.random(1, 1000000),
                                Preset = "Ultimate",
                                Velocity = Vector3.zero,
                                FromPosition = targetPos,
                                Local = true
                            }
                        }
                    },
                    HitInfo = {
                        IsFacing = true,
                        IsInFront = true
                    },
                    BlockedCharacters = {},
                    ServerTime = math.floor(tick()),
                    FromCFrame = targetCFrame
                },
                "Action200",
                0
            }
            
            pcall(function()
                cachedRemotes.Action:FireServer(unpack(args3))
            end)
        end
    end

    local function startOptimizedKillAura()
        local heartbeatConnection
        local lastTarget = nil
        
        heartbeatConnection = RunService.Heartbeat:Connect(function()
            if not killAuraEnabled or not LocalPlayer.Character then
                return
            end
            
            local target, distance = findClosestPlayer()
            if target then
                local localRoot = LocalPlayer.Character.HumanoidRootPart
                local targetRoot = target.Character.HumanoidRootPart
                
                if localRoot and targetRoot then
                    localRoot.CFrame = CFrame.new(localRoot.Position, targetRoot.Position)
                    executePowerfulAttack(target)
                    lastTarget = target
                end
            else
                lastTarget = nil
            end
        end)
        
        return function()
            if heartbeatConnection then
                heartbeatConnection:Disconnect()
            end
        end
    end

    local cleanupFunction = startOptimizedKillAura()

    LocalPlayer.CharacterAdded:Connect(function()
        if killAuraEnabled then
            wait(2)
            if cleanupFunction then
                cleanupFunction()
            end
            cleanupFunction = startOptimizedKillAura()
        end
    end)

    game:GetService("ReplicatedStorage").DescendantAdded:Connect(function(descendant)
        if descendant.Name == "Combat" or descendant.Name == "Abilities" then
            wait(1)
            cacheRemotes()
        end
    end)

    return function()
        killAuraEnabled = false
        if cleanupFunction then
            cleanupFunction()
        end
    end
end

-- Toggle V1
SectionAura:NewToggle("V1","",function(state)
    killAuraV1Enabled = state
    if state then
        if killAuraV2Enabled then
            killAuraV2Enabled = false
            if killAuraV2Cleanup then
                killAuraV2Cleanup()
                killAuraV2Cleanup = nil
            end
        end
        if killAuraV3Enabled then
            killAuraV3Enabled = false
            if killAuraV3Cleanup then
                killAuraV3Cleanup()
                killAuraV3Cleanup = nil
            end
        end
        
        killAuraV1Cleanup = startKillAuraV1()
    else
        if killAuraV1Cleanup then
            killAuraV1Cleanup()
            killAuraV1Cleanup = nil
        end
    end
end)

-- Toggle V2
SectionAura:NewToggle("V2","",function(state)
    killAuraV2Enabled = state
    if state then
        if killAuraV1Enabled then
            killAuraV1Enabled = false
            if killAuraV1Cleanup then
                killAuraV1Cleanup()
                killAuraV1Cleanup = nil
            end
        end
        if killAuraV3Enabled then
            killAuraV3Enabled = false
            if killAuraV3Cleanup then
                killAuraV3Cleanup()
                killAuraV3Cleanup = nil
            end
        end
        
        killAuraV2Cleanup = startKillAuraV2()
    else
        if killAuraV2Cleanup then
            killAuraV2Cleanup()
            killAuraV2Cleanup = nil
        end
    end
end)

-- Toggle V3
SectionAura:NewToggle("V3 (target)","",function(state)
    killAuraV3Enabled = state
    if state then
        if killAuraV1Enabled then
            killAuraV1Enabled = false
            if killAuraV1Cleanup then
                killAuraV1Cleanup()
                killAuraV1Cleanup = nil
            end
        end
        if killAuraV2Enabled then
            killAuraV2Enabled = false
            if killAuraV2Cleanup then
                killAuraV2Cleanup()
                killAuraV2Cleanup = nil
            end
        end
        
        killAuraV3Cleanup = startKillAuraV3()
    else
        if killAuraV3Cleanup then
            killAuraV3Cleanup()
            killAuraV3Cleanup = nil
        end
    end
end)

local SectionWall = TabPlayer:NewSection("Wall combo")

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local localPlayer = Players.LocalPlayer

local autoUseEnabled = false
local autoUseEnabled2 = false
local useCooldown = 0.2
local useCooldown2 = 0
local lastUseTime = 0
local lastUseTime2 = 0
local ActionIDCounter = 0
local ActionIDCounter2 = 0
local FIXED_CHARACTER = "Gon"

function generateActionID()
    ActionIDCounter = ActionIDCounter + 1
    return ActionIDCounter + math.random(1000, 5000)
end

function generateActionID2()
    ActionIDCounter2 = ActionIDCounter2 + 1
    return ActionIDCounter2 + math.random(1000, 5000)
end

function findNearestPlayer()
    local character = localPlayer.Character
    if not character then return nil end
    
    local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
    if not humanoidRootPart then return nil end
    
    local nearestPlayer = nil
    local shortestDistance = math.huge
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= localPlayer and player.Character then
            local targetRoot = player.Character:FindFirstChild("HumanoidRootPart")
            if targetRoot then
                local distance = (humanoidRootPart.Position - targetRoot.Position).Magnitude
                if distance < shortestDistance and distance < 100 then
                    shortestDistance = distance
                    nearestPlayer = player
                end
            end
        end
    end
    
    return nearestPlayer
end

function getWallPosition()
    local character = localPlayer.Character
    if not character then return Vector3.new(0, 0, 0) end
    
    local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
    if not humanoidRootPart then return Vector3.new(0, 0, 0) end
    
    local lookVector = humanoidRootPart.CFrame.LookVector
    local wallPosition = humanoidRootPart.Position + (lookVector * 5)
    
    return wallPosition
end

function getFromCFrame()
    local character = localPlayer.Character
    if not character then return CFrame.new() end
    
    local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
    if not humanoidRootPart then return CFrame.new() end
    
    return humanoidRootPart.CFrame
end

function useWallCombo()
    local targetPlayer = findNearestPlayer()
    if not targetPlayer or not targetPlayer.Character then
        return false
    end
    
    local localChar = localPlayer.Character
    if not localChar then return false end
    
    local abilityObject = ReplicatedStorage:WaitForChild("Characters"):WaitForChild(FIXED_CHARACTER):WaitForChild("WallCombo")
    local abilityRemote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Abilities"):WaitForChild("Ability")
    local combatRemote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Combat"):WaitForChild("Action")
    
    local actionId = generateActionID()
    local serverTime = tick()
    local wallPosition = getWallPosition()
    local fromCFrame = getFromCFrame()

    local abilityArgs = {
        abilityObject,
        actionId,
        [4] = targetPlayer.Character,
        [5] = wallPosition
    }
    abilityRemote:FireServer(unpack(abilityArgs))

    local combatArgs1 = {
        abilityObject,
        "Characters:" .. FIXED_CHARACTER .. ":WallCombo",
        1,
        actionId,
        {
            HitboxCFrames = {},
            BestHitCharacter = targetPlayer.Character,
            HitCharacters = {targetPlayer.Character},
            Ignore = {},
            DeathInfo = {},
            BlockedCharacters = {},
            HitInfo = {
                IsFacing = true,
                GetUp = true,
                IsInFront = true,
                Blocked = false
            },
            ServerTime = serverTime,
            Actions = {},
            FromCFrame = fromCFrame
        },
        "Action" .. math.random(1000, 9999),
        0
    }
    combatRemote:FireServer(unpack(combatArgs1))

    local combatArgs2 = {
        abilityObject,
        "Characters:" .. FIXED_CHARACTER .. ":WallCombo",
        2,
        actionId,
        {
            HitboxCFrames = {
                CFrame.new(wallPosition)
            },
            BestHitCharacter = targetPlayer.Character,
            HitCharacters = {targetPlayer.Character},
            Ignore = {
                ActionNumber1 = {
                    targetPlayer.Character
                }
            },
            DeathInfo = {},
            BlockedCharacters = {},
            HitInfo = {
                IsFacing = true,
                IsInFront = true,
                Blocked = false
            },
            ServerTime = serverTime,
            Actions = {
                ActionNumber1 = {}
            },
            FromCFrame = fromCFrame
        },
        "Action" .. math.random(1000, 9999)
    }
    combatRemote:FireServer(unpack(combatArgs2))

    local combatArgs3 = {
        abilityObject,
        "Characters:" .. FIXED_CHARACTER .. ":WallCombo",
        3,
        actionId,
        {
            HitboxCFrames = {
                CFrame.new(wallPosition)
            },
            BestHitCharacter = targetPlayer.Character,
            HitCharacters = {targetPlayer.Character},
            Ignore = {
                ActionNumber1 = {
                    targetPlayer.Character
                }
            },
            DeathInfo = {},
            BlockedCharacters = {},
            HitInfo = {
                IsFacing = true,
                IsInFront = true,
                Blocked = false
            },
            ServerTime = serverTime,
            Actions = {
                ActionNumber1 = {}
            },
            FromCFrame = fromCFrame
        },
        "Action" .. math.random(1000, 9999)
    }
    combatRemote:FireServer(unpack(combatArgs3))

    local combatArgs4 = {
        abilityObject,
        "Characters:" .. FIXED_CHARACTER .. ":WallCombo",
        4,
        actionId,
        {
            HitboxCFrames = {
                CFrame.new(wallPosition),
                CFrame.new(wallPosition)
            },
            BestHitCharacter = targetPlayer.Character,
            HitCharacters = {targetPlayer.Character},
            Ignore = {},
            DeathInfo = {},
            BlockedCharacters = {},
            HitInfo = {
                IsFacing = true,
                IsInFront = true,
                Blocked = false
            },
            ServerTime = serverTime,
            Actions = {
                ActionNumber1 = {
                    [targetPlayer.Name] = {
                        StartCFrameStr = tostring(CFrame.new(targetPlayer.Character.HumanoidRootPart.Position)),
                        ImpulseVelocity = Vector3.new(-67499, 150000, 307),
                        AbilityName = "WallCombo",
                        RotVelocityStr = "0.000000,0.000000,-0.000000",
                        VelocityStr = "0.000000,0.000000,0.000000",
                        Gravity = 200000,
                        RotImpulseVelocity = Vector3.new(8977, -5293, 6185),
                        Seed = math.random(100000000, 999999999),
                        LookVectorStr = tostring(fromCFrame.LookVector),
                        Duration = 2
                    }
                }
            },
            FromCFrame = fromCFrame
        },
        "Action" .. math.random(1000, 9999),
        0.1
    }
    combatRemote:FireServer(unpack(combatArgs4))

    return true
end

function useWallCombo2()
    local targetPlayer = findNearestPlayer()
    if not targetPlayer or not targetPlayer.Character then
        return false
    end
    
    local localChar = localPlayer.Character
    if not localChar then return false end
    
    local abilityObject = ReplicatedStorage:WaitForChild("Characters"):WaitForChild(FIXED_CHARACTER):WaitForChild("WallCombo")
    local abilityRemote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Abilities"):WaitForChild("Ability")
    local combatRemote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Combat"):WaitForChild("Action")
    
    local actionId = generateActionID2()
    local serverTime = tick()
    local wallPosition = getWallPosition()
    local fromCFrame = getFromCFrame()

    local abilityArgs = {
        abilityObject,
        actionId,
        [4] = targetPlayer.Character,
        [5] = wallPosition
    }
    abilityRemote:FireServer(unpack(abilityArgs))

    local combatArgs1 = {
        abilityObject,
        "Characters:" .. FIXED_CHARACTER .. ":WallCombo",
        1,
        actionId,
        {
            HitboxCFrames = {},
            BestHitCharacter = targetPlayer.Character,
            HitCharacters = {targetPlayer.Character},
            Ignore = {},
            DeathInfo = {},
            BlockedCharacters = {},
            HitInfo = {
                IsFacing = true,
                GetUp = true,
                IsInFront = true,
                Blocked = false
            },
            ServerTime = serverTime,
            Actions = {},
            FromCFrame = fromCFrame
        },
        "Action" .. math.random(1000, 9999),
        0
    }
    combatRemote:FireServer(unpack(combatArgs1))

    local combatArgs2 = {
        abilityObject,
        "Characters:" .. FIXED_CHARACTER .. ":WallCombo",
        2,
        actionId,
        {
            HitboxCFrames = {
                CFrame.new(wallPosition)
            },
            BestHitCharacter = targetPlayer.Character,
            HitCharacters = {targetPlayer.Character},
            Ignore = {
                ActionNumber1 = {
                    targetPlayer.Character
                }
            },
            DeathInfo = {},
            BlockedCharacters = {},
            HitInfo = {
                IsFacing = true,
                IsInFront = true,
                Blocked = false
            },
            ServerTime = serverTime,
            Actions = {
                ActionNumber1 = {}
            },
            FromCFrame = fromCFrame
        },
        "Action" .. math.random(1000, 9999)
    }
    combatRemote:FireServer(unpack(combatArgs2))

    local combatArgs3 = {
        abilityObject,
        "Characters:" .. FIXED_CHARACTER .. ":WallCombo",
        3,
        actionId,
        {
            HitboxCFrames = {
                CFrame.new(wallPosition)
            },
            BestHitCharacter = targetPlayer.Character,
            HitCharacters = {targetPlayer.Character},
            Ignore = {
                ActionNumber1 = {
                    targetPlayer.Character
                }
            },
            DeathInfo = {},
            BlockedCharacters = {},
            HitInfo = {
                IsFacing = true,
                IsInFront = true,
                Blocked = false
            },
            ServerTime = serverTime,
            Actions = {
                ActionNumber1 = {}
            },
            FromCFrame = fromCFrame
        },
        "Action" .. math.random(1000, 9999)
    }
    combatRemote:FireServer(unpack(combatArgs3))

    local combatArgs4 = {
        abilityObject,
        "Characters:" .. FIXED_CHARACTER .. ":WallCombo",
        4,
        actionId,
        {
            HitboxCFrames = {
                CFrame.new(wallPosition),
                CFrame.new(wallPosition)
            },
            BestHitCharacter = targetPlayer.Character,
            HitCharacters = {targetPlayer.Character},
            Ignore = {},
            DeathInfo = {},
            BlockedCharacters = {},
            HitInfo = {
                IsFacing = true,
                IsInFront = true,
                Blocked = false
            },
            ServerTime = serverTime,
            Actions = {
                ActionNumber1 = {
                    [targetPlayer.Name] = {
                        StartCFrameStr = tostring(CFrame.new(targetPlayer.Character.HumanoidRootPart.Position)),
                        ImpulseVelocity = Vector3.new(-67499, 150000, 307),
                        AbilityName = "WallCombo",
                        RotVelocityStr = "0.000000,0.000000,-0.000000",
                        VelocityStr = "0.000000,0.000000,0.000000",
                        Gravity = 200000,
                        RotImpulseVelocity = Vector3.new(8977, -5293, 6185),
                        Seed = math.random(100000000, 999999999),
                        LookVectorStr = tostring(fromCFrame.LookVector),
                        Duration = 2
                    }
                }
            },
            FromCFrame = fromCFrame
        },
        "Action" .. math.random(1000, 9999),
        0.1
    }
    combatRemote:FireServer(unpack(combatArgs4))

    return true
end

RunService.Heartbeat:Connect(function()
    if autoUseEnabled then
        local currentTime = tick()
        if currentTime - lastUseTime >= useCooldown then
            local success = useWallCombo()
            if success then
                lastUseTime = currentTime
            end
        end
    end
    
    if autoUseEnabled2 then
        local currentTime = tick()
        if currentTime - lastUseTime2 >= useCooldown2 then
            local success = useWallCombo2()
            if success then
                lastUseTime2 = currentTime
            end
        end
    end
end)

SectionWall:NewToggle("V1","",function(state)
    autoUseEnabled = state
end)

SectionWall:NewToggle("V2","",function(state)
    autoUseEnabled2 = state
end)
local SectionEmotes = TabPlayer:NewSection("Kill emotes")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local Workspace = game:WaitForChild("Workspace")
local RunService = game:GetService("RunService")

local localPlayer = Players.LocalPlayer

local autoUseEnabledV1 = false
local autoUseEnabledV2 = false
local useCooldownV1 = 0.1
local useCooldownV2 = 0.000000000000000001
local lastUseTimeV1 = 0
local lastUseTimeV2 = 0
local ActionIDCounterV1 = 0
local ActionIDCounterV2 = 0

function getAllKillEmotes()
    local killEmotesFolder = ReplicatedStorage:WaitForChild("Cosmetics"):WaitForChild("KillEmote")
    local emotes = {}
    
    for _, emote in pairs(killEmotesFolder:GetChildren()) do
        table.insert(emotes, emote.Name)
    end
    
    return emotes
end

local allKillEmotes = getAllKillEmotes()

function generateActionIDV1()
    ActionIDCounterV1 = ActionIDCounterV1 + 1
    return ActionIDCounterV1 + math.random(1000, 5000)
end

function generateActionIDV2()
    ActionIDCounterV2 = ActionIDCounterV2 + 1
    return ActionIDCounterV2 + math.random(1000, 5000)
end

function generateActionName()
    return "Action" .. math.random(1000, 5000)
end

function getRandomKillEmote()
    return allKillEmotes[math.random(1, #allKillEmotes)]
end

function findNearestPlayer()
    local character = localPlayer.Character
    if not character then return nil end
    
    local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
    if not humanoidRootPart then return nil end
    
    local nearestPlayer = nil
    local shortestDistance = math.huge
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= localPlayer and player.Character then
            local targetRoot = player.Character:FindFirstChild("HumanoidRootPart")
            if targetRoot then
                local distance = (humanoidRootPart.Position - targetRoot.Position).Magnitude
                if distance < shortestDistance and distance < 100 then
                    shortestDistance = distance
                    nearestPlayer = player
                end
            end
        end
    end
    
    return nearestPlayer
end

function generateKillEmoteCFrames(localChar, targetChar)
    local localRoot = localChar:FindFirstChild("HumanoidRootPart")
    local targetRoot = targetChar:FindFirstChild("HumanoidRootPart")
    
    if not localRoot or not targetRoot then return nil end
    
    local localPos = localRoot.Position
    local targetPos = targetRoot.Position
    
    local lookVector = (targetPos - localPos).Unit
    local fromCFrame = CFrame.new(localPos, targetPos)
    local targetCFrame = CFrame.new(targetPos)
    
    local phase1Vector = Vector3.new(
        math.random() * 2 - 1, 
        math.random() * 2 - 1, 
        math.random() * 2 - 1
    ).Unit
    
    local phase2Vector = Vector3.new(0, 0, -1)
    
    return {
        fromCFrame = fromCFrame,
        targetCFrame = targetCFrame,
        phase1Vector = phase1Vector,
        phase2Vector = phase2Vector,
        lookVector = lookVector
    }
end

function useKillEmoteOnPlayerV1()
    local killEmoteName = getRandomKillEmote()
    local targetPlayer = findNearestPlayer()
    if not targetPlayer or not targetPlayer.Character then
        return false
    end
    
    local localChar = localPlayer.Character
    if not localChar then return false end
    
    local cframes = generateKillEmoteCFrames(localChar, targetPlayer.Character)
    if not cframes then return false end
    
    local killEmoteObject = ReplicatedStorage:WaitForChild("Cosmetics"):WaitForChild("KillEmote"):WaitForChild(killEmoteName)
    local abilityRemote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Abilities"):WaitForChild("Ability")
    local combatRemote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Combat"):WaitForChild("Action")
    
    local actionId = generateActionIDV1()
    local serverTime = tick()
    
    local abilityArgs = {
        killEmoteObject,
        actionId,
        [4] = targetPlayer.Character
    }
    abilityRemote:FireServer(unpack(abilityArgs))
    
    local combatArgs1 = {
        killEmoteObject,
        "Cosmetics:KillEmote:" .. killEmoteName,
        1,
        actionId,
        {
            HitboxCFrames = {},
            BestHitCharacter = targetPlayer.Character,
            HitCharacters = {targetPlayer.Character},
            Ignore = {},
            DeathInfo = {
                {
                    targetPlayer.Character,
                    cframes.targetCFrame,
                    cframes.phase1Vector,
                    false
                }
            },
            BlockedCharacters = {},
            HitInfo = {
                IsFacing = true,
                GetUp = true,
                IsInFront = true,
                Blocked = false
            },
            ServerTime = serverTime,
            Actions = {},
            FromCFrame = cframes.fromCFrame
        },
        generateActionName(),
        0.1
    }
    combatRemote:FireServer(unpack(combatArgs1))
    
    local combatArgs2 = {
        killEmoteObject,
        "Cosmetics:KillEmote:" .. killEmoteName,
        2,
        actionId,
        {
            HitboxCFrames = {},
            BestHitCharacter = targetPlayer.Character,
            HitCharacters = {targetPlayer.Character},
            Ignore = {},
            DeathInfo = {
                {
                    targetPlayer.Character,
                    cframes.targetCFrame,
                    cframes.phase2Vector,
                    false
                }
            },
            BlockedCharacters = {},
            HitInfo = {
                IsFacing = true,
                IsInFront = false,
                Blocked = false
            },
            ServerTime = serverTime + 2,
            Actions = {
                ActionNumber1 = {
                    [targetPlayer.Name] = {
                        StartCFrameStr = tostring(cframes.targetCFrame),
                        Finished = true,
                        AbilityName = killEmoteName,
                        RotVelocityStr = "0.000000,0.000000,0.000000",
                        VelocityStr = "0.000000,0.000000,0.000000",
                        Duration = 2,
                        RotImpulseVelocity = Vector3.new(0, 0, 0),
                        Seed = math.random(100000000, 999999999),
                        LookVectorStr = tostring(cframes.lookVector),
                        NoCollisions = true,
                        ImpulseVelocity = Vector3.new(
                            math.random(-200000, 200000),
                            67500,
                            math.random(-200000, 200000)
                        )
                    }
                }
            },
            FromCFrame = cframes.fromCFrame
        },
        generateActionName(),
        0.1
    }
    combatRemote:FireServer(unpack(combatArgs2))
    
    return true
end

function useKillEmoteOnPlayerV2()
    local killEmoteName = getRandomKillEmote()
    local targetPlayer = findNearestPlayer()
    if not targetPlayer or not targetPlayer.Character then
        return false
    end
    
    local localChar = localPlayer.Character
    if not localChar then return false end
    
    local cframes = generateKillEmoteCFrames(localChar, targetPlayer.Character)
    if not cframes then return false end
    
    local killEmoteObject = ReplicatedStorage:WaitForChild("Cosmetics"):WaitForChild("KillEmote"):WaitForChild(killEmoteName)
    local abilityRemote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Abilities"):WaitForChild("Ability")
    local combatRemote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Combat"):WaitForChild("Action")
    
    local actionId = generateActionIDV2()
    local serverTime = tick()
    
    local abilityArgs = {
        killEmoteObject,
        actionId,
        [4] = targetPlayer.Character
    }
    abilityRemote:FireServer(unpack(abilityArgs))
    
    local combatArgs1 = {
        killEmoteObject,
        "Cosmetics:KillEmote:" .. killEmoteName,
        1,
        actionId,
        {
            HitboxCFrames = {},
            BestHitCharacter = targetPlayer.Character,
            HitCharacters = {targetPlayer.Character},
            Ignore = {},
            DeathInfo = {
                {
                    targetPlayer.Character,
                    cframes.targetCFrame,
                    cframes.phase1Vector,
                    false
                }
            },
            BlockedCharacters = {},
            HitInfo = {
                IsFacing = true,
                GetUp = true,
                IsInFront = true,
                Blocked = false
            },
            ServerTime = serverTime,
            Actions = {},
            FromCFrame = cframes.fromCFrame
        },
        generateActionName(),
        0.1
    }
    combatRemote:FireServer(unpack(combatArgs1))
    
    local combatArgs2 = {
        killEmoteObject,
        "Cosmetics:KillEmote:" .. killEmoteName,
        2,
        actionId,
        {
            HitboxCFrames = {},
            BestHitCharacter = targetPlayer.Character,
            HitCharacters = {targetPlayer.Character},
            Ignore = {},
            DeathInfo = {
                {
                    targetPlayer.Character,
                    cframes.targetCFrame,
                    cframes.phase2Vector,
                    false
                }
            },
            BlockedCharacters = {},
            HitInfo = {
                IsFacing = true,
                IsInFront = false,
                Blocked = false
            },
            ServerTime = serverTime + 2,
            Actions = {
                ActionNumber1 = {
                    [targetPlayer.Name] = {
                        StartCFrameStr = tostring(cframes.targetCFrame),
                        Finished = true,
                        AbilityName = killEmoteName,
                        RotVelocityStr = "0.000000,0.000000,0.000000",
                        VelocityStr = "0.000000,0.000000,0.000000",
                        Duration = 2,
                        RotImpulseVelocity = Vector3.new(0, 0, 0),
                        Seed = math.random(100000000, 999999999),
                        LookVectorStr = tostring(cframes.lookVector),
                        NoCollisions = true,
                        ImpulseVelocity = Vector3.new(
                            math.random(-200000, 200000),
                            67500,
                            math.random(-200000, 200000)
                        )
                    }
                }
            },
            FromCFrame = cframes.fromCFrame
        },
        generateActionName(),
        0.1
    }
    combatRemote:FireServer(unpack(combatArgs2))
    
    return true
end

RunService.Heartbeat:Connect(function()
    if autoUseEnabledV1 then
        local currentTime = tick()
        if currentTime - lastUseTimeV1 >= useCooldownV1 then
            local success = useKillEmoteOnPlayerV1()
            if success then
                lastUseTimeV1 = currentTime
            end
        end
    end
    
    if autoUseEnabledV2 then
        local currentTime = tick()
        if currentTime - lastUseTimeV2 >= useCooldownV2 then
            local success = useKillEmoteOnPlayerV2()
            if success then
                lastUseTimeV2 = currentTime
            end
        end
    end
end)

SectionEmotes:NewToggle("V1","",function(state)
    autoUseEnabledV1 = state
end)

SectionEmotes:NewToggle("V2","",function(state)
    autoUseEnabledV2 = state
end)

local SectionGod = TabPlayer:NewSection("God mod")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local localPlayer = Players.LocalPlayer

-- V1 (5 FPS)
local GodmodeV1 = {
    enabled = false,
    connection = nil,
    autoHealConnection = nil,
    targetFPS = 5,  -- 5 FPS
    frameTime = 1/5,  -- 0.2 секунды
    accumulator = 0,
    lastExecuteTime = 0,
    lastHealTime = 0
}

-- V2 (15 FPS)
local GodmodeV2 = {
    enabled = false,
    connection = nil,
    autoHealConnection = nil,
    targetFPS = 15,  -- 15 FPS
    frameTime = 1/15,  -- ~0.0667 секунды
    accumulator = 0,
    lastExecuteTime = 0,
    lastHealTime = 0
}

local cachedRemotes = {
    abilityRemote = nil,
    combatRemote = nil,
    wallComboObject = nil
}

function cacheObjects()
    if not cachedRemotes.abilityRemote then
        cachedRemotes.abilityRemote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Abilities"):WaitForChild("Ability")
    end
    if not cachedRemotes.combatRemote then
        cachedRemotes.combatRemote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Combat"):WaitForChild("Action")
    end
    if not cachedRemotes.wallComboObject then
        cachedRemotes.wallComboObject = ReplicatedStorage:WaitForChild("Characters"):WaitForChild("Gon"):WaitForChild("WallCombo")
    end
end

function executeGodmode(godmodeTable)
    local success = pcall(function()
        cacheObjects()
        
        local npcsFolder = workspace:WaitForChild("Characters"):WaitForChild("NPCs")
        local activeDummies = {}
        
        if npcsFolder then
            for _, npc in pairs(npcsFolder:GetChildren()) do
                local humanoid = npc:FindFirstChild("Humanoid")
                local hrp = npc:FindFirstChild("HumanoidRootPart")
                
                if hrp and humanoid and humanoid.Health > 0 then
                    table.insert(activeDummies, npc)
                    if #activeDummies >= 3 then break end
                end
            end
        end
        
        if #activeDummies > 0 then
            for _, dummy in pairs(activeDummies) do
                local hrp = dummy:FindFirstChild("HumanoidRootPart")
                if hrp then
                    cachedRemotes.abilityRemote:FireServer(
                        cachedRemotes.wallComboObject,
                        999999,
                        nil,
                        dummy,
                        hrp.Position
                    )
                    
                    cachedRemotes.combatRemote:FireServer(
                        cachedRemotes.wallComboObject,
                        "Characters:Gon:WallCombo",
                        1,
                        999999,
                        {
                            HitboxCFrames = {hrp.CFrame, hrp.CFrame},
                            BestHitCharacter = dummy,
                            HitCharacters = {dummy},
                            Ignore = {},
                            DeathInfo = {},
                            BlockedCharacters = {},
                            HitInfo = {IsFacing = true, GetUp = true, IsInFront = true, Blocked = false},
                            ServerTime = tick(),
                            Actions = {},
                            FromCFrame = hrp.CFrame
                        },
                        "Action150",
                        0
                    )
                end
            end
        end
    end)
end

function autoHeal(godmodeTable)
    while godmodeTable.enabled do
        local currentTime = tick()
        
        if currentTime - godmodeTable.lastHealTime >= 0.3 then
            local character = localPlayer.Character
            if character then
                local humanoid = character:FindFirstChild("Humanoid")
                if humanoid then
                    humanoid.Health = humanoid.MaxHealth
                end
            end
            godmodeTable.lastHealTime = currentTime
        end
        
        task.wait(0.1)
    end
end

function StartGodmode(godmodeTable)
    if godmodeTable.enabled then return end
    
    godmodeTable.enabled = true
    godmodeTable.accumulator = 0
    godmodeTable.lastExecuteTime = tick()
    godmodeTable.lastHealTime = 0
    
    cacheObjects()
    
    godmodeTable.autoHealConnection = task.spawn(function()
        autoHeal(godmodeTable)
    end)
    
    godmodeTable.connection = RunService.Heartbeat:Connect(function(deltaTime)
        if not godmodeTable.enabled then return end
        
        godmodeTable.accumulator = godmodeTable.accumulator + deltaTime
        
        while godmodeTable.accumulator >= godmodeTable.frameTime do
            executeGodmode(godmodeTable)
            godmodeTable.accumulator = godmodeTable.accumulator - godmodeTable.frameTime
        end
    end)
end

function StopGodmode(godmodeTable)
    if not godmodeTable.enabled then return end
    
    godmodeTable.enabled = false
    
    if godmodeTable.connection then
        godmodeTable.connection:Disconnect()
        godmodeTable.connection = nil
    end
    
    if godmodeTable.autoHealConnection then
        task.cancel(godmodeTable.autoHealConnection)
        godmodeTable.autoHealConnection = nil
    end
end

SectionGod:NewToggle("V1","",function(state)
    if state then
        StartGodmode(GodmodeV1)
    else
        StopGodmode(GodmodeV1)
    end
end)

SectionGod:NewToggle("V2","",function(state)
    if state then
        StartGodmode(GodmodeV2)
    else
        StopGodmode(GodmodeV2)
    end
end)

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local localPlayer = Players.LocalPlayer

-- Создаем две отдельные системы для V1 и V2
local GodmodeV1 = {
    enabled = false,
    connection = nil,
    autoHealConnection = nil,
    targetFPS = 50,  -- FPS для V1
    frameTime = 1/50,
    accumulator = 0,
    lastExecuteTime = 0,
    lastHealTime = 0
}

local GodmodeV2 = {
    enabled = false,
    connection = nil,
    autoHealConnection = nil,
    targetFPS = 150,  -- FPS для V2
    frameTime = 1/150,
    accumulator = 0,
    lastExecuteTime = 0,
    lastHealTime = 0
}

local cachedRemotes = {
    abilityRemote = nil,
    combatRemote = nil,
    wallComboObject = nil
}

function cacheObjects()
    if not cachedRemotes.abilityRemote then
        cachedRemotes.abilityRemote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Abilities"):WaitForChild("Ability")
    end
    if not cachedRemotes.combatRemote then
        cachedRemotes.combatRemote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Combat"):WaitForChild("Action")
    end
    if not cachedRemotes.wallComboObject then
        cachedRemotes.wallComboObject = ReplicatedStorage:WaitForChild("Characters"):WaitForChild("Gon"):WaitForChild("WallCombo")
    end
end

-- Общая функция выполнения для обоих версий
function executeGodmode()
    local success = pcall(function()
        cacheObjects()
        
        local npcsFolder = workspace:WaitForChild("Characters"):WaitForChild("NPCs")
        local activeDummies = {}
        
        if npcsFolder then
            for _, npc in pairs(npcsFolder:GetChildren()) do
                local humanoid = npc:FindFirstChild("Humanoid")
                local hrp = npc:FindFirstChild("HumanoidRootPart")
                
                if hrp and humanoid and humanoid.Health > 0 then
                    table.insert(activeDummies, npc)
                    if #activeDummies >= 3 then break end
                end
            end
        end
        
        if #activeDummies > 0 then
            for _, dummy in pairs(activeDummies) do
                local hrp = dummy:FindFirstChild("HumanoidRootPart")
                if hrp then
                    cachedRemotes.abilityRemote:FireServer(
                        cachedRemotes.wallComboObject,
                        999999,
                        nil,
                        dummy,
                        hrp.Position
                    )
                    
                    cachedRemotes.combatRemote:FireServer(
                        cachedRemotes.wallComboObject,
                        "Characters:Gon:WallCombo",
                        1,
                        999999,
                        {
                            HitboxCFrames = {hrp.CFrame, hrp.CFrame},
                            BestHitCharacter = dummy,
                            HitCharacters = {dummy},
                            Ignore = {},
                            DeathInfo = {},
                            BlockedCharacters = {},
                            HitInfo = {IsFacing = true, GetUp = true, IsInFront = true, Blocked = false},
                            ServerTime = tick(),
                            Actions = {},
                            FromCFrame = hrp.CFrame
                        },
                        "Action150",
                        0
                    )
                end
            end
        end
    end)
end

-- Функция лечения (общая для обеих версий)
function autoHeal(godmodeSystem)
    while godmodeSystem.enabled do
        local currentTime = tick()
        
        if currentTime - godmodeSystem.lastHealTime >= 0.3 then
            local character = localPlayer.Character
            if character then
                local humanoid = character:FindFirstChild("Humanoid")
                if humanoid then
                    humanoid.Health = humanoid.MaxHealth
                end
            end
            godmodeSystem.lastHealTime = currentTime
        end
        
        task.wait(0.1)
    end
end

-- Функции для V1
function GodmodeV1:Start()
    if self.enabled then return end
    
    self.enabled = true
    self.accumulator = 0
    self.lastExecuteTime = tick()
    self.lastHealTime = 0
    
    cacheObjects()
    
    self.autoHealConnection = task.spawn(function()
        autoHeal(self)
    end)
    
    self.connection = RunService.Heartbeat:Connect(function(deltaTime)
        if not self.enabled then return end
        
        self.accumulator = self.accumulator + deltaTime
        
        while self.accumulator >= self.frameTime do
            executeGodmode()
            self.accumulator = self.accumulator - self.frameTime
        end
    end)
end

function GodmodeV1:Stop()
    if not self.enabled then return end
    
    self.enabled = false
    
    if self.connection then
        self.connection:Disconnect()
        self.connection = nil
    end
    
    if self.autoHealConnection then
        task.cancel(self.autoHealConnection)
        self.autoHealConnection = nil
    end
end

function GodmodeV1:Toggle()
    if self.enabled then
        self:Stop()
        return false
    else
        self:Start()
        return true
    end
end

-- Функции для V2
function GodmodeV2:Start()
    if self.enabled then return end
    
    self.enabled = true
    self.accumulator = 0
    self.lastExecuteTime = tick()
    self.lastHealTime = 0
    
    cacheObjects()
    
    self.autoHealConnection = task.spawn(function()
        autoHeal(self)
    end)
    
    self.connection = RunService.Heartbeat:Connect(function(deltaTime)
        if not self.enabled then return end
        
        self.accumulator = self.accumulator + deltaTime
        
        while self.accumulator >= self.frameTime do
            executeGodmode()
            self.accumulator = self.accumulator - self.frameTime
        end
    end)
end

function GodmodeV2:Stop()
    if not self.enabled then return end
    
    self.enabled = false
    
    if self.connection then
        self.connection:Disconnect()
        self.connection = nil
    end
    
    if self.autoHealConnection then
        task.cancel(self.autoHealConnection)
        self.autoHealConnection = nil
    end
end

function GodmodeV2:Toggle()
    if self.enabled then
        self:Stop()
        return false
    else
        self:Start()
        return true
    end
end

-- Интеграция с вашим UI
local SectionLag = TabPlayer:NewSection("Lagger")

local v1Toggle = SectionLag:NewToggle("V1","",function(state)
    if state then
        -- Включаем V1
        if GodmodeV2.enabled then
            GodmodeV2:Stop()
        end
        GodmodeV1:Start()
    else
        -- Выключаем V1
        GodmodeV1:Stop()
    end
end)

local v2Toggle = SectionLag:NewToggle("V2","",function(state)
    if state then
        -- Включаем V2
        if GodmodeV1.enabled then
            GodmodeV1:Stop()
        end
        GodmodeV2:Start()
    else
        -- Выключаем V2
        GodmodeV2:Stop()
    end
end)

-- Дополнительная функция для отключения обоих режимов при необходимости
function StopAllGodmodes()
    GodmodeV1:Stop()
    GodmodeV2:Stop()
end

-- Автоматическая очистка при выходе из игры
game:GetService("Players").PlayerRemoving:Connect(function(player)
    if player == localPlayer then
        StopAllGodmodes()
    end
end)
local TabPlayer = Window:NewTab("Player")
Window:NewTab("PvP")
Window:NewTab("Others")
local SectionDash = TabPlayer:NewSection("Dash")
local DashToggle = false
SectionDash:NewToggle("Instant","",function(state)
    DashToggle = state
end)
spawn(function()
    while true do
        local cooldowns = game:GetService("ReplicatedStorage").Settings.Cooldowns
        local dash = cooldowns:FindFirstChild("Dash")
        if dash then
            dash.Value = DashToggle and 0 or 100
        end
        wait(0.01)
    end
end)
local DashSpeed = 100
local dashMult = game:GetService("ReplicatedStorage").Settings.Multipliers:FindFirstChild("DashSpeed")
if dashMult then DashSpeed = dashMult.Value end
local dashSlider = SectionDash:NewSlider("Speed","",1000,100,function(value)
    local mult = game:GetService("ReplicatedStorage").Settings.Multipliers:FindFirstChild("DashSpeed")
    if mult then
        mult.Value = value
    end
end)
task.delay(0.1, function()
    if dashSlider then
        pcall(function() dashSlider:SetValue(DashSpeed) end)
    end
end)
local SectionMelee = TabPlayer:NewSection("Melee")
local MeleeToggle = false
SectionMelee:NewToggle("Instant","",function(state)
    MeleeToggle = state
end)
spawn(function()
    while true do
        local cooldowns = game:GetService("ReplicatedStorage").Settings.Cooldowns
        local melee = cooldowns:FindFirstChild("Melee")
        if melee then
            melee.Value = MeleeToggle and 0 or 100
        end
        wait(0.01)
    end
end)
local MeleeSpeed = 100
local meleeMult = game:GetService("ReplicatedStorage").Settings.Multipliers:FindFirstChild("MeleeSpeed")
if meleeMult then MeleeSpeed = meleeMult.Value end
local meleeSlider = SectionMelee:NewSlider("Speed","",1000,100,function(value)
    local mult = game:GetService("ReplicatedStorage").Settings.Multipliers:FindFirstChild("MeleeSpeed")
    if mult then
        mult.Value = value
    end
end)
task.delay(0.1, function()
    if meleeSlider then
        pcall(function() meleeSlider:SetValue(MeleeSpeed) end)
    end
end)
local ClickBoostEnabled = false
SectionMelee:NewToggle("Super","",function(state)
    ClickBoostEnabled = state
end)
local SuperHitEnabled = false
SectionMelee:NewToggle("Fling","",function(state)
    SuperHitEnabled = state
end)
local UIS = game:GetService("UserInputService")
UIS.InputBegan:Connect(function(input, gp)
    if gp then return end
    if not ClickBoostEnabled then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 or
       input.UserInputType == Enum.UserInputType.Touch then
        task.spawn(function()
            local multipliers = game:GetService("ReplicatedStorage").Settings.Multipliers
            local rag = multipliers:FindFirstChild("RagdollPower")
            local dmg = multipliers:FindFirstChild("MeleeDamage")
            if dmg then dmg.Value = 1111111 end
            task.wait(0.35)
            local steps = 20
            for i = 1, steps do
                local t = i / steps
                if rag then rag.Value = 100 + (2222222222 - 100) * (1 - t) end
                if dmg then dmg.Value = 100 + (1111111 - 100) * (1 - t) end
            end
            if rag then rag.Value = 100 end
            if dmg then dmg.Value = 100 end
        end)
    end
end)
UIS.InputBegan:Connect(function(input, gp)
    if gp then return end
    if not SuperHitEnabled then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 or
       input.UserInputType == Enum.UserInputType.Touch then
        task.spawn(function()
            local multipliers = game:GetService("ReplicatedStorage").Settings.Multipliers
            local rag = multipliers:FindFirstChild("RagdollPower")
            local dmg = multipliers:FindFirstChild("MeleeDamage")
            if rag then rag.Value = 9999999 end
            if dmg then dmg.Value = 1111111 end
            task.wait(0.35)
            local steps = 20
            for i = 1, steps do
                local t = i / steps
                if rag then rag.Value = 100 + (2222222222 - 100) * (1 - t) end
                if dmg then dmg.Value = 100 + (1111111 - 100) * (1 - t) end
            end
            if rag then rag.Value = 100 end
            if dmg then dmg.Value = 100 end
        end)
    end
end)
local SectionMove = TabPlayer:NewSection("Movement")


local player = game:GetService("Players").LocalPlayer
local RunService = game:GetService("RunService")
local speed = 10
local connection

SectionMove:NewToggle("Tp walk", " ", function(state)
    if state then
        local character = player.Character or player.CharacterAdded:Wait()
        local humanoid = character:WaitForChild("Humanoid")
        
        connection = RunService.Heartbeat:Connect(function(delta)
            if humanoid and humanoid.MoveDirection.Magnitude > 0 then
                character:TranslateBy(humanoid.MoveDirection * delta * speed)
            end
        end)
    else
        if connection then
            connection:Disconnect()
            connection = nil
        end
    end
end)

SectionMove:NewSlider("Speed", " ", 1000, 0, function(value)
    speed = value
end)


