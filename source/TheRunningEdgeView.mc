using Toybox.Graphics;
using Toybox.Lang;
using Toybox.System;
using Toybox.WatchUi;

class TheRunningEdgeView extends WatchUi.WatchFace {
    function initialize() {
        WatchFace.initialize();
    }

    function formatTime(now) {
        return Lang.format("$1$:$2$", [
            now.hour.format("%02d"),
            now.min.format("%02d")
        ]);
    }

    function formatBattery() {
        var stats = System.getSystemStats();
        return Lang.format("BAT $1$%", [stats.battery.format("%d")]);
    }

    function onUpdate(dc) {
        var now = System.getClockTime();
        var centerX = dc.getWidth() / 2;
        var centerY = dc.getHeight() / 2;

        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();

        dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
        dc.drawText(
            centerX,
            centerY - 72,
            Graphics.FONT_XTINY,
            "THE RUNNING EDGE",
            Graphics.TEXT_JUSTIFY_CENTER
        );

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(
            centerX,
            centerY - 8,
            Graphics.FONT_LARGE,
            formatTime(now),
            Graphics.TEXT_JUSTIFY_CENTER
        );

        dc.setColor(Graphics.COLOR_CYAN, Graphics.COLOR_TRANSPARENT);
        dc.drawText(
            centerX,
            centerY + 42,
            Graphics.FONT_TINY,
            formatBattery(),
            Graphics.TEXT_JUSTIFY_CENTER
        );
    }
}
