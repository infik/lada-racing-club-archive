#include "DCSUnitEditor.h"

window 
{
	id DCSUNITEDITOR_MAIN;
	class	"vdwndstd";
	title 	"Unit Editor";
	pos 	0,0,710,688;
	closeicon; caption;
	border;	center;
	makewindow;
}

window { class "edit"; title "filename";
	id DCSUNITEDITOR_FILE;
	offsetbysize 0,0; offset 0,2; xpos 4; winsize 484,20; border; }
window { class	"button"; title "Save";
	id DCSUNITEDITOR_FILESAVE; 
	offsetbysize 0,0; offset 0,0; xpos 492; winsize 50,20; winstyle "Test Style"; }
window { class	"button"; title "Open";
	id DCSUNITEDITOR_FILEOPEN;
	offsetbysize 0,0; offset 0,0; xpos 544; winsize 50,20; border; }

window { class	"text"; title "id";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "1";
	id DCSUNITEDITOR_ID;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 484,20; border; }


window { class	"text"; title "name";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "1";
	id DCSUNITEDITOR_NAME;	
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 484,20; border; }


window { class	"text"; title "model";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class	"button"; title "Set";
	id DCSUNITEDITOR_MODELSET;	
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 86,20; border; }
window { class	"text"; title "resource file";
	id  DCSUNITEDITOR_MODEL;
	offsetbysize 0,0; offset 0,0; xpos 202; winsize 392,20; }


window { class	"text"; title "ko model";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class	"button"; title "Set";
	id DCSUNITEDITOR_KO_MODELSET;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 86,20; border; }
window { class	"text"; title "resource file";
	id  DCSUNITEDITOR_KO_MODEL;
	offsetbysize 0,0; offset 0,0; xpos 202; winsize 392,20; }

window { class	"text"; title "animation";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class	"button"; title "Set";
	id DCSUNITEDITOR_ANIMATIONSET;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 86,20; border; }
window { class	"text"; title "resource file";
	id  DCSUNITEDITOR_ANIMATION;
	offsetbysize 0,0; offset 0,0; xpos 202; winsize 392,20; }

window { class	"text"; title "icon";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class	"button"; title "Set";
	id DCSUNITEDITOR_ICONSET;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 86,20; border; }
window { class	"text"; title "resource file";
	id  DCSUNITEDITOR_ICON;
	offsetbysize 0,0; offset 0,0; xpos 202; winsize 392,20; }


window { class	"text"; title "subicon";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class	"button"; title "Set";
	id DCSUNITEDITOR_SUBICONSET;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 86,20; border; }
window { class	"text"; title "resource file";
	id  DCSUNITEDITOR_SUBICON;
	offsetbysize 0,0; offset 0,0; xpos 202; winsize 392,20; }


window { class	"text"; title "select_icon";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class	"button"; title "Set";
	id DCSUNITEDITOR_SELECT_ICONSET;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 86,20; border; }
window { class	"text"; title "resource file";
	id  DCSUNITEDITOR_SELECT_ICON;
	offsetbysize 0,0; offset 0,0; xpos 202; winsize 392,20; }

window { class	"text"; title "damage_icon";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class	"button"; title "Set";
	id DCSUNITEDITOR_DAMAGE_ICONSET;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 86,20; border; }
window { class	"text"; title "resource file";
	id  DCSUNITEDITOR_DAMAGE_ICON;
	offsetbysize 0,0; offset 0,0; xpos 202; winsize 392,20; }


window { class	"text"; title "aselect_icon";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class	"button"; title "Set";
	id DCSUNITEDITOR_ASELECT_ICONSET;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 86,20; border; }
window { class	"text"; title "resource file";
	id  DCSUNITEDITOR_ASELECT_ICON;
	offsetbysize 0,0; offset 0,0; xpos 202; winsize 392,20; }

window { class	"text"; title "ap_icon";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class	"button"; title "Set";
	id DCSUNITEDITOR_AP_ICONSET;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 86,20; border; }
window { class	"text"; title "resource file";
	id  DCSUNITEDITOR_AP_ICON;
	offsetbysize 0,0; offset 0,0; xpos 202; winsize 392,20; }


window { class	"text"; title "Nodes";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "1";
	id DCSUNITEDITOR_NODESX;
	offsetbysize 0,0; offset 0,0; xpos 74; winsize 60,20; border; }
window { class "edit"; title "1";
	id DCSUNITEDITOR_NODESZ;
	offsetbysize 0,0; offset 0,0; xpos 134; winsize 60,20; border; }


window { class	"text"; title "Shadow Box";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "-1";
	id DCSUNITEDITOR_VSHADOWBOXMINX;
	offsetbysize 0,1; offset 0,0; xpos 2; winsize 64,20; border; }
window { class "edit"; title "-1";
	id DCSUNITEDITOR_VSHADOWBOXMINY;
	offsetbysize 0,0; offset 0,0; xpos 66; winsize 64,20; border; }
window { class "edit"; title "-1";
	id DCSUNITEDITOR_VSHADOWBOXMINZ;
	offsetbysize 0,0; offset 0,0; xpos 130; winsize 64,20; border; }
window { class "edit"; title "1";
	id DCSUNITEDITOR_VSHADOWBOXMAXX;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 64,20; border; }
window { class "edit"; title "1";
	id DCSUNITEDITOR_VSHADOWBOXMAXY;
	offsetbysize 0,0; offset 0,0; xpos 66; winsize 64,20; border; }
window { class "edit"; title "1";
	id DCSUNITEDITOR_VSHADOWBOXMAXZ;
	offsetbysize 0,0; offset 0,0; xpos 130; winsize 64,20; border; }

window { class	"text"; title "Shadow Z";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "5";
	id DCSUNITEDITOR_SHADOWZ;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "fx scene";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class	"button"; title "Set";
	id DCSUNITEDITOR_FXSCENESET;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 86,20; border; }
window { class	"text"; title "resource file";
	id  DCSUNITEDITOR_FXSCENE;
	offsetbysize 0,0; offset 0,0; xpos 202; winsize 392,20; }


window { class	"text"; title "fx proc";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 120,20; }
window { class "droplist";
	id DCSUNITEDITOR_FXPROC;
	offset 0,0; border; xpos 66; winsize 130,20; makewindow; 
	item "lighting";
	item "fireball";
}


window { class	"text"; title "hpmax";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "0";
	id DCSUNITEDITOR_HPMAX;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "apmax";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "0";
	id DCSUNITEDITOR_APMAX;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "apmax_worldmap";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "0";
	id DCSUNITEDITOR_APMAX_WORLDMAP;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "apgenspeed";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "0";
	id DCSUNITEDITOR_APGENSPEED;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "atck_range";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "0";
	id DCSUNITEDITOR_ATCK_RANGE;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "atck";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "0";
	id DCSUNITEDITOR_ATCK;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "move_speed";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "0";
	id DCSUNITEDITOR_MOVE_SPEED;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "Strength";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "0";
	id DCSUNITEDITOR_STRENGTH;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "Agility";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "0";
	id DCSUNITEDITOR_AGILITY;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "Intellect";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "0";
	id DCSUNITEDITOR_INTELLECT;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }


window { class	"text"; title "Luck";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "0";
	id DCSUNITEDITOR_LUCK;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }


window { class	"vdwndstd"; title "0";
	id  DCSUNITEDITOR_ICONTEX;
	ypos 10; xpos 600; winsize 50,100; }

window { class	"vdwndstd"; title "0";
	id  DCSUNITEDITOR_SUBICONTEX;
	ypos 102; xpos 600; winsize 50,50; }

window { class	"vdwndstd"; title "0";
	id  DCSUNITEDITOR_SELECT_ICONTEX;
	ypos 10; xpos 652; winsize 50,100; }

window { class	"vdwndstd"; title "0";
	id  DCSUNITEDITOR_DAMAGE_ICONTEX;
	ypos 154; xpos 600; winsize 50,100; }

window { class	"vdwndstd"; title "0";
	id  DCSUNITEDITOR_ASELECT_ICONTEX;
	ypos 154; xpos 652; winsize 50,100; }
