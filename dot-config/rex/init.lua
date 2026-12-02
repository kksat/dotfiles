-- Start the SSH forward with ~/.local/bin/rex-pi-tunnel.
rex.host({
	label = "pi-ssh",
	endpoint = os.getenv("HOME") .. "/.ssh/rex-pi.sock",
})

-- Load extensions from ~/dev/rex-extensions.
local extension = os.getenv("HOME") .. "/dev/rex-extensions/unread-tabs/init.lua"
local file = io.open(extension, "r")
if file then
	file:close()
	dofile(extension)
end
