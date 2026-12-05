#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Terrain Parameters";
	pos 	0,0,200, 200;
	border;
}

window
{
	class	"button";
	title	"Terrain Offset";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class	"button"; title "Edit Offset";
	id SCROLL_ID_TERR2_EDITOFFSET;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 194,20; border; }

window { class	"button"; title "Render Offset";
	id SCROLL_ID_TERR2_RENDEROFFSET;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 194,20; border; }

window { class	"text";	title "Power";
	obs 0,1; offset 2,2; xpos 2; winsize 90, 20; }
window{ class "edit"; title "0";
	id SCROLL_ID_TERR2_BRUSHPOWER;
	offsetbysize 0,0; xpos 92; winsize 100, 20; border; }

window { class	"text";	title "SetValue";
	obs 0,1; offset 2,2; xpos 2; winsize 90, 20; }
window{ class "edit"; title "0";
	id SCROLL_ID_TERR2_BRUSHSETVALUE;
	offsetbysize 0,0; xpos 92; winsize 100, 20; border; }

window { class	"text";	title "Brush type";
	obs 0,1; offset 2,2; xpos 2; winsize 190,20; }

window { class	"button"; title "1";
	id SCROLL_ID_TERR2_BRUSH1;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 30,20; border; }

window { class	"button"; title "2";
	id SCROLL_ID_TERR2_BRUSH2;
	offsetbysize 0,0; offset 0,0; xpos 34; winsize 30,20; border; }

window { class	"button"; title "3";
	id SCROLL_ID_TERR2_BRUSH3;
	offsetbysize 0,0; offset 0,0; xpos 66; winsize 30,20; border; }

window { class	"button"; title "4";
	id SCROLL_ID_TERR2_BRUSH4;
	offsetbysize 0,0; offset 0,0; xpos 98; winsize 30,20; border; }