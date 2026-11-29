-- ss-link role overlay
--
-- Shows which linked instance this is ("LEFT", "PLAYER 2", ...) at the
-- top of the screen for the first few seconds, so you can tell the windows
-- apart. Loaded with -autoboot_script by ss-link.sh / ss-link.bat; reads the
-- label from the SS_LINK_LABEL environment variable.
--
-- This is a launcher convenience only. It is not part of SailorSat's code
-- and does not change emulation.

local label = os.getenv("SS_LINK_LABEL") or ""
local seconds = tonumber(os.getenv("SS_LINK_LABEL_SECONDS") or "") or 10

if label ~= "" then
	local frames = 0
	local function draw()
		frames = frames + 1
		if frames > seconds * 60 then
			return
		end
		for _, screen in pairs(manager.machine.screens) do
			screen:draw_text("center", 8, " " .. label .. " ", 0xffffffff, 0xc0000000)
		end
	end
	if emu.add_machine_frame_notifier then
		_G.ss_link_overlay = emu.add_machine_frame_notifier(draw) -- keep the subscription alive
	else
		emu.register_frame_done(draw)
	end
end
