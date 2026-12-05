#include "UserDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,0,1024,768;
	tex_background "resources\Menu\controls_bkg.t";
//nobackfiltering;
}

window { class "list"; pos 500,350,320,180; 
nostdbackground; 
font "resources\fonts\Times New Roman_32.fd"; 
//backcolor 4278190080; 
font_color 4294967295; 
id INTERFACE_PROFILE_LIST;}
window { class "button"; pos 500,650,320,80; 
sc_image c_back "resources\Menu\btn_back.t";
sc_imagemo c_back "resources\Menu\btn_back_mo.t";
id INTERFACE_BACK;}

