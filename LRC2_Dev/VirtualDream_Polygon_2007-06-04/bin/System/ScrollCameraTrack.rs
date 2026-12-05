#include "ScrollDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Camera Tracks";
	pos 	0,0,200,72;
	border;
}
window
{
	class	"button";
	title	"Camera Track";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window { class "button"; title "Play"; obs 0,1; offset 0,2; winsize 95,20; border; flip; id SCROLL_ID_CAMERATRACK_PLAY; }
window { class "button"; title "Rewind"; obs 1,0; offset 2,0; border; id SCROLL_ID_LODGROUP_CAMERATRACK_REWIND; }
window { class	"checkbox"; title "Loop"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; id SCROLL_ID_CAMERATRACK_LOOP;}