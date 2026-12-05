#include "ScrollDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Bones Parameters";
	pos 	0,0,200,96;
	border;
}
window
{
	class	"button";
	title	"Bones Parameters";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}
window { class "text"; title "AC file:"; obs 0,1; offset 0,2; winsize 100,20;}
window { class "button"; title "Set"; obs 1,0; offset 12,0; winsize 80,20; border; id SCROLL_ID_BONES_SETACFILE; }
window { class "text"; obs 0,1; offset 0,2; xpos 2; winsize 192,20;  border; invborder; backcolor 4292861919; id SCROLL_ID_BONES_ACFILENAME; }
window { class "button"; title "Pick Mesh"; obs 0,1; offset 0,2; winsize 192,20; border; flip; id SCROLL_ID_BONES_PICKMESH; }


