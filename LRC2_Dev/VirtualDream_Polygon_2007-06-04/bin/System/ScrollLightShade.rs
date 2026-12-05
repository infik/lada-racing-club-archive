//#include "ScrollDefines_X2.h"
#include "ScrollLightShade.h"

window 
{
	class	"vdwndstd";
	title 	"Shade Parameters";
	pos 	0,0,200,400;
	border;
}
window
{
	class	"button";
	title	"Shade Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}


window { class	"button"; title "Tracks";
	id SCROLL_ID_LIGHTSHADE_TRACKS;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 190,20; border; }

window { class	"text"; title "Life Time";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_LIGHTSHADE_LIFETIME;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 80,20; border; }


window{ class "checkbox"; title "Loop";
	id SCROLL_ID_LIGHTSHADE_LOOP;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window { class	"button"; title "Play";
	id SCROLL_ID_LIGHTSHADE_PLAY;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 190,20; border; }
