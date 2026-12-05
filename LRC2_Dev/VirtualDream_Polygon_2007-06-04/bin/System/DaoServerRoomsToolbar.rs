#include "DaoDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,0,20,20;
	nostdbackground;
	id DAOGUIID_TOOLBAR;

}

window { class "button"; pos 0,0,32,32; tex_background "Resources\\Dao\\icon_join_room.t";	
	id DAOGUIID_TOOLBAR_SERVER_ROOM_JOIN; tips "Join room"; 	}

window { class "button"; tex_background "Resources\\Dao\\icon_new_room.t";	
	id DAOGUIID_TOOLBAR_SERVER_ROOM_NEW; tips "New room"; }

window { class "button"; tex_background "Resources\\Dao\\icon_back.t";	
	id DAOGUIID_TOOLBAR_SERVER_ROOM_BACK; tips "Back"; }


                       