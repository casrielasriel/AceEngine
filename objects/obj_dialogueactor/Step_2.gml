var wants_talking = false;
if (instance_exists(writer_id))
    wants_talking = writer_id.is_talking;
set_talking(wants_talking);

if (pose == "")
    exit;

frame_timer += min(delta_time / 1000000, 0.1) * 60;
while (frame_timer >= frame_durations[frame_index])
{
    frame_timer -= frame_durations[frame_index];
    frame_index = (frame_index + 1) mod array_length(frame_durations);
}
image_index = frame_index;
