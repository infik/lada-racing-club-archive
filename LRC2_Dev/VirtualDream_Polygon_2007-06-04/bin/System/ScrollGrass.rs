#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Grass Parameters";
	pos 	0,0,200, 328;
	border;
}

window
{
	class	"button";
	title	"Grass Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class "text"; title "Type";
	offsetbysize 0,1; offset 2,2; xpos 4; winsize 190,20; }

window { class "droplist";
	obs 0,1; offset 0,2; border; makewindow; 
	id SCROLL_ID_GRASS_TYPE;
	item "Poly";
	item "Model";
}



window { class	"text"; title "Poly size";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 100,20; }
window{ class "edit"; title "0";
	id SCROLL_ID_GRASS_SIZE;
	offsetbysize 1,0; xpos 100; winsize 94,20;  border; }

/*
window { class	"text"; title "Min Distance";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 100,20; }
window{ class "edit_spin"; title "0";
	id SCTOLL_ID_GRASS_MINDIST;
	offsetbysize 1,0; xpos 100; winsize 94,20;  border; }
*/

window { class	"text"; title "Max Distance";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 100,20; }
window{ class "edit_spin"; title "0";
	id SCROLL_ID_GRASS_MAXDIST;
	offsetbysize 1,0; xpos 100; winsize 94,20;  border; }


window { class	"text"; title "Texture";	
	offsetbysize 0,1; xpos 2; offset 0,3; winsize 100,20; }

window { class	"button"; title " open";
	id SCROLL_ID_GRASS_SETTEXTURE;
	offsetbysize 1,0; offset 0,2; xpos 153; winsize 42, 20; border; }

window{ class "edit"; title "none texture";
	id SCROLL_ID_GRASS_TEXTURE;
	offsetbysize 0,1; xpos 2; winsize 150,20; offset 0,4; border;}

window{ class "edit"; title "0";
	id SCROLL_ID_GRASS_SPRITEINTEX;
	offsetbysize 0,0; xpos 160; winsize 34,20; offset 0,0; border;}
}


window { class	"text"; title "Model";	
	offsetbysize 0,1; xpos 2; offset 0,3; winsize 100,20; }

window { class	"button"; title " open";
	id SCROLL_ID_GRASS_SETMODEL;
	offsetbysize 1,0; offset 0,2; xpos 153; winsize 42, 20; border; }

window{ class "edit"; title "none model";
	id SCROLL_ID_GRASS_MODEL;
	offsetbysize 0,1; xpos 2; winsize 191,20; offset 0,4; border;}



window { class "checkbox"; title "Sorted";
	id SCROLL_ID_GRASS_SORTED;
	offsetbysize 0,1; offset 2,2; xpos 4; winsize 190,20;
}


window { class	"text"; title "Sorted level";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 100,20; }
window{ class "edit"; title "0";
	id SCROLL_ID_GRASS_SORTEDLEVEL;
	offsetbysize 1,0; xpos 100; winsize 94,20;  border; }


window { class "checkbox"; title "Render box";
	id SCROLL_ID_GRASS_RENDERBOX;
	offsetbysize 0,1; offset 2,2; xpos 4; winsize 190,20;
}

window { class "checkbox"; title "Render grid";
	id SCROLL_ID_GRASS_RENDERGRID;
	offsetbysize 0,1; offset 2,2; xpos 4; winsize 190,20;
}





window { class "text"; title "0";
	id SCROLL_ID_GRASS_ELEMENTNUM;
	offsetbysize 0,1; offset 2,8; xpos 4; winsize 191,20; }

