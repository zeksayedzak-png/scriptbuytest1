-- ================================================
-- 📱 MOBILE COMPATIBLE SMART BYPASS v3.1
-- ⚡ RANDOM PATTERNS EDITION
-- ⚡ WORKING WITH: loadstring(game:HttpGet(""))()
-- ================================================

-- First, check if we're on mobile
local isMobile = false
pcall(function()
    isMobile = game:GetService("UserInputService").TouchEnabled
end)

print("📱 Mobile Mode:", isMobile)

-- Use safe service getting
local function getService(serviceName)
    local success, service = pcall(function()
        return game:GetService(serviceName)
    end)
    return success and service or nil
end

-- Get services safely
local Players = getService("Players")
local HttpService = getService("HttpService")
local ReplicatedStorage = getService("ReplicatedStorage")
local UserInputService = getService("UserInputService") or {TouchEnabled = false}

if not Players or not ReplicatedStorage then
    print("❌ Essential services not available")
    return
end

local plr = Players.LocalPlayer
if not plr then
    print("❌ Player not found")
    return
end

-- Simplified configuration for mobile
local MOBILE_CONFIG = {
    Version = "RANDOM_v3.1",
    MaxRuntime = 60, -- Shorter for mobile
    MaxRequests = 2, -- Slower for mobile
    UseSimpleUI = true
}

-- Mobile-optimized variables
local attackActive = false
local attackStartTime = 0

-- ================================================
-- 🎲 RANDOM PATTERN GENERATOR (المعدل)
-- ================================================

-- Generate RANDOM payloads each time
local function generateRandomPayloads(productId)
    -- النمط 1 فقط: Simple ID
    local allPatterns = {
        -- Pattern 1: Simple ID
        function(id) return id end,
    }
    
    -- Generate 1 payload only
    local numPayloads = 1
    local payloads = {}
    
    for i = 1, numPayloads do
        local patternFunc = allPatterns[i]
        if patternFunc then
            local payload = patternFunc(productId)
            table.insert(payloads, payload)
        end
    end
    
    print("🎲 Generated Pattern 1 only")
    return payloads
end

-- ================================================
-- 📱 MOBILE-OPTIMIZED FUNCTIONS
-- ================================================

-- Safe request function for mobile
local function mobileSafeRequest(func)
    if attackActive then
        local currentTime = os.clock()
        -- Simple rate limiting
        task.wait(0.5 + math.random() * 0.5)
        
        local success, result = pcall(func)
        return success and result or nil
    end
    return nil
end

-- Mobile-optimized attack WITH RANDOM PATTERNS
local function MOBILE_BYPASS_ATTACK(productId)
    if attackActive then
        return {"❌ Attack already running"}
    end
    
    attackActive = true
    attackStartTime = os.time()
    local results = {}
    
    -- Auto-stop timer for mobile
    task.spawn(function()
        while attackActive do
            task.wait(1)
            if os.time() - attackStartTime >= MOBILE_CONFIG.MaxRuntime then
                attackActive = false
                print("⏰ Mobile auto-stop")
                break
            end
        end
    end)
    
    -- 🔄 GENERATE NEW RANDOM PAYLOADS EACH TIME
    local mobilePayloads = generateRandomPayloads(productId)
    
    -- Try to find remotes safely
    task.spawn(function()
        local remotesFound = 0
        
        if ReplicatedStorage then
            -- Get all remotes first
            local allRemotes = {}
            for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
                if remote:IsA("RemoteEvent") then
                    table.insert(allRemotes, remote)
                end
            end
            
            -- Shuffle remotes randomly too
            for i = #allRemotes, 2, -1 do
                local j = math.random(1, i)
                allRemotes[i], allRemotes[j] = allRemotes[j], allRemotes[i]
            end
            
            remotesFound = #allRemotes
            
            -- Try random remotes with random patterns
            for _, remote in ipairs(allRemotes) do
                if not attackActive then break end
                
                -- Try different payloads in random order
                local payloadsCopy = {}
                for i, p in ipairs(mobilePayloads) do
                    payloadsCopy[i] = p
                end
                
                -- Shuffle payloads for this remote
                for i = #payloadsCopy, 2, -1 do
                    local j = math.random(1, i)
                    payloadsCopy[i], payloadsCopy[j] = payloadsCopy[j], payloadsCopy[i]
                end
                
                for _, payload in ipairs(payloadsCopy) do
                    if not attackActive then break end
                    
                    local result = mobileSafeRequest(function()
                        local success = pcall(function()
                            remote:FireServer(payload)
                        end)
                        return success and "🎲→" .. remote.Name or nil
                    end)
                    
                    if result then
                        table.insert(results, result)
                        break
                    end
                    
                    task.wait(0.3 + math.random() * 0.2) -- Random delay
                end
            end
        end
        
        print("📱 Remotes scanned:", remotesFound)
        attackActive = false
    end)
    
    -- Wait for attack to complete
    local waitTime = 0
    while attackActive and waitTime < MOBILE_CONFIG.MaxRuntime do
        task.wait(1)
        waitTime = waitTime + 1
    end
    
    return results
end

-- ================================================
-- 📱 MOBILE SIMPLE UI
-- ================================================

local function CREATE_MOBILE_UI()
    -- Remove existing UI
    if plr.PlayerGui:FindFirstChild("MobileBypassUI") then
        plr.PlayerGui.MobileBypassUI:Destroy()
    end
    
    -- Create simple UI
    local gui = Instance.new("ScreenGui")
    gui.Name = "MobileBypassUI"
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    
    -- Main container
    local main = Instance.new("Frame")
    main.Size = UDim2.new(0.9, 0, 0.35, 0)
    main.Position = UDim2.new(0.05, 0, 0.1, 0)
    main.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    main.BorderSizePixel = 0
    
    -- Title
    local title = Instance.new("TextLabel")
    title.Text = "🎲 PATTERN 1 ONLY"
    title.Size = UDim2.new(1, 0, 0.2, 0)
    title.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
    title.TextColor3 = Color3.new(1, 1, 1)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 16
    
    -- Input for ID
    local input = Instance.new("TextBox")
    input.PlaceholderText = "Enter ID here..."
    input.Text = ""
    input.Size = UDim2.new(0.8, 0, 0.2, 0)
    input.Position = UDim2.new(0.1, 0, 0.25, 0)
    input.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    input.TextColor3 = Color3.new(1, 1, 1)
    input.Font = Enum.Font.Gotham
    input.TextSize = 14
    
    -- Start button
    local button = Instance.new("TextButton")
    button.Text = "🎲 TEST PATTERN 1"
    button.Size = UDim2.new(0.8, 0, 0.25, 0)
    button.Position = UDim2.new(0.1, 0, 0.5, 0)
    button.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 14
    
    -- Status
    local status = Instance.new("TextLabel")
    status.Text = "Ready - Pattern 1 Only"
    status.Size = UDim2.new(0.8, 0, 0.15, 0)
    status.Position = UDim2.new(0.1, 0, 0.8, 0)
    status.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    status.TextColor3 = Color3.new(1, 1, 1)
    status.Font = Enum.Font.Gotham
    status.TextSize = 12
    
    -- Close button
    local close = Instance.new("TextButton")
    close.Text = "X"
    close.Size = UDim2.new(0.1, 0, 0.15, 0)
    close.Position = UDim2.new(0.85, 0, 0.02, 0)
    close.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    close.TextColor3 = Color3.new(1, 1, 1)
    close.Font = Enum.Font.GothamBold
    
    -- Assemble UI
    title.Parent = main
    input.Parent = main
    button.Parent = main
    status.Parent = main
    close.Parent = main
    main.Parent = gui
    gui.Parent = plr.PlayerGui
    
    -- Button functionality
    button.MouseButton1Click:Connect(function()
        if attackActive then
            status.Text = "Please wait..."
            return
        end
        
        local targetId = tonumber(input.Text)
        if not targetId then
            status.Text = "Enter valid number"
            task.wait(1.5)
            status.Text = "Ready"
            return
        end
        
        button.Text = "🎲 TESTING..."
        button.BackgroundColor3 = Color3.fromRGB(255, 150, 0)
        status.Text = "Testing Pattern 1..."
        
        task.spawn(function()
            task.wait(0.5)
            
            status.Text = "Pattern 1 attack started"
            
            local results = MOBILE_BYPASS_ATTACK(targetId)
            
            if #results > 0 then
                status.Text = "✅ " .. #results .. " hits"
                status.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
                
                -- Print results to output
                for _, r in ipairs(results) do
                    print("[PATTERN 1] " .. r)
                end
            else
                status.Text = "❌ No success"
                status.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
            end
            
            button.Text = "🎲 TEST PATTERN 1"
            button.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
            
            task.wait(3)
            status.Text = "Ready - Pattern 1 Only"
            status.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
        end)
    end)
    
    -- Close button
    close.MouseButton1Click:Connect(function()
        gui:Destroy()
    end)
    
    print("✅ Mobile UI created (Pattern 1 Only)")
    return gui
end

-- ================================================
-- 📱 INITIALIZATION FOR MOBILE
-- ================================================

print("\n" .. string.rep("=", 50))
print("🎲 PATTERN 1 ONLY BYPASS LOADED")
print("⚡ Testing: Pattern 1 only")
print("📱 Optimized for mobile")
print(string.rep("=", 50))

-- Wait a bit then create UI
task.wait(2)

if plr and plr.PlayerGui then
    CREATE_MOBILE_UI()
    
    -- Mobile notification
    task.spawn(function()
        local notify = Instance.new("TextLabel")
        notify.Text = "🎲 Pattern 1 Only Ready"
        notify.Size = UDim2.new(0.7, 0, 0.05, 0)
        notify.Position = UDim2.new(0.15, 0, 0.05, 0)
        notify.BackgroundColor3 = Color3.fromRGB(150, 0, 255)
        notify.TextColor3 = Color3.new(1, 1, 1)
        notify.Font = Enum.Font.GothamBold
        notify.TextSize = 12
        notify.Parent = plr.PlayerGui
        
        task.wait(4)
        pcall(function() notify:Destroy() end)
    end)
else
    print("⚠️ Could not create UI - using console mode")
    print("Type: MobileBypass(123) to test ID 123")
end

-- Export functions
_G.MobileBypass = MOBILE_BYPASS_ATTACK
_G.MobileStatus = function()
    return {
        active = attackActive,
        runtime = attackActive and (os.time() - attackStartTime) or 0
    }
end

-- Test function to see pattern
_G.TestPattern = function(id)
    local patterns = generateRandomPayloads(id or 123)
    print("\n🎲 Pattern 1 for ID:", id)
    for i, p in ipairs(patterns) do
        print(i .. ":", p)
    end
    return patterns
end

print("\n✅ READY! Use on mobile with: loadstring(game:HttpGet('URL'))()")
print("🎲 Only Pattern 1: function(id) return id end")
return "🎲 Pattern 1 Only Bypass v3.1 Loaded"
