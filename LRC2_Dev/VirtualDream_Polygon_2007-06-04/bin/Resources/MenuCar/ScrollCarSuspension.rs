#include "UserDefines.h"

window 
{
	class	"vdwndstd";
//	title 	"Car Suspension";
//	title 	"Подвеска";
//	pos 	0,0,200,720;
	pos 	0,0,200,900;
	winstyle "Scroll"; 
//	nostdbackground;
}

window
{
	class	"button";
//	title 	"Car Suspension";
	title 	"Подвеска";
font "resources\fonts\Microsoft Sans Serif_16.tga"; 
	pos 	2,2,192,20;
//	border;
	flip;
	winstyle "Button"; 
}


window { class "text";	title "Передняя";			
nostdbackground;
obs 0,1; xpos 2; offset 2,12; winsize 90,20; }

window { class "text";	title "Ход пружин";		
nostdbackground;
obs 0,1; xpos 2; offset 2,6; winsize 100,20; }

window 
{
  class	"vdwndstd";
  
  nostdbackground;
  
  hscroll;
  hscroll_buttons;
  hscroll_bw 20;
  hscroll_bs 16;

  vcr 1000,300;
  
  obs 1,0; winsize 90,20;  id SCROLL_ID_CAR_SUSPENSION_FRONT_SPRING_LEN;
}

//window { class "edit";                          
//obs 1,0; offset 0,2; winsize 90,20;  border; id SCROLL_ID_CAR_SUSPENSION_FRONT_SPRING_LEN; }

window { class "text";	title "Жесткость пружин";		
nostdbackground;
obs 0,1; xpos 2; offset 2,4; winsize 192,20; }

window 
{
  class	"vdwndstd";
  
  nostdbackground;
  
  hscroll;
  hscroll_buttons;
  hscroll_bw 20;
  hscroll_bs 16;

  vcr 3000,1000;
  
  obs 0,1; winsize 192,20;  id SCROLL_ID_CAR_SUSPENSION_FRONT_SPRING_COEF;
}

//window { class "edit";                          
//obs 0,1; offset 0,2; winsize 192,20;  border; id SCROLL_ID_CAR_SUSPENSION_FRONT_SPRING_COEF; }

window { class "text";	title "Стабилизатор устойчивости";		
nostdbackground;
obs 0,1; xpos 2; offset 2,4; winsize 192,20; }

window 
{
  class	"vdwndstd";
  
  nostdbackground;
  
  hscroll;
  hscroll_buttons;
  hscroll_bw 20;
  hscroll_bs 16;

  vcr 3000,1000;
  
  obs 0,1; winsize 192,20;  id SCROLL_ID_CAR_SUSPENSION_FRONT_STABILIZER;
}

//window { class "edit";                          
//obs 0,1; offset 0,2; winsize 192,20;  border; id SCROLL_ID_CAR_SUSPENSION_FRONT_STABILIZER; }

window { class "text";	title "Коэф. демпфирования";		
nostdbackground;
obs 0,1; xpos 2; offset 2,4; winsize 192,20; }

window 
{
  class	"vdwndstd";
  
  nostdbackground;
  
  hscroll;
  hscroll_buttons;
  hscroll_bw 20;
  hscroll_bs 16;

  vcr 3000,1000;
  
  obs 0,1; winsize 192,20;  id SCROLL_ID_CAR_SUSPENSION_FRONT_ABSORD_COEF;
}

//window { class "edit";                          
//obs 0,1; offset 0,2; winsize 192,20;  border; id SCROLL_ID_CAR_SUSPENSION_FRONT_ABSORD_COEF; }

window { class "text";	title "Ширина колеи";		
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 100,20; }
window { class "edit";                          
obs 1,0; offset 0,2; winsize 90,20;  border; id SCROLL_ID_CAR_SUSPENSION_FRONT_BASE_WIDTH; }

window { class "text";	title "Перемещение колес вверх";			
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 192,20; }
window { class "edit";                          
obs 0,1; offset 0,2; winsize 192,20;  border; id SCROLL_ID_CAR_SUSPENSION_FRONT_BASE_Y; }

window { class "text";	title "Перемещение колес вперед";			
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 192,20; }
window { class "edit";                          
obs 0,1; offset 0,2; winsize 192,20;  border; id SCROLL_ID_CAR_SUSPENSION_FRONT_BASE_Z; }

window { class "text";	title "Схождение";			
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 100,20; }
window { class "edit";                          
obs 1,0; offset 0,2; winsize 90,20;  border; id SCROLL_ID_CAR_SUSPENSION_FRONT_TOE_IN; }

window { class "text";	title "Развал";			
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 100,20; }
window { class "edit";                          
obs 1,0; offset 0,2; winsize 90,20;  border; id SCROLL_ID_CAR_SUSPENSION_FRONT_TOE_OUT; }

window { class "text";	title "Продольный угол наклона";			
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 192,20; }
window { class "edit";                          
obs 0,1; offset 0,2; winsize 192,20;  border; id SCROLL_ID_CAR_SUSPENSION_FRONT_CASTER; }

window { class "text";	title "Параллел-сть поворота колес";		
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 198,20; }
window { class "edit";                          
obs 0,1; offset 0,2; winsize 192,20;  border; id SCROLL_ID_CAR_SUSPENSION_FRONT_ACKERMAN; }

window { class "text";	title "Макс. угол поворота колес";		
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 192,20; }
window { class "edit";                          
obs 0,1; offset 0,2; winsize 192,20;  border; id SCROLL_ID_CAR_SUSPENSION_FRONT_MAX_STEER; }


window { class "text";	title "Задняя";			
nostdbackground;
obs 0,1; xpos 0; offset 2,12; winsize 90,20; }

window { class "text";	title "Ход пружин";		
nostdbackground;
obs 0,1; xpos 0; offset 2,6; winsize 100,20; }

window 
{
  class	"vdwndstd";
  
  nostdbackground;
  
  hscroll;
  hscroll_buttons;
  hscroll_bw 20;
  hscroll_bs 16;

  vcr 1000,300;
  
  obs 1,0; winsize 90,20;  id SCROLL_ID_CAR_SUSPENSION_REAR_SPRING_LEN;
}

//window { class "edit";                          
//obs 1,0; offset 0,2; winsize 90,20;  border; id SCROLL_ID_CAR_SUSPENSION_REAR_SPRING_LEN; }

window { class "text";	title "Жесткость пружин";		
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
  
  obs 0,1; winsize 192,20;  id SCROLL_ID_CAR_SUSPENSION_REAR_SPRING_COEF;
}

//window { class "edit";                          
//obs 0,1; offset 0,2; winsize 192,20;  border; id SCROLL_ID_CAR_SUSPENSION_REAR_SPRING_COEF; }

window { class "text";	title "Стабилизатор устойчивости";		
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
  
  obs 0,1; winsize 192,20;  id SCROLL_ID_CAR_SUSPENSION_REAR_STABILIZER;
}

//window { class "edit";                          
//obs 0,1; offset 0,2; winsize 192,20;  border; id SCROLL_ID_CAR_SUSPENSION_REAR_STABILIZER; }

window { class "text";	title "Коэф. демпфирования";		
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
  
  obs 0,1; winsize 192,20;  id SCROLL_ID_CAR_SUSPENSION_REAR_ABSORD_COEF;
}

//window { class "edit";                          
//obs 0,1; offset 0,2; winsize 192,20;  border; id SCROLL_ID_CAR_SUSPENSION_REAR_ABSORD_COEF; }

window { class "text";	title "Ширина колеи";		
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 100,20; }
window { class "edit";                          
obs 1,0; offset 0,2; winsize 90,20;  border; id SCROLL_ID_CAR_SUSPENSION_REAR_BASE_WIDTH; }

window { class "text";	title "Перемещение колес вверх";			
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 192,20; }
window { class "edit";                          
obs 0,1; offset 0,2; winsize 192,20;  border; id SCROLL_ID_CAR_SUSPENSION_REAR_BASE_Y; }

window { class "text";	title "Перемещение колес вперед";			
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 192,20; }
window { class "edit";                          
obs 0,1; offset 0,2; winsize 192,20;  border; id SCROLL_ID_CAR_SUSPENSION_REAR_BASE_Z; }

window { class "text";	title "Сход";			
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 100,20; }
window { class "edit";                          
obs 1,0; offset 0,2; winsize 90,20;  border; id SCROLL_ID_CAR_SUSPENSION_REAR_TOE_IN; }

window { class "text";	title "Развал";			
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 100,20; }
window { class "edit";                          
obs 1,0; offset 0,2; winsize 90,20;  border; id SCROLL_ID_CAR_SUSPENSION_REAR_TOE_OUT; }