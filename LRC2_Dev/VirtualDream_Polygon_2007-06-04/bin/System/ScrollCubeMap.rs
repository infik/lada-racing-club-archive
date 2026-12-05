#include "ScrollCubeMap.h"

window 
{
	class	"vdwndstd";
	title 	"CubeMap Parameters";
	pos 	0,0,200,300;
	border;
}

window
{
	class	"button";
	title	"CubeMap Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class "text"; title "Size";
	offsetbysize 0,1; offset 0,4; xpos 26; winsize 120,20;
}

window{ class "edit"; title "1";
	offsetbysize 1,0; xpos 134; winsize 60,20; border;
	id SCROLLCUBEMAP_ID_SIZE;
}

window { class	"button"; title "Update";
	id SCROLLCUBEMAP_ID_UPDATE;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }

window { class "text"; title "File Name";
	id SCROLLCUBEMAP_ID_FILENAME;
	offsetbysize 0,1; offset 0,4; xpos 26; winsize 196,20;
}

window { class	"button"; title "Save";
	id SCROLLCUBEMAP_ID_SAVE;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }
window { class	"button"; title "Load";
	id SCROLLCUBEMAP_ID_LOAD;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }


window { class "list"; 
	obs 0,1; 
	offset 0,2; 
	winsize 194,126; 
	border; invborder; 
	backcolor 4292861919; 
	id SCROLLCUBEMAP_ID_RENDEROBJ; }

window { class	"button"; title "Pick";
	id SCROLLCUBEMAP_ID_OBJPICK;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 96,20; border; }
window { class	"button"; title "Del";
	id SCROLLCUBEMAP_ID_OBJDEL;
	xpos 100; winsize 96,20; border; }