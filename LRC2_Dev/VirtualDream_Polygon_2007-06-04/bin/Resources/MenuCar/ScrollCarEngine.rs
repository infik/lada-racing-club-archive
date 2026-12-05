#include "UserDefines.h"

window 
{
	class	"vdwndstd";
//	title 	"Car Engine";
//	title 	"Двигатель";
//	pos 	0,0,200,124;
	pos 	0,0,200,100;
//	border;
	winstyle "Scroll"; 
//	nostdbackground;
}

window
{
	class	"button";
//	title 	"Car Engine";
	title 	"Двигатель";
font "resources\fonts\Microsoft Sans Serif_16.tga"; 
	pos 	2,2,192,20;
//	border;
	flip;
	winstyle "Button"; 
}


window { class "text";	title "Макс. крутящий момент";			
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 192,20; }
window { class "edit";								
obs 0,1; winsize 192,20; border;	id SCROLL_ID_CAR_ENGINE_MAX_TORQUE; }

window { class "text";	title "При об/мин";		
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 100,20; }
window { class "edit";								
obs 1,0; winsize 90,20; border;	id SCROLL_ID_CAR_ENGINE_MAX_TORQUE_RPM; }