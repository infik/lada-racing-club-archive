#include "ScrollDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Light Parameters";
	pos 	0,0,200,415;
	border;
}
window
{
	class	"button";
	title	"Light Parameters";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window { class "droplist"; obs	0,1; offset 0,2; border;
	makewindow; item "Point"; item "Spot";item "Directional"; id SCROLL_ID_LIGHT_TYPE; }

window { class	"text";	title "Diffuse Color"; obs 0,1; offset 2,2; xpos 2; winsize 80,20; }

window { class	"text";	obs 1,0; title "R"; offset 12,0; winsize 18,20;}
window { class	"edit";	obs 1,0; offset 2,0; winsize 80,20; border; id	SCROLL_ID_LIGHT_DIFFUSE_R; }

window { class	"button";obs 0,1; xpos 2; winsize 80,40; border; id SCROLL_ID_LIGHT_DIFFUSE_BTN;}
window { class	"text";	title "G"; xpos 94; winsize 18,20; offset 0,2;}
window { class	"edit";	obs 1,0; offset 2,0; winsize 80,20; border; id	SCROLL_ID_LIGHT_DIFFUSE_G; }

window { class	"text";	obs 0,1; title "B"; xpos 94; winsize 18,20; offset 0,2;}
window { class	"edit";	obs 1,0; offset 2,0; winsize 80,20; border; id	SCROLL_ID_LIGHT_DIFFUSE_B; }



window { class	"text";	title "Ambient Color"; obs 0,1; offset 2,4; xpos 2; winsize 80,20; }

window { class	"text";	obs 1,0; title "R"; offset 12,0; winsize 18,20;}
window { class	"edit";	obs 1,0; offset 2,0; winsize 80,20; border; id	SCROLL_ID_LIGHT_AMBIENT_R; }

window { class	"button";obs 0,1; xpos 2; winsize 80,40; border; id SCROLL_ID_LIGHT_AMBIENT_BTN;}
window { class	"text";	title "G"; xpos 94; winsize 18,20; offset 0,2;}
window { class	"edit";	obs 1,0; offset 2,0; winsize 80,20; border; id	SCROLL_ID_LIGHT_AMBIENT_G; }

window { class	"text";	obs 0,1; title "B"; xpos 94; winsize 18,20; offset 0,2;}
window { class	"edit";	obs 1,0; offset 2,0; winsize 80,20; border; id	SCROLL_ID_LIGHT_AMBIENT_B; }


window { class	"text";	title "Specular Color"; obs 0,1; offset 2,4; xpos 2; winsize 80,20; }

window { class	"text";	obs 1,0; title "R"; offset 12,0; winsize 18,20;}
window { class	"edit";	obs 1,0; offset 2,0; winsize 80,20; border; id	SCROLL_ID_LIGHT_SPECULAR_R; }

window { class	"button";obs 0,1; xpos 2; winsize 80,40; border; id SCROLL_ID_LIGHT_SPECULAR_BTN;}
window { class	"text";	title "G"; xpos 94; winsize 18,20; offset 0,2;}
window { class	"edit";	obs 1,0; offset 2,0; winsize 80,20; border; id	SCROLL_ID_LIGHT_SPECULAR_G; }

window { class	"text";	obs 0,1; title "B"; xpos 94; winsize 18,20; offset 0,2;}
window { class	"edit";	obs 1,0; offset 2,0; winsize 80,20; border; id	SCROLL_ID_LIGHT_SPECULAR_B; }

window { class	"text";	obs 0,1; title "Range"; xpos 2; winsize 60,20; offset 0,8;}
window { class	"edit";	obs 1,0; offset 2,0; winsize 80,20; border; id	SCROLL_ID_LIGHT_RANGE; }

window { class	"text";	obs 0,1; title "Falloff"; xpos 2; winsize 60,20; offset 0,8;}
window { class	"edit";	obs 1,0; offset 2,0; winsize 80,20; border; id	SCROLL_ID_LIGHT_FALLOFF; }

window { class	"text";	obs 0,1; title "Inner Cone"; xpos 2; winsize 80,20; offset 0,8;}
window { class	"edit";	obs 1,0; offset 2,0; winsize 80,20; border; id	SCROLL_ID_LIGHT_INNERCONE; }

window { class	"text";	obs 0,1; title "Outer Cone"; xpos 2; winsize 80,20; offset 0,8;}
window { class	"edit";	obs 1,0; offset 2,0; winsize 80,20; border; id	SCROLL_ID_LIGHT_OUTERCONE; }

window { class	"text";	obs 0,1; title "Attenuation"; xpos 2; winsize 80,20; offset 0,8;}
window { class	"edit";	obs 0,1; offset 0,2; winsize 60,20; xpos 0; border; id	SCROLL_ID_LIGHT_ATTENUATION0; }
window { class	"edit";	obs 1,0; offset 4,0; border; id	SCROLL_ID_LIGHT_ATTENUATION1; }
window { class	"edit";	obs 1,0; offset 4,0; border; id	SCROLL_ID_LIGHT_ATTENUATION2; }
