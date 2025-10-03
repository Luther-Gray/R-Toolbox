-- Services
local Input = game:GetService("UserInputService")
local Run = game:GetService("RunService")

-- State
local isWallRunning = false
local InputHeld = false
local initJumpHeight = 7.2
local canWallRun = true

-- Variables
local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local Head = Character:WaitForChild("Head") 
local Root = Character:WaitForChild("HumanoidRootPart")
local Humanoid = Character:WaitForChild("Humanoid")

-- Settings
local Cooldown = 1.5

-- Animations
local WallRunL = Instance.new("Animation")
WallRunL.AnimationId = "rbxassetid://73883620754418"
local WallRunR = Instance.new("Animation")
WallRunR.AnimationId = "rbxassetid://98117556802669"

-- Function for the Wallrun Boost
local function ejectFromWall()
	local ejectVelocity = Instance.new("BodyVelocity", Root)
	ejectVelocity.Name = "WallEjectVelocity"
	ejectVelocity.MaxForce = Vector3.new(10000, 10000, 10000)
	ejectVelocity.Velocity = Root.CFrame.LookVector * 30 + Vector3.new(0, 20, 20)
	task.wait(0.2)
	ejectVelocity:Destroy()
end

local Animator = Humanoid:FindFirstChildOfClass("Animator") or Instance.new("Animator", Humanoid)
RunLeft = Animator:LoadAnimation(WallRunL)
RunRight = Animator:LoadAnimation(WallRunR)


Input.InputBegan:Connect(function(inp, p)
	local Params = RaycastParams.new()
	Params.RespectCanCollide = true
	Params.FilterType = Enum.RaycastFilterType.Exclude
	Params:AddToFilter({Character})
	Params.IgnoreWater = true
	
	if not p and inp.KeyCode == Enum.KeyCode.E and canWallRun and rayL and (Humanoid.FloorMaterial == Enum.Material.Air) then
		holdingKey = true

		RunLeft:AdjustSpeed(2)
		RunLeft:Play()
	elseif not p and inp.KeyCode == Enum.KeyCode.E and canWallRun and rayR and (Humanoid.FloorMaterial == Enum.Material.Air) then
		holdingKey = true

		RunRight:AdjustSpeed(2)
		RunRight:Play()
	end
end)

Input.InputEnded:Connect(function(inp)
	if inp.KeyCode == Enum.KeyCode.E and isWallRunning then
		holdingKey = false
		ejectFromWall()
		isWallRunning = false
		canWallRun = false
		task.wait(Cooldown)
		canWallRun = true
	end
end)

Run.Heartbeat:Connect(function()
	
	if isWallRunning == false then
		RunLeft:Stop()
		RunRight:Stop()
	end
	local Params = RaycastParams.new()
	Params.RespectCanCollide = true
	Params.FilterType = Enum.RaycastFilterType.Exclude
	Params:AddToFilter({Character})
	Params.IgnoreWater = true

	rayL = workspace:Raycast(Root.CFrame.Position, -Root.CFrame.RightVector * 3, Params)
	rayR = workspace:Raycast(Root.CFrame.Position, Root.CFrame.RightVector * 3, Params)

	local ray = rayL or rayR

	if ray and holdingKey and canWallRun then
		local part = ray.Instance

		local weld = Root:FindFirstChild("WallrunWeld") or Instance.new("WeldConstraint")
		weld.Name = "WallrunWeld"
		weld.Part0 = Root
		weld.Part1 = part

		isWallRunning = true

		local bp = Root:FindFirstChild("WallrunBodyPosition") or Instance.new("BodyPosition", Root)
		bp.Name = "WallrunBodyPosition"
		bp.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
		bp.Position = Root.Position + Root.CFrame.LookVector * 10
		
		if rayL then
			if not RunLeft.IsPlaying then RunLeft:Play() end
			RunRight:Stop()
		elseif rayR then
			if not RunRight.IsPlaying then RunRight:Play() end
			RunLeft:Stop()
		end

	else
		for i, child in pairs(Root:GetChildren()) do
			if child.Name == "WallrunWeld" or child.Name == "WallrunBodyPosition" then
				child:Destroy()
			end
			isWallRunning = false
		end
	end
end)
