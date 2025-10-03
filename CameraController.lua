--	--	--	--	--	--	--	--	--	--	--	--	--	--	--	--	--	--	--
--	CREDITS																--
--	WhoBloxxedWho; for the initial script								--
--	DoogleFox; some stuff ripped from his panner script					--
--	DuruTeru; shoving it all into this script and then some :)			--
--	EidenBlox; For his elegant Camera Tilt Script that I jammed in		--
--	DubiousPhoenix; Being a coolguy										--
--	--	--	--	--	--	--	--	--	--	--	--	--	--	--	--	--	--	--

-- Services
repeat wait() until game:GetService("Players").LocalPlayer.Character ~= nil
local RunService = game:GetService("RunService")
local Input = game:GetService("UserInputService")
local Players = game:GetService("Players")

-- Crosshair
local mouseCursor = game.Players.LocalPlayer:GetMouse()
mouseCursor.Icon = 'rbxassetid://14500233914'

-- you can mess with these settings
CanToggleMouse = {allowed = true; activationkey = Enum.KeyCode.F;} -- lets you move your mouse around in firstperson
CanViewBody = true 		-- whether you see your body
Sensitivity = 0.6		-- anything higher would make looking up and down harder; recommend anything between 0~1
Smoothness = 0.15		-- recommend anything between 0~1
FieldOfView = 90		-- fov
HeadOffset = CFrame.new(0,1,0) -- how far your camera is from your head

local Camera = game.Workspace.CurrentCamera
local Radian = math.rad
local Rotation = CFrame.new()
local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character.Humanoid
local Root = Character.HumanoidRootPart

local Head = Character:WaitForChild("Head")
local CamPos,TargetCamPos = Camera.CoordinateFrame.p,Camera.CoordinateFrame.p 
local AngleX,TargetAngleX = 0,0
local AngleY,TargetAngleY = 0,0

local IsRunning = true
local freemouse = false
local defFOV = FieldOfView

local w, a, s, d, lshift = false, false, false, false, false

-- Tweaks
local easingtime = 0.5 --0~1
local walkspeeds = {
	enabled =		  true;
	walkingspeed =		24;
	backwardsspeed =	10;
	sidewaysspeed =		15;
	diagonalspeed =		16;
	runningspeed =		35;
	runningFOV=			110;
}

---- ---- ---- ---- ---- ---- ---- ---- ---- ---- ---- ---- ---- ---- ---- ---- ---- ---- ---- ---- ---- ---- 

function updatechar()

	for _, v in pairs(Character:GetChildren())do
		if CanViewBody then
			if v.Name == 'Head' then
				v.LocalTransparencyModifier = 1
				v.CanCollide = false
			end
		else
			if v:IsA'Part' or v:IsA'UnionOperation' or v:IsA'MeshPart' then
				v.LocalTransparencyModifier = 1
				v.CanCollide = false
			end
		end
		if v:IsA'Accessory' then
			v:FindFirstChild('Handle').LocalTransparencyModifier = 1
			v:FindFirstChild('Handle').CanCollide = false
		end
		if v:IsA'Hat' then
			v:FindFirstChild('Handle').LocalTransparencyModifier = 1
			v:FindFirstChild('Handle').CanCollide = false
		end

	end

end

-- Hehe Haha Math :)
function lerp(a, b, t)
	return a * (1-t) + (b*t)
end


Input.InputChanged:connect(function(inputObject)

	if inputObject.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = Vector2.new(inputObject.Delta.x/Sensitivity,inputObject.Delta.y/Sensitivity) * Smoothness

		local X = TargetAngleX - delta.y 
		TargetAngleX = (X >= 80 and 80) or (X <= -80 and -80) or X 
		TargetAngleY = (TargetAngleY - delta.x) %360 
	end	

end)

Input.InputBegan:connect(function(inputObject)

	if inputObject.UserInputType == Enum.UserInputType.Keyboard then
		if inputObject.KeyCode == CanToggleMouse.activationkey then
			if CanToggleMouse.allowed and freemouse == false then
				freemouse = true
			else
				freemouse = false
			end
		end
	end

	if inputObject.UserInputType == Enum.UserInputType.Keyboard then
		if inputObject.KeyCode == Enum.KeyCode.W then
			w = true
		end

		if inputObject.KeyCode == Enum.KeyCode.A then
			a = true
		end

		if inputObject.KeyCode == Enum.KeyCode.S then
			s = true
		end

		if inputObject.KeyCode == Enum.KeyCode.D then
			d = true
		end

		--if inputObject.KeyCode == Enum.KeyCode.LeftShift then
		--	lshift = true
		--end
	end
end)

Input.InputEnded:connect(function(inputObject)
	if inputObject.UserInputType == Enum.UserInputType.Keyboard then
		if inputObject.KeyCode == Enum.KeyCode.W then
			w = false
		end

		if inputObject.KeyCode == Enum.KeyCode.A then
			a = false
		end

		if inputObject.KeyCode == Enum.KeyCode.S then
			s = false
		end

		if inputObject.KeyCode == Enum.KeyCode.D then
			d = false
		end

		--if inputObject.KeyCode == Enum.KeyCode.LeftShift then
		--	lshift = false
		--end
	end
end)

-- Heartbeat
RunService.Heartbeat:connect(function()
	if IsRunning then
		updatechar()
		CamPos = CamPos + (TargetCamPos - CamPos) *0.28 
		AngleX = AngleX + (TargetAngleX - AngleX) *0.35 
		local dist = TargetAngleY - AngleY 
		dist = math.abs(dist) > 180 and dist - (dist / math.abs(dist)) * 360 or dist 
		AngleY = (AngleY + dist *0.35) %360
		Camera.CameraType = Enum.CameraType.Scriptable

		Camera.CoordinateFrame = CFrame.new(Head.Position) 
			* CFrame.Angles(0,math.rad(AngleY),0) 
			* CFrame.Angles(math.rad(AngleX),0,0)
			* HeadOffset -- offset

		Root.CFrame=CFrame.new(Root.Position)*CFrame.Angles(0,math.rad(AngleY),0)
	else game:GetService("UserInputService").MouseBehavior = Enum.MouseBehavior.Default
	end
	
	if freemouse == true then
		game:GetService("UserInputService").MouseBehavior = Enum.MouseBehavior.Default
	else
		game:GetService("UserInputService").MouseBehavior = Enum.MouseBehavior.LockCenter
	end

	if not CanToggleMouse.allowed then
		freemouse = false
	end
	Camera.FieldOfView = FieldOfView
	if walkspeeds.enabled then
		if w and s then return end

		--if w and not lshift then
		--	FieldOfView = lerp(FieldOfView, defFOV,easingtime)
		--	Humanoid.WalkSpeed = lerp(Humanoid.WalkSpeed,walkspeeds.walkingspeed,easingtime)
		if w and a then
			Humanoid.WalkSpeed = lerp(Humanoid.WalkSpeed,walkspeeds.diagonalspeed,easingtime)
		elseif w and d then
			Humanoid.WalkSpeed = lerp(Humanoid.WalkSpeed,walkspeeds.diagonalspeed,easingtime)
		elseif s then
			Humanoid.WalkSpeed = lerp(Humanoid.WalkSpeed,walkspeeds.backwardsspeed,easingtime)
		elseif s and a then
			Humanoid.WalkSpeed = lerp(Humanoid.WalkSpeed,walkspeeds.backwardsspeed - (walkspeeds.diagonalspeed - walkspeeds.backwardsspeed),easingtime)
		elseif s and d then
			Humanoid.WalkSpeed = lerp(Humanoid.WalkSpeed,walkspeeds.backwardsspeed - (walkspeeds.diagonalspeed - walkspeeds.backwardsspeed),easingtime)
		elseif d then
			Humanoid.WalkSpeed = lerp(Humanoid.WalkSpeed,walkspeeds.sidewaysspeed,easingtime)
		elseif a then
			Humanoid.WalkSpeed = lerp(Humanoid.WalkSpeed,walkspeeds.sidewaysspeed,easingtime)
		end	
		--if lshift and w then
		--	FieldOfView = lerp(FieldOfView, walkspeeds.runningFOV,easingtime)
		--	Humanoid.WalkSpeed = lerp(Humanoid.WalkSpeed,Humanoid.WalkSpeed + (walkspeeds.runningspeed - Humanoid.WalkSpeed),easingtime)
		--end
	end
	-- Tilt
	local function GetRollAngle()
		local Character = Player.Character
		if not Character then
			return
		end
		local Frame = Camera.CFrame
		return -Frame.RightVector:Dot(Character.Humanoid.MoveDirection)
	end
	local Roll = GetRollAngle() * 2
	Rotation = Rotation:Lerp(CFrame.Angles(0, 0, Radian(Roll)),0.075)
	Camera.CFrame *= Rotation	
end)