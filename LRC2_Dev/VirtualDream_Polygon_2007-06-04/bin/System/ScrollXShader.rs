#include "ScrollDefines.h"
#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"XShader";
	pos 	0,0,200,486;
	border;
}
window
{
	class	"button";
	title	"XShader";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window { class "list"; obs 0,1; offset 0,2; winsize 192,196; border; invborder; backcolor 4292861919; id SCROLL_ID_XSHADERSLIST; }
window { class "button"; title "Set"; obs 0,1; offset 0,2; winsize 96,20; border; id SCROLL_XSHADERSET; }
window { class "button"; title "Clear"; obs 1,0; border; id SCROLL_XSHADERCLEAR; }
window { class "text"; obs 0,1; offset 0,2; xpos 2; winsize 192,20; border; invborder; backcolor 4292861919; id SCROLL_XSHADERSNAME; }
window { class "text"; title "Shader Parameters"; obs 0,1; offset 0,2; xpos 2; winsize 192,20;}
window { class "list"; obs 0,1; offset 0,2; winsize 192,96; border; invborder; backcolor 4292861919; id SCROLL_ID_XSHADER_PARAMS; }

window { class "text";	title "Technique";			
nostdbackground;
obs 0,1; xpos 2; offset 2,6; winsize 90,20; }
window { class "droplist"; obs 1,0; offset 0,2; winsize 100,20; border; id SCROLL_XSHADER_TECHNICS;}

window { class "button"; title "Set Effect"; obs 0,1; xpos 2; offset 0,2; winsize 192,20; border; id SCROLL_XSHADER_SET_EFFECT; }
window { class "button"; title "Reload Effect"; obs 0,1; offset 0,2; winsize 192,20; border; id SCROLL_XSHADER_RELOAD_EFFECT; }
window { class "button"; title "Customize Effect"; obs 0,1; offset 0,2; winsize 192,20; border; id SCROLL_XSHADER_CUSTOMIZE_EFFECT; }
