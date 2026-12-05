#include "DaoDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,0,400,400;
	nostdbackground;
	//id DAOGUIID_TOOLBAR;
}

window { class "text"; pos 2,0,80,20; offset 0,2; title " User"; nostdbackground; }
window { class "edit"; obs 1,0; offset 2,0; winsize 300,20; border; invborder; id DAOGUIID_LOGIN_EDIT;}

window { class "text"; obs 0,1; offset 0,2; xpos 2; winsize 80,20; title " Password"; nostdbackground; }
window { class "edit"; obs 1,0; offset 2,0; winsize 300,20; border;invborder; secure; id DAOGUIID_PASSWORD_EDIT;}
//window { class "checkbox"; title "Remember password"; obs 1,0; offset 2,0; winsize 120,20; id DAOGUIID_REMEMBER_PASSWORD;}
