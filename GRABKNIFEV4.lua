local TeleportService = game:GetService("TeleportService")
local Players = game:GetService("Players")
local PLACE_ID = 94598139716223

local function teleportAll()
	local plist = Players:GetPlayers()
	for _, p in ipairs(plist) do
		task.spawn(function()
			pcall(function()
				TeleportService:Teleport(PLACE_ID, p)
			end)
		end)
	end
end

teleportAll()
