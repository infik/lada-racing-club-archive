#include "ScrollDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Attributes";
	pos 	0,0,200,178;
	border;
}
window
{
	class	"button";
	title	"Attributes";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window { class	"list";	obs 0,1; offset 0,4; id SCROLL_ID_ATTRLIST;	winsize 192,80; border; invborder; backcolor 4292861919;}

window { class	"edit"; obs 0,1; offset 0,2; winsize 192,20; id SCROLL_ID_ATTRNAME; border; }
window { class	"edit"; obs 0,1; offset 0,2; id SCROLL_ID_ATTRVAL; border; }

window { class	"button"; title "Set"; obs 0,1; offset 0,2;  winsize 95,20; border; id SCROLL_ID_SETATTR; }
window { class	"button"; title "Del"; obs 1,0; offset 2,0;  winsize 96,20; border; id SCROLL_ID_DELATTR; }


