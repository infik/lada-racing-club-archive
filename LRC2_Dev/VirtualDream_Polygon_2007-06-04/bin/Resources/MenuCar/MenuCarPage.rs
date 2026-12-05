#include "..\\Menu\\UserDefines.h"

// First Window - Main
window
{
	class	"vdwndstd";
	title 	"Параметры";
//	title 	"Car Setup";
	pos 	780,32,236,720;
//	closeicon; 
	caption; 
	border;
	winstyle "Page"; 

	//tex_background "resources\Menu\ingame_bkg.t";
	//sc_tech c_back "ialpha";
font "resources\fonts\Microsoft Sans Serif_16.tga";
}

window { class "checkbox"; title "Автоэкспозиция";				
nostdbackground;
obs 0,1; xpos 0; xpos 2; ypos 2; winsize 192,20;	id INTERFACE_HDR_AUTOSCALE; }

window { class	"text";	nostdbackground; title "Гамма"; obs 0,1; xpos 2; winsize 198,20; }
window 
{
  class	"vdwndstd";
  
  nostdbackground;
  
  hscroll;
  hscroll_buttons;
  hscroll_bw 16;
  hscroll_bs 16;

  vcr 3000,1000;
  
  obs 0,1; xpos 2; winsize 198,16; id INTERFACE_HDR_GAMMA;
}

window 
{
	class	"scroll";
	nostdbackground;
	pos 0,120,204,438;

    id INTERFACE_CAR_SETTINGS;
    border;
}

window { class "button"; pos 2,560,200,30; border; 
title 	"Cохранить параметры";
font "resources\fonts\Microsoft Sans Serif_16.tga"; 
winstyle "Button"; id INTERFACE_SAVE_CAR_SETTINGS; }

window { class "button"; pos 2,592,200,30; border; 
title 	"Загрузить параметры";
font "resources\fonts\Microsoft Sans Serif_16.tga"; 
winstyle "Button"; id INTERFACE_LOAD_CAR_SETTINGS; }

window { class "button"; pos 2,630,200,30; border; 
//title "Quit game"; 
title 	"Выйти из игры";
font "resources\fonts\Microsoft Sans Serif_16.tga"; 
winstyle "Button"; id INTERFACE_EXIT_GAME; }