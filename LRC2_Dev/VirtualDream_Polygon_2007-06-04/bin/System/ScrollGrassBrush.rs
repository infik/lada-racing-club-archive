#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Brush Parameters";
	pos 	0,0,200, 228;
	border;
}

window
{
	class	"button";
	title	"Brush Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class "text"; title "Edit Mode";
	offsetbysize 0,1; offset 2,2; xpos 4; winsize 190,20; }

window { class "droplist";
	id SCROLL_ID_GRASS_EDITMODE;	
	obs 0,1; offset 0,2; border; makewindow; 
	item "None";
	item "Brush";
	item "Delete";
}


window { class	"button"; title "Select Obj";
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 192, 20; border;
	id SCROLL_ID_GRASS_SELECTOBJECT;
}


window { class	"text"; title "(null)";
	offsetbysize 0,1; offset 2,2; xpos 2; winsize 192, 20;
	id SCROLL_ID_GRASS_SELECTEDNAME;
}

window { class	"button"; title "Create Grid";
	id SCROLL_ID_GRASS_GRIDCREATE;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 192, 20; border;
}

window { class	"text"; title "Grid Step";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 100,20; }
window{ class "edit"; title "0.1";
	id SCROLL_ID_GRASS_GRIDSTEP;
	offsetbysize 1,0; xpos 100; winsize 94,20;  border; }



window { class	"text"; title "Radius";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 100,20; }
window{ class "edit"; title "0";
	id SCROLL_ID_GRASS_BRUSHRADIUS;
	offsetbysize 1,0; xpos 100; winsize 94,20;  border; }

window { class	"text"; title "Min num";
	offsetbysize 0,1; offset 0,2;  xpos 4; winsize 100,20; }
window{ class "edit"; title "0";
	id SCROLL_ID_GRASS_BRUSHMINNUM;
	offsetbysize 1,0; xpos 100; winsize 94,20;  border; }

window { class	"text"; title "Max num";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 100,20; }
window{ class "edit"; title "0";
	id SCROLL_ID_GRASS_BRUSHMAXNUM;
	offsetbysize 1,0; xpos 100; winsize 94,20;  border; }

