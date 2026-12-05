#include "Scrolltree2.h"

window 
{
	class	"vdwndstd";
	title 	"Template";
	pos 	0,0,200,200;
	border;
}
window
{
	class	"button";
	title	"Template";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class "list"; obs 0,1; offset 0,2; winsize 192,100; border; invborder; backcolor 4292861919; 
	id SCROLLTREE_ID_TEMPLATE_LIST;
}

window { class	"button"; title "Load";
	id SCROLLTREE_ID_TEMPLATE_LOAD;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }