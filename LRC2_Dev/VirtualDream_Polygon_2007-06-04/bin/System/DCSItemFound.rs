// VD Window Resource Script
#include "DCSDefines.h"

// First Window - Main

window 
{
	class	"vdwndstd";
	pos 	0,0,512,512;
	//nostdbackground;
	//tex_background "resources\\interface\\interface_battle_victory.t";
	tex_background "resources\\interface\\items\\item_silver_chest.t";
	center;
	nobackfiltering;
}
//window { class "button"; pos 0,226,256,30;  border; title "Return To World Map"; id DCSGUIID_ARENACOMMAND_EXIT; }
window { class	"vdwndstd"; pos 128,64,256,256; border; invborder; backcolor 0; id DCSGUIID_ITEM_FOUND_IMAGE;tex_background "resources\\interface\\items\\item_lutny.t"; }
window { class "button"; pos 134,447,256,64;  id DCSGUIID_ITEM_FOUND_CLOSE; tex_background "resources\\interface\\arena\\return.t"; }

/*
window 
{
	class	"vdwndstd";
	title 	"New Item";
	pos 	0,0,700,256;
	center;
	border;
	caption;
	winstyle "DCS Window";
	//tex_background "resources\\interface\\map\\interface_map_minimap.t";
	//nobackfiltering;
}

window { class	"vdwndstd"; pos 0,0,170,170; border; invborder; backcolor 0; id DCSGUIID_ITEM_FOUND_IMAGE;tex_background "resources\\interface\\items\\item_lutny.t"; }
window { class	"text"; pos 130,0,500,150; nostdbackground; id DCSGUIID_ITEM_FOUND_TEXT; }
window { class	"button"; title "Close"; pos 580,145,50,20; border; id DCSGUIID_ITEM_FOUND_CLOSE; winstyle "DCS Light Button"; }
*/