using Toybox.Graphics;
using Toybox.Lang;
using Toybox.System;
using Toybox.WatchUi;

class TheRunningEdgeView extends WatchUi.WatchFace {
    const TRE_BLUE = 0x0076a4;
    const TRE_GRAY = 0x808285;
    private var impactItalicFont;
    function initialize() {
        WatchFace.initialize();
        impactItalicFont = Ui.loadResource(Rez.Fonts.ImpactItalic);
    }

    function formatTime(now) {
        return Lang.format("$1$:$2$", [
            now.hour.format("%02d"),
            now.min.format("%02d")
        ]);
    }

    function onUpdate(dc) {
        var now = System.getClockTime();
        var centerX = dc.getWidth() / 2;
        var centerY = dc.getHeight() / 2;

        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();

        dc.setColor(TRE_BLUE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(
            centerX,
            centerY - 30,
            impactItalicFont,
            formatTime(now),
            Graphics.TEXT_JUSTIFY_CENTER
        );
    }
}