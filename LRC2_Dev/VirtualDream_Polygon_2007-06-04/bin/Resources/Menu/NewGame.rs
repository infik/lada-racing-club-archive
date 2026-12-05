#include "UserDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,0,1024,768;
	tex_background "resources\Menu\newgame_bkg.t";
}

window { class "edit"; pos 500,350,320,40; 
//nostdbackground;
font "resources\fonts\Times New Roman_32.fd"; font_color 4278190080;  backcolor 4287137928;
text "Player1";
id INTERFACE_EDIT_NEWNAME; }

window { class "button"; pos 500,550,320,80; 
sc_image c_back "resources\Menu\btn_play.t";
sc_imagemo c_back "resources\Menu\btn_play_mo.t";
id INTERFACE_NEXT; }

window { class "button"; pos 500,650,320,80; 
sc_image c_back "resources\Menu\btn_mainmenu.t"; 
sc_imagemo c_back "resources\Menu\btn_mainmenu_mo.t"; 
id INTERFACE_BACK;}

