-- Services
local Input = game:GetService("UserInputService")

-- Commons
local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local Head = Character:WaitForChild("Head") 
local Root = Character:WaitForChild("HumanoidRootPart")
local Humanoid = Character:WaitForChild("Humanoid")
local Camera = game.Workspace.CurrentCamera

-- State
local CanViewBody = true 


-- Variables
local Offset = Vector3.new(0,-0.5,-1.5)

-- Custom
local bobbing = nil
local func1 = 0
local func2 = 0
local func3 = 0
local func4 = 0
local val = 0
local val2 = 0
local int = 10
local int2 = 10
local vect3 = Vector3.new()

-- << Functions >> --
Input.MouseIconEnabled = false

function lerp(a, b, c)
	return a + (b - a) * c
end

-- Loop through Body and Disable Transparency | Excluding Head & Upper Torso
for i, v in pairs(Character:GetChildren()) do
	if v:IsA("BasePart") and v.Name ~= "Head" and v.Name ~= "UpperTorso" then
		v:GetPropertyChangedSignal("LocalTransparencyModifier"):Connect(function()
			v.LocalTransparencyModifier =  0
		end)
		v.LocalTransparencyModifier = v.Transparency
	end
end


-- Running the Camera Controller
local bobbing = game:GetService("RunService").Heartbeat:Connect(function(deltaTime)
	local rootMagnitude = Root and Vector3.new(Root.Velocity.X, 0, Root.Velocity.Z).Magnitude or 0
	local calcRootMagnitude = math.min(rootMagnitude, 50)

	-- Transparency
	if Head and Humanoid then
		Camera.CoordinateFrame = CFrame.new(Head.Position)
		--Head.LocalTransparencyModifier =  1
		--Humanoid.CameraOffset =  Offset
	end
	
	if Humanoid.MoveDirection.Magnitude > 0 then
		deltaTime = deltaTime * (Humanoid.WalkSpeed * 3.75)	
	else
		deltaTime = deltaTime * 60
	end
	

	
	
	if Humanoid.Health <= 0 then
		bobbing:Disconnect()
		return
	end
	
	
	if deltaTime > 3 then
		func1 = 0
		func2 = 0
	else
		func1 = lerp(func1, math.cos(tick() * 0.5 * math.random(10, 15)) * (math.random(5, 20) / 200) * deltaTime, 0.05 * deltaTime)
		func2 = lerp(func2, math.cos(tick() * 0.5 * math.random(5, 10)) * (math.random(2, 10) / 200) * deltaTime, 0.05 * deltaTime)
	end
	

	Camera.CFrame = Camera.CFrame * (CFrame.fromEulerAnglesXYZ(0, 0, math.rad(func3)) * CFrame.fromEulerAnglesXYZ(math.rad(func4 * deltaTime), math.rad(val * deltaTime), val2) * CFrame.Angles(0, 0, math.rad(func4 * deltaTime * (calcRootMagnitude / 5))) * CFrame.fromEulerAnglesXYZ(math.rad(func1), math.rad(func2), math.rad(func2 * 10)))
	val2 = math.clamp(lerp(val2, -Camera.CFrame:VectorToObjectSpace((Root and Root.Velocity or Vector3.new()) / math.max(Humanoid.WalkSpeed, 0.01)).X * 0.08, 0.1 * deltaTime), -0.35, 0.2)
	func3 = lerp(func3, math.clamp(Input:GetMouseDelta().X, -5, 5), 0.25 * deltaTime)
	func4 = lerp(func4, math.sin(tick() * int) / 5 * math.min(1, int2 / 10), 0.25 * deltaTime)
	
	if rootMagnitude > 1 then
		val = lerp(val, math.cos(tick() * 0.5 * math.floor(int)) * (int / 200), 0.25 * deltaTime)
	else
		val = lerp(val, 0, 0.05 * deltaTime)
	end
	
	if rootMagnitude > 12 then
		int = 20
		int2 = 18
	elseif rootMagnitude > 0.1 then
		int = 12
		int2 = 14
	else
		int2 = 0
	end
	
	vect3 = lerp(vect3, Camera.CFrame.LookVector, 0.125 * deltaTime)
end)