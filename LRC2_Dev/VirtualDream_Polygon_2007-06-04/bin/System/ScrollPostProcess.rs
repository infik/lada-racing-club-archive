#include "ScrollDefines.h"
#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"PostFx Parameters";
	pos 	0,0,200,300;
	border;
}
window
{
	class	"button";
	title	"PostFx Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window
{
	class	"checkbox"; title "Small Buffer";
	obs	0,1; offset 0,2; xpos 2; winsize 192,20;
}
