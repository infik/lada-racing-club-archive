#include "flare.c"
#include "mission1.c"
#include "interface.c"
#include "particles.c"

// files names
string RoadFileName;
string BikeFileName;
string MoskitFileName;

// MAXs objects names
string RoadPatchName;
string RearWheel;		// заднее колесо - шина
string RearWheelBase;   // заднее колесо - обод и спицы
string FrontWheel;
string FrontWheelBase;
string StartPosition;	// bike start position (max dummy object)
string SkyName;			// sky sphere object name
string FlaresGroupName; // flares group name

string Interface_SpeedTexture;
string Interface_TargetTexture;
string FlareTextureName;
string TrailTextureName;
string TrailTextureName2;

float CameraDeltaZ;		// расстояние от камеры до байка по оси z (направление движения)
float CameraDeltaY;		// смещение камеры по оси y (вверх)
string MainCharacterName;

void Main()
{
	InitChains();
	InitFlares();
	InitParticles();


	Interface_SpeedTexture = "resources\\speed.tga";
	Interface_TargetTexture = "resources\\default_target.tga";
	FlareTextureName = "resources\\staticflare.tga";
	TrailTextureName = "resources\\gradient.tga";
	TrailTextureName2 = "resources\\gradient_red.tga";
	RoadFileName = "resources\\road.g";	// file name
	MoskitFileName = "resources\\moskit.g";
	RoadPatchName = "road";
	RearWheel = "RearWheel";
	FrontWheel = "FrontWheel";

	SkyName = "Sky";	
	StartPosition = "StartPosition";
	FlaresGroupName = "targets";

	CameraDeltaZ = 6.25;
	CameraDeltaY = 2.0;

//	PlayVideo("resources\\fr.avi");
//	InitInterface();
//	CreateEntity("INTERFACE_MAIN");
//	InitMission_Ada_01();


}

void InitChains()
{
	CreateChain("models"); ChainStatus("models",1);
	CreateChain("blend");  ChainStatus("blend",1);
	CreateChain("camera"); ChainStatus("camera",1);
	CreateChain("interface"); ChainStatus("interface",1);
	CreateChain("front"); ChainStatus("front",1);
}