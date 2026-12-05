#include "ScrollDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Link";
	pos 	0,0,200,118;
	border;
}
window
{
	class	"button";
	title	"Link";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window { class	"text";	obs 0,1; offset 0,4; id SCROLL_ID_PARENT; winsize 192,20; border; invborder; backcolor 4292861919;}
window { class	"button"; title "Link"; obs 0,1; offset 0,2;  winsize 95,20; border; id SCROLL_ID_SETLINK; flip; }
window { class	"button"; title "Unlink"; obs 1,0; offset 2,0;  winsize 96,20; border; id SCROLL_ID_UNLINK; }
window { class	"text";	title "Bone Name (Bones link only)"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; }
window { class	"droplist"; obs 0,1; offset 0,2; id SCROLL_ID_LINK_BONENAME; winsize 192,20; border; invborder; backcolor 4292861919;}

