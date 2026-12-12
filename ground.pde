class Platform extends Entity
{
  
  Platform(float xPos, float yPos, float W, float H)
  {
    x = xPos;
    y = yPos;
    w = W;
    h = H;
   
    collider = new Collider(this);
  }
  
  void display()
  {
    fill(130, 90, 60);
    rect(x, y, w, h);

    fill(60, 160, 70);
    rect(x, y, w, 10);
  }
  
  void update()
  {
    x -= 5;
    collider.update();
  }
}
