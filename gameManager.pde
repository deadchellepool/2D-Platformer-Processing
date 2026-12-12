class GameManager
{
  int gameState = 1;

  void update()
  {
    if(gameState == 1)
    {
      if(player.health <= 0 || player.y >= height)
      {
        saveManager.finishRun(player);
        gameState = 3;
      }
    }
  }
  
  void displayGameOver()
  {
    background(30);

    fill(255);
    textAlign(CENTER, CENTER);

    textSize(60);
    text("GAME OVER", width/2, height/2 - 50);

    textSize(24);
    text("Press R to Restart", width/2, height/2 + 30);
    
    textSize(24);

    text("Score: " + player.score,width/2, height/2 + 80);
    text("High Score: " + saveManager.highScore, width/2, height/2 + 120);
    text("Total Coins: " + saveManager.totalCoins, width/2, height/2 + 160);

    textAlign(LEFT, BASELINE);
  }
}
