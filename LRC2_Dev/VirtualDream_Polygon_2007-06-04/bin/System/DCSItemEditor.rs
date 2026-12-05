#include "DCSItemEditor.h"

window 
{
	class	"vdwndstd";
	title 	"Item Editor";
	pos 	0,0,600,676;
	closeicon; caption;
	border;	center;
	makewindow;
}

window { class "edit"; title "filename";
	id DCSITEMEDITOR_FILENAME;
	offsetbysize 0,0; offset 0,2; xpos 4; winsize 484,20; border; }
window { class	"button"; title "Save";
	id DCSITEMEDITOR_FELESAVE;
	offsetbysize 0,0; offset 0,0; xpos 492; winsize 50,20; border; }
window { class	"button"; title "Open";
	id DCSITEMEDITOR_FILEOPEN;
	offsetbysize 0,0; offset 0,0; xpos 544; winsize 50,20; border; }


window { class	"text"; title "id";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "id";
	id DCSITEMEDITOR_ID;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 484,20; border; }


window { class	"text"; title "name";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "1";
	id DCSITEMEDITOR_NAME;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 484,20; border; }

window { class	"text"; title "desc";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "desc";
	id DCSITEMEDITOR_DESC;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 484,20; border; }


window { class	"text"; title "class";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "class";
	id DCSITEMEDITOR_CLASS;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 484,20; border; }


window { class	"text"; title "icon";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class	"button"; title "Set";
	id DCSITEMEDITOR_ICONSET;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 86,20; border; }
window { class	"text"; title "resource file";
	id DCSITEMEDITOR_ICON;
	offsetbysize 0,0; offset 0,0; xpos 202; winsize 392,20; }


window { class	"text"; title "icona";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class	"button"; title "Set";
	id DCSITEMEDITOR_ICONASET;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 86,20; border; }
window { class	"text"; title "resource file";
	id DCSITEMEDITOR_ICONA;
	offsetbysize 0,0; offset 0,0; xpos 202; winsize 392,20; }


window { class	"text"; title "iconbig";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class	"button"; title "Set";
	id DCSITEMEDITOR_ICONBIGSET;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 86,20; border; }
window { class	"text"; title "resource file";
	id DCSITEMEDITOR_ICONBIG;
	offsetbysize 0,0; offset 0,0; xpos 202; winsize 392,20; }

window { class	"text"; title "Slots";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "0";
	id DCSITEMEDITOR_SLOTSX;
	offsetbysize 0,0; offset 0,0; xpos 74; winsize 60,20; border; }
window { class "edit"; title "0";
	id DCSITEMEDITOR_SLOTSY;
	offsetbysize 0,0; offset 0,0; xpos 134; winsize 60,20; border; }

window { class	"text"; title "dur";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "0";
	id DCSITEMEDITOR_DUR;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }


window { class	"text"; title "hp";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "0";
	id DCSITEMEDITOR_HP;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "atck";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "0";
	id DCSITEMEDITOR_ATCK;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "acc";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "0";
	id DCSITEMEDITOR_ACC;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "matck";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "0";
	id DCSITEMEDITOR_MATCK;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "eva";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "0";
	id DCSITEMEDITOR_EVA;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "ap";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "0";
	id DCSITEMEDITOR_AP;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "def";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "0";
	id DCSITEMEDITOR_DEF;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "mdef";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }
window { class "edit"; title "0";
	id DCSITEMEDITOR_MDEF;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }



window { class "droplist"; title "user name";
	id DCSITEMEDITOR_USER_ID0;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; border; }
window { class	"button"; title "model";
	id DCSITEMEDITOR_USER_MODELSET0;
	offsetbysize 0,0; offset 0,1; xpos 206; winsize 56,20; border; }
window { class	"text"; title "resource file";
	id DCSITEMEDITOR_USER_MODEL0;
	offsetbysize 0,0; offset 0,0; xpos 266; winsize 292,20; }


window { class "droplist"; title "user name";
	id DCSITEMEDITOR_USER_ID1;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; border; }
window { class	"button"; title "model";
	id DCSITEMEDITOR_USER_MODELSET1;
	offsetbysize 0,0; offset 0,1; xpos 206; winsize 56,20; border; }
window { class	"text"; title "resource file";
	id DCSITEMEDITOR_USER_MODEL1;
	offsetbysize 0,0; offset 0,0; xpos 266; winsize 292,20; }

window { class "droplist"; title "user name";
	id DCSITEMEDITOR_USER_ID2;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; border; }
window { class	"button"; title "model";
	id DCSITEMEDITOR_USER_MODELSET2;
	offsetbysize 0,0; offset 0,1; xpos 206; winsize 56,20; border; }
window { class	"text"; title "resource file";
	id DCSITEMEDITOR_USER_MODEL2;
	offsetbysize 0,0; offset 0,0; xpos 266; winsize 292,20; }

window { class "droplist"; title "user name";
	id DCSITEMEDITOR_USER_ID3;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; border; }
window { class	"button"; title "model";
	id DCSITEMEDITOR_USER_MODELSET3;
	offsetbysize 0,0; offset 0,1; xpos 206; winsize 56,20; border; }
window { class	"text"; title "resource file";
	id DCSITEMEDITOR_USER_MODEL3;
	offsetbysize 0,0; offset 0,0; xpos 266; winsize 292,20; }

window { class "droplist"; title "user name";
	id DCSITEMEDITOR_USER_ID4;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; border; }
window { class	"button"; title "model";
	id DCSITEMEDITOR_USER_MODELSET4;
	offsetbysize 0,0; offset 0,1; xpos 206; winsize 56,20; border; }
window { class	"text"; title "resource file";
	id DCSITEMEDITOR_USER_MODEL4;
	offsetbysize 0,0; offset 0,0; xpos 266; winsize 292,20; }


window { class "droplist"; title "user name";
	id DCSITEMEDITOR_USER_ID5;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; border; }
window { class	"button"; title "model";
	id DCSITEMEDITOR_USER_MODELSET5;
	offsetbysize 0,0; offset 0,1; xpos 206; winsize 56,20; border; }
window { class	"text"; title "resource file";
	id DCSITEMEDITOR_USER_MODEL5;
	offsetbysize 0,0; offset 0,0; xpos 266; winsize 292,20; }

window { class "droplist"; title "user name";
	id DCSITEMEDITOR_USER_ID6;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; border; }
window { class	"button"; title "model";
	id DCSITEMEDITOR_USER_MODELSET6;
	offsetbysize 0,0; offset 0,1; xpos 206; winsize 56,20; border; }
window { class	"text"; title "resource file";
	id DCSITEMEDITOR_USER_MODEL6;
	offsetbysize 0,0; offset 0,0; xpos 266; winsize 292,20; }

window { class "droplist"; title "user name";
	id DCSITEMEDITOR_USER_ID7;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; border; }
window { class	"button"; title "model";
	id DCSITEMEDITOR_USER_MODELSET7;
	offsetbysize 0,0; offset 0,1; xpos 206; winsize 56,20; border; }
window { class	"text"; title "resource file";
	id DCSITEMEDITOR_USER_MODEL7;
	offsetbysize 0,0; offset 0,0; xpos 266; winsize 292,20; }


window { class "droplist"; title "user name";
	id DCSITEMEDITOR_USER_ID8;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; border; }
window { class	"button"; title "model";
	id DCSITEMEDITOR_USER_MODELSET8;
	offsetbysize 0,0; offset 0,1; xpos 206; winsize 56,20; border; }
window { class	"text"; title "resource file";
	id DCSITEMEDITOR_USER_MODEL8;
	offsetbysize 0,0; offset 0,0; xpos 266; winsize 292,20; }


window { class "droplist"; title "user name";
	id DCSITEMEDITOR_USER_ID9;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 200,20; border; }
window { class	"button"; title "model";
	id DCSITEMEDITOR_USER_MODELSET9;
	offsetbysize 0,0; offset 0,1; xpos 206; winsize 56,20; border; }
window { class	"text"; title "resource file";
	id DCSITEMEDITOR_USER_MODEL9;
	offsetbysize 0,0; offset 0,0; xpos 266; winsize 292,20; }


window { class	"button"; title "Up";
	id DCSITEMEDITOR_USER_UP;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 100,20; border; }

window { class	"button"; title "Down";
	id DCSITEMEDITOR_USER_DOWN;
	offsetbysize 0,0; offset 0,0; xpos 106; winsize 100,20; border; }