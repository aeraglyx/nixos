-- set icon color
-- https://github.com/sxyazi/yazi/discussions/3664

function Entity:icon()
    local icon = th.icon:match(self._file)
    if not icon then
        return ""
    else
        return icon.text .. " "
    end
end


-- add borders, based on:
-- https://github.com/yazi-rs/plugins/tree/main/full-border.yazi

local old_build = Tab.build
Tab.build = function(self, ...)
    local c = self._chunks
    self._chunks = {
        c[1]:pad(ui.Pad.y(1)),
        c[2]:pad(ui.Pad.y(1)),
        c[3]:pad(ui.Pad.y(1)),
    }
    local s = th.mgr.border_style
    self._base = ya.list_merge(self._base or {}, {
        ui.Border(ui.Edge.ALL):area(c[2])      :type(ui.Border.ROUNDED):style(s),
        ui.Border(ui.Edge.ALL):area(self._area):type(ui.Border.ROUNDED):style(s):merge(),
    })
    old_build(self, ...)
end
