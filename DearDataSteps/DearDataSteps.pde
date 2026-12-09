// I logged each count against its date.
String[] dates = {
  "2026-11-02",
  "2026-11-01",
  "2026-10-31",
  "2026-10-30",
  "2026-10-29",
  "2026-10-28",
  "2026-10-27",
  "2026-10-26",
  "2026-10-25",
  "2026-10-24",
  "2026-10-23",
  "2026-10-22",
  "2026-10-21",
  "2026-10-20",
  "2026-10-19",
  "2026-10-18",
  "2026-10-17",
  "2026-10-16",
  "2026-10-15",
  "2026-10-14",
  "2026-10-13",
  "2026-10-12",
  "2026-10-11",
  "2026-10-10",
  "2026-10-09",
  "2026-10-08",
  "2026-10-07",
  "2026-10-06",
  "2026-10-05",
  "2026-10-04",
  "2026-10-03",
  "2026-10-02",
  "2026-10-01",
  "2026-09-30",
  "2026-09-29",
  "2026-09-28",
  "2026-09-27",
  "2026-09-26",
  "2026-09-25",
  "2026-09-24",
  "2026-09-23",
  "2026-09-22",
  "2026-09-21",
  "2026-09-20",
  "2026-09-19",
  "2026-09-18",
  "2026-09-17",
  "2026-09-16",
  "2026-09-15",
  "2026-09-14",
  "2026-09-13",
  "2026-09-12",
  "2026-09-11",
  "2026-09-10",
  "2026-09-09",
  "2026-09-08",
  "2026-09-07",
  "2026-09-06",
  "2026-09-05",
  "2026-09-04",
  "2026-09-03",
  "2026-09-02",
  "2026-09-01",
  "2026-08-31",
  "2026-08-30",
  "2026-08-29",
  "2026-08-28",
  "2026-08-27",
  "2026-08-26",
  "2026-08-25",
  "2026-08-24",
  "2026-08-23",
  "2026-08-22",
  "2026-08-21",
  "2026-08-20",
  "2026-08-19",
  "2026-08-18",
  "2026-08-17",
  "2026-08-16",
  "2026-08-15",
  "2026-08-14",
  "2026-08-13",
  "2026-08-12",
  "2026-08-11",
  "2026-08-10",
  "2026-08-09",
  "2026-08-08",
  "2026-08-07",
  "2026-08-06",
  "2026-08-05",
  "2026-08-04",
  "2026-08-03",
  "2026-08-02",
  "2026-08-01",
  "2026-07-31",
  "2026-07-30",
  "2026-07-29",
  "2026-07-28",
  "2026-07-27",
  "2026-07-26"
};
int[] stepCounts = {
  13755, 5686, 3085, 4099, 12642,
  3146, 9268, 5708, 4718, 3851,
  4080, 9300, 4792, 4196, 4597,
  4597, 8936, 1907, 17431, 10963,
  1825, 4937, 3735, 11524, 1133,
  8209, 14332, 6455, 5165, 4413,
  5317, 3896, 1456, 3897, 3496,
  5294, 2079, 2187, 1948, 2735,
  4411, 4102, 5369, 6081, 4756,
  4756, 4258, 6680, 3389, 5666,
  3947, 7285, 1296, 1296, 1824,
  4689, 5444, 7314, 4837, 2138,
  3943, 1144, 5975, 6304, 6738,
  8956, 3692, 3329, 1932, 5098,
  2712, 5270, 6706, 7475, 3675,
  2758, 1984, 2685, 6173, 6496,
  5311, 7801, 1172, 1374, 1085,
  11192, 7442, 4884, 1856, 3103,
  5439, 6820, 6078, 5249, 1981,
  5303, 8805, 4778, 1171, 10162
};
StepDay[] days = new StepDay[100];
int currentPage = 0;
final int BARS_PER_PAGE = 10;

final int CHART_TOP = 190;
final int CHART_BOTTOM = 465;
final int CHART_LEFT = 115;
final int CHART_RIGHT = 1115;

void setup() {
  size(1200, 620);
  smooth(4);
  textFont(createFont("SansSerif", 16));
  for (int i = 0; i < dates.length; i++) {
    days[i] = new StepDay(dates[i], stepCounts[i]);
  }
}

void draw() {
  background(247, 242, 231);

  fill(36, 51, 57);
  textAlign(LEFT, BASELINE);
  textSize(14);
  text("DEAR DATA", 72, 62);
  textSize(34);
  text("Daily steps", 72, 108);

  int scaleMaximum = 20000;
    for (int i = 0; i < days.length; i++) {
        if (days[i].steps > scaleMaximum) {
            scaleMaximum = ((days[i].steps + 4999) / 5000) * 5000;
    }
  }

  textSize(12);
  stroke(213, 207, 191);
  strokeWeight(1);
  for (int tick = 0; tick <= 4; tick++) {
    float fraction = tick / 4.0;
    float y = CHART_BOTTOM - fraction * (CHART_BOTTOM - CHART_TOP);
    int label = round(scaleMaximum * fraction);
    line(CHART_LEFT, y, CHART_RIGHT, y);
    noStroke();
    fill(91, 103, 101);
    textAlign(RIGHT, CENTER);
    text(formatStepCount(label), CHART_LEFT - 14, y);
    stroke(213, 207, 191);
  }

  int startIndex = currentPage * BARS_PER_PAGE;
    int endIndex = min(startIndex + BARS_PER_PAGE, days.length);
  int visibleCount = endIndex - startIndex;
  float slotWidth = (CHART_RIGHT - CHART_LEFT) / (float) visibleCount;
  float barWidth = min(64, slotWidth * 0.58);

  for (int i = startIndex; i < endIndex; i++) {
    float x = CHART_LEFT + (i - startIndex + 0.5) * slotWidth;
        float barHeight = barHeightFor(days[i].steps, scaleMaximum);

    noStroke();
    fill(207, 91, 59);
    rect(x - barWidth / 2, CHART_BOTTOM - barHeight,
         barWidth, barHeight, 8);

    fill(36, 51, 57);
    textAlign(CENTER, BOTTOM);
    textSize(13);
        text(formatStepCount(days[i].steps), x, CHART_BOTTOM - barHeight - 10);

    fill(91, 103, 101);
    textSize(12);
    textAlign(CENTER, TOP);
        text(days[i].date.substring(5), x, CHART_BOTTOM + 12);
  }

    int pageCount = (days.length + BARS_PER_PAGE - 1) / BARS_PER_PAGE;
  fill(91, 103, 101);
  textAlign(LEFT, BASELINE);
  textSize(13);
    text("Days " + (startIndex + 1) + "-" + endIndex + " of " + days.length,
       72, 555);
  text("Page " + (currentPage + 1) + " of " + pageCount
       + "  |  Use left/right arrows", 72, 580);
}

void keyPressed() {
    int pageCount = (days.length + BARS_PER_PAGE - 1) / BARS_PER_PAGE;
  if (keyCode == RIGHT) {
    currentPage = min(currentPage + 1, pageCount - 1);
  } else if (keyCode == LEFT) {
    currentPage = max(currentPage - 1, 0);
  }
}

String formatStepCount(int steps) {
  if (steps < 10000) {
    return str(steps);
  }
  return str(steps / 1000) + "," + nf(steps % 1000, 3);
}

// I turn a step count into a bar height.
float barHeightFor(int steps, int scaleMaximum) {
  return map(steps, 0, scaleMaximum, 0, CHART_BOTTOM - CHART_TOP);
}
class StepDay {
  String date;
  int steps;

  StepDay(String d, int s) {
    date = d;
    steps = s;
  }
}
