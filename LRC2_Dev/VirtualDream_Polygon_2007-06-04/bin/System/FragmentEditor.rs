#include "fragmenteditor.h"

window 
{
	id FRAGMENTEDITOR_MAINWINDOW;
	class	"vdwndstd";
	title 	"Fragment Editor";
	pos 	0, 0, 408, 720;
	closeicon; caption;
	border;	center;
	makewindow;
	
	
	menu "File"
	{
		mitem "New", FRAGMENTEDITOR_NEW;
		mitem "Open", FRAGMENTEDITOR_OPEN;
		mitem_separator;
		mitem "Save", FRAGMENTEDITOR_SAVE;
		mitem "Save As", FRAGMENTEDITOR_SAVEAS;
		mitem_separator;
		mitem "Exit", FRAGMENTEDITOR_CLOSE;
	}

	menu "Add"
	{
	}

	menu "Edit"
	{
		mitem "Delete", FRAGMENTEDITOR_DELETESELECT;
	}
}

window{ class "checkbox"; title "Auto Save";
	id FRAGMENTEDITOR_AUTOSAVE;
	offset 0,0; xpos 2; winsize 192,20; }

window { class	"fragmenteditor"; title "Fragment Editor";
	offsetbysize 0,1; offset 0,2; xpos 2; winsize 400,648; 
	id FRAGMENTEDITOR_EDITOR;
}