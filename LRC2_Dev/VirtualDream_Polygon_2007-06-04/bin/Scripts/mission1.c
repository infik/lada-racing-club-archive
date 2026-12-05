entityid BikeID;
entityid MoskitsID;
int Initialized;

int StaticGeometryCode;

void InitMissionCommon()
{
//	int StaticGeometryCode;
	int iCode;
	entityid eid;

	if(Initialized == 0)
	{
		eid = CreateEntity("VD_CAMERA");
		AddToChain("camera",eid);

		eid = CreateEntity("BIKE_INTERFACE");
		AddToChain("blend",eid);


		//eid = CreateEntity("VD_SHELL");
		//AddToChain("blend",eid);

		eid = CreateEntity("VD_SHELL2");
		AddToChain("blend",eid);

		eid = CreateEntity("VD_SHELL");
		AddToChain("blend",eid);


		//StaticGeometryCode = Geometry_LoadObject("resources\\road.g","resources\\portals.g");
		StaticGeometryCode = Geometry_LoadObject("resources\\road.g","resources\\road.g");
		//StaticGeometryCode = Geometry_LoadObject("resources\\road.g","resources\\roughland.g");
		Geometry_AddToChain("render",StaticGeometryCode);
		Geometry_AddToChain("collision",StaticGeometryCode);

		//iCode = Geometry_LoadObject("resources\\ada bike.g","resources\\ada bike.g");
		//Geometry_AddToChain("render",iCode);
		//SetClipDistance(iCode,20.0);

		//BikeID = CreateEntity("VD_BIKE");
		//AddToChain("models",BikeID);

		eid = CreateEntity("TARGETS");
		AddToChain("blend",eid);

		eid = CreateEntity("CANNONS");
		AddToChain("models",eid);

		eid = CreateEntity("VD_STATICFLARE");
		AddToChain("blend",eid);

		eid = CreateEntity("PARTICLES");
		AddToChain("front",eid);
	}
	

	//DeleteEntity(BikeID);
	//BikeID = CreateEntity("VD_BIKE");
	//AddToChain("models",BikeID);

	DeleteEntity(MoskitsID);
	//MoskitsID = CreateEntity("VD_MOSKIT");
	AddToChain("front",MoskitsID);

	
	Initialized = 1;
}

void InitMission_Ada_01()
{
	BikeFileName = "resources\\bike6.g"; // file name
	InitMissionCommon();
}


void InitMission_Leen_01()
{
	BikeFileName = "resources\\bike.g"; // file name
	InitMissionCommon();
}

void InitMission_Tina_01()
{
	BikeFileName = "resources\\bike.g"; // file name
	InitMissionCommon();
}

void InitMission_Crystal_01()
{
	BikeFileName = "resources\\bike.g"; // file name
	InitMissionCommon();

}