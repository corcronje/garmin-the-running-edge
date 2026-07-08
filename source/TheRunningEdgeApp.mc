using Toybox.Application;
using Toybox.WatchUi;

class TheRunningEdgeApp extends Application.AppBase {
    function initialize() {
        AppBase.initialize();
    }

    function getInitialView() {
        return [ new TheRunningEdgeView(), new TheRunningEdgeDelegate() ];
    }
}
