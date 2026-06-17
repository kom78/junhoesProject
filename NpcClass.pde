int[] bettingH = new int[5]; 

void BettingNpc() {
    for (int i = 0; i < bettingH.length; i++) {
        bettingH[i] += random(100, 10000);
    }

    println(bettingH[0], bettingH[1], bettingH[2], bettingH[3], bettingH[4]);

    println(bettingH[selectH] + bettingSystem.currentBettingMoney);
}