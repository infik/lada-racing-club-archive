#include "ScrollDefines.h"
#include "DCSDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Units stacks";
	pos 	0,0,200,140;
	border;
}
window
{
	class	"button";
	title	"Units stacks";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window { class	"text"; title "Stack Dimension"; obs 0,1; offset 0,2;  xpos 2; winsize 192,20;}
window { class	"text"; title "X"; obs 0,1; offset 0,2; xpos 2; winsize 8,20;}
window { class	"edit";	obs 1,0; offset 2,0; border; winsize 84,20; id DCSGUIID_UNIT_STACK_SIZE_X; }
window { class	"text"; title "Z"; obs 1,0; offset 4,0; winsize 8,20;}
window { class	"edit";	obs 1,0; offset 2,0; border; winsize 84,20; id DCSGUIID_UNIT_STACK_SIZE_Z; }

window { class	"button"; title "Set"; obs 0,1; offset 0,2;  xpos 2; winsize 32,20; border; flip; id DCSGUIID_SET_UNIT_STACK0; }
window { class	"text";	title "Stack 0"; obs 1,0; offset 8,0; winsize 48,20; }
window { class	"button"; title "d"; obs 1,0; offset 2,0; border; winsize 16,20; id DCSGUIID_UNIT_STACK0_FLIP_DIR;}
window { class	"edit";	obs 1,0; offset 2,0; border; winsize 84,20; id DCSGUIID_UNIT_STACK0_NODE; }

window { class	"button"; title "Set"; obs 0,1; offset 0,2;  xpos 2; winsize 32,20; border; flip; id DCSGUIID_SET_UNIT_STACK1; }
window { class	"text";	title "Stack 1"; obs 1,0; offset 8,0; winsize 48,20; }
window { class	"button"; title "d"; obs 1,0; offset 2,0; border; winsize 16,20; id DCSGUIID_UNIT_STACK1_FLIP_DIR;}
window { class	"edit";	obs 1,0; offset 2,0; border; winsize 84,20;id DCSGUIID_UNIT_STACK1_NODE; }
window { class	"checkbox"; title "Show stacks"; obs 0,1; offset 0,2; xpos 2; winsize 190,20; id DCSGUIID_UNIT_SHOW_UNIT_STACKS; }