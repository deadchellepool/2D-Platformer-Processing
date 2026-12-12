class GroundEnemy extends Enemy
{
  GroundEnemy(float x, float y, float w, float h)
  {
    super(x, y, w, h);

    speed = 10;
    damage = 20;
  }

  void display()
  {
    fill(200, 50, 50);
    rect(x, y, w, h, 8);

    fill(255);
    ellipse(x + w*0.25, y + h*0.3, 10, 10);
    ellipse(x + w*0.75, y + h*0.3, 10, 10);

    fill(0);
    ellipse(x + w*0.25, y + h*0.3, 5, 5);
    ellipse(x + w*0.75, y + h*0.3, 5, 5);
  }
}
