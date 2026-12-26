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

    spider.legs = {}
    local splay = { 0.06, 0.17, 0.33, 0.44 }
    for i = 1, 4 do
        for side = -1, 1, 2 do
            -- front knees and back knees bend in opposite ways
            local l = create_leg(x, y, 10, i <= 2 and -side or side)
            l.along = (i - 1) / 3
            l.side = side
            l.splay = splay[i]
            add(spider.legs, l)
        end
    end

    -- start each foot at a random place around its home
    for l in all(spider.legs) do
        update_home(spider, l)
        place(l.foot, l.home_x + rnd(8) - 4, l.home_y + rnd(8) - 4)
    end
    return spider
end

function update_home(spider, l)
    local head, abdomen = spider.head, spider.abdomen
    local dx = abdomen.x - head.x
    local dy = abdomen.y - head.y
    local facing = atan2(-dx, -dy)

    -- hip: somewhere between head and abdomen, pushed to the side
    local a = facing + l.side * 0.25
    local hx = head.x + dx * l.along + cos(a) * 2
    local hy = head.y + dy * l.along + sin(a) * 2
    place(l.hip, hx, hy)

    -- home: where the foot would like to be
    a = facing + l.side * l.splay
    local x = hx + cos(a) * reach
    local y = hy + sin(a) * reach

    -- how much home moved since the last frame
    l.home_vx = x - (l.home_x or x)
    l.home_vy = y - (l.home_y or y)
    l.home_x = x
    l.home_y = y
end

function start_steps(spider)
    -- count the feet in the air, and find the one furthest from home
    local in_air = 0
    local worst, worst_dist = nil, step_dist
    for l in all(spider.legs) do
        if l.t < 1 then
            in_air += 1
        else
            local dist = distance_from_home(l)
            if dist > worst_dist then
                worst = l
                worst_dist = dist
            end
        end
    end

    if worst and in_air < max_in_air then
        start_step(worst)
    end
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

    for l in all(spider.legs) do
        update_home(spider, l)
    end
    start_steps(spider)
    for l in all(spider.legs) do
        update_step(l)
    end
end

function draw_spider(spider)
    circfill(spider.abdomen.x, spider.abdomen.y, 5, 7)
    circfill(spider.head.x, spider.head.y, 3, 7)
end
