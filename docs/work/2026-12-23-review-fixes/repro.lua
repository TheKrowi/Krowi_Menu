-- Run from the repo root with the kit's Lua: lua51\lua.exe docs\work\2026-12-23-review-fixes\repro.lua
-- Loads the real files on small stand-ins for the game; each check failed before its fix. Exits 1 on a failure.
local root = arg[1] or "."
local failed = 0
local function Check(name, got, want)
    local ok = got == want
    if not ok then failed = failed + 1 end
    print((ok and "PASS " or "FAIL ") .. name .. ": got " .. tostring(got) .. ", want " .. tostring(want))
end
local function Env()
    local e = { timers = {}, now = 0 }
    e.C_Timer = { After = function(s, f) table.insert(e.timers, { e.now + s, f }) end }
    function e.Run(untilTime, hook)
        while true do
            table.sort(e.timers, function(a, b) return a[1] < b[1] end)
            local t = e.timers[1]
            if not t or t[1] > untilTime then break end
            table.remove(e.timers, 1)
            e.now = t[1]
            if hook then hook(e.now) end
            t[2]()
        end
    end
    e._G = e
    return setmetatable(e, { __index = _G })
end
local function Load(path, env, addon)
    local f = assert(io.open(root .. "/" .. path, "rb"))
    local s = f:read("*a"):gsub("^\239\187\191", "")
    f:close()
    local chunk = assert(loadstring(s, "@" .. path))
    setfenv(chunk, env)
    chunk("x", addon)
end
local function Nothing() end
local L = setmetatable({}, { __index = function(_, k) return k end })
local e = Env()
local lib = {}
e.KROWI_LIBMAN = { NewLibrary = function() return lib end }
e.CreateFrame = function() return setmetatable({}, { __index = function() return Nothing end }) end
Load("Krowi_Menu.lua", e, {})
e.UIDROPDOWNMENU_MAXBUTTONS, e.UIDROPDOWNMENU_MENU_LEVEL = 2, 1
local writes = {}
local function Button(text)
    return { GetText = function() return text end, IsShown = function() return true end, LockHighlight = Nothing, UnlockHighlight = Nothing,
        GetWidth = function() return 1 end, SetWidth = Nothing }
end
e.DropDownList1 = setmetatable({}, { __newindex = function(_, key) writes[#writes + 1] = key end,
    __index = function() return nil end })
for i, text in ipairs({ "one", "two" }) do
    e["DropDownList1Button" .. i] = Button(text)
    e["DropDownList1Button" .. i .. "Check"] = { Show = Nothing, Hide = Nothing }
    e["DropDownList1Button" .. i .. "UnCheck"] = { Show = Nothing, Hide = Nothing }
end
-- What follows the button loop needs more of the game; the write under test comes before it
pcall(lib.UIDropDownMenu_Refresh, lib, { GetName = function() return "f" end }, nil, 1)
Check("fields written onto Blizzard's DropDownList1", table.concat(writes, ","), "")
os.exit(failed == 0 and 0 or 1)