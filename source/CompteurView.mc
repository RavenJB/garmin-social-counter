import Toybox.Application.Storage;
import Toybox.Attention;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Toybox.Timer;
import Toybox.WatchUi;

class CompteurView extends WatchUi.View {
    private var _storageKey as String;
    private var _centerX as Number;
    private var _dateY as Number;
    private var _totalY as Number;
    private var _plusY as Number;
    private var _undoY as Number;
    const BACKGROUND = 0x160D0B;
    const CREAM = 0xFFF0D5;
    const CARAMEL = 0xFFBB73;
    const CENTER_SHADE = 0xB45B2C;
    const COCOA = 0x854020;
    const INK = 0x351811;
    const CENTER = Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER;

    private var _undoLabel as String;
    private var _counter as DailyCounter;
    private var _clock as Timer.Timer = new Timer.Timer();
    private var _puff as Timer.Timer = new Timer.Timer();
    private var _frame as Number = 0;
    private var _saveFailed as Boolean = false;

    function initialize(storageKey as String) {
        View.initialize();
        // Cadrans ronds de 390 et 454 px. Les gestes suivent les centres dessinés.
        var diameter = System.getDeviceSettings().screenWidth;
        _centerX = diameter / 2;
        var compact = diameter == 390;
        _dateY = compact ? 35 : 45;
        _totalY = compact ? 90 : 119;
        _plusY = compact ? 222 : 266;
        _undoY = compact ? 340 : 390;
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
        var dx = x - _centerX;
        var dy = y - _plusY;
        // La base est plus large que le sommet de la mascotte.
        if (dy >= -82 && dy <= 82 && dx >= -64 && dx <= 64 ||
            dy >= -44 && dy <= 82 && dx >= -90 && dx <= 90) {
            change(1);
            return true;
        }
        if (dx >= -100 && dx <= 100 && y >= _undoY - 28 && y <= _undoY + 28) {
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
            playAddTone();
        }
        WatchUi.requestUpdate();
    }

    private function playAddTone() as Void {
        var settings = System.getDeviceSettings();
        if (!settings.tonesOn || (settings has :doNotDisturb && settings.doNotDisturb)) {
            return;
        }

        // La Venu 3 peut annoncer ToneProfile tout en ignorant les sons personnalisés.
        if (Attention has :playTone) {
            Attention.playTone(Attention.TONE_LOUD_BEEP);
        }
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
        dc.setColor(CREAM, BACKGROUND);
        dc.clear();

        var label = (day % 100).format("%02d") + "/" + ((day / 100) % 100).format("%02d");
        dc.setColor(CARAMEL, BACKGROUND);
        if (_saveFailed) {
            dc.setColor(0xFF9480, BACKGROUND);
            label = WatchUi.loadResource(Rez.Strings.SaveError) as String;
        }
        dc.drawText(_centerX, _dateY, Graphics.FONT_XTINY, label, CENTER);

        dc.setColor(CREAM, BACKGROUND);
        var font = Graphics.FONT_NUMBER_MEDIUM;
        if (total >= 10000) {
            font = Graphics.FONT_NUMBER_MILD;
        }
        dc.drawText(_centerX, _totalY, font, total.toString(), CENTER);

        drawButton(dc);
        if (_frame > 0) {
            drawPuff(dc);
        }

        dc.setColor(total > 0 ? 0x5C301F : 0x321D16, Graphics.COLOR_TRANSPARENT);
        dc.fillRoundedRectangle(_centerX - 101, _undoY - 28, 202, 56, 28);
        dc.setColor(total > 0 ? CREAM : 0xB28F7C, Graphics.COLOR_TRANSPARENT);
        dc.drawText(_centerX, _undoY, Graphics.FONT_TINY, _undoLabel, CENTER);
    }

    private function drawButton(dc as Graphics.Dc) as Void {
        var x = _centerX;
        var y = _plusY;
        if (_frame > 0) {
            // Le dessin rebondit, la zone de saisie reste fixe.
            y += [0, 5, 2, -8, -6, -3, 1, 0][_frame];
        }

        // Trois étages de chocolat et une petite mèche recourbée.
        dc.setColor(CARAMEL, Graphics.COLOR_TRANSPARENT);
        dc.fillCircle(x - 6, y - 51, 35);
        dc.fillCircle(x + 19, y - 48, 26);
        dc.fillRoundedRectangle(x - 71, y - 55, 142, 83, 41);
        dc.fillRoundedRectangle(x - 95, y + 3, 190, 78, 39);
        dc.setColor(BACKGROUND, Graphics.COLOR_TRANSPARENT);
        dc.fillCircle(x + 26, y - 90, 25);

        dc.setColor(0xD57C3D, Graphics.COLOR_TRANSPARENT);
        dc.fillCircle(x - 6, y - 50, 30);
        dc.fillCircle(x + 18, y - 46, 22);
        dc.setColor(BACKGROUND, Graphics.COLOR_TRANSPARENT);
        dc.fillCircle(x + 26, y - 90, 30);
        dc.setColor(COCOA, Graphics.COLOR_TRANSPARENT);
        dc.fillRoundedRectangle(x - 90, y + 8, 180, 68, 34);
        dc.setColor(CENTER_SHADE, Graphics.COLOR_TRANSPARENT);
        dc.fillRoundedRectangle(x - 66, y - 50, 132, 74, 37);
        dc.fillRoundedRectangle(x - 90, y + 8, 180, 58, 29);

        // Yeux brillants, clin d’œil et pommettes.
        dc.setColor(INK, Graphics.COLOR_TRANSPARENT);
        dc.fillCircle(x - 30, y - 22, 12);
        if (_frame > 0 && _frame < 6) {
            dc.fillRoundedRectangle(x + 18, y - 25, 25, 7, 3);
        } else {
            dc.fillCircle(x + 30, y - 22, 12);
            dc.setColor(CREAM, Graphics.COLOR_TRANSPARENT);
            dc.fillCircle(x + 34, y - 26, 4);
        }
        dc.setColor(CREAM, Graphics.COLOR_TRANSPARENT);
        dc.fillCircle(x - 26, y - 26, 4);
        dc.setColor(0xFF9974, Graphics.COLOR_TRANSPARENT);
        dc.fillRoundedRectangle(x - 53, y - 9, 17, 8, 4);
        dc.fillRoundedRectangle(x + 36, y - 9, 17, 8, 4);
        dc.setColor(INK, Graphics.COLOR_TRANSPARENT);
        dc.fillCircle(x, y - 15, 15);
        dc.setColor(CENTER_SHADE, Graphics.COLOR_TRANSPARENT);
        dc.fillRectangle(x - 16, y - 31, 32, 16);
        dc.setColor(0xFF9579, Graphics.COLOR_TRANSPARENT);
        dc.fillRoundedRectangle(x - 8, y - 9, 16, 8, 4);

        dc.setColor(CREAM, Graphics.COLOR_TRANSPARENT);
        dc.fillRoundedRectangle(x - 25, y + 29, 50, 10, 5);
        dc.fillRoundedRectangle(x - 5, y + 9, 10, 50, 5);
    }

    private function drawPuff(dc as Graphics.Dc) as Void {
        var x = _centerX + 95 + _frame * 10;
        var y = _plusY + 22 - _frame * 10;
        dc.setColor(_frame < 6 ? CARAMEL : COCOA, Graphics.COLOR_TRANSPARENT);
        dc.fillCircle(x - 11, y + 8, 5);
        dc.fillCircle(x + 3, y, 10);
        dc.fillCircle(x + 16, y - 5, 14);
        dc.fillCircle(x + 28, y, 9);
        dc.setColor(CREAM, Graphics.COLOR_TRANSPARENT);
        dc.fillRoundedRectangle(x + 23, y - 31, 15, 3, 1);
        dc.fillRoundedRectangle(x + 29, y - 37, 3, 15, 1);
    }
}
