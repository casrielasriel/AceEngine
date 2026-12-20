image_speed = 0;
writer_id = noone;
pose = "";
talking = false;
frame_index = 0;
frame_timer = 0;
frame_durations = [];

// theres just not many poses yet. once i work on trials i'll start importing them
poses = {
    phoenix_neutral: {
        idle_sprite: spr_phoenixneutral,
        idle_frames: [100, 4, 4, 4, 100, 3, 3, 3, 100],
        talk_sprite: spr_phoenixneutral_variant3,
        talk_frames: [8, 8, 8, 8, 8, 8, 8, 8, 3, 3, 3, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8]
    },
    phoenix_thinking: {
        idle_sprite: spr_phoenixthinking,
        idle_frames: [14, 14, 14, 30, 7, 6, 7, 20, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 16, 7, 6, 7, 100, 8, 6, 8],
        talk_sprite: spr_phoenixthinking_variant3,
        talk_frames: [8, 8, 8, 8, 8, 8, 8, 8, 3, 3, 3, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8]
    },
    maya_neutral: {
        idle_sprite: spr_mayaneutral,
        idle_frames: [30, 10, 10, 10, 140],
        talk_sprite: spr_mayaneutral_variant3,
        talk_frames: [10, 10, 10, 10, 10, 10, 10, 10, 7, 3, 3, 7, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10]
    },
    maya_thinking: {
        idle_sprite: spr_mayathinking,
        idle_frames: [25, 9, 9, 9, 90, 6, 6, 6, 120],
        talk_sprite: spr_mayathinking_variant3,
        talk_frames: [10, 10, 10, 10, 10, 10, 10, 10, 6, 4, 4, 6, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10]
    },
    edgeworth_neutral: {
        idle_sprite: spr_edgeworthneutral,
        idle_frames: [100, 6, 6, 6, 200, 6, 6, 6, 240],
        talk_sprite: spr_edgeworthneutral_variant3,
        talk_frames: [10, 10, 10, 10, 10, 10, 10, 10, 5, 5, 6, 4, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10]
    },
    edgeworth_reading: {
        idle_sprite: spr_edgeworthreading,
        idle_frames: [100, 6, 6, 6, 200, 6, 6, 6, 240],
        talk_sprite: spr_edgeworthreading_variant3,
        talk_frames: [10, 10, 10, 10, 10, 10, 10, 10, 5, 5, 6, 4, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10]
    }
};

set_talking = function(_talking)
{
    if (pose == "" || talking == _talking)
        return;

    talking = _talking;
    var animation = variable_struct_get(poses, pose);
    sprite_index = talking ? animation.talk_sprite : animation.idle_sprite;
    frame_durations = talking ? animation.talk_frames : animation.idle_frames;
    frame_index = 0;
    frame_timer = 0;
    image_index = 0;
};

set_pose = function(_pose)
{
    if (pose == _pose)
        return;

    if (_pose == "")
    {
        pose = "";
        sprite_index = -1;
        frame_durations = [];
        talking = false;
        return;
    }

    if (!variable_struct_exists(poses, _pose))
        show_error("obj_dialogueactor: unknown pose " + _pose, true);

    pose = _pose;
    var animation = variable_struct_get(poses, pose);
    sprite_index = talking ? animation.talk_sprite : animation.idle_sprite;
    frame_durations = talking ? animation.talk_frames : animation.idle_frames;
    frame_index = 0;
    frame_timer = 0;
    image_index = 0;
};
