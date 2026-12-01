Vinyl[] vinyls;

int cols = 5;
int rows = 3;
int vinylsPerPage = cols * rows;
int currentPage = 0;
int totalPages;

float xSpacing, ySpacing;

// arrow buttons
float prevX, nextX, buttonY;

void setup()
{
  size(1200, 800);
  
  Table table = loadTable("music-statistics.csv", "header");
  vinyls = new Vinyl[table.getRowCount()]; 
  
  // calculate how many pages there will be based on how many data entries there are
  totalPages = ceil((float) vinyls.length / vinylsPerPage);
  
  // adding a border around the edge of the screen
  float topMargin = 40;
  float sideMargin = 60;
  float bottomMargin = 100;
  
  float usableWidth = width - (sideMargin * 2);
  float usableHeight = height - topMargin - bottomMargin;
    
  // cell spacing within the margins just created
  xSpacing = usableWidth / cols;
  ySpacing = usableHeight / rows;
  
  float vinylSize = min(xSpacing, ySpacing) * 0.65;
  
  // position the buttons at the bottom center
  buttonY = height - 45;
  prevX = width / 2 - 80;
  nextX = width / 2 + 80;
  
  // gets the data from each header in the .csv file
  for (int i = 0; i < vinyls.length; i++) {
    TableRow row = table.getRow(i);
    String date = row.getString("Date");
    int minutes = row.getInt("Minutes");
    int streams = row.getInt("Streams");
    int artists = row.getInt("Artists");
    int albums = row.getInt("Albums");
    String genre = row.getString("Genre");
    int mood = row.getInt("Mood");

    // creates a new Vinyl object
    vinyls[i] = new Vinyl(date, minutes, streams, artists, albums, genre, mood);
    vinyls[i].setSize(vinylSize);
    
    int indexOnPage = i % vinylsPerPage;
    int col = indexOnPage % cols;
    int rowNum = indexOnPage / cols;
    
    vinyls[i].x = sideMargin + (col * xSpacing) + (xSpacing / 2);
    vinyls[i].y = topMargin + (rowNum * ySpacing) + (ySpacing / 2);
  }
}

void draw()
{
  background(#f0efeb);
  
  int startIndex = currentPage * vinylsPerPage;
  int endIndex = min(startIndex + vinylsPerPage, vinyls.length);

  for (int i = startIndex; i < endIndex; i++) {
    vinyls[i].draw();
  }
  
  drawNavigation();
}

void drawNavigation() {
  pushStyle();
  fill(#171717);
  noStroke();
  
  textAlign(CENTER, CENTER);
  textSize(15);
  text((currentPage + 1) + " / " + totalPages, width / 2, buttonY);
  
  if (currentPage > 0) {
    triangle(prevX - 10, buttonY, prevX + 10, buttonY - 12, prevX + 10, buttonY + 12);
  }
  
  if (currentPage < totalPages - 1) {
    triangle(nextX + 10, buttonY, nextX - 10, buttonY - 12, nextX - 10, buttonY + 12);
  }
  popStyle();
}

void mousePressed() {
  
  if (currentPage > 0 && dist(mouseX, mouseY, prevX, buttonY) < 25) {
    currentPage --;
  }
  
  else if (currentPage < totalPages - 1 && dist(mouseX, mouseY, nextX, buttonY) < 25) {
    currentPage++;
  }
}
