Player player;
CollisionManager collisionManager;
LevelManager levelManager;
EnemyManager enemyManager;
GameManager gameManager;
CoinManager coinManager;
SaveManager saveManager;

void setup()
{
  size(800, 800);
  
  saveManager = new SaveManager();
  saveManager.load();

  gameManager = new GameManager();

  resetGame();
  
}

void draw()
{
  background(255);

  if(gameManager.gameState == 1)
  {
    player.update();
    levelManager.update();
    enemyManager.update();
    coinManager.update();

    player.grounded = false;

    Platform hit = collisionManager.checkGround(player);

    if(hit != null)
    {
      player.land(hit);
    }

    checkCollisions();

    gameManager.update();

    levelManager.display();
    enemyManager.display();
    coinManager.display();
    enemyManager.generateEnemy();
    
    player.display();
    player.displayHealth();
    player.displayScore();

  }

  else if(gameManager.gameState == 3)
  {
    gameManager.displayGameOver();
  }
}

void resetGame()
{
  player = new Player(100, 250, 50, 50);

  collisionManager = new CollisionManager();
  collisionManager.add(player.collider);

  coinManager = new CoinManager(collisionManager);
  enemyManager = new EnemyManager(collisionManager);

  levelManager = new LevelManager(collisionManager, coinManager, enemyManager);
  levelManager.beginning();

  enemyManager.addEnemy(600, 560, 40, 40);
  enemyManager.addObstacle(250, 515, 80, 50);
  enemyManager.generateEnemy();

  gameManager.gameState = 1;
}

void checkCollisions()
{
  Entity hit = collisionManager.checkOverlap(player.collider);

  if(hit instanceof Enemy)
  {
    Enemy e = (Enemy)hit;

    if(e.active)
    {
      player.takeDamage(e.damage);
    }
  }

  else if(hit instanceof Coin)
  {
    Coin c = (Coin)hit;

    if(c.active)
    {
      player.collectCoin(c.value);
      c.active = false;
    }
  }
}

void keyPressed()
{
  if(gameManager.gameState == 1)
  {
    if(key == ' ')
    {
      player.jump = true;
    }

    if(key == 's' || key == 'S')
    {
      player.duck = true;
    }
  }
  else if(gameManager.gameState == 3)
  {
    if(key == 'r' || key == 'R')
    {
      resetGame();
    }
  }
}

void keyReleased()
{
  if(key == ' ')
  {
    player.jump = false;
  }
  if(key == 's' ||key == 'S')
    {
      player.duck = false;
    }
}
