#include "SnapParam.h"

window 
{
	class	"vdwndstd";
	title 	"Snap Param";
	pos 	0,0,290,72;
	closeicon; caption;
	border;	center;
	makewindow;
}


window { class "text"; title "Snap Movie"; offset 0,2; xpos 4; winsize 100,20; }
window { class "edit"; title "0.000"; xpos 102; winsize 80,20; border; id SNAPPARAM_ID_MOVIESNAP;}
window{ class "checkbox"; title "x"; xpos 184; winsize 30,20; id SNAPPARAM_ID_SNAPMOVIEX;}
window{ class "checkbox"; title "y"; xpos 216; winsize 30,20; id SNAPPARAM_ID_SNAPMOVIEY;}
window{ class "checkbox"; title "z"; xpos 248; winsize 30,20; id SNAPPARAM_ID_SNAPMOVIEZ;}

window { class "text"; title "Snap Rotate"; offsetbysize 0,1; xpos 4; winsize 190,20;}
window { class "edit"; title "0.000"; xpos 102; winsize 80,20; border; id SNAPPARAM_ID_ROTATESNAP;}
window{ class "checkbox"; title "x"; xpos 184; winsize 30,20; id SNAPPARAM_ID_ROTATESNAPX;}
window{ class "checkbox"; title "y"; xpos 216; winsize 30,20; id SNAPPARAM_ID_ROTATESNAPY;}
window{ class "checkbox"; title "z"; xpos 248; winsize 30,20; id SNAPPARAM_ID_ROTATESNAPZ;}
