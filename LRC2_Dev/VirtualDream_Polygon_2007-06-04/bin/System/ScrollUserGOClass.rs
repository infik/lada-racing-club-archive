#include "ScrollDefines.h"
#include "UserDefines.h"

window 
{
	class	"vdwndstd";
	title 	"User Class";
	pos 	0,0,200,72;
	border;
}
window
{
	class	"button";
	title	"User Class";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window { class	"edit"; obs 0,1; offset 0,2; winsize 192,20; id SCROLL_ID_USER_GO_TEXT; border; }
window { class	"button"; title "Clear"; obs 0,1; offset 0,2;  winsize 95,20; border; id SCROLL_ID_USER_GO_CLEAR; }


