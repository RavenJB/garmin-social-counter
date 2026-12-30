import Toybox.Application;
import Toybox.WatchUi;

class CompteurApp extends Application.AppBase {
    function initialize() {
        AppBase.initialize();
    }

    function getInitialView() as [WatchUi.Views] or [WatchUi.Views, WatchUi.InputDelegates] {
        var screen = new CompteurView("counter.v1");
        return [screen, new CompteurDelegate(screen)];
    }
}
