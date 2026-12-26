function create_leg(x, y, segment_distance, bend_side)
    local hip = create_verlet_particle(x, y)
    local knee = create_verlet_particle(x + segment_distance, y)
    local foot = create_verlet_particle(x + segment_distance * 2, y)
    hip.fixed = true
    foot.fixed = true

    local leg = {
        particles = { hip, knee, foot },
        constraints = {
            { type = "distance", p1 = hip, p2 = knee, distance = segment_distance },
            { type = "distance", p1 = knee, p2 = foot, distance = segment_distance },
            { type = "bend", p1 = hip, p2 = knee, p3 = foot, side = bend_side }
        },
        draw = draw_leg,
        hip = hip, knee = knee, foot = foot,
        t = 1 -- step progress: 1 means the foot is on the ground
    }
    add(verlet_objects, leg)
    return leg
end

function draw_leg(l)
    line(l.hip.x, l.hip.y, l.knee.x, l.knee.y, 2)
    line(l.knee.x, l.knee.y, l.foot.x, l.foot.y, 2)
end

-- move a particle without giving it any velocity
function place(p, x, y)
    p.x = x
    p.y = y
    p.px = x
    p.py = y
end

-- how far the foot is from where it would like to be
function distance_from_home(l)
    local dx = l.home_x - l.foot.x
    local dy = l.home_y - l.foot.y
    return sqrt(dx * dx + dy * dy)
end

function start_step(l)
    l.t = 0
    l.from_x = l.foot.x
    l.from_y = l.foot.y
    -- nobody steps exactly where they want to
    l.miss_x = rnd(step_miss) - step_miss / 2
    l.miss_y = rnd(step_miss) - step_miss / 2
end

function update_step(l)
    if l.t >= 1 then return end
    l.t = min(l.t + step_speed, 1)

    -- aim at where home is going to be
    local tx = l.home_x + l.home_vx * step_lead + l.miss_x
    local ty = l.home_y + l.home_vy * step_lead + l.miss_y
    place(
        l.foot,
        l.from_x + (tx - l.from_x) * l.t,
        l.from_y + (ty - l.from_y) * l.t
    )
end
