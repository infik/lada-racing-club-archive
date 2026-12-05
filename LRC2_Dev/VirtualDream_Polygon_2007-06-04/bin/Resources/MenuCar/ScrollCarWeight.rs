#include "UserDefines.h"

window 
{
	class	"vdwndstd";
//	title 	"Car Weight";
//	title 	"Вес";
	pos 	0,0,200,206;
//	border;
	winstyle "Scroll"; 
//	nostdbackground;
}

window
{
	class	"button";
//	title	"Car Weight";
	title 	"Вес";
font "resources\fonts\Microsoft Sans Serif_16.tga"; 
	pos 	2,2,192,20;
//	border;
	flip;
	winstyle "Button"; 
}

window { class	"text";	title "Масса";					
nostdbackground;
obs 0,1; offset 2,4; winsize 48,20; }
window { class	"edit";									
obs 1,0; winsize 140,20; border; id	SCROLL_ID_CAR_MASS; }

window { class	"text";	title "Развесовка автомобиля";	
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 192,20; }

window { class	"text";	title "Задняя/Передняя ось";					
nostdbackground;
obs 0,1; xpos 0; offset 2,4; winsize 192,16; }

window 
{
  class	"vdwndstd";

  nostdbackground;

  hscroll;
  hscroll_buttons;
  hscroll_bw 20;
  hscroll_bs 16;

  vcr 3000,1000;

  obs 0,1; winsize 192,20;  id SCROLL_ID_CAR_WEIGHT_FRONT;
}

//window { class	"edit";									
//obs 0,1; winsize 192,20; border; id	SCROLL_ID_CAR_WEIGHT_FRONT; }

window { class	"text";	title "Низ/Верх";					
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
  
  obs 0,1; winsize 192,20;  id SCROLL_ID_CAR_WEIGHT_TOP;
}

//window { class	"edit";									
//obs 0,1; winsize 192,20; border; id	SCROLL_ID_CAR_WEIGHT_TOP; }

window { class	"text";	title "Левая/Правая сторона";					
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
  
  obs 0,1; winsize 192,20;  id SCROLL_ID_CAR_WEIGHT_RIGHT;
}

//window { class	"edit";									
//obs 0,1; winsize 192,20; border; id	SCROLL_ID_CAR_WEIGHT_RIGHT; }