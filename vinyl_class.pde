class Vinyl
{
  float x, y;

  String date;
  String genre;
  int minutes, streams, artists, albums, mood;

  float diameter1;
  color colour1;

  float diameter2, diameter3;

  float arcDiameter4, arcDiameter5, arcDiameter6;

  float angle = 0;
  float rotationSpeed;
  float streamArcLength, artistArcLength, albumArcLength;
  color genreColour;
  
  float scale = 1;
  
  float outerWeight;

  Vinyl(String d, int m, int s, int art, int alb, String g, int md)
  {
    date = d;
    minutes = m;
    streams = s;
    artists = art;
    albums = alb;
    genre = g;
    mood = md;

    x = 100;
    y = 100;

    //main part of vinyl
    diameter1 = 100;
    colour1 = color(#171717);

    //colour strip on vinyl
    diameter2 = 35;

    //centre hole of vinyl
    diameter3 = 7;

    arcDiameter4 = 55;
    arcDiameter5 = 70;
    arcDiameter6 = 85;

    //mapping data
    rotationSpeed = map(minutes, 0, 200, 0.01, 0.2);
    streamArcLength = map(streams, 0, 50, 0, HALF_PI * 1.5);
    artistArcLength = map(artists, 0, 20, 0, HALF_PI * 1.5);
    albumArcLength = map(albums, 0, 20, 0, HALF_PI * 1.5);
    outerWeight = map(mood, 1, 3, 1, 6);

    //mapping the colour
    if (genre.equals("alternative")) {
      genreColour = color(#ffadad);
    } else if (genre.equals("hyperpop")) {
      genreColour = color(#ffd6a5);
    } else if (genre.equals("pop")) {
      genreColour = color(#FAFC7F);
    } else if (genre.equals("rock")) {
      genreColour = color(#caffbf);
    } else if (genre.equals("indie rock")) {
      genreColour = color(#9bf6ff);
    } else if (genre.equals("jazz rap")) {
      genreColour = color(#a0c4ff);
    } else if (genre.equals("alternative metal")) {
      genreColour = color(#bdb2ff);
    }
  }

  void draw()
  {
    pushMatrix();

    translate(x, y);
    scale(scale);
    rotate(angle);
    
    stroke(genreColour);
    strokeWeight(outerWeight);
    fill(colour1);
    circle(0, 0, diameter1);
    
    strokeWeight(1);

    noStroke();
    fill(genreColour);
    circle(0, 0, diameter2);

    noStroke();
    fill(#f2e9e4);
    circle(0, 0, diameter3);

    stroke(#D8D8D8, 80);
    noFill();
    arc(0, 0, arcDiameter4, arcDiameter4, PI, PI + albumArcLength);
    arc(0, 0, arcDiameter5, arcDiameter5, PI, PI + artistArcLength);
    arc(0, 0, arcDiameter6, arcDiameter6, PI, PI + streamArcLength);

    arc(0, 0, arcDiameter4, arcDiameter4, 0, albumArcLength);
    arc(0, 0, arcDiameter5, arcDiameter5, 0, artistArcLength);
    arc(0, 0, arcDiameter6, arcDiameter6, 0, streamArcLength);

    angle += rotationSpeed;
   
    popMatrix();
    
    fill(0, 0, 0);
    textAlign(CENTER, TOP);
    textSize(12);
    text(date, x, y + (diameter1 / 2) + 12);
  }
  
  void setSize(float newSize) {
    diameter1 = newSize;
    diameter2 = newSize * 0.35;
    diameter3 = newSize * 0.07;
    
    arcDiameter4 = newSize * 0.55;
    arcDiameter5 = newSize * 0.70;
    arcDiameter6 = newSize * 0.85;
  }
}
