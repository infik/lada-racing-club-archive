#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Grass Templates";
	pos 	0,0,200, 200;
	border;
}

window
{
	class	"button";
	title	"Grass Templates";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class "list";
	id SCROLL_ID_GRASS_TEMPLATELIST;
	obs 0,1; offset 0,2; xpos 2; winsize 192, 120; border; invborder; backcolor 4292861919;
}

window{ class "edit"; title "template name";
	id SCROLL_ID_GRASS_TEMPLATENAME;
	offsetbysize 0,1; xpos 2; winsize 191,20; offset 0,4; border; }

window { class	"button"; title "Load";
	id SCROLL_ID_GRASS_TEMPLATELOAD;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 94,20; border; }

window { class	"button"; title "Save";
	id SCROLL_ID_GRASS_TEMPLATESAVE;
	offsetbysize 0,0; offset 0,0; xpos 100; winsize 94,20; border; }