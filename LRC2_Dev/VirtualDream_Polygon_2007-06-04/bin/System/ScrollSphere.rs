#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Spheres Parameters";
	pos 	0,0,200,770;
	border;
}
window
{
	class	"button";
	title	"Spheres Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class	"button"; title "Tracks";
	id SCROLL_ID_SPHERE_TRACKS;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 190,20; border; }


window { class	"text"; title "Texture name";
	id SCROLL_ID_SPHERE_TEXTURE;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }

window { class	"button"; title "Set";
	id SCROLL_ID_SPHERE_SETTEXTURE;
	offsetbysize 0,0; offset 0,0; xpos 156; winsize 40,20; border; }


window { class	"text"; title "Shperes Num";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_SPHERE_NUM;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 80,20; border; }

window { class	"text"; title "Age";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_SPHERE_AGE;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 80,20; border; }

window { class	"text"; title "Time Resp";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_SPHERE_TIMERESP;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 80,20; border; }


window { class	"text"; title "Time Resp Random";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_SPHERE_TIMERESPRANDOM;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 80,20; border; }


window { class	"text"; title "Teselation";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_SPHERE_TESL;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 80,20; border; }


window{ class "checkbox"; title "Loop";
	id SCROLL_ID_SPHERE_LOOP;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "checkbox"; title "Dont die";
	id SCROLL_ID_SPHERE_DONTDIE;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "checkbox"; title "Alpha to camera";
	id SCROLL_ID_SPHERE_ALPHATOCAMERA;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "checkbox"; title "Look to camera";
	id SCROLL_ID_SPHERE_LOOKTOCAMERA;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "checkbox"; title "Refraction";
	id SCROLL_ID_SPHERE_REFRACTION;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window { class	"button"; title "Renitialize";
	id SCROLL_ID_SPHERE_RENITIALIZE;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 190,20; border; }
