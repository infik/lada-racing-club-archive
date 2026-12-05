#include "ScrollDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Common Parameters";
	pos 	0,0,200,607;
	border;
}
window
{
	class	"button";
	title	"Common Parameters";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window
{
	class	"edit";
	title	"Object Name";
	pos	2,24,192,20;	
	id	SCROLL_ID_OBJECTNAME;
	border;
}


window { class	"button"; title " 0"; obs 0,1; offset 2,4; xpos 4; winsize 20,20; border; id SCROLL_ID_XYZZERO; }

window { class	"text";	title "X"; xpos 42; winsize 12,20; }
window { class	"edit";	offset 12,0; winsize 140,20; border; id	SCROLL_ID_X; }
window { class	"text";	title "Y"; obs 0,1; offset 2,4; xpos 42; winsize 12,20; }
window { class	"edit";	offset 12,0; winsize 140,20; border; id	SCROLL_ID_Y; }
window { class	"text";	title "Z"; obs 0,1; offset 2,4; xpos 42; winsize 12,20; }
window { class	"edit";	offset 12,0; winsize 140,20; border; id	SCROLL_ID_Z; }


window
{
	class	"checkbox"; title "Render";
	obs	0,1; offset 0,2; xpos 2; winsize 192,20;
	id SCROLL_ID_FLAGS_RENDER;
}
window
{
	class	"checkbox"; title "Twosided";
	obs	0,1; offset 0,2; winsize 192,20;
	id SCROLL_ID_FLAGS_TWOSIDED;
}

window
{
	class	"checkbox"; title "Collision";
	obs	0,1; offset 0,2; winsize 192,20;
	id SCROLL_ID_FLAGS_COLLISION;
}
window
{
	class	"checkbox"; title "Cast Stencil Shadow";
	obs	0,1; offset 0,2; winsize 192,20;
	id SCROLL_ID_FLAGS_CASTSHADOW;
}
window
{
	class	"checkbox"; title "Dynamic Lighting";
	obs	0,1; offset 0,2; winsize 192,20;
	id SCROLL_ID_FLAGS_DYNAMICLIGHTING;
}
window
{
	class	"checkbox"; title "Render Normals";
	obs	0,1; offset 0,2; winsize 192,20;
	id SCROLL_ID_FLAGS_RENDERNORMALS;
}
window
{
	class	"checkbox"; title "Lock to Camera";
	obs	0,1; offset 0,2; winsize 120,20;
	id SCROLL_ID_FLAGS_CAMERALOCK;
}
window
{
	class	"checkbox"; title "XZ Only";
	obs	1,0; offset 2,0; winsize 70,20;
	id SCROLL_ID_FLAGS_CAMERALOCK_XZ;
}
window
{
	class	"checkbox"; title "Wireframe";
	obs	0,1; offset 0,2; xpos 2; winsize 192,20;
	id SCROLL_ID_FLAGS_WIREFRAME;
}
window
{
	class	"checkbox"; title "Fog";
	obs	0,1; offset 0,2; winsize 192,20;
	id SCROLL_ID_FLAGS_FOG;
}
window
{
	class	"checkbox"; title "Octree";
	obs	0,1; offset 0,2; winsize 192,20;
	id SCROLL_ID_FLAGS_OCTREE;
}
window
{
	class	"checkbox"; title "Specular Lighting";
	obs	0,1; offset 0,2; winsize 192,20;
	id SCROLL_ID_FLAGS_SPECULAR;
}
window
{
	class	"checkbox"; title "Glow";
	obs	0,1; offset 0,2; winsize 192,20;
	id SCROLL_ID_FLAGS_GLOW;
}
window
{
	class	"checkbox"; title "Frozen";
	obs	0,1; offset 0,2; winsize 192,20;
	id SCROLL_ID_FLAGS_FROZEN;
}
window
{
	class	"checkbox"; title "No Z";
	obs	0,1; offset 0,2; winsize 192,20;
	id SCROLL_ID_FLAGS_NOZ;
}

window
{
	class	"checkbox"; title "Shadow Map Reciever";
	obs	0,1; offset 0,2; winsize 192,20;
	id SCROLL_ID_FLAGS_SHADOWMAP;
}

window
{
	class	"checkbox"; title "Shadow Map Caster";
	obs	0,1; offset 0,2; winsize 192,20;
	id SCROLL_ID_FLAGS_SHADOWMAP_CASTER;
}

window
{
	class	"checkbox"; title "Shade Map";
	obs	0,1; offset 0,2; winsize 192,20;
	id SCROLL_ID_FLAGS_SHADE;
}

window
{
	class	"checkbox"; title "RC no Ref";
	obs	0,1; offset 0,2; winsize 192,20;
	id SCROLL_ID_FLAGS_RC_NOREF;
}

window
{
	class	"checkbox"; title "Alpha Chain";
	obs	0,1; offset 0,2; winsize 192,20;
	id SCROLL_ID_FLAGS_ALPHA_CHAIN;
}


window { class	"text";	title "Process Level"; obs 0,1; offset 0,2; winsize 90,20; }

window
{
	class	"edit";
	obs	1,0; offset 2,0; winsize 100,20;
	id	SCROLL_ID_PROCESSLEVEL;
	border;
}

window { class	"text";	title "Sector"; obs 0,1; offset 0,2; xpos 2; winsize 90,20; }

window
{
	class	"edit";
	obs	1,0; offset 2,0; winsize 100,20;
	id	SCROLL_ID_SECTOR;
	border;
}

window { class	"Button"; title "Add"; border; obs 0,1; offset 0,2; xpos 2; winsize 45,20; id SCROLL_ID_SECTOR_ADD;}
window { class	"Button"; title "Del"; border; obs 1,0; id SCROLL_ID_SECTOR_DEL;}
window { class	"droplist"; border; obs 1,0; offset 2,0; winsize 100,20;id SCROLL_ID_SECTOR_DROPLIST; }
