#include "UserDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,0,256,256;
	tex_background "resources\plugindemo\serbb_ingane_menu_pause.t";
}

window { class "button"; pos 0,110,256,60; border; title "Main menu"; winstyle "Red Button"; id INTERFACE_OPEN_MAIN_MENU; }
window { class "text"; pos 40,180,256,40; nostdbackground; id INTERFACE_CHAR_INFO; font "resources\fonts\Comic Sans MS_25_bold.fd"; 
	 font_color 4294967295; }

