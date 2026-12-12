class CollisionManager
{
  ArrayList<Collider> colliders;
  
  CollisionManager()
  {
    colliders = new ArrayList<Collider>();
  }
  
  void add(Collider c)
  {
    colliders.add(c);
  }
  
  void remove(Collider c)
  {
    colliders.remove(c);
  }
  
  Entity checkOverlap(Collider collider)
  {
    for(Collider c: colliders)
    {
      if(c == collider) continue;
      if (collider.x + collider.w <= c.x ||
          collider.x >= c.x + c.w ||
          collider.y + collider.h <= c.y ||
          collider.y >= c.y + c.h)
      {
        continue;
      }
      else
      {
        return c.owner;
      }
    }
    return null;
  }
  
  Platform checkGround(Player player)//platform and player
  {
    for (Collider c : colliders)
    {
      if (c.owner instanceof Platform)
      {
        boolean aboveGround = player.x + player.w > c.x && player.x < c.x + c.w;
        boolean crossedGround = player.previousY + player.h <= c.y && player.y + player.h >= c.y;

        if (aboveGround && crossedGround && player.velocityY >= 0)
        {
          return (Platform)c.owner;
        }
      }
    }
    return null;
  }
  
}
