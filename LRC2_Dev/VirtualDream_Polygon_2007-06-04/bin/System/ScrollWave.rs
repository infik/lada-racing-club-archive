#include "ScrollDefines.h"
#include "UserDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Properties";
	pos 	0,0,200,474;
	border;
}

window
{
	class	"button";
	title	"Logic Wave Properties";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window { class "text";	   title "File:";                                                     obs 0,1; offset 0,2; xpos 2; winsize 80,20; }
window { class "checkbox"; title "Auto (by Name)";  id SCROLL_ID_WAVE_AUTO_FILE;              offset 50,2; winsize 120,20; }
window { class "edit";                              id SCROLL_ID_WAVE_FILE_NAME;              obs 0,1; offset 0,2; xpos 2; winsize 192,20;  border; }