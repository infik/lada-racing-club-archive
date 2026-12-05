#include "DaoDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,0,400,110;
	center; border; caption;
	title "Enter session save file name";
	//nostdbackground;
	//id DAOGUIID_TOOLBAR;
	winstyle "Red Button";

}

window { class "edit"; pos 0,2,370,20; border; id DAOGUIID_SESSION_NAME; }
window { class "button"; pos 170,24,100,40; title "Ok"; border; id DAOGUIID_SESSION_NAME_OK; winstyle "Blue Button";}
window { class "button"; obs 1,0; offset 2,0; title "Cancel"; border; id DAOGUIID_SESSION_NAME_CANCEL; winstyle "Red Button";}
                   