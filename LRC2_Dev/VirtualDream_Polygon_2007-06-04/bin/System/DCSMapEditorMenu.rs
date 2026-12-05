#include "SceneDefines.h"
#include "DCSDefines.h"

window 
{
	class	"hmenu";
	title 	"";
	pos 	0,0,1280,20;
	movelock;
	backcolor 4286545791;
	makewindow;
	menu "File"
	{
		mitem " New ",DCSGUIID_MAPEDITOR_NEW;
		mitem " Open ",DCSGUIID_MAPEDITOR_LOAD;
		mitem " Reset ",DCSGUIID_MAPEDITOR_RESET;
		mitem_separator;
		mitem " Save ",DCSGUIID_MAPEDITOR_SAVE;
		mitem " Save As ",DCSGUIID_MAPEDITOR_SAVEAS;
		mitem_separator;
		mitem " Exit ",DCSGUIID_CLOSEMAPEDITOR;
	}
	menu "Terrain"
	{
		mitem " Terrain Edit Mode ",DCSGUIID_TERRAIN_EDIT_MODE;
		mitem_separator;
		mitem " Load Brush Set ",DCSGUIID_LOAD_BRUSH_SET;
		mitem " Load Cliff Set ",DCSGUIID_LOAD_CLIFF_SET;
		mitem " Show Terrain Grid ",DCSGUIID_SHOW_TERRAIN_GRID;
		mitem_separator;
		mitem " Edit Surface Mode ",DCSGUIID_TERRAIN_SURF_EDIT_MODE;
	}
	menu "Characters"
	{
		mitem " Characters Edit Mode ",DCSGUIID_CHARACTERS_EDIT_MODE;
	}
	menu "Layout"
	{
		mitem " Layout Edit Mode ",DCSGUIID_LAYOUT_EDIT_MODE;
	}
}
