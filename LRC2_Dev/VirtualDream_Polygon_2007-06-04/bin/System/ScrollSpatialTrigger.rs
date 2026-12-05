#include "ScrollDefines.h"
#include "UserDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Properties";
	pos 	0,0,200,560;
	border;
}

window
{
	class	"button";
	title	"Spatial Trigger Properties";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window { class "text";	   title "EventName";                                                            obs 0,1; offset 2,2; xpos 2; winsize 80,20; }
window { class "droplist";                      id SCROLL_ID_SPATIAL_TRIGGER_EVENT_NAME;                 obs 0,1; offset 0,2; winsize 192,20; border; makewindow; item "PHYS_EVENT_ENTER"; item "PHYS_EVENT_STAY"; item "PHYS_EVENT_LEAVE"; }

window { class "checkbox"; title "Enabled";     id SCROLL_ID_SPATIAL_TRIGGER_ENABLED;                    obs 0,1; offset 2,2; xpos 2; winsize 192,20; }
window { class "checkbox"; title "AutoDisable"; id SCROLL_ID_SPATIAL_TRIGGER_AUTODISABLE;                obs 0,1; offset 2,2; xpos 2; winsize 192,20; }

window { class "text";	   title "Actions";                                                              obs 0,1; offset 2,2; xpos 2; winsize 80,20; }
window { class "list"; 	                        id SCROLL_ID_SPATIAL_TRIGGER_ACTIONS_LIST;               obs 0,1; offset 0,2; xpos 2; winsize 192,70; border; }
window { class "button";   title "Add";         id SCROLL_ID_SPATIAL_TRIGGER_ADD_ACTION;                 obs 0,1; offset 0,2; winsize 95,20; border; }
window { class "button";   title "Delete";      id SCROLL_ID_SPATIAL_TRIGGER_DEL_ACTION;                 obs 1,0; offset 2,0; winsize 95,20; border; }
window { class "text";	   title "Time";                                                                 obs 0,1; offset 0,2; xpos 2; winsize 90,20; }
window { class "edit";                          id SCROLL_ID_SPATIAL_TRIGGER_ACTION_TIME;                obs 1,0; offset 0,2; winsize 100,20;  border; }
window { class "text";	   title "Receiver";                                                             obs 0,1; offset 0,2; xpos 2; winsize 90,20; }
window { class "edit";                          id SCROLL_ID_SPATIAL_TRIGGER_ACTION_RECEIVER;            obs 1,0; offset 0,2; winsize 100,20;  border; }
window { class "text";	   title "ReceiverType";                                                         obs 0,1; offset 0,2; xpos 2; winsize 90,20; }
window { class "droplist";                      id SCROLL_ID_SPATIAL_TRIGGER_ACTION_RECEIVER_TYPE;       obs 1,0; offset 0,2; winsize 100,20; border; makewindow; item "All"; item "Type"; item "ID"; item "LazyId"; }
window { class "text";	   title "Message";                                                              obs 0,1; offset 0,2; xpos 2; winsize 90,20; }
window { class "list"; 	                        id SCROLL_ID_SPATIAL_TRIGGER_ACTION_MESSAGES_LIST;       obs 0,1; offset 0,2; xpos 2; winsize 192,100; border; }
window { class "text";	   title "ExtraInfo";                                                            obs 0,1; offset 0,2; xpos 2; winsize 90,20; }
window { class "edit";                          id SCROLL_ID_SPATIAL_TRIGGER_ACTION_EXTRA_INFO;          obs 1,0; offset 0,2; winsize 100,20;  border; }
window { class "text";	   title "ExtraInfoType";                                                        obs 0,1; offset 0,2; xpos 2; winsize 90,20; }
window { class "droplist";                      id SCROLL_ID_SPATIAL_TRIGGER_ACTION_EXTRA_INFO_TYPE;     obs 1,0; offset 0,2; winsize 100,20; border; makewindow; item "INT"; item "FLOAT"; item "STRING"; }

window { class "text";	   title "Executor";                                                             obs 0,1; offset 2,8; xpos 2; winsize 100,20; }
window { class "edit";                          id SCROLL_ID_SPATIAL_TRIGGER_EXECUTOR;                   obs 1,0; offset 0,2; winsize 90,20;  border; }
window { class "text";	   title "ExecutorType";                                                         obs 0,1; offset 0,2; xpos 2; winsize 100,20; }
window { class "droplist";                      id SCROLL_ID_SPATIAL_TRIGGER_EXECUTOR_TYPE;              obs 1,0; offset 0,2; winsize 90,20; border; makewindow; item "All"; item "Type"; item "Id"; }

window { class "text";	   title "GeometryType";                                                         obs 0,1; offset 2,8; xpos 2; winsize 100,20; }
window { class "droplist";                      id SCROLL_ID_SPATIAL_TRIGGER_GEOMETRY_TYPE;              obs 1,0; offset 0,2; winsize 90,20; border; makewindow; item "Box"; item "Sphere";}