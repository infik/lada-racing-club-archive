// Geometry Objects Group Properties Window Resource Script
#include "NeotankDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	title 	"Neotank Connection";
	font	"default";
	pos 	100,100,308,168;
	color	120,120,120;
	//closeicon;
	caption;
	border;
	movelock;
	center;
}

// Childs

window
{
	class	"vdwndstd";
	pos 	205,12,64,64;
	tex_background "resources\icon_connecting.t";
//	id	RID_TANKCONNECTION_PROGRESSIMAGE;
}

window
{
	class	"text";
	title	" Account ID and Password";
	pos 	0,2,155,20;
	//offsetbysize 0,1; offset 0,10;
}

window
{
	class	"edit";
	title	"";
	offsetbysize 0,1; offset 0,2;
	id GUIID_NEO_LOGIN_ACCOUNT;
	border;
}
window
{
	class	"edit";
	title	"";
	offsetbysize 0,1; offset 0,2;
	id GUIID_NEO_LOGIN_PASSWORD;
	border;
	secure;
}


window
{
	class	"checkbox";
	title	"Remember";
	offsetbysize 0,1; offset 0,2;
//	id	RID_TANKCONNECTION_REMEMBERPROFILE;
}


window
{
	class	"button";
	title	"Login";
	offsetbysize 0,1; offset 0,10;
	winsize 150,20;
	id GUIID_NEO_LOGIN_LOGIN;
	border;
}

window
{
	class	"button";
	title	"Quit";
	offsetbysize 1,0; offset 2,0;
	id	GUIID_NEO_LOGIN_EXIT;
	border;
}
