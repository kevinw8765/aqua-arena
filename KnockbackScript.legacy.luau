local tool = script.Parent

script.Parent.Knockback.OnServerEvent:Connect(function(plr, victim)
	
	if (victim.HumanoidRootPart.Position - plr.Character.HumanoidRootPart.Position).magnitude <= 10 and (not plr.Character:FindFirstChild("PushForce") and (not victim:FindFirstChild("PushForce"))) then
		
		local pf = Instance.new("BodyVelocity")
		pf.Name = "PushForce"
		pf.MaxForce = Vector3.new(100000,100000,100000)
		pf.Velocity = (plr.Character.HumanoidRootPart.CFrame.LookVector) * 100 + Vector3.new(0,10,0)
		pf.Parent = victim.HumanoidRootPart
		
		wait(0.25)
		pf:Destroy()
	end
end)