local Input = game:GetService("UserInputService")
local Character = game.Players.LocalPlayer.Character or game.Players.LocalPlayer.CharacterAdded:Wait()

local slideAnim = Instance.new("Animation")
slideAnim.AnimationId = "rbxassetid://111603463717302"

local keybind = Enum.KeyCode.C
local canslide = true

Input.InputBegan:Connect(function(input,gameprocessed)
	if gameprocessed then return end
	if not canslide then return end

	if input.KeyCode == keybind then
		canslide = false

		local playAnim = Character.Humanoid:LoadAnimation(slideAnim)
		playAnim:Play()

		local slide = Instance.new("BodyVelocity")
		slide.MaxForce = Vector3.new(1,0,1) * 300000
		slide.Velocity = Character.HumanoidRootPart.CFrame.lookVector * 35
		slide.Parent = Character.HumanoidRootPart

		for count = 1, 8 do
			wait(0.1)
			slide.Velocity *= 1
		end
		playAnim:Stop()
		slide:Destroy()
		canslide = true

	end
end)