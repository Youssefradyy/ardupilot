-- Test position targets in a Lua custom (Guided-based) mode.
local MODE = 100
local state = assert(vehicle:register_custom_mode(MODE, "PosTest", "POST"))
state:allow_entry(true)

local USE_LOC = Parameter("SCR_USER1")

local function update()
    if vehicle:get_mode() == MODE then
        if USE_LOC:get() == 1 then
            local loc = ahrs:get_home()
            if loc then
                loc:offset(0, 20)
                loc:alt(loc:alt() + 1000)
                vehicle:set_target_location(loc)
            end
        else
            local t = Vector3f()
            t:x(20.0)
            t:y(0.0)
            t:z(-10.0)
            vehicle:set_target_pos_NED(t, false, 0, false, 0, false, false)
        end
    end
    return update, 100
end

return update()
