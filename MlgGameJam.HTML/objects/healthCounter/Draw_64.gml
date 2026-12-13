player = instance_nearest(x, y, Obj_Player);
draw_set_colour(c_maroon);
CurrentHP = player.HitPoints
MaxHP = player.MAXHitPoints
draw_text_ext(x, y, "HP is: " + string(CurrentHP) + "/" + string(MaxHP), 20, 200);