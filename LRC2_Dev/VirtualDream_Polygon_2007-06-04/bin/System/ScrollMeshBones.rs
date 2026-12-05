#include "ScrollDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Bones";
	pos 	0,0,200,72;
	border;
}
window
{
	class	"button";
	title	"Bones";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}


window { class	"text";	obs 0,1; offset 2,2; xpos 2; winsize 192,20; border; invborder;backcolor 4292861919; id SCROLL_ID_MESHBONEOBJNAME;}
window { class	"button"; title "Unlink"; obs 0,1; offset 0,2; winsize 192,20; border; id SCROLL_ID_MESHBONESUNLINK; }