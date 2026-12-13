//Movement X axis
movex += (keyboard_check(ord("D")) - keyboard_check(ord("A"))) * Acceleration;
SpeedMod = 1;


movex *= 0.7;



if movex <= -1 * MaxSpeed
{
	movex = -1 * MaxSpeed;
}

else if movex >= MaxSpeed
{
	movex = MaxSpeed;
}

//Movement Y axis
movey -= (keyboard_check(ord("W")) - keyboard_check(ord("S"))) * Acceleration;

movey *= 0.7;

if movey <= -1 * MaxSpeed
{
	movey = -1 * MaxSpeed;
}

else if movey >= MaxSpeed
{
	movey = MaxSpeed;
}



if (keyboard_check(vk_shift))
{
	sprint = true
	movey *= 1.6;
	movex *= 1.6;
}
else
{
	sprint = false
}


TitleCardTimer -= 1;

if (HitPoints <= 0)
{
	instance_destroy()
	game_end()
}

if (MAXHitPoints < HitPoints)
{
	HitPoints = MAXHitPoints;
}




movex *= SpeedMod;
movey *= SpeedMod;

BulletCooldownTimer -= 1;

//Movement X axis
movex += (keyboard_check(ord("D")) - keyboard_check(ord("A"))) * Acceleration;
SpeedMod = 1;


movex *= 0.7;



if movex <= -1 * MaxSpeed
{
	movex = -1 * MaxSpeed;
}

else if movex >= MaxSpeed
{
	movex = MaxSpeed;
}

//Movement Y axis
movey -= (keyboard_check(ord("W")) - keyboard_check(ord("S"))) * Acceleration;

movey *= 0.7;

if movey <= -1 * MaxSpeed
{
	movey = -1 * MaxSpeed;
}

else if movey >= MaxSpeed
{
	movey = MaxSpeed;
}



if (keyboard_check(vk_shift))
{
	sprint = true
	movey *= 1.6;
	movex *= 1.6;
}
else
{
	sprint = false
}


TitleCardTimer -= 1;

if (HitPoints <= 0)
{
	instance_destroy()
	game_end()
}

if (MAXHitPoints < HitPoints)
{
	HitPoints = MAXHitPoints;
}




movex *= SpeedMod;
movey *= SpeedMod;

BulletCooldownTimer -= 1;

var layer_id = layer_get_id("TILWS");
var tm = layer_tilemap_get_id(layer_id);

var tile = tilemap_get_at_pixel(tm, x + (movex*2), y );

if (tile != 0) {
    var index = tile_get_index(tile);

    if (index == 15 ) {
        movex = 0;
    }
}
tile = tilemap_get_at_pixel(tm, x , y + (movey*2) );

if (tile != 0) {
    var index = tile_get_index(tile);

    if (index == 15 ) {
        movey = 0;
    }
}




show_debug_message("tm = " + string(tm));
move_and_collide(movex, movey,Obj_Wall);
