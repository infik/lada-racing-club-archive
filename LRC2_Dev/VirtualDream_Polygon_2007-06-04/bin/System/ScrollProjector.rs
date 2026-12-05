#include "ScrollProjector.h"

window 
{
	class	"vdwndstd";
	title 	"Projector Parameters";
	pos 	0,0,200,248;
	border;
}

window
{
	class	"button";
	title	"Projector Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window 
{ class	"button"; text "diffuse"; obs 0,1; xpos 0; winsize 196,40; border; 
		id SCROLL_ID_PROJECTOR_DIFFUSE; }

window { class	"text"; title "Radius";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL_ID_PROJECTOR_RADIUS;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

/*
window { class	"text"; title "Intensity";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL_ID_PROJECTOR_INTENSITY;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }
*/

window { class	"text"; title "IntensityMin";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL_ID_PROJECTOR_INTENSITYMIN;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "IntensityMax";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL_ID_PROJECTOR_INTENSITYMAX;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }