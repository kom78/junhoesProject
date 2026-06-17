void Settings(){
    TraceBackGroundSetting();
    HorseSetting();
    HorseUISetting();
}

// setting 에 넣을 함수 설정
void HorseSetting(){
    //최대 말
    horses = new HorseDefs[50];

    // 말들 초기화
    // 무조건 SimpleHorse임
    simpleHorse = new SimpleHorse("Horse1.png", "Horse2.png", "Horse3.png", "Horse4.png", "Horse5.png");
    chanMinHorse = new SimpleHorse("ChanMinHorse1.png", "ChanMinHorse2.png", "ChanMinHorse3.png", "ChanMinHorse4.png", "ChanMinHorse5.png");
    standHorse = new SimpleHorse("StandHorse1.png", "StandHorse2.png", "StandHorse3.png", "StandHorse4.png", "StandHorse5.png");
    oHorse = new SimpleHorse("OHorse1.png", "OHorse2.png", "OHorse3.png", "OHorse4.png", "OHorse5.png");
    cuteHorse = new CuteHorse("CureHorse1.png", "CureHorse2.png", "CureHorse3.png", "CureHorse4.png", "CureHorse5.png");
    sibarHorse = new Nakta("Sibar1.png", "Sibar2.png", "Sibar3.png", "Sibar4.png", "Sibar5.png");
    unicon = new SimpleHorse("Unicon1.png", "Unicon2.png", "Unicon3.png", "Unicon4.png", "Unicon5.png");
    happyHorse = new SimpleHorse("HappyHorse1.png", "HappyHorse2.png", "HappyHorse3.png", "HappyHorse4.png", "HappyHorse5.png");
    _찬민 = new 찬민("찬민1.png", "찬민2.png", "찬민3.png", "찬민4.png" ,"찬민5.png");
    // 작명 실수
    pikaHorse = new SimpleHorse("PikaHorse.png", "PikaHorse2.png", "PikaHorse3.png", "PikaHorse4.png", "PikaHorse5.png");

    // 전체 배열에 말 지정
    horses[0] = simpleHorse;
    horses[1] = chanMinHorse;
    horses[2] = standHorse;
    horses[3] = oHorse;
    horses[4] = cuteHorse;
    horses[5] = pikaHorse;
    horses[6] = sibarHorse;
    horses[7] = unicon;
    horses[8] = happyHorse;
    horses[9] = _찬민;

    // CreateRandomHorse에서 다룬다.
    currentHorse = new HorseDefs[5];
    rank = new HorseDefs[currentHorse.length];
    
    // 이건 테스트임 아마도 기억안남 ㅅㄱ
    MakeRanHorse();

    for(int i = 0; i < currentHorse.length; i++){
        if (currentHorse[i] == null) continue;

        // horses[i].InitializeImg();
        currentHorse[i].InitializePos((0) + 50, height/2 + (i * 50));
    }
}

void HorseUISetting(){
    horse1 = new HorseNumUI();
    horse2 = new HorseNumUI();
    horse3 = new HorseNumUI();
    horse4 = new HorseNumUI();
    horse5 = new HorseNumUI();
}

void TraceBackGroundSetting(){
    t_background = loadImage("Track.png");
}