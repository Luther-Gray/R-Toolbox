-- Services
local Input = game:GetService("UserInputService")

-- Commons
local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local Head = Character:WaitForChild("Head") 
local Humanoid = Character:WaitForChild("Humanoid")
local Root = Character:WaitForChild("HumanoidRootPart")

local ledgeAnim = Instance.new("Animation")
ledgeAnim.AnimationId = "rbxassetid://138256583089784"
local ledgeGrab = Character.Humanoid:LoadAnimation(ledgeAnim)
local climbAnim = Instance.new("Animation")
climbAnim.AnimationId = "rbxassetid://80459569619900"
local ledgeClimb = Character.Humanoid:LoadAnimation(climbAnim)

-- Ledge Grab
local ClamberSpeed = 20
local Ledge = true
local HoldingLedge = false 
local cooldownTime = 1.0
local lastReleaseTime = 0

while game:GetService("RunService").Heartbeat:Wait() do 

	local r = Ray.new(Head.CFrame.Position, Head.CFrame.LookVector * 1.3)
	local part,position = workspace:FindPartOnRay(r,Character)
	
	if part and Ledge and not HoldingLedge then
		if part.Size.Y >= 7 then
			if Head.Position.Y >= (part.Position.Y + (part.Size.Y / 2)) - 1 and Head.Position.Y <= part.Position.Y + (part.Size.Y / 2) and Humanoid.FloorMaterial == Enum.Material.Air and Root.Velocity.Y <= 0 then
				Root.Anchored = true HoldingLedge = true ledgeGrab:Play() Ledge = false
			end
		end
	end
	
	function climb()
		local Vele = Instance.new("BodyVelocity",Root)
		Root.Anchored = false
		Vele.MaxForce = Vector3.new(1,1,1) * math.huge
		Vele.Velocity = Root.CFrame.LookVector * 10 + Vector3.new(0,15,0)
		ledgeGrab:Stop()
		ledgeClimb:Play()
		game.Debris:AddItem(Vele,.15)
		HoldingLedge = false
		wait(.75)
		Ledge = true
	end

	Input.InputBegan:Connect(function(Key)
		if not HoldingLedge then
			return
		end
		
		if Key.KeyCode == Enum.KeyCode.Space then
			climb()
		elseif Key.KeyCode == Enum.KeyCode.LeftShift then
			ledgeGrab:Stop()
			HoldingLedge = false
			Root.Anchored = false
			Ledge = true
			Humanoid.AutoRotate = true
			lastReleaseTime = tick()
		end
	end)
end

