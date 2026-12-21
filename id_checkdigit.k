namespace id_checkdigit;
import std;
import .internal.id_checkdigit_core;

struct CheckSpec {
    algo: i64 = 0,
}

inline fn checkdigit_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported checkdigit algorithm"; }
    return "payload must be non-empty ASCII digits";
}

inline fn check_digit(payload: const u8[:], algo: i64, digit: u8&) -> i64 {
    digit = 0;
    if algo < 0 || algo > 2 {
        return 1;
    }
    if !id_checkdigit_core::is_digits(payload) {
        return 2;
    }
    if algo == 0 {
        digit = id_checkdigit_core::luhn_check(payload);
    } else if algo == 1 {
        digit = id_checkdigit_core::gs1_check(payload);
    } else {
        digit = id_checkdigit_core::iso7064_mod11_2(payload);
    }
    return 0;
}

inline fn verify_with_check(full: const u8[:], algo: i64, valid: bool&) -> i64 {
    valid = false;
    if full.len < 2 { return 2; }
    var d: u8 = 0;
    let rc = check_digit(full[0..full.len - 1], algo, d);
    if rc != 0 { return rc; }
    valid = d == full[full.len - 1];
    return 0;
}
