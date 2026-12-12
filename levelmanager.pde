class LevelManager
{
  ArrayList<Platform>platforms;
  CollisionManager collisionManager;
  CoinManager coinManager;
  EnemyManager enemyManager;
  
  LevelManager(CollisionManager collisionManager,  CoinManager coinManager, EnemyManager enemyManager)
  {
    this.collisionManager = collisionManager;
    this.coinManager = coinManager;
    this.enemyManager = enemyManager;
    
    platforms = new ArrayList<Platform>();
  }
  
  void addPlatform(float x, float y, float w, float h)
  {
    Platform p = new Platform(x, y, w, h);
    platforms.add(p);
    collisionManager.add(p.collider);
    
    for(int i = 0; i < 3; i++)
    {
      coinManager.addCoin(x + 50 + i*40, 550);
    }
  }
  
  void generatePlatform()
  {
    Platform last = platforms.get(platforms.size() - 1);
    //.get() can retrieve an object from the ArrayList
    
    float newWidth = random(250, 700);
    float newX = last.x + last.w + 175;
    addPlatform(newX, 600, newWidth, 200);
    
    if(random(1) < 0.5)
    {
      float obstacleX = newX + newWidth/2 - 40;
      enemyManager.addObstacle(obstacleX, 515, 80, 50);
    }
  }
  
  void update()
  {
    for(Platform p: platforms)
    {
      p.update();
    }
    
    Platform last = platforms.get(platforms.size()-1);
    
    if(last.x + last.w <= width)
    {
      generatePlatform();
    }
  }
  
  void display()
  {
    for(Platform p: platforms)
    {
      p.display();
    }
  }
  
  void beginning()
  {
    addPlatform(0, 600, 350, 200);
    addPlatform(450, 600, 350, 200);
  }
  
}
