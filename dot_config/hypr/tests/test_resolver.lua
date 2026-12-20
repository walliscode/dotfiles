-- import modules
local luaunit = require("luaunit")
local resolve = require("profiles/resolver")

-- group tests for resolver
TestResolver = {}

function TestResolver:test_uses_defaults_when_there_are_no_overrides()
	-- set defaults and overrides data
	local defaults = {
		wallpaper = "forest",
		colours = "dark",
	}
	local overrides = {}

	-- pull out test result into local variable
	local result = resolve(defaults, overrides)

	-- check that they match
	luaunit.assertEquals(result, { wallpaper = "forest", colours = "dark" })
end

function TestResolver:test_overrides_replace_defaults()
	-- set defaults and overrides data
	local defaults = {
		wallpaper = "forest",
		colours = "dark",
	}
	local overrides = {
		wallpaper = "ocean",
	}

	-- pull out test result into local variable
	local result = resolve(defaults, overrides)

	-- check that they match
	luaunit.assertEquals(result, { wallpaper = "ocean", colours = "dark" })
end

function TestResolver:test_false_override_replace_default()
	-- set defaults and overrides data
	local defaults = {
		wallpaper = "forest",
		bar = true,
	}
	local overrides = {
		bar = false,
	}

	-- pull out test result into local variable
	local result = resolve(defaults, overrides)

	-- check that they match
	luaunit.assertEquals(result, { wallpaper = "ocean", bar = false })
end
-- this line executes the script with luaunit
os.exit(luaunit.LuaUnit.run())
