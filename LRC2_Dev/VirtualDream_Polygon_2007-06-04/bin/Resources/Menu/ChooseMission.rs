#include "UserDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,0,1024,768;
	tex_background "resources\Menu\choosemission_bkg.t";
//nobackfiltering;
}

window { class "list"; pos 500,350,320,180; 
nostdbackground;
sc_image c_back  "resources\Menu\vslider_stripe.t";
sc_image c_scrollback  "resources\Menu\vslider_stripe.t";

sc_image c_vscrollslider  "resources\Menu\vslider_pimp.t";
sc_imagemo c_vscrollslider  "resources\Menu\vslider_pimp_mo.t";

sc_image c_vscroll_button0 "resources\menu\vslider_arrowup.t";
sc_imagemo c_vscroll_button0 "resources\menu\vslider_arrowup_mo.t";

sc_image c_vscroll_button1 "resources\menu\vslider_arrowdn.t";
sc_imagemo c_vscroll_button1 "resources\menu\vslider_arrowdn_mo.t";

sc_color c_text 4294967295;

vscroll_buttons;
vscroll_bw 32;
vscroll_bs 20;
vcr 1000, 1000;

text_color 4294961295; 
textselect_color 4294967295;//4278190080;
textselect_backcolor 0;
font "resources\fonts\Times New Roman_32.tga";//fd"; 
//backcolor 4278190080; 
//font_color 4294967295; 
id INTERFACE_MISSION_LIST;}
window { class "button"; pos 500,550,320,80; 
sc_image c_back "resources\Menu\btn_play.t";
sc_imagemo c_back "resources\Menu\btn_play_mo.t";
id INTERFACE_START_MISSION; }

window { class "button"; pos 500,650,320,80; 
window { class "button"; pos 500,650,320,80; 
sc_image c_back "resources\Menu\btn_back.t";
sc_imagemo c_back "resources\Menu\btn_back_mo.t";
id INTERFACE_BACK;}

