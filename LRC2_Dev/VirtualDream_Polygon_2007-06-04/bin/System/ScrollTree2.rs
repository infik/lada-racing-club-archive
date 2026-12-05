#include "Scrolltree2.h"

window 
{
	class	"vdwndstd";
	title 	"Tree Parameters";
	pos 	0,0,200,400;
	border;
}
window
{
	class	"button";
	title	"Tree Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class	"button"; title "Track";
	id SCROLLTREE_ID_TRACK;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }

window { class	"button"; title "Build Tree";
	id SCROLLTREE_ID_REBUILD;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }

window { class	"text"; title "Texture";
	id SCROLLTREE_ID_TEXTRUNKS;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class	"button"; title "Set";
	id SCROLLTREE_ID_TEXTRUNKSSET;
	offsetbysize 0,0; offset 0,0; xpos 156; winsize 40,20; border; }

window { class	"text"; title "Trunks Texture";
	id SCROLLTREE_ID_BRANCHTEX;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class	"button"; title "Set";
	id SCROLLTREE_ID_BRANCHTEXSET;
	offsetbysize 0,0; offset 0,0; xpos 156; winsize 40,20; border; }

window { class	"text"; title "Leaves Texture";
	id SCROLLTREE_ID_LEAVESTEX;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class	"button"; title "Set";
	id SCROLLTREE_ID_LEAVESTEXSET;
	offsetbysize 0,0; offset 0,0; xpos 156; winsize 40,20; border; }

window { class	"text"; title "Trunk Level";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLLTREE_ID_LEVELTRUNKS;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "Leaves Per Trunk";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLLTREE_ID_LEAVESPERTRUNK;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }


window { class	"text"; title "Leaves Radius";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLLTREE_ID_LEAVESRADIUS;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }


window { class	"text"; title "Leaves Uv Tile";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "0.000";
	id SCROLLTREE_ID_LEAVESTILEX;
	offsetbysize 0,0; offset 0,0; xpos 84; winsize 56, 20; border; }
window { class "edit"; title "0.000";
	id SCROLLTREE_ID_LEAVESTILEY;
	offsetbysize 0,0; offset 0,0; xpos 138; winsize 55, 20; border; }




window { class	"text"; title "Branch Size";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "0.000";
	id SCROLLTREE_ID_BRANCHMIN;
	offsetbysize 0,0; offset 0,0; xpos 84; winsize 56, 20; border; }
window { class "edit"; title "0.000";
	id SCROLLTREE_ID_BRANCHMAX;
	offsetbysize 0,0; offset 0,0; xpos 138; winsize 55, 20; border; }


window { class	"text"; title "Leaves Size";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "0.000";
	id SCROLLTREE_ID_LEAVESSIZEMIN;
	offsetbysize 0,0; offset 0,0; xpos 84; winsize 56, 20; border; }
window { class "edit"; title "0.000";
	id SCROLLTREE_ID_LEAVESSIZEMAX;
	offsetbysize 0,0; offset 0,0; xpos 138; winsize 55, 20; border; }



window{ class "checkbox"; title "Radius check";
	id SCROLLTREE_ID_RADIUSCHECK;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "checkbox"; title "Render Trunk";
	id SCROLLTREE_ID_RENDERTRUNK;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "checkbox"; title "Render Branch";
	id SCROLLTREE_ID_RENDERBRANCH;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "checkbox"; title "Render Leaves";
	id SCROLLTREE_ID_RENDERLEAVES;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "checkbox"; title "Render Bones";
	id SCROLLTREE_ID_RENDERBONES;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "checkbox"; title "Auto Update";
	id SCROLLTREE_ID_AUTOUPDATE;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }