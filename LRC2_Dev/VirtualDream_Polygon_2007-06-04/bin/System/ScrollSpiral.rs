#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Spiral Parameters";
	pos 	0,0,200,770;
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

window { class	"button"; title "Tracks";
	id SCROLL_ID_SPIRAL_TRACKS;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 190,20; border; }

window { class	"text"; title "Texture name";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }

window { class	"button"; title "Set";
	offsetbysize 0,0; offset 0,0; xpos 156; winsize 40,20; border; }

window { class	"text"; title "Spirales Num";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_SPIRAL_SPIRALNUM;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 80,20; border; }


window { class	"text"; title "Width";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_SPIRAL_WIDTH;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 80,20; border; }



window{ class "checkbox"; title "Auto Update";
	id SCROLL_ID_SPIRAL_AUTOUPDATE;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "checkbox"; title "Wireframe";
	id SCROLL_ID_SPIRAL_WIREFRAME;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

