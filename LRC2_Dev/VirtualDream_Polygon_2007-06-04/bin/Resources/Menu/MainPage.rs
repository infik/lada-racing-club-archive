#include "UserDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,0,1024,768;
	tex_background "resources\Menu\main_bkg.t";
}

window { class "button"; pos 500,350,320,80; 
sc_image c_back "resources\Menu\main_btn_newgame.t";
sc_imagemo c_back "resources\Menu\main_btn_newgame_mo.t";
id INTERFACE_NEW_GAME; }

window { class "button"; obs 0,1; offset 0,1; 
sc_image c_back "resources\Menu\main_btn_continue.t";
sc_imagemo c_back "resources\Menu\main_btn_continue_mo.t";
id INTERFACE_CONTINUE_GAME;}

window { class "button"; obs 0,1; offset 0,1; 
sc_image c_back "resources\Menu\main_btn_options.t";
sc_imagemo c_back "resources\Menu\main_btn_options_mo.t";
//id INTERFACE_OPTIONS;}
id INTERFACE_SOUND_OPTIONS;}


window { class "button"; obs 0,1; offset 0,1; 
sc_image c_back "resources\Menu\main_btn_credits.t";
sc_imagemo c_back "resources\Menu\main_btn_credits_mo.t";
id INTERFACE_CREDITS;}

window { class "button"; obs 0,1; offset 0,1; 
sc_image c_back "resources\Menu\main_btn_exit.t";
sc_imagemo c_back "resources\Menu\main_btn_exit_mo.t";
id INTERFACE_EXIT_GAME;}

