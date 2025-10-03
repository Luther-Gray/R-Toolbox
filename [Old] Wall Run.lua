-- Services
local Input = game:GetService("UserInputService")
local Run = game:GetService("RunService")

-- State
local isWallRunning = false
local InputHeld = false

-- Variables
local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local Head = Character:WaitForChild("Head") 
local Root = Character:WaitForChild("HumanoidRootPart")
local Humanoid = Character:WaitForChild("Humanoid")

-- Raycast Params
local Params = RaycastParams.new()
Params.RespectCanCollide = true
Params.FilterType = Enum.RaycastFilterType.Exclude
Params:AddToFilter({Character})
Params.IgnoreWater = true

-- Raycast
local RootRay = Root

-- Raycast Direction
local Right = -RootRay.CFrame.XVector * 8
local Left = RootRay.CFrame.XVector * 8

-- Hehe Haha Math :)
function lerp(a, b, t)
	return a * (1-t) + (b*t)
end

Input.InputBegan:Connect(function(WallRun)
	if WallRun.KeyCode == Enum.KeyCode.Space then
		InputHeld = true
	end
	local RightResult = workspace:Raycast(RootRay.Position, Right, Params)
	local LeftResult = workspace:Raycast(RootRay.Position, Left, Params)

	if RightResult and RightResult.Normal.Y == 0 and (Humanoid.FloorMaterial == Enum.Material.Air) then
		isWallRunning = true
		local Vect = Instance.new("BodyVelocity", Root)
		Vect.Name = "WallRunVelocity"
		Vect.MaxForce = Vector3.new(10000, 0, 10000)
		Vect.Velocity = Root.CFrame.LookVector * 50

	elseif LeftResult and LeftResult.Normal.Y == 0 and (Humanoid.FloorMaterial == Enum.Material.Air) then
		isWallRunning = true
		local Vect = Instance.new("BodyVelocity", Root)
		Vect.Name = "WallRunVelocity"
		Vect.MaxForce = Vector3.new(10000, 0, 10000)
		Vect.Velocity = Root.CFrame.LookVector * 50
	end
end)

Input.InputEnded:Connect(function(WallRun)
	if WallRun.KeyCode == Enum.KeyCode.Space then
		InputHeld = false
		isWallRunning = false
		local velocity = Root:FindFirstChild("WallRunVelocity")
		if velocity then
			velocity:Destroy()
		end
	end
end)
