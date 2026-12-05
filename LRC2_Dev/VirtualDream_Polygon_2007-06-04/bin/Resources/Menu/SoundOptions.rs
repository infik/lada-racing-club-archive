#include "UserDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,0,1024,768;
	tex_background "resources\Menu\soundopt_bkg.t";
}

window { class "vdwndstd"; pos 510,386,320,50; 

nostdbackground;

hscroll;
hscroll_buttons;
hscroll_bw 24;
hscroll_bs 16;

//sc_image c_back  "resources\Menu\hslider_stripe.t";
sc_image c_scrollback  "resources\Menu\hslider_stripe.t";

sc_image c_hscrollslider  "resources\Menu\hslider_pimp.t";
//sc_imagemo c_hscrollslider  "resources\Menu\hslider_pimp_mo.t";

sc_image c_hscroll_button0 "resources\Menu\hslider_arrow_left.t";
sc_imagemo c_hscroll_button0 "resources\Menu\hslider_arrow_left_mo.t";

sc_image c_hscroll_button1 "resources\Menu\hslider_arrow_right.t";
sc_imagemo c_hscroll_button1 "resources\Menu\hslider_arrow_right_mo.t";

//sc_color c_text 4294967295;
//font_color 4294967295; 


//sc_image c_scrollback  "resources\Menu\btn_play.t"; 
//sc_image c_scrollslider  "resources\Menu\btn_play.t"; 
//sc_image c_back "resources\Menu\btn_play.t"; 

//vcr 1000,20; 
 vcr 3000,1000;
id INTERFACE_SLIDER_MUSICVOL; 
}



window { class "vdwndstd"; pos 510,586,320,50; 

nostdbackground;

hscroll;
hscroll_buttons;
hscroll_bw 24;
hscroll_bs 16;

//sc_image c_back  "resources\Menu\hslider_stripe.t";
sc_image c_scrollback  "resources\Menu\hslider_stripe.t";

sc_image c_hscrollslider  "resources\Menu\hslider_pimp.t";
//sc_imagemo c_hscrollslider  "resources\Menu\hslider_pimp_mo.t";

sc_image c_hscroll_button0 "resources\Menu\hslider_arrow_left.t";
sc_imagemo c_hscroll_button0 "resources\Menu\hslider_arrow_left_mo.t";

sc_image c_hscroll_button1 "resources\Menu\hslider_arrow_right.t";
sc_imagemo c_hscroll_button1 "resources\Menu\hslider_arrow_right_mo.t";

//sc_color c_text 4294967295;
//font_color 4294967295; 


//sc_image c_scrollback  "resources\Menu\btn_play.t"; 
//sc_image c_scrollslider  "resources\Menu\btn_play.t"; 
//sc_image c_back "resources\Menu\btn_play.t"; 

//vcr 1000,20; 
 vcr 3000,1000;
id INTERFACE_SLIDER_SOUNDVOL; 
}

//window { class "slider3"; obs 0,1; offset 0,118; 
//id INTERFACE_SLIDER_SOUNDVOL; }
window { class "button"; pos 500,650,320,80; 
sc_image c_back "resources\Menu\btn_back.t";
sc_imagemo c_back "resources\Menu\btn_back_mo.t";
id INTERFACE_BACK;}

