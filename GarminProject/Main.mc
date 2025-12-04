using Toybox.Graphics;
using Toybox.WatchUi;
using Toybox.System;
using Toybox.Time;

class Main extends WatchUi.WatchFace {

    function onUpdate(dc) {
        var w = dc.getWidth();
        var h = dc.getHeight();

        // Orange background
        dc.setColor(Graphics.COLOR_ORANGE, Graphics.COLOR_ORANGE);
        dc.clear();

        // Time
        var t = Time.now();
        var hour = t.hour;
        var min  = t.min;
        var timestr = System.format("%02d:%02d", [hour, min]);

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_ORANGE);
        dc.drawText(w/2, h/2 - 20, Graphics.FONT_XLARGE, timestr, Graphics.TEXT_JUSTIFY_CENTER);

        // Date (Hebrew style, static simplified)
        var weekdays = ["ראשון","שני","שלישי","רביעי","חמישי","שישי","שבת"];
        var months = ["ינואר","פברואר","מרץ","אפריל","מאי","יוני","יולי","אוגוסט","ספטמבר","אוקטובר","נובמבר","דצמבר"];

        var dow = weekdays[t.day_of_week];
        var d = t.day;
        var m = months[t.month];

        var datestr = System.format("%s • %d %s", [dow, d, m]);

        dc.drawText(w/2, h/2 + 20, Graphics.FONT_LARGE, datestr, Graphics.TEXT_JUSTIFY_CENTER);
    }
}
