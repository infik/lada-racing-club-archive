// VD Window Resource Script
#include "DCSDefines.h"

#define BUTTONSIZE	60

// First Window - Main
window 
{
	class	"vdwndstd";
	//pos 	0,0,195,130;
	pos 	0,0,65,130;
	nostdbackground;
	//tex_background "resources\\interface_right_buttons.t";
}

window { class "button"; pos 0,0,BUTTONSIZE,BUTTONSIZE; offset 0,0; id DCSGUIID_ARENACOMMAND_WAIT; tex_background "resources\interface\icons\def128.t"; }
window { class "button"; pos 0,0,BUTTONSIZE,BUTTONSIZE; offset 0,65; id DCSGUIID_ARENACOMMAND_AUTO;tex_background "resources\interface\icons\alt_attack.t"; }

/*window { class "button"; pos 0,0,BUTTONSIZE,BUTTONSIZE; offset 0,0; id DCSGUIID_ARENACOMMAND_WAIT; tex_background "resources\interface\icons\def128.t"; }
window { class "button"; pos 0,0,BUTTONSIZE,BUTTONSIZE; offset 65,0; id DCSGUIID_ARENACOMMAND_CARD;tex_background "resources\interface\icons\use_cards2.t"; }
window { class "button"; pos 0,0,BUTTONSIZE,BUTTONSIZE; offset 130,0; id DCSGUIID_ARENACOMMAND_ITEM;tex_background "resources\interface\icons\use.t"; }

window { class "button"; pos 0,0,BUTTONSIZE,BUTTONSIZE; offset 0,65; id DCSGUIID_ARENACOMMAND_ALT_ATTACK;tex_background "resources\interface\icons\attack.t"; }
window { class "button"; pos 0,0,BUTTONSIZE,BUTTONSIZE; offset 65,65; id DCSGUIID_ARENACOMMAND_RETREAT;tex_background "resources\interface\icons\fall back.t"; }
window { class "button"; pos 0,0,BUTTONSIZE,BUTTONSIZE; offset 130,65; id DCSGUIID_ARENACOMMAND_AUTO;tex_background "resources\interface\icons\alt_attack.t"; }
*/

/*
window { class "button"; pos 0,0,BUTTONSIZE,BUTTONSIZE; offset 0,130; border; id DCSGUIID_CONTROLBUTTON_2x0; }
window { class "button"; pos 0,0,BUTTONSIZE,BUTTONSIZE; offset 65,130; border; id DCSGUIID_CONTROLBUTTON_2x1; }
window { class "button"; pos 0,0,BUTTONSIZE,BUTTONSIZE; offset 130,130; border; title "AUTO";id DCSGUIID_ARENACOMMAND_AUTO; }
*/