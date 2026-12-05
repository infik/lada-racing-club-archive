#include "ScrollDefines.h"
#include "DCSDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Play Sides";
	pos 	0,0,200,228;
	border;
}
window
{
	class	"button";
	title	"Play Sides";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window { class	"list";	obs 0,1; offset 0,4; id DCSGUIID_MAP_PLAYSIDES_LIST; winsize 192,80; border; invborder; backcolor 4292861919;}

window { class	"button"; title "New"; obs 0,1; offset 0,2;  winsize 63,20; border; id DCSGUIID_NEW_PLAYSIDE; }
window { class	"button"; title "Del"; obs 1,0; offset 2,0;  border; id DCSGUIID_DEL_PLAYSIDE; }

window { class "text";	title "Name"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; }
window { class	"edit";	obs 0,1; offset 0,2; id DCSGUIID_SIDE_NAME; winsize 192,20; border; invborder; backcolor 4292861919;}

window { class "text"; title "Player Side"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; }
window { class "droplist"; obs 0,1; offset 0,2; id DCSGUIID_PLAYER_SIDE_DROPLIST; winsize 192,20; border; invborder; backcolor 4292861919;}

//window { class "text";	title "Nation"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; }
//window { class	"droplist"; obs 0,1; offset 0,2; id DCSGUIID_NATIONS_DROPLIST; winsize 192,20; border; invborder; backcolor 4292861919;}
