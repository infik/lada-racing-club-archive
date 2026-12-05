#include "ScrollDefines.h"
#include "ScrollParticles.h"

window 
{
	class	"vdwndstd";
	title 	"Paticles Parameters";
	pos 	0, 0, 200, 916;
	border;
}
window
{
	class	"button";
	title	"Particles Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window
{
	class	"button";
	title	" Tex:";
	offsetbysize 0,1;
	offset 0,2;
	winsize 38,20;
	id		SCROLL_ID_PS_TEXTURE_SELECT;
	border;
}

window { class	"text"; title "none"; offsetbysize 1,0; offset 4,0; winsize 150,20; id SCROLL_ID_PS_TEXTURE_NAME; }


window
{
	class	"droplist";
	title	"technique";
	offsetbysize 0,1;
	offset 0,2;
	xpos 2;
	winsize 192,20;
	id SCROLL_ID_PS_TECHNIQUE;
	border;
}

window
{
	class	"button";
	title	"Build Point";
	offsetbysize 0,1;
	xpos 2;
	winsize 192,20;
	offset 0,4;
	id SCROLL_ID_PS_BTNTECHNIQUE;
	border;
}



window
{
	class	"text";
	title	"Particles Number";
	offsetbysize 0,1; offset 0,4; xpos 26;
	winsize 120,20;
}

window
{
	class	"edit";
	title	"";
	offsetbysize 1,0; xpos 134	;
	winsize 60,20;
	id		SCROLL_ID_PS_PARTICLESNUMBER;
	border;
}

window
{
	class	"text";
	title	"Particle Lifetime";
	offsetbysize 0,1; offset 0,4; xpos 26;
	winsize 120,20;
}

window
{
	class	"edit";
	title	"";
	offsetbysize 1,0; xpos 134;
	winsize 60,20;
	id		SCROLL_ID_PS_LIFETIME;
	border;
}

window
{
	class	"checkbox";
	title	"Emission speed";
	offsetbysize 0,1; offset 0,4; xpos 2;
	winsize 150,20;
	id		SCROLL_ID_PS_EMISSIONSPEED;
}

window
{
	class	"edit";
	title	"";
	offsetbysize 1,0; xpos 134;
	winsize 60,20;
	id		SCROLL_ID_PS_EMISSIONSPEED_V;
	border;
}

window
{
	class	"checkbox";
	title	"Gravity";
	offsetbysize 0,1; offset 0,4; xpos 2;
	winsize 150,20;
	id		SCROLL_ID_PS_GRAVITY;
}

window
{
	class	"edit";
	title	"";
	offsetbysize 1,0; xpos 134;
	winsize 60,20;
	id		SCROLL_ID_PS_GRAVITY_V;
	border;
}

window
{
	class	"checkbox";
	title	"Emitter Volume X";
	offsetbysize 0,1; offset 0,4; xpos 2;
	winsize 150,20;
	id		SCROLL_ID_PS_EMITTERVOLUMEX;
}

window
{
	class	"edit";
	title	"";
	offsetbysize 1,0; xpos 134;
	winsize 60,20;
	id		SCROLL_ID_PS_EMITTERVOLUMEX_V;
	border;
}

window
{
	class	"checkbox";
	title	"Emitter Volume Y";
	offsetbysize 0,1; offset 0,4; xpos 2;
	winsize 150,20;
	id		SCROLL_ID_PS_EMITTERVOLUMEY;
}

window
{
	class	"edit";
	title	"";
	offsetbysize 1,0; xpos 134;
	winsize 60,20;
	id		SCROLL_ID_PS_EMITTERVOLUMEY_V;
	border;
}

window
{
	class	"checkbox";
	title	"Emitter Volume Z";
	offsetbysize 0,1; offset 0,4; xpos 2;
	winsize 150,20;
	id		SCROLL_ID_PS_EMITTERVOLUMEZ;
}

window
{
	class	"edit";
	title	"";
	offsetbysize 1,0; xpos 134;
	winsize 60,20;
	id		SCROLL_ID_PS_EMITTERVOLUMEZ_V;
	border;
}

window
{
	class	"checkbox";
	title	"Direction Rnd";
	offsetbysize 0,1; offset 0,4; xpos 2;
	winsize 160,20;
	id SCROLL_ID_PS_DIRRANDOM;
}

window
{
	class	"edit";	title	"1";
	offsetbysize 0,1; xpos 2; winsize 62,20; border;
	id SCROLL_ID_PS_DIRRANDOM_X;
}
window
{
	class	"edit";	title	"1";
	xpos 68; winsize 62,20; border;
	id SCROLL_ID_PS_DIRRANDOM_Y;
}
window
{
	class	"edit";	title	"1";
	xpos 132; winsize 62,20; border;
	id SCROLL_ID_PS_DIRRANDOM_Z;
}



window
{
	class	"checkbox";
	title	"Speed Rnd";
	offsetbysize 0,1; offset 0,4; xpos 2;
	winsize 160,20;
	id		SCROLL_ID_PS_SPEEDRANDOM;
}

window
{
	class	"edit";
	title	"";
	offsetbysize 1,0; xpos 134;
	winsize 60,20;
	id		SCROLL_ID_PS_SPEEDRANDOM_V;
	border;
}

window
{
	class	"checkbox";
	title	"Spin Rnd";
	offsetbysize 0,1; offset 0,4; xpos 2;
	winsize 170,20;
	id		SCROLL_ID_PS_SPINRANDOMDIR;
}
window
{
	class	"edit";
	title	"";
	offsetbysize 1,0; xpos 134;
	winsize 60,20;
	id		SCROLL_ID_PS_SPINRANDOMDIR_V;
	border;
}

window
{
	class	"checkbox";
	title	"Spin Start Random";
	offsetbysize 0,1; offset 0,4; xpos 2;
	winsize 170,20;
	id		SCROLL_ID_PS_SPINSTARTRANDOM;
}


window
{
	class	"checkbox";
	title	"Emissions Mlt";
	offsetbysize 0,1; offset 0,4; xpos 2;
	winsize 160,20;
	id		SCROLL_ID_PS_EMISSIONSMULTIPLIER;
}

window
{
	class	"edit";
	title	"";
	offsetbysize 1,0; xpos 134;
	winsize 60,20;
	id		SCROLL_ID_PS_EMISSIONSMULTIPLIER_V;
	border;
}

window
{
	class	"checkbox";
	title	"Air Resistance";
	offsetbysize 0,1; offset 0,4; xpos 2;
	winsize 160,20;
	id		SCROLL_ID_PS_AIRRESISTANCE;
}

window
{
	class	"edit";
	title	"";
	offsetbysize 1,0; xpos 134;
	winsize 60,20;
	id		SCROLL_ID_PS_AIRRESISTANCE_V;
	border;
}

window
{
	class	"checkbox";
	title	"Sin Phase Rnd";
	offsetbysize 0,1; offset 0,4; xpos 2;
	winsize 160,20;
	id		SCROLL_ID_PS_SINPHASERANDOMIZER;
}

window
{
	class	"edit";
	title	"";
	offsetbysize 1,0; xpos 134;
	winsize 60,20;
	id		SCROLL_ID_PS_SINPHASERANDOMIZER_V;
	border;
}


window { class	"text"; title "Frames U";
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 150,20; }
window { class "edit"; title "1";
	id SCROLL_ID_PS_FRAMESU;
	offsetbysize 0,0; offset 0,0; xpos 134; winsize 60,20; border; }

window { class	"text"; title "Frames V";
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 180,20; }
window { class "edit"; title "1";
	id SCROLL_ID_PS_FRAMESV;
	offsetbysize 0,0; offset 0,0; xpos 134; winsize 60,20; border; }


window { class	"text"; title "Size Random";
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 180,20; }
window { class "edit"; title "1";
	id SCROLL_ID_PS_SIZERANDOM;
	offsetbysize 0,0; offset 0,0; xpos 134; winsize 60,20; border; }


window
{
	class	"checkbox"; title "Using Trajectory"; offsetbysize 0,1; offset 0,4; xpos 2; winsize 150,20;
	id SCROLL_ID_PS_USINGTRAJECTORY;
}


window
{
	class	"button"; title	" Traj:"; offsetbysize 0,1; offset 0,2; winsize 38,20; border;
	id SCROLL_ID_PS_SETTRAJECTORY;
}

window
{ 
	class	"text"; title "none"; offsetbysize 1,0; offset 4,0; winsize 150,20;
	id SCROLL_ID_PS_TRAJECTORY;
}






window
{
	class	"checkbox";
	title	"Loop";
	offsetbysize 0,1; offset 0,4; xpos 2;
	winsize 150,20;
	id		SCROLL_ID_PS_LOOP;
}




window
{
	class	"checkbox";
	title	"Render Emitter";
	offsetbysize 0,1; offset 0,4; xpos 2;
	winsize 150,20;
	id		SCROLL_ID_PS_RENDEREMITTER;
}

window
{
	class	"checkbox";
	title	"Local Emitter Space";
	offsetbysize 0,1; offset 0,4; xpos 2;
	winsize 150,20;
	id		SCROLL_ID_PS_LOCALEMITTERSPACE;
}

window
{
	class	"checkbox";
	title	"Allign To Emmiter Dir";
	offsetbysize 0,1; offset 0,4; xpos 2;
	winsize 150,20;
	id		SCROLL_ID_PS_ALIGNDIR2EMITTER;
}

window
{
	class	"checkbox";
	title	"Dont Frustum Process";
	offsetbysize 0,1; offset 0,4; xpos 2;
	winsize 150,20;
	id SCROLL_ID_PS_DONTFRUSTUMPROCESS;
}


window
{
	class	"checkbox";
	title	"Enable";
	offsetbysize 0,1; offset 0,4; xpos 2;
	winsize 150,20;
	id		SCROLL_ID_PS_ENABLE;
}

window
{
	class	"checkbox";
	title	"Sort to Camera";
	offsetbysize 0,1; offset 0,4; xpos 2;
	winsize 150,20;
	id		SCROLL_ID_PS_SORT;
}




window
{
	class	"checkbox";
	title	"Position Interpolation Step";
	offsetbysize 0,1; offset 0,4; xpos 2;
	winsize 160,20;
	id		SCROLL_ID_PS_INTERPOLATE;
}

window
{
	class	"edit";
	title	"";
	offsetbysize 1,0; xpos 134;
	winsize 60,20;
	id		SCROLL_ID_PS_INTERPOLATE_STEP;
	border;
}




window
{
	class	"button";
	title	"Track Editor";
	offsetbysize 0,1;
	xpos 2;
	winsize 192,20;
	offset 0,4;
	id		SCROLL_ID_PS_OPENTRACKEDITOR;
	border;
}





window
{
	class	"checkbox";
	title	"Object Emitter";
	offsetbysize 0,1; offset 0,4; xpos 2;
	winsize 150,20;
	id SCROLL_ID_PS_OBJECTEMITTER;
}

window { class	"text"; title "Point Num";
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 180,20; }
window { class "edit"; title "1";
	id SCROLL_ID_PS_POINTEMITNUM;
	offsetbysize 0,0; offset 0,0; xpos 134; winsize 60,20; border; }

window
{
	class	"button";
	title	"Build Point";
	offsetbysize 0,1;
	xpos 2;
	winsize 192,20;
	offset 0,4;
	id SCROLL_ID_PS_OBJECTBUILDPOINT;
	border;
}

window
{
	class	"button";
	title	"Pick";
	offsetbysize 0,1;
	xpos 2;
	winsize 192,20;
	offset 0,2;
	id SCROLL_ID_PS_OBJECTPICK;
	border;
}




window
{
	class	"button";
	title	"Reinitialize";
	offsetbysize 0,1;
	offset 0,16;
	id		SCROLL_ID_PS_REINITIALIZE;
	border;
}

window
{
	class	"button";
	title	"Load";
	offsetbysize 0,1;
	offset 0,2;
	winsize 95,20; 
	id		SCROLL_ID_PS_LOADTEMPLATE;
	border;
}

window
{
	class	"button";
	title	"Update";
	offsetbysize 1,0;
	offset 2,0;
	id		SCROLL_ID_PS_UPDATETEMPLATE;
	border;
}



window
{
	class	"droplist";
	title	"";
	
	offsetbysize 0,1;
	offset 0,2;
	xpos 2;
	winsize 192,20;
	
	id		SCROLL_ID_PS_LOADTEMPLATEDROPLIST;
	border;
}

window
{
	class	"button";
	title	"Save As Template";
	offsetbysize 0,1;
	offset 0,2;
	id		SCROLL_ID_PS_SAVETEMPLATE;
	border;
}

window
{
	class	"edit";
	title	"";
	offsetbysize 0,1;
	offset 0,2;
	id		SCROLL_ID_PS_SAVETEMPLATENAME;
	border;
}
