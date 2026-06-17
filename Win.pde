// 얘들아 ㅈ버그가 ㅈㄴ 많아서 바이브코딩함 청년이다.

boolean 진짜게임끝 = false;

// 순위 저장용
HorseDefs[] rank;
int rankCount = 0;

// 플레이어 말 순위
int currentRank = -1;

void 초기화()
{
    rank = new HorseDefs[currentHorse.length];
    rankCount = 0;

    currentRank = -1;
    진짜게임끝 = false;

    bgm = new SoundFile(this, "Bgm.mp3");
}

void 승리확인조건이다맨이야()
{
    textSize(80);
    text(bettingSystem.getCurrentMoney(), 60, 60);

    if (currentHorse == null)
        return;

    // 순위 갱신
    누가_먼저_들어왔누();

    // 내 말 순위 찾기
    if(currentRank == -1)
    {
        for(int i = 0; i < rankCount; i++)
        {
            if(rank[i] == currentHorse[selectH])
            {
                currentRank = i + 1;
                break;
            }
        }
    }

    // 이미 결과 처리 끝났으면 종료
    if(진짜게임끝)
        return;

    // 내 말이 들어왔는지 확인
    if(currentRank != -1)
    {
        진짜게임끝 = true;

        if(currentRank == 1)
        {
            println("1등!");

            bettingSystem.setCurrentMoney(
              // 이거 뭐누ㅋㅋㅋㅋㅋ 읽기전용이 아니네
                // bettingSystem.getCurrentMoney() + 1000
                bettingSystem.getCurrentBettingMoney() * 2
            );
        }
        else
        {
            println(currentRank + "등");

            // 패배 처리
            // 원하는 로직 넣기
        }
    }
}

void 누가_먼저_들어왔누()
{
    for(int i = 0; i < currentHorse.length; i++)
    {
        if(currentHorse[i] == null)
            continue;

        if(!currentHorse[i].GetGameEnd())
            continue;

        boolean alreadyRanked = false;

        for(int j = 0; j < rankCount; j++)
        {
            if(rank[j] == currentHorse[i])
            {
                alreadyRanked = true;
                break;
            }
        }

        if(!alreadyRanked)
        {
            rank[rankCount] = currentHorse[i];

            println(
                (rankCount + 1)
                + "등 : 말 "
                + i
            );

            rankCount++;
        }
    }
}