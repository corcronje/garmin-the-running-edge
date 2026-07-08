using Toybox.Graphics;
using Toybox.Lang;
using Toybox.System;
using Toybox.WatchUi;

class TheRunningEdgeView extends WatchUi.WatchFace {
    const TRE_BLUE = 0x0076a4;
    const TRE_GRAY = 0x808285;
    private var impactItalicFont;
    private var myImageLogo;

    function initialize() {
        WatchFace.initialize();
    }

    function formatTime(now) {
        return Lang.format("$1$:$2$", [
            now.hour.format("%02d"),
            now.min.format("%02d")
        ]);
    }

    function onLayout(dc) {
       impactItalicFont = WatchUi.loadResource(Rez.Fonts.ImpactItalic);
       myImageLogo = WatchUi.loadResource(Rez.Drawables.MyLogo);
    }

    function onUpdate(dc) {
    var now = System.getClockTime();
    var centerX = dc.getWidth() / 2;
    var centerY = dc.getHeight() / 2;

    // First argument is text color (white), second argument is screen background (black)
    dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
    dc.clear(); // Screen is now completely black

    var imgX = centerX - (myImageLogo.getWidth() / 2);
    var imgY = centerY - 150; // Positions the image above your clock text
        
    dc.drawBitmap(imgX, imgY, myImageLogo);

    // Keep foreground white, make text background transparent
    dc.setColor(TRE_BLUE, Graphics.COLOR_TRANSPARENT);
    dc.drawText(
        centerX,
        centerY - 50,
        Graphics.FONT_LARGE,
        formatTime(now),
        Graphics.TEXT_JUSTIFY_CENTER
    );

    dc.drawText(
        centerX,
        centerY - 10,
        Graphics.FONT_LARGE,
        '#CONQUER CONSISTENCY',
        Graphics.TEXT_JUSTIFY_CENTER
    );
}
}