--[[
    Dominion Outfit Fix - standalone LocalScript

    Place this LocalScript somewhere that runs on the client.
    It targets Workspace.NPCFolders.FriendlyFolder only.

    The IDs below are the texture asset IDs supplied by the user.
    This script assigns them directly to ShirtTemplate and PantsTemplate.
]]

local Workspace = game:GetService("Workspace")

local CONFIG = {
    FolderPath = { "NPCFolders", "FriendlyFolder" },

    -- Confirmed clothing texture asset IDs.
    ShirtTemplate = "17417478832", -- Dominion Defense Force ALT
    PantsTemplate = "17417459614", -- Dominion Defense Force

    -- Reapply when a Friendly NPC is added or its classic clothing is replaced.
    WatchForClothingReplacement = true,
    InitialScanDelay = 0.25,
    RetryDelays = { 0.5, 1.5, 3 },
    Debug = true,
}

local SPECS = {
    {
        Class = "Shirt",
        Property = "ShirtTemplate",
        TemplateId = CONFIG.ShirtTemplate,
        ManagedName = "DominionClientShirt",
    },
    {
        Class = "Pants",
        Property = "PantsTemplate",
        TemplateId = CONFIG.PantsTemplate,
        ManagedName = "DominionClientPants",
    },
}

local templates = {}
local loadAttempted = {}
local applying = setmetatable({}, { __mode = "k" })
local queued = setmetatable({}, { __mode = "k" })
local watchedNPCs = setmetatable({}, { __mode = "k" })
local watchedClothing = setmetatable({}, { __mode = "k" })

local function log(message)
    if CONFIG.Debug then
        print("[Dominion Outfit] " .. tostring(message))
    end
end

local function warnf(message)
    warn("[Dominion Outfit] " .. tostring(message))
end

local function getFriendlyFolder()
    local current = Workspace
    for _, name in ipairs(CONFIG.FolderPath) do
        current = current:FindFirstChild(name)
        if not current then
            return nil
        end
    end
    return current
end

local function normalizeTemplate(value)
    if typeof(value) ~= "string" or value == "" then
        return nil
    end
    if value:match("^rbxassetid://%d+$") then
        return value
    end
    if value:match("^%d+$") then
        return "rbxassetid://" .. value
    end
    return value
end

local function loadTemplate(spec)
    if templates[spec.Class] then
        return templates[spec.Class]
    end

    local template = normalizeTemplate(spec.TemplateId)
    if not template then
        warnf(("No valid %s texture ID is configured."):format(spec.Class))
        return nil
    end

    templates[spec.Class] = template
    return template
end

local function getOrCreateClothing(npc, spec)
    local selected = npc:FindFirstChildOfClass(spec.Class)
    if selected and selected.Name == spec.ManagedName then
        return selected
    end

    -- Prefer an existing classic clothing instance to avoid duplicate classes.
    if selected then
        selected.Name = spec.ManagedName
        return selected
    end

    local item = Instance.new(spec.Class)
    item.Name = spec.ManagedName
    item.Parent = npc
    return item
end

local function applyNPC(npc)
    if not npc or not npc:IsA("Model") or applying[npc] then
        return
    end
    applying[npc] = true

    local humanoid = npc:FindFirstChildOfClass("Humanoid")
    if not humanoid then
        applying[npc] = nil
        return
    end

    for _, spec in ipairs(SPECS) do
        local template = loadTemplate(spec)
        if template then
            local ok, err = pcall(function()
                local clothing = getOrCreateClothing(npc, spec)
                if clothing[spec.Property] ~= template then
                    clothing[spec.Property] = template
                end
            end)
            if not ok then
                warnf(("%s failed on %s: %s"):format(spec.Property, npc:GetFullName(), tostring(err)))
            end
        end
    end

    applying[npc] = nil
end

local function queueApply(npc)
    if queued[npc] then
        return
    end
    queued[npc] = true
    task.spawn(function()
        task.wait(CONFIG.InitialScanDelay)
        if npc.Parent then
            applyNPC(npc)
        end
        for _, delaySeconds in ipairs(CONFIG.RetryDelays) do
            task.wait(delaySeconds)
            if not npc.Parent then
                break
            end
            applyNPC(npc)
        end
        queued[npc] = nil
    end)
end

local function watchNPC(npc)
    if watchedNPCs[npc] or not npc:IsA("Model") then
        return
    end
    watchedNPCs[npc] = true
    queueApply(npc)

    if not CONFIG.WatchForClothingReplacement then
        return
    end

    npc.ChildAdded:Connect(function(child)
        if child:IsA("Shirt") or child:IsA("Pants") then
            -- Ignore the script's own writes; reapply only if another system
            -- inserts/replaces classic clothing afterwards.
            if child.Name ~= "DominionClientShirt" and child.Name ~= "DominionClientPants" then
                task.defer(function()
                    if npc.Parent then
                        queueApply(npc)
                    end
                end)
            end
        end
    end)

    npc.ChildRemoved:Connect(function(child)
        if child:IsA("Shirt") or child:IsA("Pants") then
            task.defer(function()
                if npc.Parent then
                    queueApply(npc)
                end
            end)
        end
    end)
end

local function start()
    local folder = getFriendlyFolder()
    if not folder then
        warnf("Could not find Workspace.NPCFolders.FriendlyFolder. Check CONFIG.FolderPath.")
        return
    end

    for _, npc in ipairs(folder:GetChildren()) do
        watchNPC(npc)
    end

    folder.ChildAdded:Connect(function(npc)
        watchNPC(npc)
    end)

    log(("Running standalone on %s; existing NPCs: %d"):format(folder:GetFullName(), #folder:GetChildren()))
end

start()
