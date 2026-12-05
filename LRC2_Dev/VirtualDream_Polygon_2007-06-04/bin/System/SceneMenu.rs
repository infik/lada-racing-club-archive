#include "SceneDefines.h"

// First Window - Main
window 
{
	class	"hmenu";
	title 	"";
	pos 	0,0,200,20;
	movelock;
	backcolor 4286545791;
	makewindow;
	menu "File"
	{
		mitem "New",0;
		mitem "Open        Ctrl+O",SCENE_COMMAND_OPEN;
		mitem "Reset",SCENE_COMMAND_RESET;
		mitem_separator;
		mitem "Save        Ctrl+S",SCENE_COMMAND_SAVE;
		mitem "Save As",SCENE_COMMAND_SAVEAS;
		mitem_separator;
		mitem "Exit       Esc",SCENE_COMMAND_EXIT;
	}
	menu "Edit"
	{
		mitem "Undo        Ctrl+Z",SCENE_COMMAND_UNDO;
		mitem "Redo        Ctrl+Y",SCENE_COMMAND_REDO;
		mitem_separator;
		mitem "Clone",SCENE_COMMAND_CLONE;
		mitem "Delete        Del",SCENE_COMMAND_DELETE;
		mitem_separator;
		mitem "Select All",0;
		mitem "Select Invert",0;
		mitem "Select None        Ctrl+D",SCENE_COMMAND_SELECTNONE;
		mitem "Select By...",0;
		mitem "Lock Selection        Space",SCENE_COMMAND_LOCKSELECTION;
		mitem_separator;
		mitem "Reload Scene",SCENE_COMMAND_RELOADSCENE;
	}
	menu "Load"
	{
		mitem "Load Data File", SCENE_COMMAND_LOADDATAFILE;
		mitem "Load File Objects        Ins",SCENE_COMMAND_LOADBJECTS;
		mitem "Load Camera Tracks",SCENE_COMMAND_LOADCAMERATRACKS;
		mitem "Load To Group",SCENE_COMMAND_LOAD_TO_GROUP;
		mitem "Load To Bones",SCENE_COMMAND_LOAD_TO_BONES;
		mitem "Merge Scene",SCENE_COMMAND_MERGESCENE;

	}
	menu "Create"
	{
		mitem "Light",SCENE_COMMAND_CREATE_LIGHT;
		mitem "Locator",SCENE_COMMAND_CREATE_LOCATOR;
		mitem "Bones",SCENE_COMMAND_CREATE_BONES;
		mitem "Particles",SCENE_COMMAND_CREATE_PARTICLES;
		mitem "Portal",SCENE_COMMAND_CREATE_PORTAL;
		mitem "Sound",SCENE_COMMAND_CREATE_SOUND;
		mitem "Mesh",SCENE_COMMAND_CREATE_MESH;
		mitem "Octree",SCENE_COMMAND_CREATE_OCTREE;
		mitem "Terrain",SCENE_COMMAND_CREATE_TERRAIN;
		mitem "Sun", SCENE_COMMAND_CREATE_SUN;
		mitem "Grass", SCENE_COMMAND_CREATE_GRASS;
		mitem "Water", SCENE_COMMAND_CREATE_WATER;
		mitem "Particles Flow", SCENE_COMMAND_CREATE_PARTICLES_FLOW;
		mitem "Tile Terrain", SCENE_COMMAND_CREATE_TERRAIN2;
		mitem "Road", SCENE_COMMAND_CREATE_ROAD;
		mitem "Road Fork", SCENE_COMMAND_CREATE_ROADFORK;
		mitem "Line", SCENE_COMMAND_CREATE_LINE;
		mitem "Movie", SCENE_COMMAND_CREATE_MOVIE;
		mitem "Camera", SCENE_COMMAND_CREATE_CAMERA;
		mitem "Shock Wave", SCENE_COMMAND_CREATE_SHOCKWAVE;
		mitem "BeamSun", SCENE_COMMAND_CREATE_BEAMSUN;
		mitem "Sphere", SCENE_COMMAND_CREATE_SPHERE;
		mitem "Movie2", SCENE_COMMAND_CREATE_MOVIE2;
	}
	menu "Group"
	{
		mitem "Group",SCENE_COMMAND_GROUP;
		mitem "Ungroup",SCENE_COMMAND_UNGROUP;
		mitem_separator;
		mitem "Open",0;
		mitem "Close",0;
		mitem_separator;
		//mitem "Attach",0;
		//mitem "Deattach",SCENE_COMMAND_DEATTACH;
		mitem "Link",SCENE_COMMAND_LINK;
		mitem "Unlink",SCENE_COMMAND_UNLINK;
	}

	menu "Options"
	{
		mitem "Snap Values",0;
		mitem "Grid        G",0;
		mitem "Portal Render Mode",SCENE_COMMAND_PORTALRENDERMODE;
		mitem "Post Process ",SCENE_COMMAND_POSTPROCESS;
		mitem "Post Process Glow",SCENE_COMMAND_POSTPROCESS_GLOW;
		mitem "Post Process Blur",SCENE_COMMAND_POSTPROCESS_BLUR;
	
	}

	menu "Tools"
	{
		mitem "Navigator     H",SCENE_COMMAND_TOOL_NAVIGATOR;
		mitem "Scroll             M",SCENE_COMMAND_TOOL_SCROLL;
		mitem "Memory Watcher",SCENE_COMMAND_TOOL_MEMWATCHER;
		mitem_separator;
		mitem "Level Globals",SCENE_COMMAND_TOOL_LEVELGLOBALS;
		mitem "Snap Param", SCENE_COMMAND_TOOL_SNAPPARAM;
		mitem "Contour",0;
		mitem "Font Maker",SCENE_COMMAND_TOOL_FONTMAKER;
		mitem "Texture Converter",SCENE_COMMAND_TOOL_TEXTURE_CONVERTER;
		mitem "Animation Editor",SCENE_COMMAND_TOOL_ANIEDITOR;
		mitem "Animation Tracker",SCENE_COMMAND_TOOL_ANITRACKER;
		mitem "Fragment Editor", SCENE_COMMAND_TOOL_FRAGMENTEDITOR;
	}
	menu "Engine"
	{
		//mitem "Start",SCENE_COMMAND_ENGINESTART;
		mitem "Start Map",SCENE_COMMAND_ENGINESTART_MAP;
		mitem "Render System Info",SCENE_COMMAND_RENDERSYSTEM_INFO;
		mitem "Network Connect",SCENE_COMMAND_NETWORK_CONNECT;
		mitem "Network Disconnect",SCENE_COMMAND_NETWORK_DISCONNECT;
		mitem "Online",SCENE_COMMAND_NETWORK_STARTONLINE;
	}
}
