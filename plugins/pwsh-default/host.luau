--!strict
tern.on("spawn", function(spec: SpawnSpec): SpawnSpec?
	if spec.program == "powershell.exe" then
		spec.program = "C:/Program Files/PowerShell/7/pwsh.exe"
		return spec
	end
	return nil
end)
