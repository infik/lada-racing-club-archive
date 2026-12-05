#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Partice Parameters";
	pos 	0,0,200, 358;
	border;
}

window
{
	class	"button";
	title	"Partice Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class	"button"; title "Tracks";
	id SCROLL_ID_PARICLESFLOW_TRACKS;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 190,20; border; }