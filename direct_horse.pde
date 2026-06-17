// ===== HorseRace 클래스 =====
class HorseRace {
    String[] horseNames = {"h1", "h2", "h3", "h4", "h5"}; //말 이름
    float[] ratio = {20, 20, 20, 20, 20}; //각 말 비율
    int firstH, secondH, thirdH, fourthH, fifthH; //1 ~ 5번 말 저장용 변수

    void race() { //레이스 시작
        float total = 0; //말 비율 총합
        for (float w : ratio) total += w; //말 갯수만큼 안에 있는 비율 플러스

        int[] ranking = ratioShuffle(ratio, total); //등수 내기용

        println("===== 결과 =====");
        firstH  = ranking[0] + 1; //일등 말이 0으로 나오니까 + 1 해주는거임
        secondH = ranking[1] + 1;
        thirdH  = ranking[2] + 1;
        fourthH = ranking[3] + 1;
        fifthH  = ranking[4] + 1;
        println(firstH, secondH, thirdH, fourthH, fifthH);
    }

    int[] ratioShuffle(float[] w, float total) {
        float[] remaining = w.clone(); //clone 을 사용하는 이유는 그냥 w를 가져오면 데이터 값 자체에 손상이 가기 때문임
        float remTotal = total;
        int[] rank = new int[5]; //등수 저장 배열
        boolean[] already = new boolean[5]; //이미 뽑힌 말인지 확인하는 용도

        for (int pick = 0; pick < 5; pick++) { //5마리 뽑아야하니까 5번 돌리는겨
        float rand = random(remTotal); //0부터 남은 총합까지 랜덤값 추출
        boolean picked = false;

        for (int i = 0; i < 5; i++) {
            if (already[i]) continue; //already가 등수니까 저 already 안에 들어간 번호는 제외해야 하니까 continue 사용
            rand -= remaining[i]; //랜덤 값에서 현재 말의 비율를 빼
            if (rand <= 0) { //랜덤 값(100 or 80 ..등등) 에 비율(20) 을 뺏을 때 0 이하면 당첨이고 그 등수를 already에 넣는거임
            rank[pick] = i; //등수 배열에 뽑힌(pick) 번호를 저장
            already[i] = true; //뽑혔다는걸 false 에서 true로 변경
            remTotal -= remaining[i]; //말 하나가 뽑혔으니 그 말을 제외한 총 합(80) 에서 또 돌리는거임
            picked = true; //뽑혔다
            break; //멈춤
            }
        }

        //보정 하는 코드인데 존재 이유가 만약 0.0001 의 차이로 위에 for문을 통과했을시 그냥 마지막 등수에 넣는거임
        if (!picked) {
            for (int i = 0; i < 5; i++) {
            if (!already[i]) {
                rank[pick] = i;
                already[i] = true;
                remTotal -= remaining[i];
                break;
            }
            }
        }
        }
        return rank;
    }
}