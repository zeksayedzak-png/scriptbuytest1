-- ================================================
-- 📱 MOBILE COMPATIBLE SMART BYPASS v3.1
-- ⚡ PATTERN 1 ONLY - DIRECT ID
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
    Version = "PATTERN_1_ONLY",
    MaxRuntime = 60,
    MaxRequests = 2,
    UseSimpleUI = true
}

-- Mobile-optimized variables
local attackActive = false
local attackStartTime = 0

-- ================================================
-- 🎯 PATTERN 1 ONLY: DIRECT ID
-- ================================================

-- Pattern 1: Send ID directly as number
local function generatePattern1Payload(productId)
    -- النمط 1 فقط: إرجاع الرقم مباشرة
    return productId  -- إرسال: 12345 (رقم فقط)
end

-- Mobile-safe request function
local function mobileSafeRequest(func)
    if attackActive then
        task.wait(0.5 + math.random() * 0.5)
        local success, result = pcall(func)
        return success and result or nil
    end
    return nil
end

-- Mobile-optimized attack WITH PATTERN 1 ONLY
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
    
    -- 🔄 USE ONLY PATTERN 1
    local mobilePayload = generatePattern1Payload(productId)
    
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
            
            remotesFound = #allRemotes
            
            -- Try ALL remotes with PATTERN 1 ONLY
            for _, remote in ipairs(allRemotes) do
                if not attackActive then break end
                
                local result = mobileSafeRequest(function()
                    local success = pcall(function()
                        -- 🔥 PATTERN 1 ONLY: Send ID directly
                        remote:FireServer(mobilePayload)
                    end)
                    return success and "✅→" .. remote.Name or nil
                })
                
                if result then
                    table.insert(results, result)
                end
                
                task.wait(0.3 + math.random() * 0.2) -- Random delay
            end
        end
        
        print("📱 Remotes scanned:", remotesFound)
        print("🎯 Pattern 1 attempts:", remotesFound)
        print("✅ Successes:", #results)
        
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
    title.Text = "🎯 PATTERN 1 ONLY"
    title.Size = UDim2.new(1, 0, 0.2, 0)
    title.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
    title.TextColor3 = Color3.new(1, 1, 1)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 16
    
    -- Input for ID
    local input = Instance.new("TextBox")
    input.PlaceholderText = "Enter GamePass ID..."
    input.Text = ""
    input.Size = UDim2.new(0.8, 0, 0.2, 0)
    input.Position = UDim2.new(0.1, 0, 0.25, 0)
    input.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    input.TextColor3 = Color3.new(1, 1, 1)
    input.Font = Enum.Font.Gotham
    input.TextSize = 14
    
    -- Start button
    local button = Instance.new("TextButton")
    button.Text = "🎯 TEST PATTERN 1"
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
            status.Text = "Enter valid ID"
            task.wait(1.5)
            status.Text = "Ready"
            return
        end
        
        button.Text = "🎯 TESTING..."
        button.BackgroundColor3 = Color3.fromRGB(255, 150, 0)
        status.Text = "Testing Pattern 1..."
        
        task.spawn(function()
            local results = MOBILE_BYPASS_ATTACK(targetId)
            
            if #results > 0 then
                status.Text = "✅ " .. #results .. " success"
                status.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
            else
                status.Text = "❌ No success"
                status.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
            end
            
            button.Text = "🎯 TEST PATTERN 1"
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
print("🎯 PATTERN 1 ONLY BYPASS LOADED")
print("⚡ Testing: Direct ID as number only")
print("📱 Optimized for mobile")
print(string.rep("=", 50))

-- Wait a bit then create UI
task.wait(2)

if plr and plr.PlayerGui then
    CREATE_MOBILE_UI()
    
    -- Mobile notification
    task.spawn(function()
        local notify = Instance.new("TextLabel")
        notify.Text = "🎯 Pattern 1 Only\n📤 Sends: ID as number"
        notify.Size = UDim2.new(0.7, 0, 0.07, 0)
        notify.Position = UDim2.new(0.15, 0, 0.05, 0)
        notify.BackgroundColor3 = Color3.fromRGB(150, 0, 255)
        notify.TextColor3 = Color3.new(1, 1, 1)
        notify.Font = Enum.Font.GothamBold
        notify.TextSize = 12
        notify.TextWrapped = true
        notify.Parent = plr.PlayerGui
        
        task.wait(4)
        pcall(function() notify:Destroy() end)
    end)
else
    print("⚠️ Could not create UI - using console mode")
    print("Type: MOBILE_BYPASS_ATTACK(123) to test ID 123")
end

-- Export functions
_G.MobileBypass = MOBILE_BYPASS_ATTACK
_G.MobileStatus = function()
    return {
        active = attackActive,
        runtime = attackActive and (os.time() - attackStartTime) or 0
    }
end

print("\n✅ READY! Use on mobile with: loadstring(game:HttpGet('URL'))()")
print("🎯 Testing ONLY: Pattern 1 - Direct ID as number")
return "🎯 Pattern 1 Only Bypass Loaded"
