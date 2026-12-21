namespace id_checkdigit_core;
import std;

inline fn luhn_check_checked(payload: const u8[:]) -> i64 {
    let n = payload.len;
    if n == 0 { return -1; }
    var sum: i64 = 0;
    var dbl = true;
    var i = n - 1;
    while i >= 0 {
        let b = payload[i];
        if b < 48 || b > 57 { return -1; }
        var d = (b - 48) as i64;
        if dbl {
            d *= 2;
            if d > 9 { d -= 9; }
        }
        sum += d;
        dbl = !dbl;
        i -= 1;
    }
    return 48 + ((10 - (sum % 10)) % 10);
}

inline fn gs1_check_checked(payload: const u8[:]) -> i64 {
    let n = payload.len;
    if n == 0 { return -1; }
    var sum: i64 = 0;
    var odd = true;
    var i = n - 1;
    while i >= 0 {
        let b = payload[i];
        if b < 48 || b > 57 { return -1; }
        let d = (b - 48) as i64;
        sum += if odd { d * 3 } else { d };
        odd = !odd;
        i -= 1;
    }
    return 48 + ((10 - (sum % 10)) % 10);
}

inline fn iso7064_mod11_2_checked(payload: const u8[:]) -> i64 {
    let n = payload.len;
    if n == 0 { return -1; }
    var p: i64 = 0;
    for i in 0..n {
        let b = payload[i];
        if b < 48 || b > 57 { return -1; }
        let d = (b - 48) as i64;
        p = ((p + d) * 2) % 11;
    }
    let c = (12 - p) % 11;
    return if c == 10 { 88 } else { 48 + c };
}
