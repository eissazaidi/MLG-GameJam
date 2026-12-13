player = instance_nearest(x, y, Obj_Player);
draw_set_colour(c_maroon);
CurrentHP = player.HitPoints
MaxHP = player.MAXHitPoints
if (global.BossFound == true ){
	draw_text_ext(x, y, "Boss HP: " + string(global.BossHitPoints), 20, 200);
}