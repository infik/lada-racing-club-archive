#include "DaoDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,0,20,20;
	nostdbackground;
	id DAOGUIID_TOOLBAR;

}

//window { class "button"; pos 0,0,32,32; tex_background "Resources\\Dao\\icon_online_mode.t";	
//	id DAOGUIID_TOOLBAR_ONLINE_MODE; tips "Online Mode"; 	}

window { class "button"; pos 0,0,32,32; tex_background "Resources\\Dao\\icon_online_mode.t";	
	id DAOGUIID_TOOLBAR_LOGIN; tips "Login"; }

window { class "button"; tex_background "Resources\\Dao\\icon_new_user_registration.t";	
	id DAOGUIID_TOOLBAR_REGISTER_NEW_USER; tips "New user registration"; }

window { class "button"; tex_background "Resources\\Dao\\icon_offline_mode.t";	
	id DAOGUIID_TOOLBAR_OFFLINE_MODE; tips "Offline Mode"; }

window { class "button"; tex_background "Resources\\Dao\\icon_exit.t";	
	id DAOGUIID_TOOLBAR_EXIT_PROGRAM; tips "Exit"; }

                       