local script_dir = arg[0]:match("(.*/)") or "./"
local project_root = script_dir .. "../"

package.path = project_root .. "lua/?.lua;" .. package.path

local test_files = {
	"test_resolver.lua",
}

local luaunit = require("luaunit")

for _, file in ipairs(test_files) do
	dofile(script_dir .. file)
end

os.exit(luaunit.LuaUnit.run())
