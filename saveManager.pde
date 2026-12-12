class SaveManager
{
  int highScore = 0;
  int totalCoins = 0;


  String fileName = "data/save.json";
  
  void save()
  {
    JSONObject json = new JSONObject();

    json.setInt("highScore", highScore); //setInt stores a int
    json.setInt("totalCoins", totalCoins);

    saveJSONObject(json, fileName);
  }
  
  void load()
  {
    File file = new File(sketchPath(fileName));

    if(!file.exists())
    {
      save();
      return;
    }

    try
    {
      JSONObject json = loadJSONObject(sketchPath(fileName));

      highScore = max(0, json.getInt("highScore"));
      totalCoins = max(0, json.getInt("totalCoins"));
    }
    catch(Exception e)
    {
      resetData();
      save();
    }
  }
  
  void resetData()
  {
    highScore = 0;
    totalCoins = 0;
  }
  
  void finishRun(Player p)
  {
    if(p.score > highScore)
    {
      highScore = p.score;
    }

    totalCoins += p.coins;
    p.coins = 0;
    save();
  }
}
