--[[

Uses wofi to list subdirs of ~/work
Then when selected, spawns kitty with cwd at there, checks if .venv exists, sources if yes.

--]]
local WORK_DIR = "~/work"

local function __call()
	local dmenu_program = io.popen(string.format(
		[[
        find %s -mindepth 1 -maxdepth 1 -type d -printf '%%f\n' \
        | sort \
        | wofi -d -p "Move to: "
        ]],
		WORK_DIR
	))

	if not dmenu_program then
		return
	end

	local dmenu_result = dmenu_program:read("*l") -- TODO: ask AI how to actually do that
	dmenu_program:close()

	if not dmenu_result or dmenu_result == "" then
		return
		-- cause returned nothing means its canceled
	end

	local path = "~/work/" .. dmenu_result

	local cmd = string.format(
		[[
        kitty --directory %s bash -c '
        if [ -f .venv/bin/activate ]; then
          source .venv/bin/activate
        fi
        exec bash'
        ]],
		path
	)
	hl.exec_cmd(cmd)
end

return __call
