#include "ScrollLighting.h"

window 
{
	class	"vdwndstd";
	title 	"Lighting Parameters";
	pos 	0,0,200,72;
	border;
}
window
{
	class	"button";
	title	"Lighting Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class	"text"; title "Resp";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL_ID_REST;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }


window { class	"text"; title "Life Time";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL_ID_LIFETIME;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }
