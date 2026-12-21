namespace id_checkdigit_core;
import std;

inline fn _k_at(b: const u8[:], i: i64) -> u8 {
    return if i >= 0 && i < b.len { b[i] } else { 0 };
}
inline fn is_digits(s: const u8[:]) -> bool {
    if s.len == 0 { return false; }
    for i in s.len {
        if s[i] < 48 || s[i] > 57 { return false; }
    }
    return true;
}

inline fn luhn_check(payload: const u8[:]) -> u8 {
    var sum: i64 = 0;
    var dbl = true;
    for i in payload.len {
        var d = (_k_at(payload[..], payload.len - 1 - i) - 48) as i64;
        if dbl {
            d *= 2;
            if d > 9 { d -= 9; }
        }
        sum += d;
        dbl = !dbl;
    }
    return (48 + ((10 - (sum % 10)) % 10)) as u8;
}

inline fn gs1_check(payload: const u8[:]) -> u8 {
    var sum: i64 = 0;
    for i in payload.len {
        let d = (_k_at(payload[..], payload.len - 1 - i) - 48) as i64;
        sum += if (i & 1) == 0 { d * 3 } else { d };
    }
    return (48 + ((10 - (sum % 10)) % 10)) as u8;
}

inline fn iso7064_mod11_2(payload: const u8[:]) -> u8 {
    var p: i64 = 0;
    for i in payload.len {
        let d = (payload[i] - 48) as i64;
        p = ((p + d) * 2) % 11;
    }
    let c = (12 - p) % 11;
    return if c == 10 { 88 } else { (48 + c) as u8 };
}
