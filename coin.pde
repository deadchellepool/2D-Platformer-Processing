class Coin extends Entity
{
  int value = 1;
  float speed = 5;
  boolean active = true;

  Coin(float x, float y, float w, float h)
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
    stroke(200, 140, 0);
    strokeWeight(2);

    fill(255, 215, 0);
    ellipse(x + w/2, y + h/2, w, h);

    fill(255, 235, 120);
    ellipse(x + w/2, y + h/2, w*0.65, h*0.65);

    noStroke();
  }
}
