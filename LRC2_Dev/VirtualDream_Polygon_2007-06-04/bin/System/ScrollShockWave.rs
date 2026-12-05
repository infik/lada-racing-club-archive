#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Shock Wave Parameters";
	pos 	0,0,200,490;
	border;
}
window
{
	class	"button";
	title	"Shock Wave Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class	"button"; title "Tracks";
	id SCROLL_ID_SHOCKWAVE_TRACKS;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }


window { class	"text"; title "Texture name";
	id SCROLL_ID_SHOCKWAVE_TEXTURE;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }

window { class	"button"; title "Set";
	id SCROLL_ID_SHOCKWAVE_SETTEXTURE;
	offsetbysize 0,0; offset 0,0; xpos 156; winsize 40,20; border; }


window { class	"text"; title "Wave Num";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_SHOCKWAVE_WAVENUM;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "Waves Age";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_SHOCKWAVE_WAVEAGE;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "Time Resp";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_SHOCKWAVE_TIMERESP;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }


window { class	"text"; title "Time Resp Random";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_SHOCKWAVE_TIMERESPRANDOM;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }



window { class	"text"; title "Teselation";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_SHOCKWAVE_TESL;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }


window { class	"text"; title "UV Teselation";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_SHOCKWAVE_UVTESL;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }


window { class	"text"; title "UV Ver Teselation";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_SHOCKWAVE_UVVERTESL;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }


window { class	"text"; title "Angle X";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_SHOCKWAVE_ANGLEX;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }


window { class	"text"; title "Angle Z";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_SHOCKWAVE_ANGLEZ;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window{ class "checkbox"; title "Loop";
	id SCROLL_ID_SHOCKWAVE_LOOP;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "checkbox"; title "Cilinder Normal";
	id SCROLL_ID_SHOCKWAVE_CILINDERNORMAL;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "checkbox"; title "Dont die";
	id SCROLL_ID_SHOCKWAVE_DONTDIE;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "checkbox"; title "Wireframe";
	id SCROLL_ID_SHOCKWAVE_WIREFRAME;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "checkbox"; title "Normal Alpha";
	id SCROLL_ID_SHOCKWAVE_NORMALALPHA;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }


window{ class "checkbox"; title "Look To Camera";
	id SCROLL_ID_SHOCKWAVE_LOOKTOCAMERA;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "checkbox"; title "Distortion";
	id SCROLL_ID_SHOCKWAVE_DISTORTION;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "checkbox"; title "AlphaBlend";
	id SCROLL_ID_SHOCKWAVE_ALPHABLEND;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "checkbox"; title "Base Render";
	id SCROLL_ID_SHOCKWAVE_BASERENDER;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "checkbox"; title "Distort Me";
	id SCROLL_ID_SHOCKWAVE_DISTORTME;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window { class	"button"; title "Renitialize";
	id SCROLL_ID_SHOCKWAVE_RENITIALIZE;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }

