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

inline fn algo_name(algo: i64) -> const u8[:] {
    if algo == 0 { return "luhn"; }
    if algo == 1 { return "gs1"; }
    if algo == 2 { return "iso7064-mod11-2"; }
    return "unknown";
}

inline fn check_digit(payload: const u8[:], algo: i64, digit: u8&) -> i64 {
    digit = 0;
    if algo < 0 || algo > 2 {
        return 1;
    }
    var res: i64 = -1;
    if algo == 0 {
        res = id_checkdigit_core::luhn_check_checked(payload);
    } else if algo == 1 {
        res = id_checkdigit_core::gs1_check_checked(payload);
    } else {
        res = id_checkdigit_core::iso7064_mod11_2_checked(payload);
    }
    if res < 0 { return 2; }
    digit = res as u8;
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

inline fn append_check_digit(payload: const u8[:], algo: i64, out: u8[>..]&) -> i64 {
    var d: u8 = 0;
    let rc = check_digit(payload, algo, d);
    if rc != 0 { return rc; }
    for i in 0..payload.len { out.push(payload[i]); }
    out.push(d);
    return 0;
}

inline fn is_valid_luhn(full: const u8[:]) -> bool {
    var v = false;
    return verify_with_check(full, 0, v) == 0 && v;
}

inline fn is_valid_gs1(full: const u8[:]) -> bool {
    var v = false;
    return verify_with_check(full, 1, v) == 0 && v;
}

inline fn is_valid_iso7064(full: const u8[:]) -> bool {
    var v = false;
    return verify_with_check(full, 2, v) == 0 && v;
}
