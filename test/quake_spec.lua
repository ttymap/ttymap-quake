local t = require "ttymap.test"

-- A USGS feed of quakes, each { lon, lat, mag }.
local function feed(quakes)
    local features = {}
    for i, q in ipairs(quakes) do
        features[i] = ('{"geometry":{"coordinates":[%s,%s]},"properties":{"mag":%s}}'):format(q[1], q[2], q[3])
    end
    return '{"features":[' .. table.concat(features, ",") .. "]}"
end

describe("quake", function()
    it("draws the larger quake over a smaller one in its cell", function()
        require "plugin.quake"
        -- Rat Islands, a day of USGS's feed: an M5.7 and an M4.3 50 km apart.
        t.http("earthquake.usgs.gov", feed { { 178.2, 52.354, 5.7 }, { 178.248, 51.943, 4.3 } })
        ttymap.map.set_camera { lon = 178.2, lat = 52.354, zoom = 3 }
        t.keys(":", "Toggle quakes", "Enter")
        t.step(2)
        local screen = t.screen()
        local _, big = screen:gsub("✸", "")
        local _, small = screen:gsub("·", "")
        assert(big == 1 and small == 0, big .. " ✸ and " .. small .. " ·")
    end)

    it("shows its hidden panel first and closes it next", function()
        require "plugin.quake"
        local function panel() return t.screen():find("(feed off)", 1, true) ~= nil end
        t.keys(":", "Show quake panel", "Enter")
        assert(panel(), "opened")
        t.keys("\\")
        assert(not panel(), "hidden")
        t.keys(":", "Show quake panel", "Enter")
        assert(panel(), "shown, not closed")
        t.keys(":", "Show quake panel", "Enter")
        assert(not panel(), "closed")
        t.keys("\\")
        assert(not panel(), "closed, not hidden")
    end)

    it("runs each command on the key ttymap.keymap.set binds to its id", function()
        ttymap.keymap.set("quake", "Y")
        ttymap.keymap.set("quake_panel", "U")
        require "plugin.quake"
        t.http("earthquake.usgs.gov", feed { { 178.2, 52.354, 5.7 } })
        ttymap.map.set_camera { lon = 178.2, lat = 52.354, zoom = 3 }
        t.keys("Y")
        t.step(2)
        assert(t.screen():find("✸", 1, true), "quakes on")
        t.keys("U")
        assert(t.screen():find("M5.7", 1, true), "panel open")
    end)
end)
