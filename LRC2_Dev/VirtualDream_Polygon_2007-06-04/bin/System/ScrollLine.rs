#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Line Parameters";
	pos 	0,0,200, 358;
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
	id SCROLL_ID_LINE_TRACKS;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 190,20; border; }

window { class	"text"; title "File name";
	id SCROLL_ID_LINE_TEXTURE;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }

window { class	"button"; title "Set";
	id SCROLL_ID_LINE_SETTEXTURE;
	offsetbysize 0,0; offset 0,0; xpos 156; winsize 40,20; border; }

window { class	"text"; title "Segment len";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_LINE_SEGMENTSIZE;
	offsetbysize 0,0; offset 0,0; xpos 80; winsize 114,20; border; }

window { class	"text"; title "Decl len";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_LINE_DECLEN;
	offsetbysize 0,0; offset 0,0; xpos 80; winsize 114,20; border; }

window { class	"text"; title "Start Width";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_LINE_STARTWIDTH;
	offsetbysize 0,0; offset 0,0; xpos 80; winsize 114,20; border; }


window { class	"text"; title "Dec Width";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_LINE_DECWIDTH;
	offsetbysize 0,0; offset 0,0; xpos 80; winsize 114,20; border; }


window { class	"text"; title "Min Width";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class "edit"; title "1";
	id SCROLL_ID_LINE_MINWIDTH;
	offsetbysize 0,0; offset 0,0; xpos 80; winsize 114,20; border; }


window { class	"button"; title "Set Particle";
	id SCROLL_ID_LINE_SETPARTICLE;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 190,20; border; }

window { class	"button"; title "play";
	id SCROLL_ID_LINE_TRACKS;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 190,20; border; }