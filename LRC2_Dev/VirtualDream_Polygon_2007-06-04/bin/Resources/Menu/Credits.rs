#include "UserDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,0,1024,768;
	tex_background "resources\Menu\credits_bkg.t";
//nobackfiltering;
}

window { class "button"; pos 500,650,320,80; 
sc_image c_back "resources\Menu\btn_mainmenu.t"; 
sc_imagemo c_back "resources\Menu\btn_mainmenu_mo.t"; 
id INTERFACE_BACK;}

