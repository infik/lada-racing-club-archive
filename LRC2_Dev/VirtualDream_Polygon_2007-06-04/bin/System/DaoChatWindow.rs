#include "DaoDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	pos 	0,0,1024,20;
	title "Chat";
	//closeicon;
	//caption;
	//border;
	id DAOGUIID_CHAT;

}

//window { class "list"; pos 0,0,1020,120;border; invborder; id DAOGUIID_CHATMESSAGESLIST; }
window { class "edit"; pos 0,0,900,20; border; invborder; lalign; id DAOGUIID_CHATMESSAGEEDIT; }
//window { class "button"; pos 0,902,120,20; title "Say"; id DAOGUIID_CHATMESSAGESAY; }


                       