#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"BeamSun Parameters";
	pos 	0,0,200, 270;
	border;
}

window
{
	class	"button";
	title	"BeamSun Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}



window { class	"button"; title "Tracks";
	id SCROLL_ID_BEAMSUN_TRACKS;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }

window { class	"text"; title "Texture name";
	id SCROLL_ID_BEAMSUN_TEXTURE;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class	"button"; title "Set";
	id SCROLL_ID_BEAMSUN_SETTEXTURE;
	offsetbysize 0,0; offset 0,0; xpos 156; winsize 40,20; border; }


window{ class "checkbox"; title "Loop";
	id SCROLL_ID_BEAMSUN_LOOP;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window { class	"text"; title "System Age";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_BEAMSUN_SYSTEMAGE;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }



window { class	"text"; title "Beams Num";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_BEAMSUN_BEAMNUM;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }


window { class	"text"; title "Beam Age";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_BEAMSUN_AGE;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }


window { class	"text"; title "Time Resp";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_BEAMSUN_TIMERESP;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }


window { class	"text"; title "Time Resp Random";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_BEAMSUN_TIMERESPRANDOM;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "Radius0 Random";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_BEAMSUN_RANDOMRADIUS0;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "Radius1 Random";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_BEAMSUN_RANDOMRADIUS1;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"button"; title "Renitialize";
	id SCROLL_ID_BEAMSUN_RENITIALIZE;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }