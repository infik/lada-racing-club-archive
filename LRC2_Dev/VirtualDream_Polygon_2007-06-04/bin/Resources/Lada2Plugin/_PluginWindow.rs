#include "PluginDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,0,400,80;
	closeicon; caption; border; center;
	//nostdbackground;
	title "Plugin Demo";

}

window { class "button"; pos 2,2,392,24; title "Start Demo"; border; id PLUGINGUIID_START;}
window { class "button"; obs 0,1; offset 0,2; title "Exit"; border; id PLUGINGUIID_EXIT;}
