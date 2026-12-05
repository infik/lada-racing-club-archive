#include "ScrollDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Octree Parameters";
	pos 	0,0,200,282;
	border;
}
window
{
	class	"button";
	title	"Octree Parameters";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}
window { class	"text";	obs 0,1; offset 0,2; xpos 2; winsize 192,20;border; invborder; backcolor 4292861919; id SCROLL_ID_OCTREE_FILENAME;}
window { class "button"; title "Generate"; obs 0,1; offset 0,2; xpos 2; winsize 120,20; border; id SCROLL_ID_OCTREE_GENERATE; }
window { class "text"; obs 1,0; offset 2,0; winsize 70,20; border; invborder; id SCROLL_ID_OCTREE_BUILDTIME; }

window { class "checkbox"; title "Trinagles Limit"; obs 0,1; offset 0,2; xpos 2; winsize 120,20; id SCROLL_ID_OCTREE_TRILIMIT; }
window { class "edit"; xpos 122; winsize 71,20; border; id SCROLL_ID_OCTREE_TRILIMIT_EDIT; }

window { class "checkbox"; title "Depth Limit"; obs 0,1; offset 0,2; xpos 2; winsize 120,20; id SCROLL_ID_OCTREE_DEPTHLIMIT; }
window { class "edit"; xpos 122; winsize 71,20; border; id SCROLL_ID_OCTREE_DEPTHLIMIT_EDIT; }


window { class "list"; obs 0,1; offset 0,2; xpos 2; winsize 192,120; border; invborder; backcolor 4292861919; id SCROLL_ID_OCTREE_UIDSLIST; }
window { class "button"; title "Pick Object"; flip; obs 0,1; offset 0,2; xpos 2; winsize 96,20; border; id SCROLL_ID_OCTREE_UIDADD; }
window { class "button"; title "Del"; obs 1,0; offset 2,0; border; id SCROLL_ID_OCTREE_UIDDEL; }

window { class "button"; title "Save"; obs 0,1; offset 0,2; xpos 2; winsize 62,20; border; id SCROLL_ID_OCTREE_SAVE; }
window { class "button"; title "Save As"; obs 1,0; offset 2,0; border; winsize 66,20; id SCROLL_ID_OCTREE_SAVEAS; }
window { class "button"; title "Load"; obs 1,0; offset 2,0; border; winsize 62,20;id SCROLL_ID_OCTREE_LOAD; }
