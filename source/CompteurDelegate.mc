import Toybox.Lang;
import Toybox.WatchUi;

class CompteurDelegate extends WatchUi.BehaviorDelegate {
    private var _screen as CompteurView;

    function initialize(screen as CompteurView) {
        BehaviorDelegate.initialize();
        _screen = screen;
    }

    function onTap(event as WatchUi.ClickEvent) as Boolean {
        var point = event.getCoordinates();
        return _screen.tap(point[0], point[1]);
    }
}
