#include "ToolsDefines.h"
// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,0,410,540;
	center; border; caption;
	title "Save File As...";
	winstyle "Dao File Browser";

}
window { class "droplist"; pos 0,5,378,22; border; invborder; backcolor 4292861919; id TOOLS_ID_DIR_LIST; }
window { class "filebrowser"; pos 0,27,378,397; border; invborder; backcolor 4292861919; id TOOLS_ID_FILES_LIST; }
window { class "edit"; obs 0,1; offset 0,0; winsize 378,25; border; invborder; id TOOLS_ID_FILE_NAME_EDIT;}
window { class "button"; obs 0,1; offset 170,2; winsize 100,40; title "Save "; border; id TOOLS_ID_BUTTON_OK; winstyle "Blue Button"; }
window { class "button"; obs 1,0; offset 2,0; title "Cancel"; border; id TOOLS_ID_BUTTON_CANCEL; winstyle "Red Button";}
                   