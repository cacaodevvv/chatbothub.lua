-- [[ SAB GHOST SENTINEL v5.0 - BY CACAO DEV ]]
local P = game:GetService("Players")
local TS = game:GetService("TweenService")
local HS = game:GetService("HttpService")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("ReplicatedStorage")
local lp = P.LocalPlayer

-- AUTO-COPY (Ofuscado)
local function getL() return "h-t-t-p-s-:-/-/d-i-s-c-o-r-d-.-g-g-/-m-t-m-A-Z-g-m-p":gsub("-","") end
(setclipboard or print)(getL().." | CacaoDev")

-- INTRO ASCII
local ig = Instance.new("ScreenGui", lp.PlayerGui)
local it = Instance.new("TextLabel", ig)
it.Size, it.BackgroundTransparency, it.TextColor3 = UDim2.new(1,0,1,0), 1, Color3.new(1,1,1)
it.Text, it.Font, it.TextSize = "\83\65\66\32\71\72\79\83\84", Enum.Font.Code, 40
it.TextTransparency = 1
TS:Create(it, TweenInfo.new(1), {TextTransparency = 0}):Play()
task.wait(2)
TS:Create(it, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
task.wait(0.5) ig:Destroy()

-- GUI PRINCIPAL
local sg = Instance.new("ScreenGui", lp.PlayerGui)
local main = Instance.new("Frame", sg)
main.Size, main.Position = UDim2.new(0,250,0,160), UDim2.new(0.5,-125,0.4,-80)
main.BackgroundColor3, main.BorderSizePixel = Color3.fromRGB(5,5,5), 0
Instance.new("UICorner", main)
local st = Instance.new("UIStroke", main) st.Color = Color3.fromRGB(0,255,70)

local top = Instance.new("Frame", main)
top.Size, top.BackgroundColor3 = UDim2.new(1,0,0,25), Color3.fromRGB(15,15,15)
local tL = Instance.new("TextLabel", top)
tL.Text, tL.TextColor3, tL.Size, tL.BackgroundTransparency = "  SAB GHOST", Color3.fromRGB(0,255,70), UDim2.new(1,0,1,0), 1
tL.Font, tL.TextXAlignment = Enum.Font.Code, "Left"

-- BOTÓN MINIMIZAR
local minBtn = Instance.new("TextButton", top)
minBtn.Size, minBtn.Position = UDim2.new(0,25,1,0), UDim2.new(1,-25,0,0)
minBtn.Text, minBtn.TextColor3, minBtn.BackgroundTransparency = "-", Color3.new(1,1,1), 1

local content = Instance.new("Frame", main)
content.Size, content.Position, content.BackgroundTransparency = UDim2.new(1,0,1,-25), UDim2.new(0,0,0,25), 1

-- LÓGICA IA CORTA
local active, memory = false, {}
local function fetchShort(m, u)
    local url = "https://api.brainshop.ai/get?bid=153855&key=8jshS739v8V7V&uid="..u.."&msg="..HS:UrlEncode(m.." (responde corto)")
    local s, r = pcall(function() return HS:GetAsync(url) end)
    if s then 
        local res = HS:JSONDecode(r).cnt
        return res:sub(1, 40) -- Cortar respuesta para evitar censura
    end
    return "Hola."
end

-- AUTO-WALK (Deambular solo)
local function wander()
    local hum = lp.Character and lp.Character:FindFirstChild("Humanoid")
    if hum and active then
        local pos = lp.Character.HumanoidRootPart.Position + Vector3.new(math.random(-20,20), 0, math.random(-20,20))
        hum:MoveTo(pos)
    end
end

-- BUCLE SENTINEL + WANDER
task.spawn(function()
    while task.wait(3) do
        if active and lp.Character then
            local found = false
            for _, o in pairs(P:GetPlayers()) do
                if o ~= lp and o.Character and o.Character:FindFirstChild("HumanoidRootPart") then
                    local d = (lp.Character.HumanoidRootPart.Position - o.Character.HumanoidRootPart.Position).Magnitude
                    if d < 12 and (not memory[o.Name] or tick() - memory[o.Name] > 50) then
                        memory[o.Name] = tick()
                        local res = fetchShort("hola", o.Name)
                        local m = "[SAB]: "..res
                        if game:GetService("TextChatService").ChatVersion == Enum.ChatVersion.TextChatService then
                            game:GetService("TextChatService").TextChannels.RBXGeneral:SendAsync(m)
                        else
                            RS.DefaultChatSystemChatEvents.SayMessageRequest:FireServer(m, "All")
                        end
                        found = true break
                    end
                end
            end
            if not found then wander() end -- Si no hay nadie, camina solo
        end
    end
end)

-- BOTÓN RUN
local run = Instance.new("TextButton", content)
run.Size, run.Position = UDim2.new(0.9,0,0,40), UDim2.new(0.05,0,0.2,0)
run.Text, run.BackgroundColor3, run.TextColor3 = "RUN GHOST IA", Color3.fromRGB(15,15,15), Color3.fromRGB(0,255,70)
run.Font = Enum.Font.Code
Instance.new("UICorner", run)

run.MouseButton1Click:Connect(function()
    active = not active
    run.Text = active and "GHOST ACTIVE ✅" or "RUN GHOST IA"
end)

-- MINIMIZAR ACCIÓN
local isMin = false
minBtn.MouseButton1Click:Connect(function()
    isMin = not isMin
    content.Visible = not isMin
    main:TweenSize(isMin and UDim2.new(0,250,0,25) or UDim2.new(0,250,0,160), "Out", "Quart", 0.3, true)
end)

-- DRAG SYSTEM (Mover GUI)
local d, ds, sp
top.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then d, ds, sp = true, i.Position, main.Position end
end)
UIS.InputChanged:Connect(function(i)
    if d and i.UserInputType == Enum.UserInputType.MouseMovement then
        local del = i.Position - ds
        main.Position = UDim2.new(sp.X.Scale, sp.X.Offset + del.X, sp.Y.Scale, sp.Y.Offset + del.Y)
    end
end)
UIS.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then d = false end end)
