#include "scrollrain.h"

window 
{
	class	"vdwndstd";
	title 	"Rain Parameters";
	pos 	0,0,200,118;
	border;
}
window
{
	class	"button";
	title	"Rain Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class	"button"; title "Color";
	id SCROLLRAIN_ID_LINECOLOR;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }

window { class	"text"; title "Alpha";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLLRAIN_ID_LINEALPHA;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "Line num";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLLRAIN_ID_LINENUM;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "Speed";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "0.000";
	id SCROLLRAIN_ID_LINESPEEDMIN;
	offsetbysize 0,0; offset 0,0; xpos 84; winsize 56, 20; border; }
window { class "edit"; title "0.000";
	id SCROLLRAIN_ID_LINESPEEDMAX;
	offsetbysize 0,0; offset 0,0; xpos 138; winsize 55, 20; border; }



window { class	"text"; title "Len";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "0.000";
	id SCROLLRAIN_ID_LINELENMIN;
	offsetbysize 0,0; offset 0,0; xpos 84; winsize 56, 20; border; }
window { class "edit"; title "0.000";
	id SCROLLRAIN_ID_LINELENMAX;
	offsetbysize 0,0; offset 0,0; xpos 138; winsize 55, 20; border; }