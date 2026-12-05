#include "DcsDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,0,410,490;
	center; border; caption;
	title "Item Info";
	winstyle "Red Button";
}

window { class "vdwndstd"; pos 0,0,64,64; tex_background "resources\\interface_mini_map.t"; id DCSGUIID_MAP_ITEMINFOWND_ICON; }
window { class "text"; pos 0,64,64,64; text "Text!"; nostdbackground; id DCSGUIID_MAP_ITEMINFOWND_TEXT; }
window { class "button"; obs 0,1; offset 170,3; winsize 100,40; title "Open"; border; id DCSGUIID_MAP_ITEMINFOWND_OPEN; winstyle "Blue Button";}
window { class "button"; obs 1,0; offset 2,0; title "Cancel"; border; id DCSGUIID_MAP_ITEMINFOWND_CANCEL; winstyle "White Button";}
                   