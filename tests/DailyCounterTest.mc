import Toybox.Application.Storage;
import Toybox.Lang;
import Toybox.Test;
import Toybox.System;

(:test)
function correctionAndRestart(logger as Test.Logger) as Boolean {
    var day = 20261230;
    var counter = new DailyCounter(null);
    Test.assertEqual(0, counter.changed(day, -1).total(day));
    counter = counter.changed(day, 1).changed(day, 1).changed(day, -1);
    var restored = new DailyCounter(counter.snapshot());
    Test.assertEqual(1, restored.total(day));
    Test.assertEqual(0, restored.changed(day, -1).total(day));
    return true;
}

(:test)
function midnightAndTravel(logger as Test.Logger) as Boolean {
    var before = 20261231;
    var after = 20270101;
    var counter = new DailyCounter(null).changed(before, 1);
    Test.assertEqual(0, counter.total(after));
    counter = counter.changed(after, -1);
    Test.assertEqual(1, counter.total(before));
    counter = counter.changed(after, 1).changed(after, 1);
    var restored = new DailyCounter(counter.snapshot());
    Test.assertEqual(2, restored.total(after));
    Test.assertEqual(1, restored.total(before));
    restored = restored.changed(before, 1);
    Test.assertEqual(2, restored.total(before));
    Test.assertEqual(2, restored.total(after));
    Test.assertEqual(0, restored.total(20270102));
    return true;
}

(:test)
function tapAndReopen(logger as Test.Logger) as Boolean {
    var center = System.getDeviceSettings().screenWidth / 2;
    var plus = center == 195 ? 222 : 266;
    var undo = center == 195 ? 340 : 390;
    var key = "test.taps";
    Storage.deleteValue(key);
    var screen = new CompteurView(key);
    Test.assertEqual(false, screen.tap(center, 100));
    Test.assertEqual(false, screen.tap(center + 98, plus));
    Test.assertEqual(false, screen.tap(center, plus + 84));
    Test.assertEqual(0, screen.currentTotal());
    Test.assertEqual(true, screen.tap(center + 83, plus + 40));
    Test.assertEqual(true, screen.tap(center, plus));
    Test.assertEqual(false, screen.tap(center, undo - 30));
    Test.assertEqual(2, screen.currentTotal());
    Test.assertEqual(true, screen.tap(center, undo));
    screen.onHide();

    var reopened = new CompteurView(key);
    Test.assertEqual(1, reopened.currentTotal());
    reopened.tap(center, undo);
    reopened.tap(center, undo);
    Test.assertEqual(0, reopened.currentTotal());
    Storage.deleteValue(key);
    return true;
}

(:test)
function repeatedEntries(logger as Test.Logger) as Boolean {
    var counter = new DailyCounter(null);
    for (var i = 0; i < 100; i += 1) {
        counter = counter.changed(20270102, 1);
    }
    Test.assertEqual(100, counter.total(20270102));
    counter = counter.changed(20270103, 1).changed(20270104, 1);
    Test.assertEqual(0, counter.total(20270102));
    Test.assertEqual(1, counter.total(20270103));
    Test.assertEqual(1, counter.total(20270104));
    return true;
}
