#include "UserDefines.h"

window 
{
	class	"vdwndstd";
//	title 	"Car Tyres";
//	title 	"Резина";
	pos 	0,0,200,252;
//	border;
	winstyle "Scroll"; 
//	nostdbackground;
}

window
{
	class	"button";
//	title	"Car Tyres";
	title 	"Резина";
font "resources\fonts\Microsoft Sans Serif_16.tga"; 
	pos 	2,2,192,20;
//	border;
	flip;
	winstyle "Button"; 
}


window { class "text";	title "Передняя";			
nostdbackground;
obs 0,1; xpos 0; offset 2,12; winsize 90,20; }

window { class "text";	title "Тип";			
nostdbackground;
obs 0,1; xpos 0; offset 2,6; winsize 90,20; }
window { class "droplist";                      
obs 1,0; offset 0,2; winsize 100,20; border; id SCROLL_ID_CAR_TYRES_FRONT_TYPE;
	   makewindow; item "Всесезонная"; item "Спорт"; item "Гоночная"; item "Драг"; item "Зимняя"; }

window { class "text";	title "Ширина";			
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 90,20; }
window { class "droplist";                      
obs 1,0; offset 0,2; winsize 100,20; border; id SCROLL_ID_CAR_TYRES_FRONT_WIDTH;
	   makewindow;
  	   item "165"; item "175"; item "180"; item "195";
  	   item "210"; item "225"; item "245"; item "260"; item "285";
	   item "300"; item "320"; item "345";
}

window { class "text";	title "Профиль";		
nostdbackground;
obs 0,1; xpos 0;  offset 2,4; winsize 90,20; }
window { class "droplist";                      
obs 1,0; offset 0,2; winsize 100,20; border; id SCROLL_ID_CAR_TYRES_FRONT_PROFILE;
	   makewindow; item "30"; item "35"; item "40"; item "45"; item "50"; item "55"; item "60";
}

window { class "text";	title "Задняя";			
nostdbackground;
obs 0,1; xpos 0; offset 2,12; winsize 90,20; }

window { class "text";	title "Тип";			
nostdbackground;
obs 0,1; xpos 0; offset 2,6; winsize 90,20; }
window { class "droplist";                      
obs 1,0; offset 0,2; winsize 100,20; border; id SCROLL_ID_CAR_TYRES_REAR_TYPE;
	   makewindow; item "Всесезонная"; item "Спорт"; item "Гоночная"; item "Драг"; item "Зимняя"; }

window { class "text";	title "Ширина";			
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 90,20; }
window { class "droplist";                      
obs 1,0; offset 0,2; winsize 100,20; border; id SCROLL_ID_CAR_TYRES_REAR_WIDTH;
	   makewindow;
  	   item "165"; item "175"; item "180"; item "195";
  	   item "210"; item "225"; item "245"; item "260"; item "285";
	   item "300"; item "320"; item "345";
}

window { class "text";	title "Профиль";		
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 90,20; }
window { class "droplist";                      
obs 1,0; offset 0,2; winsize 100,20; border; id SCROLL_ID_CAR_TYRES_REAR_PROFILE;
	   makewindow; item "30"; item "35"; item "40"; item "45"; item "50"; item "55"; item "60";
}