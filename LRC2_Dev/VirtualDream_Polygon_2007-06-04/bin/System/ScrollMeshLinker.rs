#include "ScrollDefines_X2.h"
#include "ScrollMeshLinker.h"

window 
{
	class	"vdwndstd";
	title 	"Mesh Linker Parameters";
	pos 	0,0,200,72;
	border;
}
window
{
	class	"button";
	title	"Mesh Linker Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}


window { class	"button"; title "Link";
	id SCROLL_ID_MESHLINKER_LINK;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 194,20; border; }

window { class	"button"; title "Link Dynamic";
	id SCROLL_ID_MESHLINKER_LINKDYNAMIC;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 194,20; border; }

window { class	"button"; title "UnLink";
	id SCROLL_ID_MESHLINKER_UNLINK;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 194,20; border; }