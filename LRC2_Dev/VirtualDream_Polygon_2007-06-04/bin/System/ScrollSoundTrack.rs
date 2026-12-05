#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Sound Track Editor";
	pos 	0,0,200, 140;
	border;
}
window
{
	class	"button";
	title	"Sound Track Editor";
	pos 	2,2,192,20;
	border;
	flip;
}

//
// Edit Mode
//
window { class "checkbox"; title "Edit Mode";
	id SCROLL_ID_SOUND_TRACKEDITMODE;
	offsetbysize 0,1; offset 2,2; xpos 4; winsize 190,20;
}

window { class "droplist";
	obs 0,1; offset 0,2; border; makewindow; 
	id SCROLL_ID_SOUND_TRACKMODE;
	item "Push";
	item "Picking Edit";
	item "3d Edit";
}


//
// Edit Mode
//
window { class	"text"; title "Sound Track Type";	
	offsetbysize 0,1; offset 0,4;
	winsize 192,20; }

window { class "droplist";
	id SCROLL_ID_SOUND_TRACKTYPE;
	obs 0,1; offset 0,2; border; makewindow; 
	item "Type 1";
	item "Type 2";
}

window { class	"button"; title "Delete Select Track";
	id SCROLL_ID_SOUND_TRACKDELETESEL;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 192,20; border; }



/*
//
// delta pos
//
window { class "text"; title "Delta Position"; offsetbysize 0,1;offset 0,2; xpos 2;winsize 192,20; }
window{ class "edit"; title "0";
	offsetbysize 1,0; xpos 134; winsize 60,20; }
*/