-- jb-link role overlay
--
-- Shows which linked instance this is ("LEFT (PCB 1)", "PLAYER 2", ...) at the
-- top of the screen for the first few seconds, so you can tell the windows
-- apart. Loaded with -autoboot_script by jb-link.sh / jb-link.bat; reads the
-- label from the JB_LINK_LABEL environment variable.
--
-- This is a launcher convenience only. It is not part of John Bennett's code
-- and does not change emulation.

local label = os.getenv("JB_LINK_LABEL") or ""
local seconds = tonumber(os.getenv("JB_LINK_LABEL_SECONDS") or "") or 10

if label ~= "" then
	local frames = 0
	emu.register_frame_done(function()
		frames = frames + 1
		if frames > seconds * 60 then
			return
		end
		for _, screen in pairs(manager.machine.screens) do
			screen:draw_text("center", 8, " " .. label .. " ", 0xffffffff, 0xc0000000)
		end
	end)
end
