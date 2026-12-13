player = instance_nearest(x, y, Obj_Player);
draw_set_colour(c_maroon);
CurrentHP = player.HitPoints
MaxHP = player.MAXHitPoints
draw_text_ext(x, y, "Number of Tokens Found is: " + string(global.Tokens), 20, 200);