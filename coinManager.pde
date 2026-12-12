class CoinManager
{
  ArrayList<Coin> coins;
  CollisionManager collisionManager;

  CoinManager(CollisionManager cm)
  {
    collisionManager = cm;
    coins = new ArrayList<Coin>();
  }

  void addCoin(float x, float y)
  {
    Coin c = new Coin(x, y, 25, 25);

    coins.add(c);
    collisionManager.add(c.collider);
  }

  void update()
  {
    for(Coin c : coins)
    {
      c.update();
    }

    removeInactive();
  }

  void display()
  {
    for(Coin c : coins)
    {
      c.display();
    }
  }

  void removeInactive()
  {
    for(int i = coins.size()-1; i >= 0; i--)
    {
      Coin c = coins.get(i);

      if(!c.active)
      {
        collisionManager.remove(c.collider);
        coins.remove(i);
      }
    }
  }
}
