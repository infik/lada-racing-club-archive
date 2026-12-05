#include "ScrollWeaponTrace.h"

window 
{
	class	"vdwndstd";
	title 	"Weapon Trace Parameters";
	pos 	0,0,200,96;
	border;
}
window
{
	class	"button";
	title	"Weapon Trace Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class	"button"; title "Set Object";
	id SCROLL_ID_WEAPONTRACE_SETOBJECT;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }

window { class	"text"; title "Life Time";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL_ID_WEAPONTRACE_LIFETIME;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "Segment Num";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL_ID_WEAPONTRACE_SEGMENTS;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }
