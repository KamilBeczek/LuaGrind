local Tool = script.Parent
local FireEvent = Tool:WaitForChild("Fire")

local MAX_AMMO = 6
local currentAmmo = MAX_AMMO
local isReloading = false

local function reload()
	if isReloading then return end
	isReloading = true
	print("Reloading...")
	task.wait(2) -- Czas przeładowania
	currentAmmo = MAX_AMMO
	print("Reloaded! Ammo: " .. currentAmmo)
	isReloading = false
end

FireEvent.OnServerEvent:Connect(function(player, targetPosition)
	if isReloading then
		return
	end

	if currentAmmo > 0 then
		currentAmmo -= 1
		print("Bang! Ammo left: " .. currentAmmo)
		
		-- Tutaj można dodać logikę zadawania obrażeń (Raycast)
		
		if currentAmmo <= 0 then
			reload()
		end
	else
		reload()
	end
end)
