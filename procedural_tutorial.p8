pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
#include verlet.lua
#include leg.lua
#include spider.lua

function _init()
    eps = 0.01
    reach = 13 -- distance from hip to home
    step_dist = 6 -- how far a foot can be from home
    step_speed = 0.34 -- a step takes 3 frames
    step_lead = 6 -- how many frames ahead we aim
    step_miss = 5 -- how much a foot can miss its target
    max_in_air = 2 -- how many feet can be in the air at once
    spider = create_spider(64, 64)
end

function _update()
    update_spider(spider)
    update_verlet_system()
end

function _draw()
    cls()
    draw_verlet()
end
