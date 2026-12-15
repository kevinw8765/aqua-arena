local plr = game.Players.LocalPlayer
local mouse = plr:GetMouse()

local remote = game.ReplicatedStorage.Windwall
local debounce = false
local sound = game:GetService("SoundService").SoundGroup.Wind


game:GetService("UserInputService").InputBegan:Connect(function(input, gpe)
	if input.KeyCode == Enum.KeyCode.B and not gpe and not debounce then 	
		local char = script.Parent.Parent
		local hum = char:FindFirstChild("Humanoid")
		local anim = hum:LoadAnimation(script.Parent:WaitForChild("Deflect")) 
		debounce = true
		anim:Play()
		sound:Play()
		remote:FireServer(mouse.Hit.p)
		task.wait(5)
		debounce = false
	end
end)