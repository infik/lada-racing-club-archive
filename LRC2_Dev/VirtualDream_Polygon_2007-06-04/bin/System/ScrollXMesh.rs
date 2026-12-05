#include "ScrollXMesh.h"

window 
{
	class	"vdwndstd";
	title 	"XMesh Parameters";
	pos 	0,0,200,148;
	border;
}

window
{
	class	"button";
	title	"XMesh Parameters";
	pos 	2,2,192,20;
	border;
	flip;
}


window { class "list"; 
	obs 0,1; 
	offset 0,2; 
	winsize 192,126; 
	border; invborder; 
	backcolor 4292861919; 
	id SCROLLXMESH_ID_MESHBLOCKS; }

window { class	"button"; title "Material";
	id SCROLLXMESH_ID_MATERIAL;
	offsetbysize 0,1; offset 0,2; xpos 0; winsize 196,20; border; }