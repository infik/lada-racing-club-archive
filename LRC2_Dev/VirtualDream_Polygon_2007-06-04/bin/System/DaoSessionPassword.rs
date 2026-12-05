#include "DaoDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,0,410	,120;
	center; border; caption;
	title " Please, Set Session Password...";
	//nostdbackground;
	//id DAOGUIID_TOOLBAR;
	winstyle "Red Button";

}

window { class "edit"; pos 0,5,378,25; border; invborder; backcolor 4292861919; id DAOGUIID_SESSION_PASSWORD_EDIT; }
window { class "button"; obs 0,1; offset 170,3; winsize 100,40; title "Set "; border; id DAOGUIID_SESSION_PASSWORD_SET; winstyle "Blue Button";}
window { class "button"; obs 1,0; offset 2,0; title "Cancel"; border; id DAOGUIID_SESSION_PASSWORD_CANCEL; winstyle "White Button";}
                   