// VD Window Resource Script
#include "DCSDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,0,256,256;
	nostdbackground;
	//tex_background "resources\\interface_right_buttons.t";
}

window { class "button"; pos 0,0,64,64; offset 46,46; nobackfiltering;tex_background "resources\\interface_icon_next_unit_select.t";id DCSGUIID_CONTROLBUTTON_0x0; }
window { class "button"; pos 0,0,64,64; offset 109,46; nobackfiltering;tex_background "resources\\interface_icon_next_unit.t";id DCSGUIID_CONTROLBUTTON_1x0; }
window { class "button"; pos 0,0,64,64; offset 175,46; nobackfiltering; tex_background "resources\\icon_move_to_points.t";id DCSGUIID_CONTROLBUTTON_2x0; }

window { class "button"; pos 0,0,64,64; offset 46,109; nobackfiltering; nostdbackground;/*tex_background "resources\\icon_move_to_points.t";*/ id DCSGUIID_CONTROLBUTTON_0x1; }
window { class "button"; pos 0,0,64,64; offset 105,109; nobackfiltering; tex_background "resources\\icon_spellcards.t"; id DCSGUIID_CONTROLBUTTON_1x1; }
window { class "button"; pos 0,0,64,64; offset 175,109; nobackfiltering; tex_background "resources\\interface_icon_spell.t";id DCSGUIID_CONTROLBUTTON_2x1; }

window { class "button"; pos 0,0,64,64; offset 46,167; nobackfiltering;nostdbackground; /*tex_background "resources\\icon_gryphon.t";*/id DCSGUIID_CONTROLBUTTON_0x2; }
window { class "button"; pos 0,0,64,64; offset 110,167; nobackfiltering;nostdbackground; /*tex_background "resources\\icon_gryphon.t";*/id DCSGUIID_CONTROLBUTTON_1x2; }
window { class "button"; pos 0,0,64,64; offset 190,190; nobackfiltering;tex_background "resources\\icon_next_turn.t";id DCSGUIID_CONTROLBUTTON_2x2; }