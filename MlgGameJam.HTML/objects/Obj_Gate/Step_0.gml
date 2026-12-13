if (id == inst_597B5C01 || id == inst_597B5C01 || id == inst_597B5C01 )
{
	if (global.buttonsPressed >= 2)
	{
		Open = true
	}
}
else if (id == inst_4629F643 || id == inst_5B7BCA07){
	if (global.buttonsPressed >= 3)
	{
		Open = true
	}
}



else if (id == inst_8FBB397 || id == inst_6EE1A1A4){
	
	if (global.Crank >= 1){
		Open = true
	
	
	}
}
else if (id == inst_79603CBA){
	if (global.GateCounter1 >= 3){
		Open = true
	}
}
else if (id == inst_28A8088){
	if (global.guysunalived >= 3){
		Open = true
	}
}
else if ( id == inst_FC8C725){
	if (global.guysunalived >= 6){
		Open = true
	}
}

if (Open == true)
{
	instance_destroy()
}