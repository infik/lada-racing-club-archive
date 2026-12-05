string IT_MainScreen;

#define I_MAIN_BUTTONS_NUM	8
int ButtonsNum;
string ButtonsTexture[I_MAIN_BUTTONS_NUM];

void InitInterface()
{
	ButtonsNum = I_MAIN_BUTTONS_NUM;

	IT_MainScreen = "resources\\main screen background.tga";
}