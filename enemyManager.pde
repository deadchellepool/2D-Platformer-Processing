class EnemyManager
{
  ArrayList<Enemy>enemies;
  CollisionManager collisionManager;
  
  EnemyManager(CollisionManager collisionManager)
  {
    this.collisionManager = collisionManager;
    enemies = new ArrayList<Enemy>();
  }
  
  void addEnemy(float x, float y, float w, float h)
  {
    Enemy e;

    if(random(1) < 0.7) //creates a 70% chance of spawning a ground enemy and a 30% chance of spawning a flying enemy
    {
      e = new GroundEnemy(x, y, w, h);
    }
    else
    {
      e = new FlyingEnemy(x, y - 130, w, h);
    }
    enemies.add(e);
    collisionManager.add(e.collider);
  }
  
  void addObstacle(float x, float y, float w, float h)
  {
    Obstacle o = new Obstacle(x, y, w, h);
    enemies.add(o);
    collisionManager.add(o.collider);
  }

  void generateEnemy()
  {
    Enemy last = enemies.get(enemies.size()-1);
    float newX = last.x + last.w + random(400, 1200);
    addEnemy(newX, 560, 40, 40);
  }
  
  void removeInactive()
  {
    for(int i = enemies.size()-1; i >= 0; i--)
    {
      Enemy e = enemies.get(i);

      if(!e.active)
      {
        collisionManager.remove(e.collider);
        enemies.remove(i);
      }
    }
  }

  void display()
  {
    for(Enemy e: enemies)
    {
      e.display();
    }
  }
  
  void update()
  {
    for(Enemy e: enemies)
    {
      e.update();
    }
  }
  
  void beginning()
  {
    addEnemy(800, 220, 50, 50);
  }
}
