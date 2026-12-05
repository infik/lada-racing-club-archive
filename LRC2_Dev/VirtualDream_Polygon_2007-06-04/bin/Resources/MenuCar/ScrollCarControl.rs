#include "UserDefines.h"

window 
{
	class	"vdwndstd";
	pos 	0,0,200,200;
	winstyle "Scroll"; 
}

window
{
	class	"button";
	title 	"Управление";
	pos 	2,2,192,20;
	flip;
	winstyle "Button"; 
font "resources\fonts\Microsoft Sans Serif_16.tga"; 
}

window { class "checkbox"; title "Подруливание";				
nostdbackground;
obs 0,1; xpos 0; offset 2,2; xpos 2; winsize 192,20;	id SCROLL_ID_CAR_CONTROL_STEERING_HELPER; }
