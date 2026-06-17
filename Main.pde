import processing.sound.*;

SoundFile bgm;

// 배경
PImage t_background;

// 전체 말 배열 선언
HorseDefs[] horses;

// 현재 화면에 말들 배열 선언
HorseDefs[] currentHorse;

HorseDefs simpleHorse;
HorseDefs chanMinHorse;
HorseDefs standHorse;
HorseDefs oHorse;
HorseDefs cuteHorse;
HorseDefs pikaHorse;
HorseDefs sibarHorse;
HorseDefs unicon;
HorseDefs happyHorse;
HorseDefs _찬민;

HorseNumUI horse1;
HorseNumUI horse2;
HorseNumUI horse3;
HorseNumUI horse4;
HorseNumUI horse5;

HorseRace hr;

boolean gameClose;

void setup(){
    size(1200, 675, P2D);
    //fullScreen();
    pixelDensity(1);
    frameRate(60);

    settingg();     
    Settings();
    settingAll(); // SettingAll.pde파일 안에 존재
    hr = new HorseRace();
    bgm = new SoundFile(this, "Bgm.mp3");

    gameClose = false;
}

void draw(){

    if(gameClose == true) 
    {
        exit();
    }

    state();
    gameDraw(); // gameDraw.pde 안에 존재   
}
