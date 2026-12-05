#include "DCSUnitInterface.h"


// First Window - Main
#define YOFFSET1	2
#define YOFFSET2	2

window 
{
	class	"vdwndstd";
	title 	"Char";
	pos 	0,0,1600,1200;
	id DCSUNITINT_MAINWINDOW;
	nostdbackground;
}

window 
{
	class	"vdwndstd";
	title 	"Char beck left";
	pos 	0,0,512,1024;
	tex_background "resources\interface\character\interface_character_left_background.t";
	nobackfiltering;
}


// левая 

window { class "edit"; title "Character Name"; pos 92,56,226,20; border;invborder; id DCSUNITINT_CHARNAME;}
window { class "progress"; pos 86,90,232,16; border; invborder; id DCSUNITINT_EXP_PROGRESS;}
window { class "text"; title "0/0"; pos 146,90,104,16; id DCSUNITINT_EXP;}

window { class "text"; title "0"; pos 232,268,68,20; id DCSUNITINT_HP;}
window { class "text"; title "0"; obs 0,1; offset 0,10; winsize 68,20; id DCSUNITINT_ATCK;}
window { class "text"; title "0"; obs 0,1; offset 0,10; winsize 68,20; id DCSUNITINT_MATACK;}
window { class "text"; title "0"; obs 0,1; offset 0,10; winsize 68,20; id DCSUNITINT_ACC;}
window { class "text"; title "0"; obs 0,1; offset 0,10; winsize 68,20; id DCSUNITINT_EVA;}
window { class "text"; title "0"; obs 0,1; offset 0,10; winsize 68,20; id DCSUNITINT_DEF;}


window { class "wndrose"; pos 102,484,170,170; id DCSUNITINT_RESISTROSE; 
	tex_background "resources\interface\character\interface_character_resistances_back.t";}

window { class "wnddcsparty"; nostdbackground;  pos 60,116,256,132; id DCSUNITINT_PARTY;}


window { class "text"; title "0"; pos 252,740,52,18; id DCSUNITINT_VIT; }
window { class "button"; title "+"; obs 1,0; offset 4,0; winsize 43,18; id DCSUNITINT_VIT_UP; }
window { class "text"; title "0"; obs 0,1; xpos 252; offset 0,12; winsize 52,18; id DCSUNITINT_STR;}
window { class "button"; title "+"; obs 1,0; offset 4,0; winsize 43,18; id DCSUNITINT_STR_UP; }
window { class "text"; title "0"; obs 0,1; xpos 252; offset 0,12; winsize 52,18; id DCSUNITINT_DEX;}
window { class "button"; title "+"; obs 1,0; offset 4,0; winsize 43,18; id DCSUNITINT_DEX_UP; }
window { class "text"; title "0"; obs 0,1; xpos 252; offset 0,12; winsize 52,18; id DCSUNITINT_INT;}
window { class "button"; title "+"; obs 1,0; offset 4,0; winsize 43,18; id DCSUNITINT_INT_UP; }
window { class "text"; title "0"; obs 0,1; xpos 252; offset 0,12; winsize 52,18; id DCSUNITINT_AGI;}
window { class "button"; title "+"; obs 1,0; offset 4,0; winsize 43,18; id DCSUNITINT_AGI_UP; }
window { class "text"; title "0"; obs 0,1 xpos 252;; offset 0,12; winsize 52,18; id DCSUNITINT_LUCK;}
window { class "button"; title "+"; obs 1,0; offset 4,0; winsize 43,18; id DCSUNITINT_LUCK_UP; }
window { class "text"; title "0"; obs 0,1 xpos 252;; offset 0,12; winsize 52,18; id DCSUNITINT_INI;}
window { class "button"; title "+"; obs 1,0; offset 4,0; winsize 43,18; id DCSUNITINT_INI_UP; }

window { class "text"; title "0"; pos 362,962,56,18;id DCSUNITINT_FREEPOINTS; }







// центральная 

window { class "vdwndstd"; pos 512,893,256,128; nobackfiltering; tex_background "resources\interface\character\interface_character_zoom_rotate.t";}

window { class "button"; pos 523,973,64,64; nobackfiltering; sc_image c_back "resources\interface\character\interface_character_rotate_left_button.t"; sc_imagemo c_back "resources\interface\character\interface_character_rotate_left_button_mouseover.t"; sc_imagea c_back "resources\interface\character\interface_character_rotate_left_button_mouseon.t"; id DCSUNITINT_CAMERAROTATE_L; }
window { class "button"; pos 694,973,64,64; nobackfiltering; sc_image c_back "resources\interface\character\interface_character_rotate_right_button.t"; sc_imagemo c_back "resources\interface\character\interface_character_rotate_right_button_mouseover.t"; sc_imagea c_back "resources\interface\character\interface_character_rotate_right_button_mouseon.t"; id DCSUNITINT_CAMERAROTATE_R; }
window { class "button"; pos 581,917,64,64; nobackfiltering; sc_image c_back "resources\interface\character\interface_character_zoom_in.t"; sc_imagemo c_back "resources\interface\character\interface_character_zoom_in_mouseover.t"; sc_imagea c_back "resources\interface\character\interface_character_zoom_in_mouseon.t"; id DCSUNITINT_CAMERA_ZOOM_OUT; }
window { class "button"; pos 637,917,64,64; nobackfiltering; sc_image c_back "resources\interface\character\interface_character_zoom_out.t"; sc_imagemo c_back "resources\interface\character\interface_character_zoom_out_mouseover.t"; sc_imagea c_back "resources\interface\character\interface_character_zoom_out_mouseon.t"; id DCSUNITINT_CAMERA_ZOOM_IN; }




// правая

window 
{
	class	"vdwndstd";
	title 	"Char beck right";
	pos 	768,0,512,1024;
	tex_background "resources\interface\character\interface_character_right_background.t";
	nobackfiltering;
}

window { class	"button"; title	"Sort"; pos 1132,32,48,48; border; id DCSUNITINT_SORT;}
window { class	"button"; title	"Close"; obs 1,0; border;  id DCSUNITINT_CLOSE;}

window { class "dsinventory"; pos 0,0,2000,2000; winstyle "DCS Menu Button"; id DCSUNITINT_SLOTS;}




/*


window { class "text"; title "HP"; pos 60,150,160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSUNITINT_HP_SEQUIP; winstyle "DCS Menu Button";}

window { class "text"; title "ATCK"; obs 0,1; offset 0,YOFFSET1; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSUNITINT_ATCK_SEQUIP; winstyle "DCS Menu Button";}

window { class "text"; title "M.ATCK"; obs 0,1; offset 0,YOFFSET1; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSUNITINT_MATACK_SEQUIP; winstyle "DCS Menu Button";}

window { class "text"; title "ACC"; obs 0,1; offset 0,YOFFSET1; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSUNITINT_ACC_SEQUIP; winstyle "DCS Menu Button";}

window { class "text"; title "EVA"; obs 0,1; offset 0,YOFFSET1; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSUNITINT_EVA_SEQUIP; winstyle "DCS Menu Button";}

window { class "text"; title "DEF"; obs 0,1; offset 0,YOFFSET1; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSUNITINT_DEF_SEQUIP; winstyle "DCS Menu Button";}

window { class "text"; title "M.DEF"; obs 0,1; offset 0,YOFFSET1; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; winsize 60,43; id DCSUNITINT_MDEF; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSUNITINT_MDEF_SEQUIP; winstyle "DCS Menu Button";}

window { class "text"; title "AP"; obs 0,1; offset 0,YOFFSET1; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; winsize 60,43; id DCSUNITINT_AP; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSUNITINT_AP_SEQUIP; winstyle "DCS Menu Button";}

window { class "text"; title "VIT"; obs 0,1; offset 0,48; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSUNITINT_VIT_SEQUIP; winstyle "DCS Menu Button";}

window { class "text"; title "STR"; obs 0,1; offset 0,YOFFSET2; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSUNITINT_STR_SEQUIP; winstyle "DCS Menu Button";}

window { class "text"; title "DEX"; obs 0,1; offset 0,YOFFSET2; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSUNITINT_DEX_SEQUIP; winstyle "DCS Menu Button";}

window { class "text"; title "INT"; obs 0,1; offset 0,YOFFSET2; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSUNITINT_INT_SEQUIP; winstyle "DCS Menu Button";}

window { class "text"; title "AGI"; obs 0,1; offset 0,YOFFSET2; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSUNITINT_AGI_SEQUIP; winstyle "DCS Menu Button";}

window { class "text"; title "INI"; obs 0,1; offset 0,YOFFSET2; xpos 60; winsize 160,43; winstyle "DCS Menu Button";}
window { class "text"; title "0"; obs 1,0; offset 4,0; id DCSUNITINT_INI_SEQUIP; winstyle "DCS Menu Button";}




window { class "text"; title ""; vertop; pos 100, 940, 1100, 60; id DCSUNITINT_ITEM_COMMENT; } //winstyle "DCS Menu Button";


*/