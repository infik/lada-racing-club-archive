#include "UserDefines.h"

window 
{
	class	"vdwndstd";
//	title 	"Car Brakes";
//	title 	"Тормозная система";
	pos 	0,0,200,160;
//	border;
	winstyle "Scroll"; 
//	nostdbackground;
}

window
{
	class	"button";
//	title 	"Car Brakes";
	title 	"Тормозная система";
font "resources\fonts\Microsoft Sans Serif_16.tga"; 
	pos 	2,2,192,20;
//	border;
	flip;
	winstyle "Button"; 
}

window { class "text";	title "Макс. прижимная сила";			
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 192,20; }
window { class "edit";								
obs 0,1; winsize 192,20; border;						id SCROLL_ID_CAR_BRAKES_MAX_TORQUE; }

window { class "text";	title "Тормозное усилие по осям";		
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 192,20; }

window 
{
  class	"vdwndstd";
  
  nostdbackground;
  
  hscroll;
  hscroll_buttons;
  hscroll_bw 20;
  hscroll_bs 16;

  vcr 3000,1000;
  
  obs 0,1; winsize 192,20;  id SCROLL_ID_CAR_BRAKES_FRONT_PERCENT;
}

//window { class "edit";								
//obs 0,1; winsize 192,20; border;						id SCROLL_ID_CAR_BRAKES_FRONT_PERCENT; }

window { class "checkbox"; title "Антиблокиров. система";				
nostdbackground;
obs 0,1; xpos 0; offset 2,2; xpos 2; winsize 192,20;	id SCROLL_ID_CAR_BRAKES_ABS; }

window { class "checkbox"; title "Контроль траектории";				
nostdbackground;
obs 0,1; xpos 0; offset 2,2; xpos 2; winsize 192,20;	id SCROLL_ID_CAR_BRAKES_TC; }