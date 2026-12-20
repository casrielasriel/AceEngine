enum WriterState
{
    writing,
    waiting,
    paused,
    complete
}

pages = [];
render_pages = [];
page_index = 0;
visible_characters = 0;
reveal_timer = 0;
control_wait = 0;
sound_timer = 0;
wait_timer = 0;
state = WriterState.complete;
actor = noone;
is_talking = false;

characters_per_second = 30;
// i'm not british i PROMISE dont kill me
text_colour = c_white;
text_palette = 0;
typing_sound = smp_agb_se003_000;
speaker = noone;
next_room = noone;
line_height = 16;
text_width = 238;
lines_per_page = 3;

glyph_characters = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz!?.,':()-/+%&\"";
glyph_count_per_palette = string_length(glyph_characters);
glyph_advance = [
    6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 10, 9, 10, 9, 8, 8,
    10, 9, 5, 7, 9, 9, 11, 9, 13, 9, 13, 9, 9, 9, 9, 9,
    14, 8, 9, 9, 8, 8, 8, 8, 8, 6, 8, 8, 3, 4, 8, 3,
    11, 8, 9, 8, 8, 6, 8, 6, 8, 9, 11, 9, 9, 8, 3, 9,
    6, 4, 4, 4, 5, 5, 14, 7, 13, 12, 11, 14
];

load_page = function(_index)
{
    page_index = _index;
    visible_characters = 0;
    reveal_timer = 0;
    control_wait = 0;
    wait_timer = 0;
    sound_timer = 0;
    state = WriterState.writing;
    is_talking = false;
    var page = render_pages[page_index];
    if (instance_exists(actor) && page.pose != noone)
        actor.set_pose(page.pose);
};

start_dialogue = function(_pages)
{
    pages = _pages;
    render_pages = [];
    is_talking = false;
    if (instance_exists(actor))
        actor.writer_id = id;

    for (var source_index = 0; source_index < array_length(pages); source_index++)
    {
        var source = pages[source_index];
        var parts = is_string(source) ? source : source.text;
        if (!is_array(parts))
            parts = [parts];

        var colour = text_colour;
        var palette = text_palette;
        var nameplate = speaker;
        var reveal_speed = characters_per_second;
        var sound = typing_sound;
        var auto_delay = -1;
        var actor_pose = noone;
        var mouth_movement = true;

        if (is_struct(source))
        {
            if (variable_struct_exists(source, "colour"))
                colour = source.colour;
            if (variable_struct_exists(source, "palette"))
                palette = source.palette;
            if (variable_struct_exists(source, "speaker"))
                nameplate = source.speaker;
            if (variable_struct_exists(source, "speed"))
                reveal_speed = source.speed;
            if (variable_struct_exists(source, "sound"))
                sound = source.sound;
            if (variable_struct_exists(source, "auto_delay"))
                auto_delay = source.auto_delay;
            if (variable_struct_exists(source, "pose"))
                actor_pose = source.pose;
            if (variable_struct_exists(source, "talk"))
                mouth_movement = source.talk;
        }

        if (palette < 0 || palette > 3 || floor(palette) != palette)
            show_error("obj_writer: palette must be 0, 1, 2 or 3 please", true);

        var tokens = [];
        for (var part_index = 0; part_index < array_length(parts); part_index++)
        {
            var part = parts[part_index];
            var text = "";
            if (is_string(part))
            {
                text = part;
            }
            else
            {
                if (variable_struct_exists(part, "colour"))
                    colour = part.colour;
                if (variable_struct_exists(part, "palette"))
                {
                    palette = part.palette;
                    if (palette < 0 || palette > 3 || floor(palette) != palette)
                        show_error("obj_writer: palette must be 0, 1, 2 or 3 please", true);
                    colour = c_white;
                }
                if (variable_struct_exists(part, "speed"))
                    reveal_speed = part.speed;
                if (variable_struct_exists(part, "speed_frames"))
                {
                    var frames = part.speed_frames;
                    if (frames == 255)
                        frames = 3;
                    if (frames >= 0 && frames < 16)
                        frames = ceil(frames / 2);
                    reveal_speed = frames > 0 ? 60 / frames : 0;
                }
                if (variable_struct_exists(part, "sound"))
                    sound = part.sound;
                if (variable_struct_exists(part, "auto_delay"))
                    auto_delay = part.auto_delay;
                if (variable_struct_exists(part, "pose"))
                    array_push(tokens, {frame: -5, pose: part.pose});
                if (variable_struct_exists(part, "talk"))
                    mouth_movement = part.talk;
                if (variable_struct_exists(part, "wait"))
                    array_push(tokens, {frame: -3, delay: max(0, part.wait) / 60});
                if (variable_struct_exists(part, "pause") && part.pause)
                    array_push(tokens, {frame: -4});
                if (variable_struct_exists(part, "text"))
                    text = part.text;
            }

            for (var i = 1; i <= string_length(text); i++)
            {
                var character = string_char_at(text, i);
                var frame = -1;
                var advance_width = 8;
                if (character == "\n")
                {
                    frame = -2;
                    advance_width = 0;
                }
                else if (character != " ")
                {
                    frame = string_pos(character, glyph_characters) - 1;
                    if (frame < 0)
                        show_error("obj_writer: unsupported character " + character, true);
                    advance_width = glyph_advance[frame];
                }

                array_push(tokens, {
                    frame: frame, width: advance_width, colour: colour, palette: palette,
                    delay: reveal_speed > 0 ? 1 / reveal_speed : 0,
                    sound: sound, talk: mouth_movement
                });
            }
        }

        var glyphs = [];
        var pen_x = 0;
        var row = 0;
        var word_start = true;
        for (var i = 0; i < array_length(tokens); i++)
        {
            var glyph = tokens[i];
            if (glyph.frame < -2)
            {
                array_push(glyphs, glyph);
                continue;
            }
            if (glyph.frame == -2)
            {
                pen_x = 0;
                row++;
                word_start = true;
                continue;
            }
            if (glyph.frame == -1)
                word_start = true;

            if (glyph.frame == -1 && pen_x == 0)
                continue;

            if (glyph.frame >= 0 && word_start)
            {
                var word_width = 0;
                for (var j = i; j < array_length(tokens); j++)
                {
                    var token = tokens[j];
                    if (token.frame == -1 || token.frame == -2)
                        break;
                    if (token.frame >= 0)
                        word_width += token.width;
                }
                if (pen_x > 0 && pen_x + word_width > text_width)
                {
                    pen_x = 0;
                    row++;
                }
                word_start = false;
            }

            if (pen_x + glyph.width > text_width)
            {
                pen_x = 0;
                row++;
                if (glyph.frame == -1)
                    continue;
            }
            if (row >= lines_per_page)
            {
                array_push(render_pages, {
                    glyphs: glyphs, speaker: nameplate, auto_delay: auto_delay, pose: actor_pose
                });
                glyphs = [];
                actor_pose = noone;
                pen_x = 0;
                row = 0;
            }

            glyph.x = pen_x;
            glyph.y = row * line_height;
            array_push(glyphs, glyph);
            pen_x += glyph.width;
        }

        array_push(render_pages, {
            glyphs: glyphs, speaker: nameplate, auto_delay: auto_delay, pose: actor_pose
        });
    }

    if (array_length(render_pages) > 0)
        load_page(0);
    else
        state = WriterState.complete;
};
