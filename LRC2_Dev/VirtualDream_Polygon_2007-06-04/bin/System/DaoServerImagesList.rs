#include "DaoDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,0,410,490;
	center; border; caption;
	title "Server images list";
	//nostdbackground;
	//id DAOGUIID_TOOLBAR;
	winstyle "Red Button";

}

window { class "list"; pos 0,5,378,394; border; invborder; backcolor 4292861919; id DAOGUIID_SERVER_IMAGES_LIST; }
window { class "button"; obs 0,1; offset 170,3; winsize 100,40; title "Ok"; border; id DAOGUIID_SERVER_IMAGES_LOAD; winstyle "Blue Button";}
window { class "button"; obs 1,0; offset 2,0; title "Cancel"; border; id DAOGUIID_SERVER_IMAGES_CANCEL; winstyle "White Button";}
                   