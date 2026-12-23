--!nocheck
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Jest = require(ReplicatedStorage.Packages.Jest)

local root = ReplicatedStorage.Packages.AgentGateway

local status, result = Jest.runCLI(root, {
	verbose = false,
	ci = false,
	-- lute-lint-ignore(global_usage)
	testPathPattern = _G.__JEST_TEST_PATH_PATTERN__,
}, { root }):awaitStatus()

if status == "Rejected" then
	print(result)
end

if status ~= "Resolved" or result.results.numFailedTestSuites > 0 or result.results.numFailedTests > 0 then
	error(1)
end

return nil
