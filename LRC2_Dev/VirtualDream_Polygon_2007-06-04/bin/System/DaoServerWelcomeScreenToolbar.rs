#include "DaoDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,0,20,20;
	nostdbackground;
	id DAOGUIID_TOOLBAR;

}

window { class "button"; tex_background "Resources\\Dao\\icon_active_room_list.t";	
	id DAOGUIID_TOOLBAR_SERVER_ROOMS; tips "Active rooms list"; 	}

//window { class "button"; tex_background "Resources\\Dao\\icon_gallery.t";	
//	id DAOGUIID_TOOLBAR_SERVER_GALLEREY; tips "Gallery"; }

window { class "button"; tex_background "Resources\\Dao\\icon_users_list.t";	
	id DAOGUIID_TOOLBAR_SERVER_USERS; tips "Users list"; }

window { class "button"; tex_background "Resources\\Dao\\icon_logout.t";	
	id DAOGUIID_TOOLBAR_SERVER_LOGOUT; tips "Logout"; }


                       