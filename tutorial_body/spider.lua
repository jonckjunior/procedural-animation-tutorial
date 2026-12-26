function create_spider(x, y)
    -- nose, head and abdomen
    local spider = create_spine(x, y, 2, 7)
    spider.draw = draw_spider
    spider.nose = spider.particles[1]
    spider.head = spider.particles[2]
    spider.abdomen = spider.particles[3]
    spider.nose.fixed = true
    spider.head.fixed = true

    -- the abdomen can only swing a little
    local c = spider.constraints[3]
    c.min_angle = 0.42
    c.max_angle = 0.58
    return spider
end

function update_spider(spider)
    local move_speed = 0.4
    local rotation_speed = 0.007

    if btn(0) then spider.rotation += rotation_speed end
    if btn(1) then spider.rotation -= rotation_speed end

    local dif = 0
    if btn(2) then dif += 1 end
    if btn(3) then dif -= 1 end

    -- move the head directly, and keep it inside the screen
    local dir_x = cos(spider.rotation)
    local dir_y = sin(spider.rotation)
    local x = mid(20, spider.head.x + dir_x * move_speed * dif, 107)
    local y = mid(20, spider.head.y + dir_y * move_speed * dif, 107)
    place(spider.head, x, y)
    place(spider.nose, x + dir_x * 7, y + dir_y * 7)
end

function draw_spider(spider)
    circfill(spider.abdomen.x, spider.abdomen.y, 5, 7)
    circfill(spider.head.x, spider.head.y, 3, 7)
end
