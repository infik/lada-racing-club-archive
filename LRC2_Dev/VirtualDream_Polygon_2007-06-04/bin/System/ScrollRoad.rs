#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Road Parameters";
	pos 	0,0,200, 340;
	border;
}

window
{
	class	"button";
	title	"Road Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class	"text"; title "File name";
	id SCROLL_ID_ROAD_TEXTURE;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }

window { class	"button"; title "Set";
	id SCROLL_ID_ROAD_SETTEXTURE;
	offsetbysize 0,0; offset 0,0; xpos 156; winsize 40,20; border; }

window { class	"button"; title "Add";
	id SCROLL_ID_ROAD_ADD;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 194,20; border; }
window { class "button"; title "3d Movie";
	id SCROLL_ID_ROAD_MOVE;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 194,20; border; }
window { class "button"; title "Set Width";
	id SCROLL_ID_ROAD_SETWIDTH;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 100,20; border; }
window { class "edit"; title "1";
	id SCROLL_ID_ROAD_WIDTH;
	offsetbysize 0,0; offset 0,0; xpos 104; winsize 90,20; border; }

window { class	"text"; title "uv tile";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_ROAD_UVTILE;
	offsetbysize 0,0; offset 0,0; xpos 80; winsize 114,20; border; }