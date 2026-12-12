class Obstacle extends Enemy//only reusing the enemy functions
{
  Obstacle(float x, float y, float w, float h)
  {
    super(x, y, w, h);

    speed = 5;
    damage = 15;
  }

  void display()
  {
    fill(80);
    rect(x, y, w, h);

    fill(255, 200, 0);

    for(float i = 0; i + 10 <= w; i += 20)
    {
      rect(x + i, y, 10, h);
    }
  }
}
