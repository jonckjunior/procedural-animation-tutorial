pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
#include verlet.lua
#include leg.lua
#include spider.lua

function _init()
    eps = 0.01
    spider = create_spider(64, 64)
end

function _update()
    update_spider(spider)
    update_verlet_system()
end

function _draw()
    cls()
    draw_verlet()
    -- where the player is pointing at
    pset(spider.nose.x, spider.nose.y, 8)
end
