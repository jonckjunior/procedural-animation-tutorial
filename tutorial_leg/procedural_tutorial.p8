pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
#include verlet.lua
#include leg.lua

function _init()
    eps = 0.01
    body = { x = 56, y = 64 }
    leg = create_leg(body.x, body.y, 10)
    -- without this the leg never bends
    leg.knee.y += 1
end

function _update()
    if btn(0) then body.x -= 1 end
    if btn(1) then body.x += 1 end
    if btn(2) then body.y -= 1 end
    if btn(3) then body.y += 1 end

    -- the hip follows the body, the foot stays planted
    place(leg.hip, body.x, body.y)
    update_verlet_system()
end

function _draw()
    cls()
    circfill(body.x, body.y, 3, 7)
    draw_verlet()
    circfill(leg.knee.x, leg.knee.y, 1, 14)
    circfill(leg.foot.x, leg.foot.y, 1, 8)
end
