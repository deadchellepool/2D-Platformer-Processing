class Enemy extends Entity
{
  float speed =10;
  int damage = 20;
  boolean active = true;

  Enemy(float x, float y, float w, float h)
  {
    this.x = x;
    this.y = y;
    this.w = w;
    this.h = h;

    collider = new Collider(this);
  }

  void update()
  {
    x -= speed;
    collider.update();

    if(x + w <= 0)
    {
      active = false;
    }
  }

  void display()
  {
    fill(200, 50, 50);
    rect(x, y, w, h, 8);
  }
}
