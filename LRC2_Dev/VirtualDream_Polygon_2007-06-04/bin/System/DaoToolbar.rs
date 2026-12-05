#include "DaoDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	2,2,406,34;
	nostdbackground;
	id DAOGUIID_TOOLBAR;

}

window { class "button"; pos 0,0,32,32; tex_background "Resources\\Dao\\icon_blank.t";	id DAOGUIID_TOOLBAR_NEW; tips "Clear"; }
window { class "button"; offset 34,0; tex_background "Resources\\Dao\\icon_load.t";	id DAOGUIID_TOOLBAR_LOAD;tips "Load Dao file"; }
window { class "button"; offset 34,0; tex_background "Resources\\Dao\\icon_save.t";	id DAOGUIID_TOOLBAR_SAVE;tips "Save Dao file"; }
window { class "button"; offset 34,0; tex_background "Resources\\Dao\\icon_save_us.t";	id DAOGUIID_TOOLBAR_SAVEAS;tips "Save Dao file As..."; }
window { class "button"; offset 34,0; tex_background "Resources\\Dao\\icon_save_to_server.t";	id DAOGUIID_TOOLBAR_SAVE_SERVERIMAGE;tips "Save Dao Server file"; }
window { class "button"; offset 34,0; tex_background "Resources\\Dao\\icon_brush.t";	id DAOGUIID_TOOLBAR_BRUSH;tips "Brush"; }
window { class "button"; offset 34,0; tex_background "Resources\\Dao\\icon_pencil.t";	id DAOGUIID_TOOLBAR_PEN; tips "Pen";}
window { class "button"; offset 34,0; tex_background "Resources\\Dao\\icon_eraser.t";	id DAOGUIID_TOOLBAR_ERASER;tips "Eraser"; }
window { class "button"; offset 34,0; tex_background "Resources\\Dao\\icon_color_picker.t"; id DAOGUIID_TOOLBAR_COLORPICKER;tips "Color Selector"; }
window { class "button"; offset 34,0; tex_background "Resources\\Dao\\icon_load_background.t"; id DAOGUIID_TOOLBAR_LOADBACKGROUNDIMAGE;tips "Load background image"; }
window { class "button"; offset 34,0; tex_background "Resources\\Dao\\icon_restore.t"; id DAOGUIID_TOOLBAR_LOAD_SERVER_SESSION; tips "Load server image file"; }
window { class "button"; offset 34,0; tex_background "Resources\\Dao\\icon_key.t"; id DAOGUIID_TOOLBAR_SET_SESSION_PASSWORD; tips "Set room password"; }
window { class "button"; offset 34,0; tex_background "Resources\\Dao\\icon_exit_paint_mode.t"; id DAOGUIID_TOOLBAR_PAINTER_MODE_CANCEL;tips "Exit Paint Mode"; }
