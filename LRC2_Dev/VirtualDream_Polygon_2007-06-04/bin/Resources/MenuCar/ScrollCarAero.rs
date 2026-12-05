#include "UserDefines.h"

window 
{
	class	"vdwndstd";
//	title 	"Car Aero";
//	title 	"Аэродинамика";
	pos 	0,0,200,200;
//	border;
	winstyle "Scroll"; 
//	nostdbackground;
}

window
{
	class	"button";
//	title 	"Car Aero";
	title 	"Аэродинамика";
	pos 	2,2,192,20;
//	border;
	flip;
	winstyle "Button"; 
font "resources\fonts\Microsoft Sans Serif_16.tga"; 
}

window { class "text";	title "Аэродинам. сопротивление";				
font "resources\fonts\Microsoft Sans Serif_16.tga"; 
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 192,20; }
window { class "edit";                          
obs 0,1; offset 0,2; winsize 192,20;  border; id SCROLL_ID_CAR_AERO_CX; }

window { class "text";	title "Площадь сопротивления";				
font "resources\fonts\Microsoft Sans Serif_16.tga"; 
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 192,20; }
window { class "edit";                          
obs 0,1; offset 0,2; winsize 192,20;  border; id SCROLL_ID_CAR_AERO_SX; }

window { class "text";	title "Прижимная сила";	
font "resources\fonts\Microsoft Sans Serif_16.tga"; 
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 192,20; }
window { class "text";	title "На передней оси";	
font "resources\fonts\Microsoft Sans Serif_16.tga"; 
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 120,20; }
window { class "edit";                          
obs 1,0; offset 0,2; winsize 70,20;  border; id SCROLL_ID_CAR_AERO_FRONT_DOWNFORCE; }

window { class "text";	title "На задней оси";	
font "resources\fonts\Microsoft Sans Serif_16.tga"; 
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 120,20; }
window { class "edit";                          
obs 1,0; offset 0,2; winsize 70,20;  border; id SCROLL_ID_CAR_AERO_REAR_DOWNFORCE; }