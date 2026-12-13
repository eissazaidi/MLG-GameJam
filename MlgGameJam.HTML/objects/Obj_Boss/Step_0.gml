if global.BossHitPoints <= 0
{
	instance_destroy();
}

angle = arctan2(Obj_Player.y - y, Obj_Player.x - x);

if (distance_to_object(Obj_Player) <= 400)
{
	global.BossFound = true;
	
}
angle = arctan2(Obj_Player.y - y, Obj_Player.x - x);


movex = cos(angle)
movey = sin(angle)
if (global.BossFound = true)
{
	//move_and_collide(cos(angle)* Fastness, sin(angle) * Fastness, Obj_EnemyWall);
	var layer_id = layer_get_id("TILWS");
	var tm = layer_tilemap_get_id(layer_id);

	var tile = tilemap_get_at_pixel(tm, x + (cos(angle)), y );

	if (tile != 0) {
	    var index = tile_get_index(tile);
	
	    if (index == 15 ) {
	        movex = 0;
	    }

	}
	tile = tilemap_get_at_pixel(tm, x , y + (sin(angle)*2) );

	if (tile != 0) {
	    var index = tile_get_index(tile);

	    if (index == 15 ) {
	        movey = 0;
	    }
	}



move_and_collide(movex * Fastness, movey * Fastness,Obj_EnemyWall);
}
