#include "UserDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	winsize 236,130;
	center;
	title "Гонка";
	closeicon; caption; border;
	winstyle "Page"; 
}

window {
 class "button"; title "Продолжить"; pos 2,10,200,30; border;
 font "resources\fonts\Microsoft Sans Serif_16.tga"; winstyle "Button"; id WINDOW_ID_CONTINUE_RACE;
}

window {
 class "button"; title "Отказаться"; obs 0,1; offset 0, 8; winsize 200,30; border;
 font "resources\fonts\Microsoft Sans Serif_16.tga"; winstyle "Button"; id WINDOW_ID_CANCEL_RACE;
}