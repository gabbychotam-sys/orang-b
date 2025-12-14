using Toybox.Application;
using Toybox.Graphics;
using Toybox.WatchUi;
using Toybox.System;
using Toybox.Time;
using Toybox.Time.Gregorian;

// Application class
class OrangeBrightApp extends Application.AppBase {

    function initialize() {
        AppBase.initialize();
    }

    function onStart(state) {
    }

    function onStop(state) {
    }

    function getInitialView() {
        return [ new OrangeBrightView() ];
    }
}

// Main function - entry point
function getApp() {
    return Application.getApp();
}

// Watch Face View
class OrangeBrightView extends WatchUi.WatchFace {

    function initialize() {
        WatchFace.initialize();
    }

    function onLayout(dc) {
        // Called when the layout changes
    }

    function onShow() {
        // Called when the view is shown
    }

    function onUpdate(dc) {
        var w = dc.getWidth();
        var h = dc.getHeight();

        // Orange background
        dc.setColor(Graphics.COLOR_ORANGE, Graphics.COLOR_ORANGE);
        dc.clear();

        // Get current time
        var clockTime = System.getClockTime();
        var hour = clockTime.hour;
        var min = clockTime.min;
        var timestr = System.format("$1$:$2$", [hour.format("%02d"), min.format("%02d")]);

        // Draw time
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(w/2, h/2 - 30, Graphics.FONT_NUMBER_HOT, timestr, Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER);

        // Get current date using Gregorian
        var now = Time.now();
        var info = Gregorian.info(now, Time.FORMAT_MEDIUM);

        // Hebrew weekdays (Connect IQ day_of_week: 1=Sunday, 7=Saturday)
        var weekdays = ["ראשון","שני","שלישי","רביעי","חמישי","שישי","שבת"];
        var months = ["ינואר","פברואר","מרץ","אפריל","מאי","יוני","יולי","אוגוסט","ספטמבר","אוקטובר","נובמבר","דצמבר"];

        // Fix array indexing (day_of_week is 1-7, month is 1-12)
        var dow = weekdays[info.day_of_week - 1];
        var d = info.day;
        var m = months[info.month - 1];

        var datestr = System.format("$1$ • $2$ $3$", [dow, d, m]);

        // Draw date
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(w/2, h/2 + 30, Graphics.FONT_SMALL, datestr, Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER);
    }

    function onHide() {
        // Called when the view is hidden
    }

    function onExitSleep() {
        // Called when exiting sleep mode
    }

    function onEnterSleep() {
        // Called when entering sleep mode
    }
}
