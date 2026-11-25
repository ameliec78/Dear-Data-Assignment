Vinyl[] vinyls;
int cols, rows;
float xSpacing, ySpacing;

void setup()
{
  size(1400, 900);
  
  Table table = loadTable("music-statistics.csv", "header");
  vinyls = new Vinyl[table.getRowCount()]; 
  
  // adding a border around the edge of the screen
  float margin = 40;
  float usableWidth = width - (margin * 2);
  float usableHeight = height - (margin * 2);
  
  // using wide aspect ratio to make it so there are more columns than rows
  float aspect = usableWidth / usableHeight;
  cols = ceil(sqrt(vinyls.length * aspect));
  rows = ceil(vinyls.length / cols);
   
  // cell spacing within the margins just created
  xSpacing = usableWidth / cols;
  ySpacing = usableHeight / rows;
  
  float vinylSize = min(xSpacing, ySpacing) * 0.8;
  
  // gets the data from each header in the .csv file
  for (int i = 0; i < vinyls.length; i++) {
    TableRow row = table.getRow(i);
    String date = row.getString("Date");
    int minutes = row.getInt("Minutes");
    int streams = row.getInt("Streams");
    int artists = row.getInt("Artists");
    int albums = row.getInt("Albums");
    String genre = row.getString("Genre");

    // creates a new Vinyl object
    vinyls[i] = new Vinyl(date, minutes, streams, artists, albums, genre);
    
    // putting the vinyls into rows and columns
    int col = i % cols;
    int rowNum = i / cols;
    
    vinyls[i].setSize(vinylSize);

    vinyls[i].x = (col * xSpacing) + (xSpacing / 2);
    vinyls[i].y = (rowNum * ySpacing) + (ySpacing / 2);
  }
}

void draw()
{
  background(254, 244, 232);

  for (int i = 0; i < vinyls.length; i++) {
    vinyls[i].draw();
  }

}
