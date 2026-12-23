shader_type canvas_item;


void vertex()
{
	//vec2 scale = scale(UV * cos(TIME*6.0), 2.0, 2.0);
	vec2 screwb = VERTEX * (1.0-(0.25*sin(TIME*8.0)));
	VERTEX = screwb + (12.0*((0.25*sin(TIME*8.0))));
	
	//UV = (UV * (2.0-(sin(TIME*1.0)))-(1.0-(sin(TIME)*(1.0/sin(TIME)))));
}


//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
