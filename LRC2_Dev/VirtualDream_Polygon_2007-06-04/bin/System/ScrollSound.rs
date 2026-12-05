#include "ScrollDefines_X2.h"

window 
{
	class	"vdwndstd";
	title 	"Sound Parameters";
	pos 	0,0,200,770;
	border;
}
window
{
	class	"button";
	title	"Sound Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

//
// sound type
//
window { class	"text"; title "Sound Type";	
	offsetbysize 0,1; offset 0,4;
	winsize 192,20; }
window { class "droplist";
	id SCROLL_ID_SOUND_TYPE;
	obs	0,1; offset 0,2; border; makewindow; 
	item "Sphere";
	item "Box";
	item "Track";
}
//
// box size
//
window { class	"text"; title "Box size";	
	offsetbysize 0,1; offset 0,4;
	winsize 192,20; }


window { class "text"; title "X"; offsetbysize 0,1;offset 0,2; xpos 2;winsize 192,20; }
window{ class "edit"; title "0";
	id SCROLL_ID_SOUND_BOXSIZE_X;
	offsetbysize 1,0; xpos 134; winsize 60,20; border; }


window { class "text"; title "Y"; offsetbysize 0,1;offset 0,2; xpos 2;winsize 192,20; }
window{ class "edit"; title "0";
	id SCROLL_ID_SOUND_BOXSIZE_Y;
	offsetbysize 1,0; xpos 134; winsize 60,20; border; }


window { class "text"; title "Z"; offsetbysize 0,1;offset 0,2; xpos 2;winsize 192,20; }
window{ class "edit"; title "0";
	id SCROLL_ID_SOUND_BOXSIZE_Z;
	offsetbysize 1,0; xpos 134; winsize 60,20; border; }

//
// volume
//
window { class "text"; title "Volume"; offsetbysize 0,2;offset 0,2; xpos 2;winsize 192,20; }

window { class	"edit"; title	"1";
	id SCROOL_ID_SOUND_VOLUME;
	offsetbysize 1,0; xpos 134; winsize 60,20; border; }


//
// MinDistanse
//
window { class "text"; title "MinDistanse"; offsetbysize 0,1;offset 0,2; xpos 2;winsize 192,20; }

window{ class "edit"; title "0";
	id SCROLL_ID_SOUND_MINDISTANCE;
	offsetbysize 1,0; xpos 134; winsize 60,20; border; }



//
// MaxDistanse
//
window { class "text"; title "MaxDistanse"; offsetbysize 0,1; offset 0,2; xpos 2; winsize 192,20; }

window { class "edit"; title "100";
	 id SCROLL_ID_SOUND_MAXDISTANCE;
 	 offsetbysize 1,0; xpos 134; winsize 60,20; border; }
}



//
// 3d
//
window {  class "checkbox"; title "3D sound";
	id SCROLL_ID_SOUND_3DSOUNDCHECK;
	offsetbysize 0,1; offset 2,2; xpos 4; winsize 190,20;
}



//
// loop
//
window {  class "checkbox"; title "Loop";
	id SCROLL_ID_SOUND_LOOPCHECK;
	offsetbysize 0,1; offset 2,2; xpos 4; winsize 190,20;
}


//
// Periond
//
window
{
	class	"checkbox";
	title	"Period";
	offsetbysize 0,2; offset 2,2; xpos 4;
	winsize 190,20;
	id SCROLL_ID_SOUND_PERIODCHECK;
}

//
// Min Period
//
window { class "text"; title "Min Period";
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "edit"; title "0";
	id SCROLL_ID_SOUND_PERIODMIN;
	offsetbysize 1,0; xpos 134; winsize 60,20; border; }


//
// Man Period
//
window { class "text"; title "Max Period";
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 192,20; }

window{ class "edit"; title "0";
	id SCROLL_ID_SOUND_PERIODMAX;
	offsetbysize 1,0; xpos 134; winsize 60,20;  border; }



//
// alies list
//
window { class "text"; title "Alies";
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 192,20; }
window { class "list";
	obs 0,1; offset 0,2; xpos 2; winsize 192,120; border; invborder; backcolor 4292861919;
	id SCROLL_ID_SOUND_ALIASLIST;
}
window { class	"text"; title	"Chanse";	
	offsetbysize 0,1; offset 0,4;
	winsize 192,20; }

window { class	"edit"; title	"1";
	id SCROLL_ID_SOUND_ALIASCHANCE;	
	offsetbysize 1,0; xpos 134; winsize 60,20; border; }

window { class	"button"; title "Add";
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 192,20; border;
	id SCROLL_ID_SOUND_ADDALIAS; }

window { class	"button"; title "Delete";
	id SCROLL_ID_SOUND_DELETEALIAS;
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 192,20; border; }


window { 
	class	"button";
	title	"Play";
	offsetbysize 0,2; offset 0,2; xpos 2; winsize 192, 20;
	id SCROLL_ID_SOUND_PLAY;
	border;
}

window { 
	class	"button";
	title	"Stop";
	offsetbysize 0,1;
	offset 0,2; xpos 2;
	winsize 192, 20;
	id SCROLL_ID_SOUND_STOP;
	border;
}


//
// Render Sphere
//
window {  class "checkbox"; title "Render Min Distance";
	id SCROLL_ID_SOUND_RENDERMIN;
	offsetbysize 0,2; offset 2,2; xpos 4; winsize 190,20;
}
window {  class "checkbox"; title "Render Max Distance";
	id SCROLL_ID_SOUND_RENDERMAX;
	offsetbysize 0,1; offset 2,2; xpos 4; winsize 190,20;
}

//
// Render Box
//
window {  class "checkbox"; title "Render Box";
	id SCROLL_ID_SOUND_RENDERBOX;
	offsetbysize 0,1; offset 2,2; xpos 4; winsize 190,20;
}