class Collider
{
  Entity owner;
  
  float x, y, w, h;
  
  Collider(Entity owner)
  {
    this.owner = owner;
    update();
  }
  
  void update()
  {
    this.x = owner.x;
    this.y = owner.y;
    this.w = owner.w;
    this.h = owner.h;
  }
}
