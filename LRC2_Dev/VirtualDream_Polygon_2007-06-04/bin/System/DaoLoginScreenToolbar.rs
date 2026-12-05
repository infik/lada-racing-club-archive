#include "DaoDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,0,20,20;
	nostdbackground;
	id DAOGUIID_TOOLBAR;

}

window { class "button"; pos 0,0,32,32; tex_background "Resources\\Dao\\icon_login.t";	
	id DAOGUIID_TOOLBAR_LOGIN; tips "Login"; }

window { class "button"; tex_background "Resources\\Dao\\icon_new_user_registration.t";	
	id DAOGUIID_TOOLBAR_REGISTER_NEW_USER; tips "New user registration"; }

window { class "button"; tex_background "Resources\\Dao\\icon_cancel.t";	
	id DAOGUIID_TOOLBAR_LOGIN_SCREEN_CANCEL; tips "Cancel"; }

                       