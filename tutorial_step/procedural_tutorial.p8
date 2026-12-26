pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
#include verlet.lua
#include leg.lua

function _init()
    eps = 0.01
    step_dist = 5 -- how far a foot can be from home
    step_speed = 0.34 -- a step takes 3 frames
    step_lead = 3 -- how many frames ahead we aim
    body = { x = 40, y = 64 }
    leg = create_leg(body.x, body.y, 10)
    leg.knee.y += 1
    place(leg.foot, body.x + 12, body.y)
end

function _update()
    local dx, dy = 0, 0
    if btn(0) then dx -= 1 end
    if btn(1) then dx += 1 end
    if btn(2) then dy -= 1 end
    if btn(3) then dy += 1 end
    body.x += dx
    body.y += dy

    -- the hip and the home follow the body
    place(leg.hip, body.x, body.y)
    leg.home_x = body.x + 12
    leg.home_y = body.y
    leg.home_vx = dx
    leg.home_vy = dy

    if leg.t >= 1 and distance_from_home(leg) > step_dist then
        start_step(leg)
    end
    update_step(leg)
    update_verlet_system()
end

function _draw()
    cls()
    circfill(body.x, body.y, 3, 7)
    draw_verlet()
    pset(leg.home_x, leg.home_y, 8)
end
