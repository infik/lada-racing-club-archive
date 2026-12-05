#include "UserDefines.h"

window 
{
	class	"vdwndstd";
//	title 	"Car Transmission";
//	title 	"Трансмиссия";
	pos 	0,0,200,500;
//	border;
	winstyle "Scroll"; 
//	nostdbackground;
}

window
{
	class	"button";
//	title 	"Car Transmission";
	title 	"Трансмиссия";
font "resources\fonts\Microsoft Sans Serif_16.tga"; 
	pos 	2,2,192,20;
//	border;
	flip;
	winstyle "Button"; 
}


window { class "text";	title "Тип привода";			
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 90,20; }
window { class "droplist";							
obs 1,0; offset 0,2; winsize 100,20; border;	id SCROLL_ID_CAR_GEAR_TYPE;
makewindow; item "Передний"; item "Задний"; item "Полный"; }

window { class "text";	title "Тип КПП";		
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 90,20; }
window { class "droplist";							
obs 1,0; offset 0,2; winsize 100,20; border;	id SCROLL_ID_CAR_GEAR_SHIFTING;
makewindow; item "Автомат"; item "Маханика"; }

window { class "text";	title "Коэффициент блокировки";		
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 192,20; }
window { class "edit";								
obs 0,1; winsize 192,20; border;				id SCROLL_ID_CAR_DIFF_BLOCK_COEF; }


window { class "text";	title "Настройки коробки передач";			
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 192,20; }

window { class "text";	title "Количество передач";			
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 140,20; }
window { class "droplist";							
obs 1,0; offset 0,2; winsize 50,20; border;	id SCROLL_ID_CAR_NUM_GEARS;
makewindow; item "4"; item "5"; item "6"; }

window { class	"text";	title "Передаточные числа:";	
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 192,20; }

window { class "text";	title "Главная пара";			
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 130,20; }
window { class "edit";								
obs 1,0; winsize 60,20; border;				id SCROLL_ID_CAR_FINAL_DRIVE; }

window { class "text";	title "Задняя передача";				
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 130,20; }
window { class "edit";								
obs 1,0; winsize 60,20; border;				id SCROLL_ID_CAR_GEAR_R; }

window { class "text";	title "1-я передача";				
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 130,20; }
window { class "edit";								
obs 1,0; winsize 60,20; border;				id SCROLL_ID_CAR_GEAR_1; }

window { class "text";	title "2-я передача";				
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 130,20; }
window { class "edit";								
obs 1,0; winsize 60,20; border;				id SCROLL_ID_CAR_GEAR_2; }

window { class "text";	title "3-я передача";				
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 130,20; }
window { class "edit";								
obs 1,0; winsize 60,20; border;				id SCROLL_ID_CAR_GEAR_3; }

window { class "text";	title "4-я передача";				
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 130,20; }
window { class "edit";								
obs 1,0; winsize 60,20; border;				id SCROLL_ID_CAR_GEAR_4; }

window { class "text";	title "5-я передача";				
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 130,20; }
window { class "edit";								
obs 1,0; winsize 60,20; border;				id SCROLL_ID_CAR_GEAR_5; }

window { class "text";	title "6-я передача";				
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 130,20; }
window { class "edit";								
obs 1,0; winsize 60,20; border;				id SCROLL_ID_CAR_GEAR_6; }

window { class "text";	title "Переключение передач АКПП";			
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 198,20; }
window { class "text";	title "Об/м повышения передачи";			
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 192,20; }
window { class "edit";								
obs 0,1; winsize 192,20; border;				id SCROLL_ID_CAR_GEAR_UP_RPM; }

window { class "text";	title "Об/м понижения передачи";		
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 192,20; }
window { class "edit";								
obs 0,1; winsize 192,20; border;				id SCROLL_ID_CAR_GEAR_DOWN_RPM; }