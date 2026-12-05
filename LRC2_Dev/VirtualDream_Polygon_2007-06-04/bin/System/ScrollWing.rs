#include "ScrollWing.h"

window 
{
	class	"vdwndstd";
	title 	"Wing Parameters";
	pos 	0,0,200,138;
	border;
}
window
{
	class	"button";
	title	"Wing Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class	"text"; title "Wing Len";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL_ID_WING_LEN;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }


window { class	"text"; title "Num Bones";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL_ID_WING_BONENUM;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }
