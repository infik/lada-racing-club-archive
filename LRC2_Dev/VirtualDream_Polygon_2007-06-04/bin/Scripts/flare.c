// Flare configuration

#define FLARE_GROUPS_NUM	2

int 	FlareGroupsNum;
string 	FlareGroup_Name[FLARE_GROUPS_NUM];
string 	FlareGroup_TextureName[FLARE_GROUPS_NUM];
float	FlareGroup_Size[FLARE_GROUPS_NUM];
float	FlareGroup_FarDistance[FLARE_GROUPS_NUM];

void InitFlares()
{
	FlareGroupsNum = 1;//FLARE_GROUPS_NUM;

	// group 1
	FlareGroup_Name[0] = "targets";//"flare";
	FlareGroup_TextureName[0] = "resources\\staticflare.tga";
	FlareGroup_Size[0] = 256.0;
	FlareGroup_FarDistance[0] = 500.0;

	// group 2
	FlareGroup_Name[1] = "0_targets";
	FlareGroup_TextureName[1] = "resources\\gradient.tga";
	FlareGroup_Size[1] = 128.0;
	FlareGroup_FarDistance[1] = 800.0;

}