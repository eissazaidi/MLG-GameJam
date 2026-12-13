if HitPoints <= 0
{
	if (id == inst_7A83C449 || id == inst_143EBAF3){
		global.GateCounter1 += 1;
	}
	instance_destroy();
}

angle = arctan2(Obj_Player.y - y, Obj_Player.x - x);
angle += random_range(-0.5, 0.5)
if (distance_to_object(Obj_Player) <= distancetoTrigger )
{
	awoken = true;
}
movex = cos(angle)
movey = sin(angle)
if (awoken = true)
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
