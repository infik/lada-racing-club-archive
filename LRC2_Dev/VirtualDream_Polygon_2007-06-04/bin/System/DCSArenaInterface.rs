#include "DcsDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,0,1280,1024;
	nostdbackground;
}

//background
window { class "vdwndstd"; pos 0,0,512,1024; nobackfiltering; tex_background "resources\\interface\\character\\interface_character_left_background.t"; }
window { class "vdwndstd"; pos 512,0,256,64; nobackfiltering; tex_background "resources\\interface\\character\\interface_character_accesory_button.t"; }
window { class "vdwndstd"; pos 512,896,256,128; nobackfiltering; tex_background "resources\\interface\\character\\interface_character_zoom_rotate.t"; }
window { class "vdwndstd"; pos 768,0,512,1024; nobackfiltering; tex_background "resources\\interface\\character\\interface_character_right_background.t"; }

window { class	"button"; title	"Close"; obs 1,0; border;  id DCSGUIID_INVENTORY_CLOSE;}



//items
window { class "vdwndstd"; pos 924,754,64,128; nobackfiltering; tex_background "resources\\interface\\items\\item_green_potion.t"; }

// buttons
//window { class "button"; pos 928,50,256,64; title "Accesory"; winstyle "DCS Menu Button"; id DCSGUIID_MAIN_MENU_NEW_GAME; }
                   