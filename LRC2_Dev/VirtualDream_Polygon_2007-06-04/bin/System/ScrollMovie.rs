#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Movie Parameters";
	pos 	0,0,200, 94;
	border;
}

window
{
	class	"button";
	title	"Movie Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class	"text"; title "File name";
	id SCROLL_ID_MOVIE_MOVIEFILE;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; }

window { class	"button"; title "Set";
	id SCROLL_ID_MOVIE_MOVIEFILESET;
	offsetbysize 0,0; offset 0,0; xpos 156; winsize 38,20; border; }

window { class	"button"; title "Play";
	id SCROLL_ID_MOVIE_PLAY;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 192,20; border; }

window { class	"button"; title "Stop";
	id SCROLL_ID_MOVIE_STOP;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 192,20; border; }
