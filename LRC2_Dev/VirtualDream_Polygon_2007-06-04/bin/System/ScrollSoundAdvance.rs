#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Sound Advance";
	pos 	0,0,200,70;
	border;
}
window
{
	class	"button";
	title	"Sound Advance";
	pos 	2,2,192,20;
	border;
	flip;
}

//
// box delta pos
//
window { class "text"; title "Delta Position"; offsetbysize 0,1;offset 0,2; xpos 2;winsize 192,20; }
window{ class "edit"; title "0";
	id SCROLL_ID_SOUND_DELTAPOS;
	offsetbysize 1,0; xpos 134; winsize 60,20; border; }