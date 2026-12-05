#include "Scroll2DRender.h"

window 
{
	class	"vdwndstd";
	title 	"2D Render Parameters";
	pos 	0,0,200,340;
	border;
}
window
{
	class	"button";
	title	"2D Render Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}

window { class	"button"; title "Set Object";
	id SCROLL2DRENDER_ID_SETOBJECT;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }

window { class	"button"; title "Build Texture";
	id SCROLL2DRENDER_ID_BUILDTEXTURE;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }

window { class	"text"; title "Fov";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL2DRENDER_ID_FOV;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "Aspect";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL2DRENDER_ID_ASPECT;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "Texture";
	id SCROLL2DRENDER_ID_TEXTURE;
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 192,20; }

window { class	"button"; title "Load";
	id SCROLL2DRENDER_ID_TEXTURELOAD;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 96,20; border; }

window { class	"button"; title "Save";
	id SCROLL2DRENDER_ID_TEXTURESAVE;
	offsetbysize 0,0; xpos 98; winsize 96,20; border; }


window { class	"text"; title "Tex size x";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL2DRENDER_ID_TEXTURESIZEX;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "Tex size y";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL2DRENDER_ID_TEXTURESIZEY;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

/*
window { class	"text"; title "Anim Frame";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL2DRENDER_ID_ANIMATIONFRAME;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }
*/


/*
window { class	"text"; title "Num Side";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL2DRENDER_ID_FACENUM;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }
*/

window { class	"text"; title "Y Offset";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL2DRENDER_ID_YOFFSET;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }


window { class	"text"; title "Poly size";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL2DRENDER_ID_POLYSIZE;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "Frame X";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL2DRENDER_ID_FRAMEX;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window { class	"text"; title "Frame Y";
	offsetbysize 0,1; offset 0,2; xpos 4; winsize 190,20; }
window { class "edit"; title "1";
	id SCROLL2DRENDER_ID_FRAMEY;
	offsetbysize 0,0; offset 0,0; xpos 110; winsize 84,20; border; }

window{ class "checkbox"; title "Render 2D";
	id SCROLL2DRENDER_ID_RENDER2D;
	obs 0,1; offset 0,2; xpos 2; winsize 192,20; }