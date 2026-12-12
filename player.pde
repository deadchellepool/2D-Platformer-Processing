class Player extends Entity
{
  float velocityY = 0;
  float gravity = 0.5;
  float jumpForce = 13;
  float speed = 5;
  
  float previousY;
  
  float health = 100;
  float maxHealth = 100;
  
  int lastDamageTime = -1000;
  int damageCooldown = 1000;
  
  boolean jump = false;
  
  boolean grounded = false;

  boolean duck = false;

  float standingHeight;
  float duckHeight = 25;
  
  int score = 0;
  int coins = 0;
  
  Collider collider;
  
  Player(float startx, float starty, float W, float H)
  {
    x = startx;
    y = starty;
    w = W;
    h = H;
    
    collider = new Collider(this);
    previousY = y;
    standingHeight = h;
  }
  
  void collectCoin(int value)
  {
    coins += value;
    score += value * 10;
  }
  void displayScore()
  {
    fill(0);
    textSize(20);

    text("Score: " + score, width - 160, 30);
    text("Coins: " + coins, width - 160, 60);
  }

  void updateDuck()
  {
    if(duck && grounded)
    {
      y += h - duckHeight;
      h = duckHeight;
    }
    else
    {
      y += h - standingHeight;
      h = standingHeight;
    }
    println(duck, grounded, h);
  }
  
  void takeDamage(int damage)
  {
    if(millis() - lastDamageTime >= damageCooldown)
    {
      health -= damage;
      health = constrain(health, 0, maxHealth);

      lastDamageTime = millis();
    }
  }

  void display()
  {
     // Body
    fill(45, 110, 180);
    rect(x, y, w, h, 7);

    // Face
    fill(255, 215, 175);
    rect(x + 6, y + 4, w - 12, 20, 5);

    // Eye
    fill(30);
    rect(x + w - 12, y + 10, 4, 5, 2);

    
  }
  
  void update()
  {
    updateDuck();
    
    previousY = y;
    velocityY += gravity;
    y += velocityY;
    
    if(jump)
    {
      if(grounded && !duck)
      {
        velocityY = -13;
        grounded = false;
      }
    }
    x = constrain(x, 0, width - w);
    collider.update();
  }
  
  void land(Platform p)
  {
    y = p.y - h;
    velocityY = 0;
    grounded = true;

    collider.update();
  }
  
  void displayHealth()
  {
    float barWidth = 200;
    float barHeight = 25;

    float currentWidth = map(health, 0, maxHealth, 0, barWidth);

    fill(180);
    rect(20, 20, barWidth, barHeight);

    fill(220, 50, 50);
    rect(20, 20, currentWidth, barHeight);

    fill(0);
    textSize(18);
    text(health + "/" + maxHealth, 20, 65);
  }
}
