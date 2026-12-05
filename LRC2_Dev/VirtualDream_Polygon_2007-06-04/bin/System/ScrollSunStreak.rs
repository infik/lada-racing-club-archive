#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Streaks Parameters";
	pos 	0,0,200, 300;
	border;
}

window
{
	class	"button";
	title	"Streaks Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}



window { class	"text"; title "Streak texture";	
	offsetbysize 0,1; offset 0,3; winsize 100,20; }
window { class	"button"; title " open";
	id SCROLL_ID_SUN_SETSTREAKTEXTURE;
	offsetbysize 1,0; offset 0,2; xpos 113; winsize 39,20; border; }
window { class	"button"; title " none";
	id SCROLL_ID_SUN_NONESTREAKTEXTURE;
	offsetbysize 1,0; xpos 155; winsize 39,20; border; }
window{ class "edit"; title "none texture";
	id SCROLL_ID_SUN_STREAKTEXTURE;
	offsetbysize 0,1; xpos 2; winsize 191,20; offset 0,4; border;}
}


window { class	"text"; title "Num Elements";
	offsetbysize 0,1; offset 0,8; winsize 100,20; }
window{ class "edit_spin"; title "0";
	id SCROLL_ID_SUN_STREAKNUM;
	offsetbysize 1,0; xpos 100; winsize 94,20;  border; }

window { class	"text"; title "Min Width";
	offsetbysize 0,1; xpos 2; offset 0,2; winsize 100,20; }
window{ class "edit"; title "0";
	id SCROLL_ID_SUN_MINWIDTH;
	offsetbysize 1,0; xpos 100; winsize 94,20;  border; }


window { class	"text"; title "Hide Time";
	offsetbysize 0,1; xpos 2; offset 0,2; winsize 100,20; }
window{ class "edit"; title "0";
	id SCROLL_ID_SUN_STREAKHIDETIME;
	offsetbysize 1,0; xpos 100; winsize 94,20;  border; }


window { class	"text"; title "Generate Parameters";
	offsetbysize 0,1; xpos 30; offset 0, 10; winsize 140,20; }


window { class	"text"; title "Alpha";	
	offsetbysize 0,1; xpos 2; offset 2, 4; winsize 100,20; }
window{ class "edit"; title "0.00";
	id SCROLL_ID_SUN_STREAKALPHAMIN;
	offsetbysize 1,0; xpos 60; winsize 65, 20; border;}
window{ class "edit"; title "0.00";
	id SCROLL_ID_SUN_STREAKALPHAMAX;
	offsetbysize 1,0; xpos 128; winsize 65, 20; border;}


window { class	"text"; title "Rotate";	
	offsetbysize 0,1; xpos 2; offset 2, 2; winsize 100,20; }
window{ class "edit"; title "0.00";
	id SCROLL_ID_SUN_STREAKROTATEMIN;
	offsetbysize 1,0; xpos 60; winsize 65, 20; border;}
window{ class "edit"; title "0.00";
	id SCROLL_ID_SUN_STREAKROTATEMAX;
	offsetbysize 1,0; xpos 128; winsize 65, 20; border;}


window { class	"text"; title "Width";	
	offsetbysize 0,1; xpos 2; offset 2, 2; winsize 100,20; }
window{ class "edit"; title "0.00";
	id SCROLL_ID_SUN_STREAKWMIN;
	offsetbysize 1,0; xpos 60; winsize 65, 20; border;}
window{ class "edit"; title "0.00";
	id SCROLL_ID_SUN_STREAKWMAX;
	offsetbysize 1,0; xpos 128; winsize 65, 20; border;}


window { class	"text"; title "Height";	
	offsetbysize 0,1; xpos 2; offset 2, 2; winsize 100,20; }
window{ class "edit"; title "0.00";
	id SCROLL_ID_SUN_STREAKHMIN;
	offsetbysize 1,0; xpos 60; winsize 65, 20; border;}
window{ class "edit"; title "0.00";
	id SCROLL_ID_SUN_STREAKHMAX;
	offsetbysize 1,0; xpos 128; winsize 65, 20; border;}


window { class	"button"; title "Generate";
	offsetbysize 0,1; offset 0,8; xpos 2; winsize 192, 20; border;
	id SCROLL_ID_SUN_STREAKGENERATE;
}