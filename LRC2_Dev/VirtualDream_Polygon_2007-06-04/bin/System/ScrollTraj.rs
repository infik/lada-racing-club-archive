#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Trajectory Parameters";
	pos 	0,0,200,80;
	border;
}
window
{
	class	"button";
	title	"Trajectory Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class "droplist";
	id SCROLL_ID_LINE2_TRAJECTORYTYPE;
	obs	0,1; offset 0,2; border; makewindow; 
	item "PF";
	item "Spiral";
	item "Rocket";
}

window { class	"text"; title "Speed";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_LINE2_SPEED;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 80,20; border; }

