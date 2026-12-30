import Toybox.Application.Storage;
import Toybox.Lang;
import Toybox.Time;
import Toybox.Time.Gregorian;

function localDateKey() as Number {
    var date = Gregorian.info(Time.now(), Time.FORMAT_SHORT);
    return date.year * 10000 + (date.month as Number) * 100 + date.day;
}

// Une seule écriture par action. Le second jour permet un retour de fuseau
// sans garder un historique des heures de saisie.
class DailyCounter {
    private var _day as Number = 0;
    private var _total as Number = 0;
    private var _otherDay as Number = 0;
    private var _otherTotal as Number = 0;

    function initialize(saved as Object?) {
        if (saved instanceof Array && saved.size() == 4) {
            _day = saved[0] as Number;
            _total = saved[1] as Number;
            _otherDay = saved[2] as Number;
            _otherTotal = saved[3] as Number;
        }
    }

    function total(day as Number) as Number {
        if (day == _day) {
            return _total;
        }
        return day == _otherDay ? _otherTotal : 0;
    }

    function changed(day as Number, delta as Number) as DailyCounter {
        var next = total(day) + delta;
        if (next < 0) {
            next = 0;
        }
        if (day == _day) {
            return new DailyCounter([day, next, _otherDay, _otherTotal]);
        }
        return new DailyCounter([day, next, _day, _total]);
    }

    function snapshot() as Array<Storage.ValueType> {
        return [_day, _total, _otherDay, _otherTotal];
    }
}
