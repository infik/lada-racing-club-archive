#include "ScrollDefines.h"
#include "UserDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Properties";
	pos 	0,0,200,252;
	border;
}

window
{
	class	"button";
	title	"Reference Properties";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window { class "checkbox"; title "Auto Rename (Global)";	id SCROLL_ID_REFERENCE_AUTO_RENAME;		obs 0,1; offset 2,2; xpos 2; winsize 192,20; }
window { class "text";	   title "Type Name";                                                 		obs 0,1; offset 2,8; xpos 2; winsize 90,20; }
window { class "text";	   title "";						id SCROLL_ID_REFERENCE_TYPE_NAME;		obs 1,0; offset 0,2; winsize 100,20; border; }
window { class "list";										id SCROLL_ID_REFERENCE_TYPE_NAMES_LIST;	obs 0,1; offset 0,2; xpos 2; winsize 192,150; border; }