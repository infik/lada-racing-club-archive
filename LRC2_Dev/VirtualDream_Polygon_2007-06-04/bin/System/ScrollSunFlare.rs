#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Lens Flare Parameters";
	pos 	0,0,200, 770;
	border;
}

window
{
	class	"button";
	title	"Lens Flare Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}



window { class	"text"; title "Flare texture";	
	offsetbysize 0,1; offset 0,3; winsize 100,20; }

window { class	"button"; title " open";
	id SCROLL_ID_SUN_SETFLARE;
	offsetbysize 1,0; offset 0,2; xpos 113; winsize 39,20; border; }

window { class	"button"; title " none";
	id SCROLL_ID_SUN_NONEFLARETEXTURE;
	offsetbysize 1,0; xpos 155; winsize 39,20; border; }

window{ class "edit"; title "none texture";
	id SCROLL_ID_SUN_FLARETEXTURE;
	offsetbysize 0,1; xpos 2; winsize 191,20; offset 0,4; border;}
}



window { class "text"; title "Fade time";
	offsetbysize 0,1; offset 0,5; xpos 2; winsize 191,20; }
window{ class "edit_spin"; title "0";
	id SCROLL_ID_SUN_FLAREFADETIME;
	offsetbysize 1,0; xpos 100; winsize 94,20;  border; }

window { class "text"; title "Min size";
	offsetbysize 0,1; offset 0,5; xpos 2; winsize 191,20; }
window{ class "edit_spin"; title "0";
	id SCROLL_ID_SUN_FLAREMINSIZE;
	offsetbysize 1,0; xpos 100; winsize 94,20;  border; }



//
// element list
//
window { class	"text"; title "Element List";	
	offsetbysize 0,1; xpos 2; offset 0,8; winsize 192,20; }

window { class "list";
	id SCROLL_ID_SUN_ELEMETLIST;
	obs 0,1; offset 0,2; xpos 2; winsize 192,200; border; invborder; backcolor 4292861919;
}

window { class	"button"; title "Add";
	id SCROLL_ID_SUN_ELEMENTADD;
	offsetbysize 0,1; offset 0,3; xpos 2; winsize 60, 20; border;
}
window { class	"button"; title "Del";
	id SCROLL_ID_SUN_ELEMENTDELETE;
	offsetbysize 1,0; xpos 65; winsize 60,20; border;
}
window { class	"button"; title "Del All";
	id SCROLL_ID_SUN_ELEMENTDELETEALL;
	offsetbysize 1,0; xpos 128; winsize 67, 20; border;
}


//
// element param
//
window { class "text"; title "Line pos";
	offsetbysize 0,1; offset 0,5; xpos 2; winsize 192,20; }
window{ class "edit"; title "0";
	id SCROLL_ID_SUN_ELEMENTLINEPOS;
	offsetbysize 1,0; xpos 100; winsize 94,20;  border; }

window { class "text"; title "Size";
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 192,20; }
window{ class "edit"; title "0";
	id SCROLL_ID_SUN_ELEMENTSIZE;
	offsetbysize 1,0; xpos 100; winsize 94,20;  border; }

window { class "text"; title "Alpha";
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 192,20; }
window{ class "edit"; title "0";
	id SCROLL_ID_SUN_ELEMENTALPHA;
	offsetbysize 1,0; xpos 100; winsize 94,20;  border; }

window { class "text"; title "UV Rect";
	offsetbysize 0,1; offset 0,5; xpos 2; winsize 192,20; }
window{ class "edit"; title "0";
	id SCROLL_ID_SUN_UV_X1;
	offsetbysize 1,1; xpos 2; winsize 44, 20;border; }
window{ class "edit"; title "0";
	id SCROLL_ID_SUN_UV_Y1;
	offsetbysize 1,0; xpos 50; winsize 44, 20; border; }
window{ class "edit"; title "0";
	id SCROLL_ID_SUN_UV_X2;
	offsetbysize 1,0; xpos 100; winsize 44, 20; border;}
window{ class "edit"; title "0";
	id SCROLL_ID_SUN_UV_Y2;
	offsetbysize 1,0; xpos 150; winsize 44, 20; border; }



window { class "text"; title "Tile in texture";
	offsetbysize 0,1; offset 0,8; xpos 2; winsize 191,20;  }
window{ class "edit_spin"; title "0";
	id SCROLL_ID_SUN_TILEINTEX;
	offsetbysize 1,0; xpos 100; winsize 93, 20; offset 0,2;  border; }

window { class	"uvtile";
	id SCROLL_ID_SUN_UVTILE;
	offsetbysize 0,1; offset 0,3; xpos 2; winsize 192, 192; border;
}


window { class	"text"; title "Generate";
	offsetbysize 0,1; xpos 2; offset 0,8; winsize 100,20; }

window { class	"button"; title "Generate";
	id SCROLL_ID_SUN_ELEMENTGENERATE;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 120,20; border;
}
window{ class "edit_spin"; title "0";
	id SCROLL_ID_SUN_GENERATE_NUM;
	offsetbysize 1,0; xpos 128; winsize 66,20; border; }
