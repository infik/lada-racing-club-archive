#include "UserDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,0,1024,768;
	tex_background "resources\Menu\opts_bkg.t";
//nobackfiltering;
}

window { class "button"; pos 500,350,320,80; 
sc_image c_back "resources\Menu\opts_btn_controls.t"; 
sc_imagemo c_back "resources\Menu\opts_btn_controls_mo.t"; 
id INTERFACE_CONTROLS; }
window { class "button"; obs 0,1; offset 0,1; 
sc_image c_back "resources\Menu\opts_btn_sound.t"; 
sc_imagemo c_back "resources\Menu\opts_btn_sound_mo.t"; 
id INTERFACE_SOUND_OPTIONS;}
window { class "button"; obs 0,1; offset 0,1; 
sc_image c_back "resources\Menu\opts_btn_video.t"; 
sc_imagemo c_back "resources\Menu\opts_btn_video_mo.t"; 
id INTERFACE_VIDEO_OPTIONS;}
window { class "button"; pos 500,650,320,80; 
sc_image c_back "resources\Menu\btn_mainmenu.t"; 
sc_imagemo c_back "resources\Menu\btn_mainmenu_mo.t"; 
id INTERFACE_BACK;}
