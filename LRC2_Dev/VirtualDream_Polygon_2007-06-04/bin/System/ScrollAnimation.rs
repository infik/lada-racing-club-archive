#include "ScrollAnimation.h"

window 
{
	class	"vdwndstd";
	title 	"Animation Parameters";
	pos 	0,0,200,248;
	border;
}

window
{
	class	"button";
	title	"Animation Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window 
{ 
	class	"button"; 
	title "Set XMesh";
	id SCROLLANIMATION_ID_SETXMESH;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; 
}

window 
{ 
	class	"button"; 
	title "Set Bones";
	id SCROLLANIMATION_ID_SETBONES;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; 
}

window 
{ 
	class	"button"; 
	title "Set Moprh";
	id SCROLLANIMATION_ID_SETMORPH;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; 
}