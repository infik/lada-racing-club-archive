#include "UserDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,30,1024,768;
	tex_background "resources\mission-stripclub\main_bkg.t";
}

window { class "button"; pos 590,460,512,80; border; title "New Game"; id INTERFACE_NEW_GAME; }
window { class "button"; obs 0,1; offset 0,8; border; title "Continue"; id INTERFACE_CONTINUE_GAME; winstyle "Blue Button"; }
window { class "button"; obs 0,1; offset 0,8; border; title "Options"; id INTERFACE_OPTIONS;winstyle "Red Button"; }
window { class "button"; obs 0,1; offset 0,8; border; title "Credits"; id INTERFACE_CREDITS;winstyle "Red Button"; }
window { class "button"; obs 0,1; offset 0,8; border; title "Exit"; id INTERFACE_EXIT_GAME; winstyle "Red Button"; }


/*window { class "list"; pos 100, 100, 200, 200; winsize 192,280; border; invborder; backcolor 4292861919; 
//sc_image c_vscroll_button0  "resources\yellow.t"; 
//sc_imagea c_vscroll_button0  "resources\white.t";
//sc_imagemo c_vscroll_button0  "resources\2.t";
//sc_image c_vscrollslider  "resources\yellow.t"; 
//sc_imagea c_vscrollslider  "resources\white.t";
//sc_imagemo c_vscrollslider  "resources\2.t";
vscroll;
vscroll_buttons;
//vscroll_bw 8;
font "resources\fonts\Verdana_30_bold.fd";
vscroll_buttons;
hscroll;
hscroll_buttons;
vcr 2000,2000;
} */

window { class "vdwndstd"; pos 500,416,320,30; id INTERFACE_CREDITS;

hscroll;

hscroll_buttons;
hscroll_bw 32;
hscroll_bs 20;

//sc_image c_back  "resources\Menu\vslider_stripe.t";
//sc_image c_scrollback  "resources\Menu\vslider_stripe.t";

sc_image c_hscrollslider  "resources\white.t";
sc_imagemo c_hscrollslider  "resources\yellow.t";

sc_image c_hscroll_button0 "resources\menu\vslider_arrowup.t";
sc_imagemo c_hscroll_button0 "resources\menu\vslider_arrowup_mo.t";

sc_image c_hscroll_button1 "resources\menu\vslider_arrowdn.t";
sc_imagemo c_hscroll_button1 "resources\menu\vslider_arrowdn_mo.t";

sc_color c_text 4294967295;
//font_color 4294967295; 


//sc_image c_scrollback  "resources\Menu\btn_play.t"; 
//sc_image c_scrollslider  "resources\Menu\btn_play.t"; 
//sc_image c_back "resources\Menu\btn_play.t"; 

//vcr 1000,20; 
 vcr 1000,1000;
//id INTERFACE_SLIDER_MUSICVOL; 
}