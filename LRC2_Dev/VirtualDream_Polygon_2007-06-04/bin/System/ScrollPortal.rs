#include "ScrollDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Portal Parameters";
	pos 	0,0,200,125;
	border;
}
window
{
	class	"button";
	title	"Portal Parameters";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window { class	"text"; title "Sector"; obs	0,1; offset 0,2; winsize 80,20;}

window { class	"text";	title "R"; obs 0,1; offset 2,2; xpos 2; winsize 12,20; }

window { class	"edit";	offset 12,0; winsize 80,20; border; id	SCROLL_ID_PORTAL_SECTOR0; }

window { class	"text";	title "B"; obs 1,0; offset 6,0; winsize 12,20; }

window { class	"edit";	offset 12,0; winsize 80,20; id	SCROLL_ID_PORTAL_SECTOR1; border; }


window { class	"text"; title "Size X"; obs 0,1; offset 0,8; xpos 2; winsize 40,20; }
window { class	"edit";	obs 1,0; offset 4,0; winsize 120,20; border; id	SCROLL_ID_PORTAL_XSIZE; }
window { class	"text"; title "Size Y"; obs 0,1; offset 0,4; xpos 2; winsize 40,20; }
window { class	"edit";	obs 1,0; offset 4,0; winsize 120,20; border; id	SCROLL_ID_PORTAL_YSIZE; }


