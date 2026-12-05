#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Spiral Parameters";
	pos 	0,0,200,138;
	border;
}
window
{
	class	"button";
	title	"Spiral Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class	"button"; title "Trget Obj Set";
	id SCROLL_ID_LINE2_TARGETOBJSEL;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }


window { class	"text"; title "Num Trajectory";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL_ID_LINE2_NUMTRAJECTORY;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }



window { class	"text"; title "Random Radius";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL_ID_LINE2_RANDOMRADIUS;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }


window { class	"text"; title "Coil";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL_ID_LINE2_COIL;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "Time Resp";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL_ID_LINE2_TIMERESP;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }