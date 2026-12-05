#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Light Parameters";
	pos 	0,0,200, 260;
	border;
}

window
{
	class	"button";
	title	"Light Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class "droplist";
	id SCROLL_ID_SUN_LIGHTFASE;
	 obs	0,1; offset 0,2; border; makewindow; 
	item "Morning";
	item "Midday";
	item "Day";
	item "Evening";
	item "Dawn";
	item "Afternoon";
	item "Night";
	item "Dusk";
 }

window { class	"text";	title "Diffuse Color"; obs 0,1; offset 2,2; xpos 2; winsize 80,20; }

window { class	"text";	obs 1,0; title "R"; offset 12,0; winsize 18,20;}
window { class	"edit_spin";	obs 1,0; offset 2,0; winsize 80,20; border; id	SCROLL_ID_SUN_DIFFUSE_R; }

window { class	"button";obs 0,1; xpos 2; winsize 80,40; border; id SCROLL_ID_SUN_DIFFUSE_BTN;}
window { class	"text";	title "G"; xpos 94; winsize 18,20; offset 0,2;}
window { class	"edit_spin";	obs 1,0; offset 2,0; winsize 80,20; border; id	SCROLL_ID_SUN_DIFFUSE_G; }

window { class	"text";	obs 0,1; title "B"; xpos 94; winsize 18,20; offset 0,2;}
window { class	"edit_spin";	obs 1,0; offset 2,0; winsize 80,20; border; id	SCROLL_ID_SUN_DIFFUSE_B; }



window { class	"text";	title "Ambient Color"; obs 0,1; offset 2,4; xpos 2; winsize 80,20; }

window { class	"text";	obs 1,0; title "R"; offset 12,0; winsize 18,20;}
window { class	"edit_spin";	obs 1,0; offset 2,0; winsize 80,20; border; id	SCROLL_ID_SUN_AMBIENT_R; }

window { class	"button";obs 0,1; xpos 2; winsize 80,40; border; id SCROLL_ID_SUN_AMBIENT_BTN;}
window { class	"text";	title "G"; xpos 94; winsize 18,20; offset 0,2;}
window { class	"edit_spin";	obs 1,0; offset 2,0; winsize 80,20; border; id	SCROLL_ID_SUN_AMBIENT_G; }

window { class	"text";	obs 0,1; title "B"; xpos 94; winsize 18,20; offset 0,2;}
window { class	"edit_spin";	obs 1,0; offset 2,0; winsize 80,20; border; id	SCROLL_ID_SUN_AMBIENT_B; }



window { class	"text";	title "Specular Color"; obs 0,1; offset 2,4; xpos 2; winsize 80,20; }

window { class	"text";	obs 1,0; title "R"; offset 12,0; winsize 18,20;}
window { class	"edit_spin";	obs 1,0; offset 2,0; winsize 80,20; border; id	SCROLL_ID_SUN_SPECULAR_R; }

window { class	"button";obs 0,1; xpos 2; winsize 80,40; border; id SCROLL_ID_SUN_SPECULAR_BTN;}
window { class	"text";	title "G"; xpos 94; winsize 18,20; offset 0,2;}
window { class	"edit_spin";	obs 1,0; offset 2,0; winsize 80,20; border; id	SCROLL_ID_SUN_SPECULAR_G; }

window { class	"text";	obs 0,1; title "B"; xpos 94; winsize 18,20; offset 0,2;}
window { class	"edit_spin";	obs 1,0; offset 2,0; winsize 80,20; border; id	SCROLL_ID_SUN_SPECULAR_B; }