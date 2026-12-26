function create_leg(x, y, segment_distance)
    local hip = create_verlet_particle(x, y)
    local knee = create_verlet_particle(x + segment_distance, y)
    local foot = create_verlet_particle(x + segment_distance * 2, y)
    hip.fixed = true
    foot.fixed = true

    local leg = {
        particles = { hip, knee, foot },
        constraints = {
            { type = "distance", p1 = hip, p2 = knee, distance = segment_distance },
            { type = "distance", p1 = knee, p2 = foot, distance = segment_distance }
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
