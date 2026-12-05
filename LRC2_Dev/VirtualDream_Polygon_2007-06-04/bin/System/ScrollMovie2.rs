//#include "ScrollDefines_X2.h"
#include "ScrollMovie2.h"

window 
{
	class	"vdwndstd";
	title 	"Movie2 Parameters";
	pos 	0,0,200, 156;
	border;
}

window
{
	class	"button";
	title	"Movie2 Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class	"button"; title "Open Editor";
	id SCROLL_ID_MOVIE2_OPENEDITOR;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }

window { class	"button"; title "Play";
	id SCROLL_ID_MOVIE2_PLAY;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }

window{ class "checkbox"; title "Loop";
	id SCROLL_ID_MOVIE2_LOOP;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "checkbox"; title "Bones";
	id SCROLL_ID_MOVIE2_LINKTOBONES;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window { class "edit"; title "1";
	id SCROLL_ID_MOVIE2_BONESNAME;
	offsetbysize 0,0; offset 0,0; xpos 80; winsize 114,20; border; }


window{ class "checkbox"; title "Fade";
	id SCROLL_ID_MOVIE2_FADE;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }
window { class "edit"; title "1";
	id SCROLL_ID_MOVIE2_FADETIME;
	offsetbysize 0,0; offset 0,0; xpos 80; winsize 114,20; border; }