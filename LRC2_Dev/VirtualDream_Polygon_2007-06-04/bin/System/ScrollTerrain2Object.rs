#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Objects";
	pos 	0,0,200, 470;
	border;
}

window
{
	class	"button";
	title	"Objects";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class "list";
	id SCROLL_ID_TERR2_OBJECTTYPELIST;
	obs 0,1; offset 0,2; xpos 2; winsize 192, 120; border; invborder; backcolor 4292861919;}

window { class "list";
	id SCROLL_ID_TERR2_OBJECTSLIST;
	obs 0,1; offset 0,2; xpos 2; winsize 192, 250; border; invborder; backcolor 4292861919;}

window { class	"button"; title "Add";
	id SCROLL_ID_TERR2_OBJECTSADD;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 194,20; border; }

window { class	"button"; title "Delete";
	id SCROLL_ID_TERR2_OBJECTSDELETE;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 194,20; border; }
window { class	"button"; title "Properties";
	id SCROLL_ID_TERR2_OBJECTSPROPERTIES;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 194,20; border; }