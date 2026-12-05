#include "ScrollDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Terrain Lightmap";
	pos 	0,0,200,190;
	border;
}
window
{
	class	"button";
	title	"Terrain Lightmap";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window { class	"text"; title "Texture Name"; obs 0,1; offset 0,2; border; invborder; winsize 192,20; id SCROLL_ID_TERRAIN_LIGHTMAP_FILENAME; backcolor 4292861919;}

window { class	"button"; title "Save As"; obs 0,1; offset 0,2; border; xpos 2; winsize 65,20; id SCROLL_ID_TERRAIN_LIGHTMAP_SAVEAS; }
window { class	"button"; title "Save"; obs 1,0; offset 1,0; winsize 63,20; border; id SCROLL_ID_TERRAIN_LIGHTMAP_SAVE;}
window { class	"button"; title "Load"; obs 1,0; offset 1,0; border; id SCROLL_ID_TERRAIN_LIGHTMAP_LOAD;}

window { class	"button"; title "Generate New"; obs 0,1; xpos 2; offset 0,4; winsize 192,20; border; id SCROLL_ID_TERRAIN_LIGHTMAP_GENERATE; }

window { class	"text";	title "X"; obs 0,1; offset 0,4; xpos 2; winsize 12,20; }

window { class	"edit";	offset 12,0; winsize 80,20; border; id	SCROLL_ID_TERRAIN_LIGHTMAP_X; }

window { class	"text";	title "Z"; obs 1,0; offset 6,0; winsize 12,20; }

window { class	"edit";	offset 12,0; winsize 80,20; id SCROLL_ID_TERRAIN_LIGHTMAP_Z; border; }

window { class	"text"; title "Light V Offset"; obs 0,1; offset 0,2; xpos 2; winsize 109,20;}
window { class	"edit"; obs 1,0; offset 2,0; winsize 80,20; border;id SCROLL_ID_TERRAIN_LIGHTMAP_LIGHTVECTOR_OFFSET;}

window { class	"button"; title "Filter"; obs 0,1; xpos 2; offset 0,4; winsize 96,20; border; id SCROLL_ID_TERRAIN_LIGHTMAP_FILTER; }
window { class	"edit"; obs 1,0; offset 2,0; border; invborder; id SCROLL_ID_TERRAIN_LIGHTMAP_FILTER_VALUE; }
window { class	"checkbox"; title "Show"; obs 0,1; xpos 2; offset 0,4; winsize 96,20; id SCROLL_ID_TERRAIN_LIGHTMAP_SHOW; }