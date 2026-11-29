--!strict

local forwarded = {
	"TERN_PANE/u",
	"TERN_PANE_SOCKET/u",
	"TERN_WINDOW_KEY/u",
	"LOCALAPPDATA/pu",
}

tern.on("spawn", function(spec: SpawnSpec): SpawnSpec?
	if spec.env.TERN_PANE == nil or spec.env.TERN_PANE_SOCKET == nil then
		return nil
	end

	local entries = {}
	local present = {}
	for entry in string.gmatch(spec.env.WSLENV or tern.getenv("WSLENV") or "", "[^:]+") do
		table.insert(entries, entry)
		present[entry] = true
	end
	for _, entry in forwarded do
		if not present[entry] then
			table.insert(entries, entry)
		end
	end
	spec.env.WSLENV = table.concat(entries, ":")
	return spec
end)
