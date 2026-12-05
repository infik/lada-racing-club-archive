#include "ScrollDefines.h"
#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Technique";
	pos 	0,0,200,270;
	border;
}
window
{
	class	"button";
	title	"Technique";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window { class "list"; obs 0,1; offset 0,2; winsize 192,196; border; invborder; backcolor 4292861919; id SCROLL_ID_TECHLIST; }

window { class "button"; title "Edit technique"; pos 2,222,192,20; border;
	id SCROLL_ID_TECHEDIT; }

window { class "checkbox"; title "Copy light dir in TFactor"; obs 0,1; offset 0,2; winsize 192,20; id SCROLL_ID_LIGHTDIR_TO_TFACTOR; }
