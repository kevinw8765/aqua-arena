local plr = game.Players.LocalPlayer
local mouse = plr:GetMouse()

local remote = game.ReplicatedStorage.WaterballEvent
local debounce = false

local sound = game:GetService("SoundService").SoundGroup.Shoot

game:GetService("UserInputService").InputBegan:Connect(function(input, gpe)
	if input.KeyCode == Enum.KeyCode.E and not gpe and not debounce then 	
		debounce = true
		remote:FireServer(mouse.Hit.p)
		sound:Play()
		task.wait(3)
		debounce = false
	end
end)