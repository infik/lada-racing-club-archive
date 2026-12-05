#include "ScrollPoly.h"

window 
{
	class	"vdwndstd";
	title 	"Poly Parameters";
	pos 	0,0,200,118;
	border;
}
window
{
	class	"button";
	title	"Poly Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class	"button"; title "Tracks";
	id SCROLL_POLY_TRACK;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }

window { class	"button"; title "Play";
	id SCROLL_POLY_PLAY;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }

window { class	"text"; title "Texture name";
	id SCROLL_POLY_TEXTURE;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class	"button"; title "Set";
	id SCROLL_POLY_TEXTURESET;
	offsetbysize 0,0; offset 0,0; xpos 156; winsize 40,20; border; }


window { class	"text"; title "Life Time";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL_POLY_LIFETIME;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }


window{ class "checkbox"; title "Loop";
	id SCROLL_POLY_LOOP;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }