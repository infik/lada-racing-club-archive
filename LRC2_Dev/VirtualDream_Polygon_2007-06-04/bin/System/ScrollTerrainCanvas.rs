#include "ScrollDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Canvas";
	pos 	0,0,200,300;
	border;
}
window
{
	class	"button";
	title	"Canvas";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window { class	"text"; title "Sector Size [Nodes]"; obs 0,1; offset 0,2; winsize 180,20; id 0; }

window { class	"text";	title "X"; obs 0,1; offset 2,2; xpos 2; winsize 12,20; }

window { class	"edit";	offset 12,0; winsize 80,20; border; id	SCROLL_ID_TERRAIN_SECTOR_X; }

window { class	"text";	title "Z"; obs 1,0; offset 6,0; winsize 12,20; }

window { class	"edit";	offset 12,0; winsize 80,20; id	SCROLL_ID_TERRAIN_SECTOR_Z; border; }


window { class	"text";	title "Grid Step"; obs 0,1; offset 0,4; xpos 2; winsize 80,20;}

window { class	"edit";	obs 1,0; xpos 112; winsize 80,20; id SCROLL_ID_TERRAIN_STEP; border; }


window { class	"text"; title "Number of Sectors"; obs 0,1; offset 0,4; xpos 2; winsize 180,20; id 0; }

window { class	"text";	title "X"; obs 0,1; offset 2,2; xpos 2; winsize 12,20; }

window { class	"edit";	offset 12,0; winsize 80,20; border; id	SCROLL_ID_TERRAIN_SECTORS_NUM_X; }

window { class	"text";	title "Z"; obs 1,0; offset 6,0; winsize 12,20; }

window { class	"edit";	offset 12,0; winsize 80,20; id	SCROLL_ID_TERRAIN_SECTORS_NUM_Z; border; }


window { class	"text"; title "Sector Texture Size"; obs 0,1; offset 0,4; xpos 2; winsize 180,20; id 0; }

window { class	"text";	title "W"; obs 0,1; offset 2,2; xpos 2; winsize 16,20; }

window { class	"edit";	offset 16,0; winsize 78,20; border; id	SCROLL_ID_TERRAIN_SECTOR_TEXTURE_W; }

window { class	"text";	title "H"; obs 1,0; offset 6,0; winsize 16,20; }

window { class	"edit";	offset 12,0; winsize 78,20; id	SCROLL_ID_TERRAIN_SECTOR_TEXTURE_H; border; }

window { class	"text"; title "Show"; obs 0,1; offset 0,4; xpos 2; winsize 180,20; id 0; }
window { class	"checkbox"; title "Grid Step"; obs 0,1; offset 0,2; xpos 2; winsize 80,20; id SCROLL_ID_TERRAIN_SHOWGRID;}
window { class	"checkbox"; title "Walkmap"; obs 0,1; offset 0,2; xpos 2; winsize 80,20; id SCROLL_ID_TERRAIN_SHOWWALKMAP;}
window { class	"checkbox"; title "Zones Obb"; obs 0,1; offset 0,2; xpos 2; winsize 100,20; id SCROLL_ID_TERRAIN_SHOWZONESOBB;}
window { class	"checkbox"; title "Walls"; obs 0,1; offset 0,2; xpos 2; winsize 100,20; id SCROLL_ID_TERRAIN_WALLS;}


/*
window { class	"text"; title "Dimension"; obs 0,1; offset 0,2; winsize 80,20; id 0; }

window { class	"text";	title "X"; obs 0,1; offset 2,2; xpos 2; winsize 12,20; }

window { class	"edit";	offset 12,0; winsize 80,20; border; id	SCROLL_ID_TERRAIN_DIMENSION_X; }

window { class	"text";	title "Z"; obs 1,0; offset 6,0; winsize 12,20; }

window { class	"edit";	offset 12,0; winsize 80,20; id	SCROLL_ID_TERRAIN_DIMENSION_Z; border; }

window { class	"checkbox";	title "Grid Step"; obs 0,1; offset 0,4; xpos 2; winsize 80,20; id SCROLL_ID_TERRAIN_SHOWGRID;}

window { class	"edit";	obs 1,0; xpos 112; winsize 80,20; id SCROLL_ID_TERRAIN_STEP; border; }
window { class	"checkbox"; title "Walkmap"; obs 0,1; offset 0,2; xpos 2; winsize 80,20; id SCROLL_ID_TERRAIN_SHOWWALKMAP;}
window { class	"checkbox"; title "Zones Obb"; obs 0,1; offset 0,2; xpos 2; winsize 100,20; id SCROLL_ID_TERRAIN_SHOWZONESOBB;}
window { class	"checkbox"; title "Walls"; obs 0,1; offset 0,2; xpos 2; winsize 100,20; id SCROLL_ID_TERRAIN_WALLS;}

window { class	"text";	title "Geo Brush"; obs 0,1; offset 0,4; xpos 2; winsize 79,20; }

window { class	"text"; title "Power"; obs 1,0; offset 2,0; winsize 47,20;}
window { class	"edit"; obs 1,0; offset 2,0; winsize 63,20; border;id SCROLL_ID_TERRAIN_PPR_POWER;}

window { class	"button"; title "Pull"; obs 0,1; offset 0,4; xpos 2; winsize 63,20; border; flip; id SCROLL_ID_TERRAIN_PULL; }
window { class	"button"; title "Push"; obs 1,0; offset 2,0; border; flip; id SCROLL_ID_TERRAIN_PUSH; }
window { class	"button"; title "Relax"; obs 1,0; offset 2,0; border; flip; id SCROLL_ID_TERRAIN_RELAX; }
window { class	"text"; title "PPR Brush Width"; obs 0,1; offset 0,2; xpos 2; winsize 120,20; }
window { class	"edit"; obs 1,0; offset 10,0; winsize 63,20; border;id SCROLL_ID_TERRAIN_PPR_BRUSH_WIDTH;}


window { class	"text";	title "Alpha Brush"; obs 0,1; offset 0,4; xpos 2; winsize 79,20; }
window { class	"text"; title "Power"; obs 1,0; offset 2,0; winsize 47,20;}
window { class	"edit"; obs 1,0; offset 2,0; winsize 63,20; border;id SCROLL_ID_TERRAIN_ALPHA_POWER;}

window { class	"button"; title "Add"; obs 0,1; offset 0,4; xpos 2; winsize 63,20; border; flip; id SCROLL_ID_TERRAIN_ALPHA_ADD; }
window { class	"button"; title "Sub"; obs 1,0; offset 2,0; border; flip; id SCROLL_ID_TERRAIN_ALPHA_SUB; }
window { class	"button"; title "Relax"; obs 1,0; offset 2,0; border; flip; id SCROLL_ID_TERRAIN_ALPHA_RELAX; }

window { class	"text";	title "Brushes"; obs 0,1; offset 0,4; xpos 2; winsize 70,20; }
window { class	"checkbox";title "Single Brush"; obs 1,0; offset 4,0; winsize 110,20; id SCROLL_ID_TERRAIN_WIDEBRUSH; }
window { class "list"; obs 0,1; offset 0,2; xpos 2; winsize 192,116; border; invborder; backcolor 4292861919; id SCROLL_ID_TERRAIN_BRUSHLIST; }

window { class "edit"; obs 0,1; offset 0,4; winsize 192,20; border; invborder; id SCROLL_ID_TERRAIN_BRUSHNAME;}
window { class	"button"; title "Add"; obs 0,1; offset 0,4; xpos 2; winsize 63,20; border; id SCROLL_ID_TERRAIN_ADDBRUSH; }
window { class	"button"; title "Del"; obs 1,0; offset 2,0; border; id SCROLL_ID_TERRAIN_DELBRUSH; }
window { class	"button"; title "Rename"; obs 1,0; offset 2,0; border; id SCROLL_ID_TERRAIN_RENAMEBRUSH; }
window { class	"button"; title "Save"; obs 0,1; offset 0,2; xpos 2; winsize 96,20; border; id SCROLL_ID_TERRAIN_SAVE_BRUSHES_SET;}
window { class	"button"; title "Load"; obs 1,0; offset 1,0; border; id SCROLL_ID_TERRAIN_LOAD_BRUSHES_SET;}

window { class	"button"; title "Generate Vertex Color Map"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; border; id SCROLL_ID_TERRAIN_BUILDCOLORMAP;}


window { class	"button"; title "Edit Mode"; obs 0,1; offset 0,8; xpos 2; winsize 192,20; border; flip; id SCROLL_ID_TERRAIN_EDITMODE; backcolor_on 4294901760;}
window { class	"text"; title "Node:"; obs 0,1; offset 0,2; xpos 2; winsize 40,20;}
window { class	"text"; title ""; obs 1,0; offset 2,0; winsize 80,20; id SCROLL_ID_TERRAIN_NODE; }

window { class	"text"; title "Color Map Mode"; obs 0,1; offset 0,2; winsize 120,20; }
window { class	"button"; title "Vertex"; obs 0,1; offset 0,2; border; flip; xpos 2; winsize 95,20; id SCROLL_ID_TERRAIN_COLORMAP_VERTEX; }
window { class	"button"; title "Lightmap"; obs 1,0; offset 2,0; border; flip; id SCROLL_ID_TERRAIN_COLORMAP_LIGHTMAP; }
*/