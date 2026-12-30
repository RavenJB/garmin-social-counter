import Toybox.Application.Storage;
import Toybox.Attention;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Toybox.Timer;
import Toybox.WatchUi;

class CompteurView extends WatchUi.View {
    private var _storageKey as String;
    const CENTER_X = 227;
    const PLUS_Y = 273;
    const PLUS_RADIUS = 70;
    const UNDO_Y = 386;
    const ACCENT = 0x78E4C0;
    const MUTED = 0xA7B4B7;
    const CENTER = Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER;

    private var _undoLabel as String;
    private var _counter as DailyCounter;
    private var _clock as Timer.Timer = new Timer.Timer();
    private var _puff as Timer.Timer = new Timer.Timer();
    private var _frame as Number = 0;
    private var _saveFailed as Boolean = false;

    function initialize(storageKey as String) {
        View.initialize();
        _undoLabel = WatchUi.loadResource(Rez.Strings.Undo) as String;
        _storageKey = storageKey;
        _counter = new DailyCounter(Storage.getValue(_storageKey));
    }

    function onShow() as Void {
        refreshClock();
    }

    // Aligner le prochain rafraîchissement sur la minute locale, même à minuit.
    function refreshClock() as Void {
        var now = System.getClockTime();
        _clock.start(method(:refreshClock), (60 - now.sec) * 1000, false);
        WatchUi.requestUpdate();
    }

    function onHide() as Void {
        _clock.stop();
        _puff.stop();
        _frame = 0;
    }

    function tap(x as Number, y as Number) as Boolean {
        var dx = x - CENTER_X;
        var dy = y - PLUS_Y;
        if (dx * dx + dy * dy <= PLUS_RADIUS * PLUS_RADIUS) {
            change(1);
            return true;
        }
        if (dx >= -100 && dx <= 100 && y >= UNDO_Y - 36 && y <= UNDO_Y + 36) {
            change(-1);
            return true;
        }
        return false;
    }

    private function change(delta as Number) as Void {
        var day = localDateKey();
        if (delta < 0 && _counter.total(day) == 0) {
            WatchUi.requestUpdate();
            return;
        }

        var next = _counter.changed(day, delta);
        try {
            Storage.setValue(_storageKey, next.snapshot());
        } catch (error instanceof Lang.StorageFullException) {
            _saveFailed = true;
            WatchUi.requestUpdate();
            return;
        }

        _counter = next;
        _saveFailed = false;
        _puff.stop();
        _frame = 0;
        if (delta > 0) {
            _frame = 1;
            _puff.start(method(:animate), 80, true);
            if (Attention has :vibrate) {
                Attention.vibrate([new Attention.VibeProfile(45, 80)]);
            }
        }
        WatchUi.requestUpdate();
    }

    function animate() as Void {
        _frame += 1;
        if (_frame > 7) {
            _puff.stop();
            _frame = 0;
        }
        WatchUi.requestUpdate();
    }

    function currentTotal() as Number {
        return _counter.total(localDateKey());
    }

    function onUpdate(dc as Graphics.Dc) as Void {
        var day = localDateKey();
        var total = _counter.total(day);
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        dc.clear();

        var label = (day % 100).format("%02d") + "/" + ((day / 100) % 100).format("%02d");
        dc.setColor(MUTED, Graphics.COLOR_BLACK);
        if (_saveFailed) {
            dc.setColor(0xFFA890, Graphics.COLOR_BLACK);
            label = WatchUi.loadResource(Rez.Strings.SaveError) as String;
        }
        dc.drawText(CENTER_X, 51, Graphics.FONT_XTINY, label, CENTER);

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        var font = Graphics.FONT_NUMBER_MEDIUM;
        if (total >= 10000) {
            font = Graphics.FONT_NUMBER_MILD;
        }
        dc.drawText(CENTER_X, 134, font, total.toString(), CENTER);

        dc.setColor(ACCENT, Graphics.COLOR_BLACK);
        dc.fillCircle(CENTER_X, PLUS_Y, PLUS_RADIUS);
        dc.setColor(0x10201D, Graphics.COLOR_TRANSPARENT);
        dc.fillRoundedRectangle(CENTER_X - 32, PLUS_Y - 5, 64, 10, 5);
        dc.fillRoundedRectangle(CENTER_X - 5, PLUS_Y - 32, 10, 64, 5);

        if (_frame > 0) {
            // Un petit nuage s’échappe sur la droite du bouton.
            var x = CENTER_X + PLUS_RADIUS + 12 + _frame * 9;
            var y = PLUS_Y - _frame * 7;
            dc.setColor(ACCENT, Graphics.COLOR_TRANSPARENT);
            dc.fillCircle(x - 15, y + 10, 5);
            dc.fillCircle(x, y, 10);
            dc.fillCircle(x + 13, y - 5, 14);
            dc.fillCircle(x + 26, y, 9);
        }

        dc.setColor(total > 0 ? MUTED : 0x596568, Graphics.COLOR_TRANSPARENT);
        dc.drawText(CENTER_X, UNDO_Y, Graphics.FONT_TINY, _undoLabel, CENTER);
    }
}
