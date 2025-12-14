using Toybox.WatchUi as Ui;
using Toybox.Graphics as Gfx;
using Toybox.System as Sys;
using Toybox.Lang as Lang;
using Toybox.Time as Time;
using Toybox.Time.Gregorian as Calendar;

class OrangeBrightView extends Ui.WatchFace {

    function initialize() {
        WatchFace.initialize();
    }

    // Load your resources here
    function onLayout(dc) {
        // No layout needed - we draw everything manually
    }

    // Called when this View is brought to the foreground
    function onShow() {
    }

    // Update the view
    function onUpdate(dc) {
        // Get dimensions
        var width = dc.getWidth();
        var height = dc.getHeight();
        
        // Clear screen with ORANGE background (not black!)
        dc.setColor(Gfx.COLOR_ORANGE, Gfx.COLOR_ORANGE);
        dc.clear();
        
        // Get the current time
        var clockTime = Sys.getClockTime();
        var today = Calendar.info(Time.now(), Time.FORMAT_LONG);
        
        // Format time string
        var timeString = Lang.format("$1$:$2$", [clockTime.hour.format("%02d"), clockTime.min.format("%02d")]);
        
        // Draw time in WHITE
        dc.setColor(Gfx.COLOR_WHITE, Gfx.COLOR_TRANSPARENT);
        dc.drawText(width / 2, height / 2 - 40, Gfx.FONT_NUMBER_HOT, timeString, Gfx.TEXT_JUSTIFY_CENTER | Gfx.TEXT_JUSTIFY_VCENTER);
        
        // Hebrew weekdays (1=Sunday, 7=Saturday)
        var weekdays = ["ראשון", "שני", "שלישי", "רביעי", "חמישי", "שישי", "שבת"];
        
        // Hebrew months (1=January, 12=December)
        var months = ["ינואר", "פברואר", "מרץ", "אפריל", "מאי", "יוני", "יולי", "אוגוסט", "ספטמבר", "אוקטובר", "נובמבר", "דצמבר"];
        
        // Get day of week and month names in Hebrew
        var dayName = weekdays[today.day_of_week - 1];
        var monthName = months[today.month - 1];
        
        // Format date string in Hebrew
        var dateString = Lang.format("$1$ • $2$ $3$", [dayName, today.day, monthName]);
        
        // Draw date in WHITE
        dc.setColor(Gfx.COLOR_WHITE, Gfx.COLOR_TRANSPARENT);
        dc.drawText(width / 2, height / 2 + 20, Gfx.FONT_MEDIUM, dateString, Gfx.TEXT_JUSTIFY_CENTER | Gfx.TEXT_JUSTIFY_VCENTER);
        
        // Draw seconds indicator (optional - small circle that moves)
        var secondsAngle = (clockTime.sec / 60.0) * Math.PI * 2 - (Math.PI / 2);
        var radius = 15;
        var centerX = width / 2;
        var centerY = height / 2 + 55;
        
        dc.setColor(Gfx.COLOR_WHITE, Gfx.COLOR_TRANSPARENT);
        dc.fillCircle(centerX + radius * Math.cos(secondsAngle), centerY + radius * Math.sin(secondsAngle), 4);
    }

    // Called when this View is removed from the screen
    function onHide() {
    }

    // The user has just looked at their watch
    function onExitSleep() {
    }

    // Terminate any active timers and prepare for slow updates
    function onEnterSleep() {
    }

}
