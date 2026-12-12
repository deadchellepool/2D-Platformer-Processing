class FlyingEnemy extends Enemy
{
  float baseY;
  float angle = 0;
  float amplitude = 40;
  float frequency = 0.05;

  FlyingEnemy(float x, float y, float w, float h)
  {
    super(x, y, w, h);

    baseY = y;
    speed = 7;
    damage = 30;
  }

  void update()
  {
    angle += frequency;

    y = baseY + sin(angle) * amplitude;

    super.update();
  }

  void display()
  {
    fill(130, 70, 200);
    ellipse(x + w/2, y + h/2, w, h);

    triangle(x, y + h/2,
             x - 15, y,
             x - 15, y + h);

    triangle(x + w, y + h/2,
             x + w + 15, y,
             x + w + 15, y + h);

    fill(255);
    ellipse(x + w*0.3, y + h*0.4, 10, 10);
    ellipse(x + w*0.7, y + h*0.4, 10, 10);
  }
}
