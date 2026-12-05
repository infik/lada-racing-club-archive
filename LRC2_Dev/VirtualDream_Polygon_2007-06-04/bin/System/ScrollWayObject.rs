#include "ScrollWayObject.h"

window 
{
	class	"vdwndstd";
	title 	"Way Parameters";
	pos 	0,0,200,400;
	border;
}
window
{
	class	"button";
	title	"Way Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}


window { class	"button"; title "Tracks";
	id SCROLL_ID_WAYOBJECT_TRACKS;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }

window { class "list";
	id SCROLL_ID_WAYOBJECT_CLONEOBJLIST;
	obs 0,1; offset 0,2; winsize 196, 194; border; invborder; backcolor 4292861919; }

window { class	"button"; title "Add Obj";
	id SCROLL_ID_WAYOBJECT_SETCLONEOBJ;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }

window { class	"button"; title "Del Obj";
	id SCROLL_ID_WAYOBJECT_DELCLONEOBJ;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }

window{ class "checkbox"; title "Render Trajectory";
	id SCROLL_ID_WAYOBJECT_RENDERTRAJECTORY;
	obs 0,1; offset 0,2; xpos 2; winsize 194,20; }

window{ class "checkbox"; title "Loop";
	id SCROLL_ID_WAYOBJECT_LOOP;
	obs 0,1; offset 0,2; xpos 2; winsize 194,20; }

window { class	"button"; title "Pause";
	id SCROLL_ID_WAYOBJECT_PAUSE;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196, 20; border; }

window { class	"button"; title "Play";
	id SCROLL_ID_WAYOBJECT_PLAY;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196, 20; border; }

window { class	"button"; title "Update";
	id SCROLL_ID_WAYOBJECT_UPDATE;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196, 20; border; }


