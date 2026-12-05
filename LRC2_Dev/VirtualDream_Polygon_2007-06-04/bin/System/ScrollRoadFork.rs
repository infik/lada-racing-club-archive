#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Road Fork Parameters";
	pos 	0,0,200, 340;
	border;
}

window
{
	class	"button";
	title	"Road Fork Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class	"text"; title "File name";
	id SCROLL_ID_ROADFORK_TEXTURE;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }

window { class	"button"; title "Set";
	id SCROLL_ID_ROADFORK_SETTEXTURE;
	offsetbysize 0,0; offset 0,0; xpos 156; winsize 40,20; border; }

window { class	"text"; title "Road 1";
	id SCROLL_ID_ROADFORK_R1;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class	"button"; title "Set";
	id SCROLL_ID_ROADFORK_R1_SET;
	offsetbysize 0,0; offset 0,0; xpos 156; winsize 40,20; border; }

window { class	"text"; title "Road 2";
	id SCROLL_ID_ROADFORK_R2;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class	"button"; title "Set";
	id SCROLL_ID_ROADFORK_R2_SET;
	offsetbysize 0,0; offset 0,0; xpos 156; winsize 40,20; border; }

window { class	"text"; title "Road 3";
	id SCROLL_ID_ROADFORK_R3;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class	"button"; title "Set";
	id SCROLL_ID_ROADFORK_R3_SET;
	offsetbysize 0,0; offset 0,0; xpos 156; winsize 40,20; border; }

window { class	"text"; title "Road 4";
	id SCROLL_ID_ROADFORK_R4;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }
window { class	"button"; title "Set";
	id SCROLL_ID_ROADFORK_R4_SET;
	offsetbysize 0,0; offset 0,0; xpos 156; winsize 40,20; border; }

window { class	"button"; title "Update";
	id SCROLL_ID_ROADFORK_UPDATE;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 194,20; border; }