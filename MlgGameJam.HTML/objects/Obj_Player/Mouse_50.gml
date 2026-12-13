if (BulletCooldownTimer <= 0 && sprint == false)
{
	if (global.Crank <= 3)
	{
		instance_create_depth(x, y,depth+1,Obj_Bullet);
		BulletCooldownTimer = BulletCooldown;
	}
	else if (global.Crank <= 6)
	{
		global.BulletNo = 0;
		instance_create_depth(x, y,depth+1,Obj_Bullet);
		global.BulletNo = -2;
		instance_create_depth(x, y,depth+1,Obj_Bullet);
		global.BulletNo = 2;
		instance_create_depth(x, y,depth+1,Obj_Bullet);
				BulletCooldownTimer = BulletCooldown;
	}
	else if  (global.Crank <= 10)
	{
		global.BulletNo = 0;
		instance_create_depth(x, y,depth+1,Obj_Bullet);
		global.BulletNo = -3;
		instance_create_depth(x, y,depth+1,Obj_Bullet);
		global.BulletNo = 3;
		instance_create_depth(x, y,depth+1,Obj_Bullet);
		global.BulletNo = -1.5;
		instance_create_depth(x, y,depth+1,Obj_Bullet);
		global.BulletNo = 1.5;
		instance_create_depth(x, y,depth+1,Obj_Bullet);		
		BulletCooldownTimer = BulletCooldown;
	
	}
	else if (global.Crank >= 11)
	{
				global.BulletNo = 0;
		instance_create_depth(x, y,depth+1,Obj_Bullet);
		global.BulletNo = -3;
		instance_create_depth(x, y,depth+1,Obj_Bullet);
		global.BulletNo = 3;
		instance_create_depth(x, y,depth+1,Obj_Bullet);
		global.BulletNo = -1.5;
		instance_create_depth(x, y,depth+1,Obj_Bullet);
		global.BulletNo = 1.5;
		instance_create_depth(x, y,depth+1,Obj_Bullet);
		global.BulletNo = -4;
		instance_create_depth(x, y,depth+1,Obj_Bullet);
		global.BulletNo = 4;
		instance_create_depth(x, y,depth+1,Obj_Bullet);
		global.BulletNo = -5;
		instance_create_depth(x, y,depth+1,Obj_Bullet);
		global.BulletNo = 5;
		instance_create_depth(x, y,depth+1,Obj_Bullet);
				BulletCooldownTimer = BulletCooldown;
	}
}