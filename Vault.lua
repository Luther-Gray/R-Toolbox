-- Services
local Input = game:GetService("UserInputService")

-- Variables
local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local Head = Character:WaitForChild("Head") 
local Root = Character:WaitForChild("HumanoidRootPart")
local Humanoid = Character:WaitForChild("Humanoid")
local vaultAnim = Instance.new("Animation")
vaultAnim.AnimationId = "rbxassetid://102701071126606"

-- Raycast
local CameraRay = game.Workspace.CurrentCamera
local HeadRay = Head
local RootRay = Root

-- Tweaks
local ClamberUp = 0
local ClamberForward = 10

-- Vault Direction
local forwardMovement = Root.CFrame.LookVector * ClamberForward
local upwardMovement = Root.CFrame.UpVector * ClamberUp
local initJumpHeight = 7.2
local vaultHeight = 3.2


local Params = RaycastParams.new()
Params.RespectCanCollide = true
Params.FilterType = Enum.RaycastFilterType.Exclude
Params:AddToFilter({Character})
Params.IgnoreWater = true

local function VaultAttempt(input)
	if input.KeyCode == Enum.KeyCode.Space or input.KeyCode == Enum.KeyCode.ButtonA then
		local function performRaycastChecks()
			
			--Grab Animation and Assign to Player
			local playAnim = Character.Humanoid:LoadAnimation(vaultAnim)
			

			-- Create the Raycast Directions
			local HeadDirection = HeadRay.CFrame.ZVector * 8
			local RootDirection = RootRay.CFrame.LookVector * 2

			-- Cast the rays
			local HeadResult = workspace:Raycast(CameraRay.CFrame.Position, HeadDirection)
			local RootResult = workspace:Raycast(RootRay.Position, RootDirection, Params)

			-- Vault!
			if (HeadResult == nil) and (RootResult ~= nil) and (Humanoid.FloorMaterial ~= Enum.Material.Air) then
				Root.CanCollide = false
				Humanoid.JumpHeight = vaultHeight
				playAnim:Play()
				Root.AssemblyLinearVelocity = forwardMovement + upwardMovement
				task.wait(0.3)
				Root.CanCollide = true
				Humanoid.JumpHeight = initJumpHeight
				--print("Vaulted!")
			else
				--print("Failed Vault!")
				return
			end
			playAnim:Stop()
		end
		performRaycastChecks()
	end
end
Input.InputBegan:Connect(VaultAttempt)

