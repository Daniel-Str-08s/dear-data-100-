import java.time.LocalDate;

Table data;
String[] days = {"Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"};
String info = "Aim at a target to see the session";

void setup() {
  size(1100, 520);
<<<<<<< HEAD
  data = loadTable("kovaaks_heatmap_data.csv", "header");
=======
  data = loadTable("kovaaks_heatmap_data 1.csv", "header");
>>>>>>> cfb0905b872758f74be1c00f5ffc5d2dcfdd6015
  noCursor();
}

void draw() {
<<<<<<< HEAD
  background(0);
=======
  background(25, 28, 35);
>>>>>>> cfb0905b872758f74be1c00f5ffc5d2dcfdd6015
  info = "Aim at a target to see the session";

  fill(255);
  textAlign(LEFT, CENTER);
  textSize(24);
<<<<<<< HEAD
  text("KovaaK's training tracker", 40, 40);
  textSize(14);
  text("Bigger target = more minutes     Yellow = personal best", 40, 70);
=======
  text("KovaaK's Training Range", 40, 40);
  textSize(14);
  text("Bigger target = more minutes     Gold = personal best", 40, 70);
>>>>>>> cfb0905b872758f74be1c00f5ffc5d2dcfdd6015
  for (int i = 0; i < 7; i++) {
    text(days[i], 30, 130 + i * 50);
  }
  text("Feb", 80, 465);
  text("Nov 2026", 1000, 465);

  showSessions();

  fill(255);
  textAlign(LEFT, CENTER);
  textSize(16);
  text(info, 40, 495);
  drawCrosshair(mouseX, mouseY);
}

// My own method: reads each row and places a target
void showSessions() {
  long firstMonday = LocalDate.of(2026, 2, 9).toEpochDay();

  for (TableRow row : data.rows()) {
    String date = row.getString("Date");
    float mins = row.getFloat("Minutes_Played");
    boolean pb = row.getString("Hit_PB").equals("True");

    int[] d = int(split(date, '.'));
    int sinceStart = (int) (LocalDate.of(d[0], d[1], d[2]).toEpochDay() - firstMonday);
    float x = 90 + (sinceStart / 7) * 24;
    float y = 130 + (sinceStart % 7) * 50;
    float size = map(sqrt(mins), 1, sqrt(48), 9, 23);

    drawBullseye(x, y, size, pb);

    if (dist(mouseX, mouseY, x, y) < 12) {
      info = date + "     " + mins + " minutes     " + (pb ? "PERSONAL BEST" : "no PB");
    }
  }
}

// My own method: draws one target
void drawBullseye(float x, float y, float size, boolean pb) {
  color main = pb ? color(255, 190, 40) : color(220, 60, 60);
  noStroke();
  fill(main);
  ellipse(x, y, size, size);
  fill(245);
  ellipse(x, y, size * 0.66, size * 0.66);
  fill(main);
  ellipse(x, y, size * 0.33, size * 0.33);

  if (pb) {
    stroke(main);
    strokeWeight(1);
    line(x - size * 0.75, y, x - size * 0.5, y);
    line(x + size * 0.5, y, x + size * 0.75, y);
    line(x, y - size * 0.75, x, y - size * 0.5);
    line(x, y + size * 0.5, x, y + size * 0.75);
  }
}

// My own method: replaces the mouse with an aiming crosshair
void drawCrosshair(float x, float y) {
<<<<<<< HEAD
  stroke(255, 0, 0);
=======
  stroke(0, 255, 120);
>>>>>>> cfb0905b872758f74be1c00f5ffc5d2dcfdd6015
  strokeWeight(2);
  line(x - 12, y, x - 4, y);
  line(x + 4, y, x + 12, y);
  line(x, y - 12, x, y - 4);
  line(x, y + 4, x, y + 12);
}
