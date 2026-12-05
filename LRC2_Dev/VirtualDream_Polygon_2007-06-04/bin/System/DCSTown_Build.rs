// VD Window Resource Script
#include "DCSDefines.h"

// First Window - Main

#define BUTTONSIZE_X	128
#define BUTTONSIZE_Y	192
#define BX_OFFSET	30

window 
{
	class	"vdwndstd";
	title 	"Town Build Menu";
	pos 	0,45,1280,979;
	tex_background "resources\interface\int_town_back.t";
}

window { class "button"; pos BX_OFFSET,40,BUTTONSIZE_X,BUTTONSIZE_Y; flip; border; id DCSGUIID_ITOWN_BUILDTREE0; winstyle "DCS Light Button 2"; }
window { class "button"; offset 200,0; flip; border; id DCSGUIID_ITOWN_BUILDTREE1; winstyle "DCS Light Button 2"; }

window { class "button"; pos BX_OFFSET,240,BUTTONSIZE_X,BUTTONSIZE_Y; flip; border; id DCSGUIID_ITOWN_BUILDTREE2; winstyle "DCS Light Button 2"; }
window { class "button"; offset 200,0;; flip; border; id DCSGUIID_ITOWN_BUILDTREE3; winstyle "DCS Light Button 2"; }

window { class "button"; pos BX_OFFSET,480,BUTTONSIZE_X,BUTTONSIZE_Y; flip; border; id DCSGUIID_ITOWN_BUILDTREE4; winstyle "DCS Light Button 2"; }
window { class "button"; offset 200,0; flip; border; id DCSGUIID_ITOWN_BUILDTREE5; winstyle "DCS Light Button 2"; }

window { class "button"; pos BX_OFFSET,680,BUTTONSIZE_X,BUTTONSIZE_Y; flip; border; id DCSGUIID_ITOWN_BUILDTREE6; winstyle "DCS Light Button 2"; }
window { class "button"; offset 200,0; flip; border; id DCSGUIID_ITOWN_BUILDTREE7; winstyle "DCS Light Button 2"; }

window { class	"vdwndstd"; tex_background "resources\interface\towns\towns_tries.t"; pos 66,120,256,256;}
window { class	"vdwndstd"; tex_background "resources\interface\towns\towns_tries.t"; pos 66,560,256,256;}

window { class	"vdwndstd"; title "Tree Line Marker"; pos 800,50,1,1; nostdbackground; id DCSGUIID_ITOWN_BUILDTREE_BACK;}

window { class	"vdwndstd"; title "Buiding Help Line Image Marker"; pos 10,900,1,1; nostdbackground; id DCSGUIID_ITOWN_HELP_LINE_BACK;}

window { class	"vdwndstd"; pos 10,900,50,70; id DCSGUIID_ITOWN_HELP_LINE_IMAGE;}
window { class	"text"; pos 80,900,1000,70; /*nostdbackground;*/ id DCSGUIID_ITOWN_HELP_LINE_TEXT;}
window { class "button"; pos 1100,900,120,50; title "Build"; border; id DCSGUIID_ITOWN_BUILD_BUY; winstyle "DCS Light Button 2"; }