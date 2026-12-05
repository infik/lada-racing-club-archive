#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"PF Parameters";
	pos 	0,0,200,50;
	border;
}
window
{
	class	"button";
	title	"PF Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class	"text"; title "track name";
	id SCROLL_ID_LINE2_TRAJECTORY;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }

window { class	"button"; title "Set";
	id SCROLL_ID_LINE2_SETTRAJECTORY;
	offsetbysize 0,0; offset 0,0; xpos 156; winsize 40,20; border; }
