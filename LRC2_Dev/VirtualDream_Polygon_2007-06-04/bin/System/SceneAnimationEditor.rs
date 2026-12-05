#include "SceneDefines.h"
#include "SceneDefines_2x.h"

window 
{
	class	"vdwndstd";
	title 	"Animation Editor";
	pos 	0,0,200,254;
	border;
}

window 
{
	class	"hmenu";
	pos 	0,0,200,20;
	movelock;
	//backcolor 4286545791;
	backcolor 4289769648;
	id SCENE_ANIMATION_MENU;
	makewindow;
	menu "File"
	{
		mitem "Open",SCENE_ANIMATION_COMMAND_OPEN;
		mitem "Merge", SCENE_ANIMATION_COMMAND_MERGE;
		mitem "Reset",SCENE_ANIMATION_COMMAND_RESET;
		mitem "Save",SCENE_ANIMATION_COMMAND_SAVE;
		mitem "Save As",SCENE_ANIMATION_COMMAND_SAVEAS;
		mitem_separator;
		mitem "Open Scene", SCENE_ANIMATION_OPENSCENE;
		mitem_separator;
		mitem "Close",SCENE_ANIMATION_COMMAND_CLOSE;
	}
	menu "Edit"
	{
		mitem "New State",SCENE_ANIMATION_COMMAND_NEWSTATE;
		mitem "Copy State", SCENE_ANIMATION_COMMAND_COPYSTATE;
		mitem "Delete State",SCENE_ANIMATION_COMMAND_DELSTATE;
		mitem "Set State Track", SCENE_ANIMATION_COMMAND_SETSTATETRACK;
		mitem "Set State Track ALL", SCENE_ANIMATION_COMMAND_SETSTATETRACKALL;
		mitem "New Link",SCENE_ANIMATION_COMMAND_NEWLINK;
		mitem "Delete Link",SCENE_ANIMATION_COMMAND_DELLINK;
	}
	menu "Load"
	{
		mitem "Load Mesh",SCENE_ANIMATION_COMMAND_LOADMESH;
		mitem "Load Track",SCENE_ANIMATION_COMMAND_LOADTRACK;
	}
	menu "Links"
	{
		mitem "New Link",SCENE_ANIMATION_COMMAND_NEWLINK;
		mitem "Delete Link",SCENE_ANIMATION_COMMAND_DELLINK;
	}
	menu "Events"
	{
		mitem "New Event",SCENE_ANIMATION_COMMAND_NEWEVENT;
		mitem "Delete Event",SCENE_ANIMATION_COMMAND_DELEVENT;
	}
}

window { class "slider"; obs 0,1; winsize 20,20; border; invborder; id SCENE_ANIMATION_SLIDER;}
window { class "text"; obs 1,0; winsize 40,20; border; invborder; backcolor 4292861919; id SCENE_ANIMATION_TRACKFRAMES;}

window { class "list"; obs 0,1; xpos 0; offset 0,2; winsize 20,114; border; invborder; backcolor 4292861919; id SCENE_ANIMATION_STATES_LIST;}
window { class "list"; pos 0,0,20,120; border; invborder; backcolor 4292861919; id SCENE_ANIMATION_LINKS_LIST;}

window { class "button"; title "Play"; pos 220,0,60,20; winsize 60,20; border; flip; id SCENE_ANIMATION_PLAY;}
window { class "button"; title "Events"; obs 1,0; winsize 60,20; border; flip; id SCENE_ANIMATION_EVENTSEDITOR;}
window { class "button"; title "Wireframe"; obs 1,0; winsize 78,20; border; flip; id SCENE_ANIMATION_WIREFRAME;}
window { class "button"; title "Hide mesh"; obs 1,0; winsize 78,20; border; flip; id SCENE_ANIMATION_HIDEMESH;}
window { class "button"; title "Merge"; obs 1,0; winsize 78,20; border; flip; id SCENE_ANIMATION_MERGERANGES;}

window { class "text"; title "Events List"; pos 2,162,80,20;}
window { class "text"; title "Event Script"; pos 204,162,80,20;}

window { class "list"; pos 0,182,700,67; border; invborder; backcolor 4292861919; id SCENE_ANIMATION_EVENTS_LIST;}
window { class "edit"; obs 1,0; offset 2,0; winsize 500,67; border; invborder; backcolor 4292861919; id SCENE_ANIMATION_EVENT_SCRIPT;}