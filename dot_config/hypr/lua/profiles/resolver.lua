--- Combine default values with overrides.
---
--- Every key in `defaults` is copied into the result. A key in `overrides`
--- replaces the default with the same name; keys missing from `overrides`
--- keep their defaults. Neither input table is modified.
---
--- falsy values and nil values in `overrides` will replace the default values.
---
---@param defaults table<string, any>
---@param overrides table<string, any>
---@return table<string, any> resolved
local function resolve(defaults, overrides)
	local result = {}

	-- cycle through the defaults and copy over to result
	for key, value in pairs(defaults) do
		result[key] = value
	end

	-- cycle through overrides and replace any data
	for key, value in pairs(overrides) do
		result[key] = value
	end
	return result
end

return resolve
