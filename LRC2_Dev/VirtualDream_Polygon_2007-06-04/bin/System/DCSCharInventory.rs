// VD Window Resource Script
#include "DCSDefines.h"

// First Window - Main
#define YOFFSET1	2
#define YOFFSET2	2

window 
{
	class	"vdwndstd";
	title 	"Inventory";
	pos 	0,0,1280,1024;
	tex_background "resources\interface\interface_character_menu.t";
//	nostdbackground;
//	nobackfiltering;
//	border;
//	caption;
//	closeicon;
//	center;
}

window { class	"button"; title	"A"; pos 932,32,48,48; border; id DCSGUIID_INVENTORY_ALL;}
window { class	"button"; title	"Weapon"; obs 1,0; border; id DCSGUIID_INVENTORY_WEAPON; }
window { class	"button"; title	"Armour"; obs 1,0; border; id DCSGUIID_INVENTORY_ARMOUR; }
window { class	"button"; title	"Acc"; obs 1,0; border; id DCSGUIID_INVENTORY_ACCESSORY; }
window { class	"button"; title	"Items"; obs 1,0; border; id DCSGUIID_INVENTORY_ITEMS; }
window { class	"button"; title	"Close"; obs 1,0; border;  id DCSGUIID_INVENTORY_CLOSE;}


window { class "button"; title "0/0"; pos 120,60,160,43; winstyle "DCS Menu Button"; id DCSGUIID_INVENTORY_EXP;}
window { class "edit"; title "Character Name"; pos 60,10,260,20; border;invborder; id DCSGUIID_INVENTORY_CHAR_NAME;}
window { class "progress"; pos 60,42,260,16; border; invborder; id DCSGUIID_INVENTORY_EXP_PROGRESS;}
window { class "button"; title "Drop"; pos 920,100,100,43; winstyle "DCS Menu Button"; id DCSGUIID_INVENTORY_DROP;}

window { class "button"; title "HP"; pos 60,150,160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; winsize 60,43; id DCSGUIID_INVENTORY_HP_VAL; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSGUIID_INVENTORY_HP_VAL_WITH_SELECTED_EQUIPMENT; winstyle "DCS Menu Button";}


window { class "button"; title "ATCK"; obs 0,1; offset 0,YOFFSET1; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; winsize 60,43; id DCSGUIID_INVENTORY_ATCK_VAL; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSGUIID_INVENTORY_ATCK_VAL_WITH_SELECTED_EQUIPMENT; winstyle "DCS Menu Button";}

window { class "button"; title "M.ATCK"; obs 0,1; offset 0,YOFFSET1; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; winsize 60,43; id DCSGUIID_INVENTORY_MATCK_VAL; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSGUIID_INVENTORY_MATCK_VAL_WITH_SELECTED_EQUIPMENT; winstyle "DCS Menu Button";}

window { class "button"; title "ACC"; obs 0,1; offset 0,YOFFSET1; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; winsize 60,43; id DCSGUIID_INVENTORY_ACC_VAL; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSGUIID_INVENTORY_HP_ACC_WITH_SELECTED_EQUIPMENT; winstyle "DCS Menu Button";}

window { class "button"; title "EVA"; obs 0,1; offset 0,YOFFSET1; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; winsize 60,43; id DCSGUIID_INVENTORY_EVA_VAL; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSGUIID_INVENTORY_EVA_VAL_WITH_SELECTED_EQUIPMENT; winstyle "DCS Menu Button";}

window { class "button"; title "DEF"; obs 0,1; offset 0,YOFFSET1; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; winsize 60,43; id DCSGUIID_INVENTORY_DEF_VAL; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSGUIID_INVENTORY_DEF_VAL_WITH_SELECTED_EQUIPMENT; winstyle "DCS Menu Button";}

window { class "button"; title "M.DEF"; obs 0,1; offset 0,YOFFSET1; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; winsize 60,43; id DCSGUIID_INVENTORY_MDEF_VAL; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSGUIID_INVENTORY_MDEF_VAL_WITH_SELECTED_EQUIPMENT; winstyle "DCS Menu Button";}

window { class "button"; title "AP"; obs 0,1; offset 0,YOFFSET1; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; winsize 60,43; id DCSGUIID_INVENTORY_AP_VAL; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSGUIID_INVENTORY_AP_VAL_WITH_SELECTED_EQUIPMENT; winstyle "DCS Menu Button";}


window { class "button"; title "VIT"; obs 0,1; offset 0,48; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; winsize 60,43; id DCSGUIID_INVENTORY_VIT_VAL; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSGUIID_INVENTORY_HP_VIT_WITH_SELECTED_EQUIPMENT; winstyle "DCS Menu Button";}
window { class "button"; title "+"; obs 1,0; offset 4,0; winsize 43,43; id DCSGUIID_INVENTORY_VIT_VAL_UP; winstyle "DCS Menu Button";}

window { class "button"; title "STR"; obs 0,1; offset 0,YOFFSET2; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; winsize 60,43; id DCSGUIID_INVENTORY_STR_VAL; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSGUIID_INVENTORY_STR_VAL_WITH_SELECTED_EQUIPMENT; winstyle "DCS Menu Button";}
window { class "button"; title "+"; obs 1,0; offset 4,0; winsize 43,43; id DCSGUIID_INVENTORY_STR_VAL_UP; winstyle "DCS Menu Button";}

window { class "button"; title "DEX"; obs 0,1; offset 0,YOFFSET2; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; winsize 60,43; id DCSGUIID_INVENTORY_DEX_VAL; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSGUIID_INVENTORY_DEX_VAL_WITH_SELECTED_EQUIPMENT; winstyle "DCS Menu Button";}
window { class "button"; title "+"; obs 1,0; offset 4,0; winsize 43,43; id DCSGUIID_INVENTORY_DEX_VAL_UP; winstyle "DCS Menu Button";}

window { class "button"; title "INT"; obs 0,1; offset 0,YOFFSET2; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; winsize 60,43; id DCSGUIID_INVENTORY_INT_VAL; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSGUIID_INVENTORY_INT_VAL_WITH_SELECTED_EQUIPMENT; winstyle "DCS Menu Button";}
window { class "button"; title "+"; obs 1,0; offset 4,0; winsize 43,43; id DCSGUIID_INVENTORY_INT_VAL_UP; winstyle "DCS Menu Button";}

window { class "button"; title "AGI"; obs 0,1; offset 0,YOFFSET2; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; winsize 60,43; id DCSGUIID_INVENTORY_AGI_VAL; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSGUIID_INVENTORY_AGI_VAL_WITH_SELECTED_EQUIPMENT; winstyle "DCS Menu Button";}
window { class "button"; title "+"; obs 1,0; offset 4,0; winsize 43,43; id DCSGUIID_INVENTORY_AGI_VAL_UP; winstyle "DCS Menu Button";}

window { class "button"; title "INI"; obs 0,1; offset 0,YOFFSET2; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; winsize 60,43; id DCSGUIID_INVENTORY_INI_VAL; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSGUIID_INVENTORY_INI_VAL_WITH_SELECTED_EQUIPMENT; winstyle "DCS Menu Button";}
window { class "button"; title "+"; obs 1,0; offset 4,0; winsize 43,43; id DCSGUIID_INVENTORY_INI_VAL_UP; winstyle "DCS Menu Button";}

window { class "text"; title "Points"; obs 0,1; offset 0,YOFFSET2; xpos 280; winsize 120,43; winstyle "DCS Menu Button";id DCSGUIID_INVENTORY_FREE_SKILL_POINTS;}

window { class "text"; title "Help Window"; 
	pos 40,940,1200,60; id DCSGUIID_INVENTORY_HELP_WINDOW; alpha 128;
	font "resources\fonts\Comic Sans MS_25_bold.fd"; font_color 4294967295; }

window { class "button"; title "L"; pos 425,820,43,43; id DCSGUIID_INVENTORY_CAMROTATELEFT; winstyle "DCS Menu Button";}
window { class "button"; title "R"; pos 850,820,43,43; id DCSGUIID_INVENTORY_CAMROTATERIGHT; winstyle "DCS Menu Button";}


