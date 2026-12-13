-- Only the delisted Scarface Character Pack. The Scarface Heist ("friend") is still sold, so it is left alone.
local SCARFACE_DLCS = {
	chico = true,
}

local function get_dlc_name(check_data)
	if not Global.dlc_manager or not Global.dlc_manager.all_dlc_data then
		return ""
	end
	for dlc_name, dlc_data in pairs(Global.dlc_manager.all_dlc_data) do
		if dlc_data == check_data then
			return dlc_name
		end
	end
	return ""
end

local function patch_check(Manager)
	if not Manager or not Manager._check_dlc_data then return end
	local orig = Manager._check_dlc_data
	Manager._check_dlc_data = function(self, dlc_data)
		if SCARFACE_DLCS[get_dlc_name(dlc_data)] then
			return true
		end
		return orig(self, dlc_data)
	end
end

local function patch_verify(Manager)
	if not Manager or not Manager._verify_dlcs then return end
	local orig = Manager._verify_dlcs
	Manager._verify_dlcs = function(self)
		orig(self)
		if Global.dlc_manager and Global.dlc_manager.all_dlc_data then
			for dlc_name, dlc_data in pairs(Global.dlc_manager.all_dlc_data) do
				if SCARFACE_DLCS[dlc_name] then
					dlc_data.verified = true
				end
			end
		end
	end
end

patch_check(WINDLCManager)
patch_verify(WINDLCManager)

if rawget(_G, "WinSteamDLCManager") then
	patch_check(WinSteamDLCManager)
	patch_verify(WinSteamDLCManager)
end

if rawget(_G, "WinEpicDLCManager") then
	patch_check(WinEpicDLCManager)
	patch_verify(WinEpicDLCManager)
end

if Global.dlc_manager and Global.dlc_manager.all_dlc_data then
	for dlc_name, dlc_data in pairs(Global.dlc_manager.all_dlc_data) do
		if SCARFACE_DLCS[dlc_name] then
			dlc_data.verified = true
		end
	end
end
