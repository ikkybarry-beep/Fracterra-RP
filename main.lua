-- [[ BARRY HUB - OPTIMIZED SOURCE ]]
local a,b,c,d,e,f=game:GetService("Players"),game:GetService("CoreGui"),game:GetService("RunService"),game:GetService("UserInputService"),game:GetService("TeleportService"),game:GetService("HttpService")
local g=a.LocalPlayer
local h=g.Character or g.CharacterAdded:Wait()
local i=h:WaitForChild("HumanoidRootPart")

if b:FindFirstChild("BarryHub") then b.BarryHub:Destroy() end

local j=Instance.new("ScreenGui",b)
j.Name="BarryHub"
j.ResetOnSpawn=false

local k={}
local function l(m,n,o)
	local p=n and Instance.new("UIStroke",m) or m
	if n then p.Thickness=o or 2 p.ApplyStrokeMode=Enum.ApplyStrokeMode.Border p.LineJoinMode=Enum.LineJoinMode.Round end
	local q=Instance.new("UIGradient",p)
	q.Rotation=n and 45 or 90
	table.insert(k,q)
end

local r=Instance.new("Frame",j)
r.Name="BarryMain"
r.BackgroundColor3=Color3.new(1,1,1)
r.Position=UDim2.new(0.5,-210,0.5,-160)
r.Size=UDim2.new(0,420,0,320)
r.ClipsDescendants=true
Instance.new("UICorner",r).CornerRadius=UDim.new(0,12)
l(r,false)
l(r,true,3)

local function s(t)
	local u,v,w
	t.InputBegan:Connect(function(x)
		if x.UserInputType==Enum.UserInputType.MouseButton1 or x.UserInputType==Enum.UserInputType.Touch then
			u=true v=x.Position w=t.Position
			x.Changed:Connect(function() if x.UserInputState==Enum.UserInputState.End then u=false end end)
		end
	end)
	d.InputChanged:Connect(function(x)
		if u and (x.UserInputType==Enum.UserInputType.MouseMovement or x.UserInputType==Enum.UserInputType.Touch) then
			local y=x.Position-v
			t.Position=UDim2.new(w.X.Scale,w.X.Offset+y.X,w.Y.Scale,w.Y.Offset+y.Y)
		end
	end)
end
s(r)

local z=Instance.new("Frame",r)
z.BackgroundTransparency=1
z.Size=UDim2.new(1,0,0,40)

local A=Instance.new("TextLabel",z)
A.Text="  BARRY HUB"
A.Size=UDim2.new(1,-40,1,0)
A.Position=UDim2.new(0,10,0,0)
A.TextXAlignment=Enum.TextXAlignment.Left
A.TextColor3=Color3.new(1,1,1)
A.Font=Enum.Font.GothamBlack
A.TextSize=16
A.BackgroundTransparency=1
A.TextStrokeTransparency=0.5

local B=Instance.new("TextButton",z)
B.Size=UDim2.new(0,30,0,30)
B.Position=UDim2.new(1,-35,0,5)
B.Text="-"
B.TextColor3=Color3.new(1,1,1)
B.Font=Enum.Font.GothamBlack
B.TextSize=20
B.BackgroundTransparency=0.5
B.BackgroundColor3=Color3.new(0,0,0)
Instance.new("UICorner",B).CornerRadius=UDim.new(0,8)

local C=Instance.new("TextButton",j)
C.Size=UDim2.new(0,60,0,60)
C.Position=UDim2.new(0,20,1,-80)
C.BackgroundColor3=Color3.new(1,1,1)
C.Text="BARRY"
C.Font=Enum.Font.GothamBlack
C.TextSize=14
C.TextColor3=Color3.new(1,1,1)
C.Visible=false
C.TextStrokeTransparency=0.5
Instance.new("UICorner",C).CornerRadius=UDim.new(1,0)
l(C,false)
l(C,true,3)
s(C)

local D=false
local function E()
	D=not D
	r.Visible=not D
	C.Visible=D
end
B.MouseButton1Click:Connect(E)
C.MouseButton1Click:Connect(E)

local F=Instance.new("Frame",r)
F.BackgroundTransparency=1
F.Position=UDim2.new(0,10,0,45)
F.Size=UDim2.new(1,-20,0,30)
Instance.new("UIListLayout",F).FillDirection=Enum.FillDirection.Horizontal
F.UIListLayout.Padding=UDim.new(0,5)

local G=Instance.new("Frame",r)
G.BackgroundTransparency=1
G.Position=UDim2.new(0,10,0,80)
G.Size=UDim2.new(1,-20,1,-90)

local H,I

local function J(K)
	local L=Instance.new("TextButton",F)
	L.Size=UDim2.new(0,100,1,0)
	L.BackgroundColor3=Color3.fromRGB(0,0,0)
	L.BackgroundTransparency=0.6
	L.Text=K
	L.Font=Enum.Font.GothamBold
	L.TextSize=12
	L.TextColor3=Color3.fromRGB(200,200,200)
	Instance.new("UICorner",L).CornerRadius=UDim.new(0,6)
	l(L,true,1)

	local M=Instance.new("ScrollingFrame",G)
	M.BackgroundTransparency=1
	M.Size=UDim2.new(1,0,1,0)
	M.ScrollBarThickness=3
	M.ScrollBarImageColor3=Color3.new(1,1,1)
	M.Visible=false

	local N=Instance.new("UIListLayout",M)
	N.Padding=UDim.new(0,8)
	N:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		M.CanvasSize=UDim2.new(0,0,0,N.AbsoluteContentSize.Y+10)
	end)

	L.MouseButton1Click:Connect(function()
		if I then I.Visible=false H.BackgroundTransparency=0.6 H.TextColor3=Color3.fromRGB(200,200,200) end
		M.Visible=true L.BackgroundTransparency=0.2 L.TextColor3=Color3.new(1,1,1)
		I,H=M,L
	end)
	return M,L
end

local function O(P,Q,R)
	local S=Instance.new("Frame",P)
	S.Size=UDim2.new(1,-10,0,35)
	S.BackgroundColor3=Color3.fromRGB(0,0,0)
	S.BackgroundTransparency=0.7
	Instance.new("UICorner",S).CornerRadius=UDim.new(0,8)
	l(S,true,1)

	local T=Instance.new("TextButton",S)
	T.Size=UDim2.new(1,0,1,0)
	T.BackgroundTransparency=1
	T.Text=Q
	T.Font=Enum.Font.GothamMedium
	T.TextSize=13
	T.TextColor3=Color3.new(1,1,1)
	T.MouseButton1Click:Connect(R)
end

local U,V=J("Main")
local W=J("Farm")
local X=J("System")

U.Visible=true
V.BackgroundTransparency=0.2
V.TextColor3=Color3.new(1,1,1)
I,H=U,V

local function Y(Z)
	if Z and i then firetouchinterest(i,Z,0) task.wait() firetouchinterest(i,Z,1) end
end

local function _(a0)
	if a0 then for _,a1 in ipairs(a0:GetChildren()) do local a2=a1:FindFirstChild("TouchInterest") or a1:FindFirstChildWhichIsA("TouchInterest",true) if a2 then Y(a2.Parent) end end end
end

O(U,"Auto Plant Seeds",function()
	local a3=workspace:FindFirstChild("Vegesaures") and workspace.Vegesaures:FindFirstChild("CollPrompt")
	if a3 then for _,a4 in ipairs(a3:GetChildren()) do if a4.Name=="Vegepot" then local a5=a4:FindFirstChild("TouchInterest") or a4:FindFirstChildWhichIsA("TouchInterest",true) if a5 then Y(a5.Parent) end end end end
end)

O(U,"Take Water",function()
	local a6=workspace:FindFirstChild("Vegesaures") and workspace.Vegesaures:FindFirstChild("WateringCan") and workspace.Vegesaures.WateringCan:FindFirstChild("Arrosoir")
	if a6 and a6:FindFirstChild("TouchInterest") then Y(a6) end
end)

O(U,"Collect Sugar Flower",function()
	local a7=workspace:FindFirstChild("Vegesaures") and workspace.Vegesaures:FindFirstChild("CollPrompt") and workspace.Vegesaures.CollPrompt:FindFirstChild("GiveSugarFlower")
	if a7 and a7:FindFirstChild("TouchInterest") then Y(a7) end
end)

O(W,"Broccoli Farm",function()
	pcall(function() for _,a8 in ipairs(workspace.Vegesaures.CollPrompt:GetChildren()) do if a8.Name=="BroccoliSeed" then Y(a8:FindFirstChildWhichIsA("TouchInterest",true) and a8:FindFirstChildWhichIsA("TouchInterest",true).Parent or a8) return end end end)
	pcall(function() _(workspace.Vegesaures.CollPrompt:FindFirstChild("BroccolisaurusCollectable")) end)
end)

O(W,"Strawberry Farm",function()
	pcall(function() local a9=workspace.Vegesaures.CollPrompt:GetChildren()[8] if a9 and a9.Name=="StrawberrySeed" then Y(a9:FindFirstChildWhichIsA("TouchInterest",true) and a9:FindFirstChildWhichIsA("TouchInterest",true).Parent or a9) end end)
	pcall(function() _(workspace.Vegesaures.CollPrompt:FindFirstChild("StrawberrysaurusCollectable")) end)
end)

O(W,"Carrot & Ginger Farm",function()
	pcall(function() local aa=workspace.Vegesaures.CollPrompt:GetChildren()[12] if aa and aa.Name=="CarrotSeed" then Y(aa:FindFirstChildWhichIsA("TouchInterest",true) and aa:FindFirstChildWhichIsA("TouchInterest",true).Parent or aa) end end)
	pcall(function() _(workspace.Vegesaures.CollPrompt:FindFirstChild("GingerCollectable")) end)
end)

O(W,"Pea Farm",function()
	pcall(function() local ab=workspace.Vegesaures.CollPrompt.Vegepot:FindFirstChild("PeaSeed") if ab then Y(ab:FindFirstChildWhichIsA("TouchInterest",true) and ab:FindFirstChildWhichIsA("TouchInterest",true).Parent or ab) end end)
	pcall(function() _(workspace.Vegesaures.CollPrompt:FindFirstChild("PeaCollectable")) end)
end)

O(W,"Cucumberdile Farm",function()
	pcall(function() local ac=workspace.Vegesaures.CollPrompt:GetChildren()[10] if ac and ac.Name=="CucumberSeed" then Y(ac:FindFirstChildWhichIsA("TouchInterest",true) and ac:FindFirstChildWhichIsA("TouchInterest",true).Parent or ac) end end)
	pcall(function() _(workspace.Vegesaures.CollPrompt:FindFirstChild("CucumberdileCollectable")) end)
end)

O(W,"Banana Raptor Farm",function()
	pcall(function() local ad=workspace.Vegesaures.CollPrompt:GetChildren()[9] if ad and ad.Name=="BananaSeed" then Y(ad:FindFirstChildWhichIsA("TouchInterest",true) and ad:FindFirstChildWhichIsA("TouchInterest",true).Parent or ad) end end)
	pcall(function() _(workspace.Vegesaures.CollPrompt:FindFirstChild("BananaRaptorCollectable")) end)
end)

O(X,"Rejoin Server",function() pcall(function() e:Teleport(game.PlaceId,g) end) end)

O(X,"Server Hop",function()
	pcall(function()
		local ae=f:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder=Asc&limit=100"))
		for _,af in ipairs(ae.data) do if af.playing<af.maxPlayers and af.id~=game.JobId then e:TeleportToPlaceInstance(game.PlaceId,af.id,g) return end end
	end)
end)

c.RenderStepped:Connect(function()
	local ag=tick()*0.5%1
	for _,ah in ipairs(k) do
		local ai=ah.Parent:IsA("Frame") and 0.6 or 1
		ah.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHSV(ag,1,ai)),ColorSequenceKeypoint.new(0.5,Color3.fromHSV((ag+0.5)%1,1,ai)),ColorSequenceKeypoint.new(1,Color3.fromHSV((ag+1)%1,1,ai))})
	end
end)
