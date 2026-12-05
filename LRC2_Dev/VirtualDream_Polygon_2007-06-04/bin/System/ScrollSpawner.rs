#include "ScrollDefines.h"
#include "UserDefines.h"

window 
{
	class	"vdwndstd";
	title 	"Properties";
	pos 	0,0,200,506;
	border;
}

window
{
	class	"button";
	title	"Spawner Properties";
	pos 	2,2,192,20;
	border;
	flip;
	id 0;
}

window { class "text";	   title "Name";                                            obs 0,1; offset 0,2; xpos 2; winsize 80,20; }
window { class "edit";                          id SCROLL_ID_SPAWNER_NAME;          obs 0,1; offset 0,2; winsize 192,20;  border; }

window { class "text";	   title "Limit";                                           obs 0,1; offset 2,2; xpos 2; winsize 80,20; }
window { class "edit";                          id SCROLL_ID_SPAWNER_LIMIT;         obs 0,1; offset 0,2; winsize 192,20;  border; }

window { class "text";	   title "LifeTime";                                        obs 0,1; offset 2,2; xpos 2; winsize 80,20; }
window { class "edit";                          id SCROLL_ID_SPAWNER_LIFE_TIME;     obs 0,1; offset 0,2; winsize 192,20;  border; }

window { class "text";	   title "TimeStep";                                        obs 0,1; offset 2,2; xpos 2; winsize 80,20; }
window { class "edit";                          id SCROLL_ID_SPAWNER_TIME_STEP;     obs 0,1; offset 0,2; winsize 192,20;  border; }

window { class "text";	   title "SpawnStep";                                       obs 0,1; offset 2,2; xpos 2; winsize 80,20; }
window { class "edit";                          id SCROLL_ID_SPAWNER_SPAWN_STEP;    obs 0,1; offset 0,2; winsize 192,20;  border; }

window { class "checkbox"; title "Enabled";     id SCROLL_ID_SPAWNER_ENABLED;       obs 0,1; offset 2,2; xpos 2; winsize 192,20; }

window { class "text";	   title "Flags";                                           obs 0,1; offset 2,2; xpos 2; winsize 80,20; }
window { class "edit";                          id SCROLL_ID_SPAWNER_FLAGS;         obs 0,1; offset 0,2; winsize 192,20;  border; }

window { class "text";	   title "CoordSystem";                                     obs 0,1; offset 0,2; xpos 2; winsize 100,20; }
window { class "droplist";                      id SCROLL_ID_SPAWNER_COORD_SYSTEM;  obs 1,0; offset 0,2; winsize 90,20; border; makewindow; item "Absolute"; item "Relative"; item "Local"; }

window { class "text";	   title "SpawnTypes";                                      obs 0,1; offset 2,2; xpos 2; winsize 80,20; }
window { class "list"; 	                        id SCROLL_ID_SPAWNER_SPAWN_LIST;    obs 0,1; offset 0,2; xpos 2; winsize 192,70; border; }
window { class "button";   title "Add";         id SCROLL_ID_SPAWNER_ADD_SPAWN;     obs 0,1; offset 0,2; winsize 95,20; border; }
window { class "button";   title "Delete";      id SCROLL_ID_SPAWNER_DEL_SPAWN;     obs 1,0; offset 2,0; winsize 95,20; border; }
window { class "text";	   title "Type";                                            obs 0,1; offset 0,2; xpos 2; winsize 90,20; }
window { class "edit";                          id SCROLL_ID_SPAWNER_SPAWN_TYPE;    obs 1,0; offset 0,2; winsize 100,20;  border; }
window { class "text";	   title "Wieght";                                          obs 0,1; offset 0,2; xpos 2; winsize 90,20; }
window { class "edit";                          id SCROLL_ID_SPAWNER_SPAWN_WEIGHT;  obs 1,0; offset 0,2; winsize 100,20;  border; }

window { class "text";	   title "GeometryType";                                    obs 0,1; offset 2,8; xpos 2; winsize 100,20; }
window { class "droplist";                      id SCROLL_ID_SPAWNER_GEOMETRY_TYPE; obs 1,0; offset 0,2; winsize 90,20; border; makewindow; item "Box"; item "Sphere";}