if (timer1 <= 0){
	if (distance_to_object(Obj_Player) <= 300)
	{
		instance_create_depth(x, y, depth - 1, Obj_Missile)
		timer1 = 80
	}
}
timer1 -= 1