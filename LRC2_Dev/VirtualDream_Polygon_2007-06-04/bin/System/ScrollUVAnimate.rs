#include "ScrollDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Animate UV";
	pos 	0,0,200,117;
	border;
}
window
{
	class	"button";
	title	"Animate UV";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window { class	"checkbox"; title "Scroll UV";	obs	0,1; offset 0,2; winsize 80,20;	id SCROLL_ID_UV_SCROLL; }
window { class "droplist"; obs	1,0; offset 30,0; winsize 80,20;  border;
makewindow; item "TStage 0"; item "TStage 1";item "TStage 2"; item "TStage 3";id SCROLL_ID_UV_SCROLLSTAGE; }
window { class	"text";	title "U"; obs 0,1; offset 2,2; xpos 2; winsize 12,20; }

window { class	"edit";	offset 12,0; winsize 80,20; border; id	SCROLL_ID_UV_SCROLLU; }

window { class	"text";	title "V"; obs 1,0; offset 6,0; winsize 12,20; }

window { class	"edit";	offset 12,0; winsize 80,20; id	SCROLL_ID_UV_SCROLLV; border; }

window { class	"checkbox"; title "Rotate UV";	obs 0,1; xpos 2; offset 0,2; winsize 90,20; id SCROLL_ID_UV_ROTATE; }

window { class	"edit";	obs 1,0; offset 20,0; winsize 80,20; border; id	SCROLL_ID_UV_ROTATE_SPEED; }

window { class	"text";	title "U Offset"; obs 0,1; offset 2,2; xpos 2; winsize 12,20; }

window { class	"edit";	offset 12,0; winsize 80,20; border; id	SCROLL_ID_UV_ROTATE_OFFSET_U; }

window { class	"text";	title "V Offset"; obs 1,0; offset 6,0; winsize 12,20; }

window { class	"edit";	offset 12,0; winsize 80,20; id	SCROLL_ID_UV_ROTATE_OFFSET_V; border; }
