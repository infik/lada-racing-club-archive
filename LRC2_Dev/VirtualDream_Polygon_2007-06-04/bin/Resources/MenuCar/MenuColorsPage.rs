#include "..\\Menu\\UserDefines.h"

// First Window - Main
window 
{
	class	"vdwndstd";
	title 	"Цвета машины";
	pos 	780,32,236,720;
//	closeicon; 
	caption; 
	border;
	winstyle "Page"; 
	font "resources\fonts\Microsoft Sans Serif_16.tga"; 
}
 

/////////////////////////////////


window { class	"text";	nostdbackground; title "Цвета"; obs 0,1; offset 2,2; xpos 2; ypos 2; winsize 80,20; }
window { class "droplist";                      
obs 1,0; offset 0,2; winsize 110,20; border; id WINDOW_ID_CAR_COLORS;
	   makewindow; item "Одноцветная"; item "Хамелеон (2цв)"; item "Градиент (2цв)";  item "Градиент (3цв)";  item "Градиент (4цв)"; }

window { class	"text";	nostdbackground; title "Угол градиента"; obs 0,1; offset 2,2; xpos 2; winsize 192,20; }
window 
{
  class	"vdwndstd";
  
  nostdbackground;
  
  hscroll;
  hscroll_buttons;
  hscroll_bw 24;
  hscroll_bs 16;

  vcr 3000,1000;
  
  obs 0,1; xpos 2; winsize 192,24;  id WINDOW_ID_CAR_GRADIENT_ANGLE;
}

window { class	"button";  title "1"; obs 0,1; xpos 2; winsize 48,40; id WINDOW_ID_CAR_BODY_COLOR1;}
window { class	"button";  title "2"; obs 1,0; winsize 48,40; id WINDOW_ID_CAR_BODY_COLOR2;}
window { class	"button";  title "3"; obs 1,0; winsize 48,40; id WINDOW_ID_CAR_BODY_COLOR3;}
window { class	"button";  title "4"; obs 1,0; winsize 48,40; id WINDOW_ID_CAR_BODY_COLOR4;}

window { class "text";	title "Окраска";			
nostdbackground;
obs 0,1; xpos 0; offset 2,6; winsize 80,20; }

window { class "droplist";                      
obs 1,0; offset 0,2; winsize 110,20; border; id WINDOW_ID_CAR_PAINT;
	   makewindow; item "Металлик"; item "Лак"; item "Хром"; item "Матовая"; }

window { class	"text";	nostdbackground; title "Тонировка окон"; obs 0,1; offset 2,12; xpos 2; winsize 192,20; }
window 
{
  class	"vdwndstd";
  
  nostdbackground;
  
  hscroll;
  hscroll_buttons;
  hscroll_bw 24;
  hscroll_bs 16;

  vcr 3000,1000;
  
  obs 0,1; xpos 2; winsize 192,24;  id WINDOW_ID_CAR_WINDOWS_OPACITY;
}

window { class	"text";	nostdbackground; title "Тонировка стекол фар"; obs 0,1; offset 2,2; xpos 2; winsize 192,20; }
window 
{
  class	"vdwndstd";
  
  nostdbackground;
  
  hscroll;
  hscroll_buttons;
  hscroll_bw 24;
  hscroll_bs 16;

  vcr 3000,1000;
  
  obs 0,1; xpos 2; winsize 192,24;  id WINDOW_ID_CAR_GLASS_OPACITY;
}

window { class	"text";	nostdbackground; title "Степень отражения хрома"; obs 0,1; offset 2,2; xpos 2; winsize 192,20; }
window 
{
  class	"vdwndstd";
  
  nostdbackground;
  
  hscroll;
  hscroll_buttons;
  hscroll_bw 24;
  hscroll_bs 16;

  vcr 3000,1000;
  
  obs 0,1; xpos 2; winsize 192,24;  id WINDOW_ID_CAR_CHROME_REFLECTIVITY;
}

//window 
//{
//	class	"scroll";
//	nostdbackground;
//	pos 0,120,204,438;
//
//  id INTERFACE_COLORS_SETTINGS;
//    border;
//}

window { class "button"; pos 2,560,200,30; border; 
title 	"Cохранить параметры";
font "resources\fonts\Microsoft Sans Serif_16.tga"; 
winstyle "Button"; id INTERFACE_SAVE_COLORS_SETTINGS; }

window { class "button"; pos 2,592,200,30; border; 
title 	"Загрузить параметры";
font "resources\fonts\Microsoft Sans Serif_16.tga"; 
winstyle "Button"; id INTERFACE_LOAD_COLORS_SETTINGS; }
