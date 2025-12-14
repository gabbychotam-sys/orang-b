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
        setLayout(Rez.Layouts.WatchFace(dc));
    }

    // Called when this View is brought to the foreground
    function onShow() {
    }

    // Update the view
    function onUpdate(dc) {
        // Get the current time
        var clockTime = Sys.getClockTime();
        var today = Calendar.info(Time.now(), Time.FORMAT_LONG);
        
        // Clear the screen
        dc.setColor(Gfx.COLOR_BLACK, Gfx.COLOR_BLACK);
        dc.clear();
        
        // Set colors - Orange and Bright!
        dc.setColor(Gfx.COLOR_ORANGE, Gfx.COLOR_TRANSPARENT);
        
        var width = dc.getWidth();
        var height = dc.getHeight();
        
        // Format time string
        var timeString = Lang.format("$1$:$2$", [clockTime.hour.format("%02d"), clockTime.min.format("%02d")]);
        
        // Draw time
        dc.drawText(width / 2, height / 2 - 40, Gfx.FONT_NUMBER_HOT, timeString, Gfx.TEXT_JUSTIFY_CENTER);
        
        // Draw date
        var dateString = Lang.format("$1$ $2$ $3$", [today.day_of_week, today.day, today.month]);
        dc.setColor(Gfx.COLOR_WHITE, Gfx.COLOR_TRANSPARENT);
        dc.drawText(width / 2, height / 2 + 30, Gfx.FONT_SMALL, dateString, Gfx.TEXT_JUSTIFY_CENTER);
        
        // Draw seconds indicator
        var secondsAngle = (clockTime.sec / 60.0) * Math.PI * 2 - (Math.PI / 2);
        var radius = 10;
        var centerX = width / 2;
        var centerY = height / 2 + 60;
        
        dc.setColor(Gfx.COLOR_ORANGE, Gfx.COLOR_TRANSPARENT);
        dc.fillCircle(centerX + radius * Math.cos(secondsAngle), centerY + radius * Math.sin(secondsAngle), 5);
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
