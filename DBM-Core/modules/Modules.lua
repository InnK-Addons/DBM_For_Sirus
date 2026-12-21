local _, private = ...

local modulePrototype = {}

function modulePrototype:RegisterEvents(...)
	return DBM.RegisterEvents(self, ...)
end

function modulePrototype:RegisterShortTermEvents(...)
	return DBM.RegisterShortTermEvents(self, ...)
end

function modulePrototype:UnregisterShortTermEvents()
	return DBM.UnregisterShortTermEvents(self)
end

-------------
-- Modules --
-------------
local modules = {}

function private:NewModule(name)
	if modules[name] then
		error("DBM:NewModule(): Module names must be unique", 2)
	end
	local obj = setmetatable({}, {__index = modulePrototype})
	modules[name] = obj
	return obj
end

function private:GetModule(name)
	return modules[name]
end

--Needed in certain cases where we need to initialize module stuff after DBM Core loads
function private:OnModuleLoad()
	for _, mod in pairs(modules) do
		if mod.OnModuleLoad then
			mod:OnModuleLoad()
		end
	end
end

--As more and more of DBM core gets modulized, it'd be a large waste of memory to store each and every modules tables in private.
--Therefor, modules tables should be localized and use this method (which is called in EndCombat in DBM Core)
--This will wipe module tables that can't wipe themselves when their functions get terminated early
function private:ClearModuleTasks()
	for _, mod in pairs(modules) do
		if mod.OnModuleEnd then
			mod:OnModuleEnd()
		end
	end
end
