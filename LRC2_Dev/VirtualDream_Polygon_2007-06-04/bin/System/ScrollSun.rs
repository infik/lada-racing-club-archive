#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Sun Parameters";
	pos 	0,0,200, 358;
	border;
}

window
{
	class	"button";
	title	"Sun Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class	"text"; title "Sun texture";	
	offsetbysize 0,1; offset 0,3; winsize 100,20; }
window { class	"button"; title " open";
	id SCROLL_ID_SUN_SETSUNTEXTURE;
	offsetbysize 1,0; offset 0,2; xpos 113; winsize 39,20; border; }
window { class	"button"; title " none";
	id SCROLL_ID_SUN_NONESUNTEXTURE;
	offsetbysize 1,0; xpos 155; winsize 39,20; border; }

window{ class "edit"; title "none";
	id SCROLL_ID_SUN_SUNTEXTURE;
	offsetbysize 0,1; xpos 2; offset 0,2; winsize 191,20;   border;}
}

window { class	"text"; title "Sun Model";	
	offsetbysize 0,1; offset 0,3; winsize 100,20; }
window { class	"button"; title " open";
	id SCROLL_ID_SUN_SETSUNMODEL;
	offsetbysize 1,0; offset 0,2; xpos 113; winsize 39,20; border; }
window { class	"button"; title " none";
	id SCROLL_ID_SUN_SUNNONEMODEL;
	offsetbysize 1,0; xpos 155; winsize 39,20; border; }
window{ class "edit"; title "none";
	id SCROLL_ID_SUN_SUNMODEL;
	offsetbysize 0,1; xpos 2; offset 0,2; winsize 191,20;   border;}
}


window { class	"text"; title "Halo texture";	
	offsetbysize 0,1; offset 0,3; winsize 100,20; }
window { class	"button"; title " open";
	id SCROLL_ID_SUN_SETHALOTEXTURE;
	offsetbysize 1,0; offset 0,2; xpos 113; winsize 39,20; border; }
window { class	"button"; title " none";
	id SCROLL_ID_SUN_NONEHALOTEXTURE;
	offsetbysize 1,0; xpos 155; winsize 39,20; border; }
window{ class "edit"; title "none texture";
	id SCROLL_ID_SUN_HALOTEXTURE;
	offsetbysize 0,1; xpos 2; offset 0,2; winsize 191,20;   border;}
}


window { class "text"; title "Fade time";
	offsetbysize 0,1; offset 0,5; xpos 2; winsize 191,20; }
window{ class "edit_spin"; title "0";
	id SCROLL_ID_SUN_FADETIME;
	offsetbysize 1,0; xpos 134; winsize 59,20;  border; }


window { class "text"; title "Size sun";
	offsetbysize 0,1; offset 0,5; xpos 2; winsize 191,20; }
window{ class "edit_spin"; title "2";
	id SCROLL_ID_SUN_SIZE;
	offsetbysize 1,0; xpos 134; winsize 59,20;  border; }


window { class "text"; title "Size up";
	offsetbysize 0,1; offset 0,5; xpos 2; winsize 191,20; }
window{ class "edit_spin"; title "2";
	id SCROLL_ID_SUN_SIZEK;
	offsetbysize 1,0; xpos 134; winsize 59,20;  border; }


window { class "text"; title "Halo alpha";
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 191,20; }
window{ class "edit_spin"; title "0";
	id SCROLL_ID_SUN_HALOALPHA;
	offsetbysize 1,0; xpos 134; winsize 59,20;  border; }

//
// sky coordinats
//
window {  class "checkbox"; title "Using sky coordinat";
	id SCROLL_ID_SUN_USINGSKYCOORD;
	offsetbysize 0,1; offset 1,8; xpos 4; winsize 190,20;
}

window { class "text"; title "Radius";
	offsetbysize 0,1; offset 0,3; xpos 2; winsize 191,20; }
window{ class "edit_spin"; title "0";
	id SCROLL_ID_SUN_RADIUS;
	offsetbysize 1,0; xpos 100; winsize 93, 20;  border; }

window { class "text"; title "Sun pos";
	offsetbysize 0,1; xpos 2; winsize 191,20;  }
window{ class "edit_spin"; title "0";
	id SCROLL_ID_SUN_SUNPOS;
	offsetbysize 1,0; xpos 100; winsize 93, 20; offset 0,2;  border; }

window { class "text"; title "Time of day";
	offsetbysize 0,1; xpos 2; winsize 191,20;  }
window{ class "edit_spin"; title "0";
	id SCROLL_ID_SUN_TIMEOFDAY;
	offsetbysize 1,0; xpos 100; winsize 93, 20; offset 0,2;  border; }



