#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Line Parameters";
	pos 	0,0,200,400;
	border;
}
window
{
	class	"button";
	title	"Line Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}


window { class	"button"; title "Tracks";
	id SCROLL_ID_LINE2_TRACKS;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }


window { class	"text"; title "Texture name";
	id SCROLL_ID_LINE2_DISTTEXTURE;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }

window { class	"button"; title "Set";
	id SCROLL_ID_LINE2_DISTSETTEXTURE;
	offsetbysize 0,0; offset 0,0; xpos 156; winsize 40,20; border; }



window { class	"text"; title "Texture name";
	id SCROLL_ID_LINE2_TEXTURE;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }

window { class	"button"; title "Set";
	id SCROLL_ID_LINE2_SETTEXTURE;
	offsetbysize 0,0; offset 0,0; xpos 156; winsize 40,20; border; }



window{ class "checkbox"; title "Base Render";
	id SCROLL_ID_LINE2_BASERENDER;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }


window{ class "checkbox"; title "Distortion";
	id SCROLL_ID_LINE2_DISTORTION;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "checkbox"; title "Distort Me";
	id SCROLL_ID_LINE2_DISTORME;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }


window{ class "checkbox"; title "Alpha Blend";
	id SCROLL_ID_LINE2_ALPHABLEND;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "checkbox"; title "Wireframe";
	id SCROLL_ID_LINE2_WIREFRAME;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "checkbox"; title "Auto Update";
	id SCROLL_ID_LINE2_AUTOUPDATE;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }


window { class	"text"; title "Segment per sec";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL_ID_LINE2_SEGMENTPERSEC;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "Len per sec";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL_ID_LINE2_LENPERSEC;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "Uv Tile per sec";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL_ID_LINE2_TILEPERLEN;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }


window{ class "checkbox"; title "Loop";
	id SCROLL_ID_LINE2_LOOP;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "checkbox"; title "Auto Direction";
	id SCROLL_ID_LINE2_AUTODIR;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "checkbox"; title "Rotate Direction";
	id SCROLL_ID_LINE2_ROTATEDIR;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window { class	"text"; title "Rotate Per Sec";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL_ID_LINE2_ROTATEPERSEC;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"button"; title "Play";
	id SCROLL_ID_LINE2_PLAY;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }