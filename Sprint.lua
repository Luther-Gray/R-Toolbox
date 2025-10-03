-- Services
local Input = game:GetService("UserInputService")
-- Variables
local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
-- Handle Input when the user holds Shift
local function onShiftHeld(input)
	if input.KeyCode == Enum.KeyCode.LeftShift or input.KeyCode == Enum.KeyCode.ButtonL3 then
		if Humanoid then
			Humanoid.WalkSpeed = Humanoid.WalkSpeed * 2
		end
	end
end
Input.InputBegan:Connect(onShiftHeld)

-- Handle Input when Shift is Released
local function onShiftReleased(input)
	if input.KeyCode == Enum.KeyCode.LeftShift or input.KeyCode == Enum.KeyCode.ButtonL3 then
		if Humanoid then
			Humanoid.WalkSpeed = Humanoid.WalkSpeed / 2
		end
	end
end
Input.InputEnded:Connect(onShiftReleased)